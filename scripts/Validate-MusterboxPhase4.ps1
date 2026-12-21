[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$UserName,

    [string]$AdminDatabase,

    [ValidateNotNullOrEmpty()]
    [string]$HostName = 'localhost',

    [ValidateRange(1, 65535)]
    [int]$Port = 5432,

    [ValidateNotNullOrEmpty()]
    [string]$RepositoryRoot = 'D:\Musterbox-Backend',

    [switch]$ResumeExistingDatabase
)

$ErrorActionPreference = 'Stop'
$targetDatabase = 'musterbox_phase4_disposable'
$forbiddenDatabases = @(
    'postgres',
    'musterbox_phase2_test',
    'musterbox_phase2_bootstrap_test',
    $targetDatabase
)

$originalLocation = Get-Location
$originalEnvironment = @{}
$environmentNames = @(
    'DB_USER',
    'DB_PASSWORD',
    'DB_DATABASE',
    'DB_HOST',
    'DB_DIALECT',
    'DB_PORT',
    'DB_SSL',
    'NODE_ENV',
    'PGHOST',
    'PGPORT',
    'PGUSER',
    'PGPASSWORD',
    'PGDATABASE',
    'PGSSLMODE',
    'PGSERVICE',
    'PGSERVICEFILE',
    'PGHOSTADDR',
    'DOTENV_CONFIG_PATH',
    'NODE_OPTIONS'
)
$runnerWorkDirectory = $null
$preserveRunnerWorkDirectory = $false
$repositoryPath = $null
$psqlPath = $null
$nodePath = $null
$plainPassword = $null
$passwordPointer = [IntPtr]::Zero

function Invoke-CheckedCommand {
    param(
        [Parameter(Mandatory = $true)]
        [string]$FilePath,

        [string[]]$ArgumentList = @(),

        [Parameter(Mandatory = $true)]
        [string]$WorkingDirectory
    )

    Push-Location -LiteralPath $WorkingDirectory
    try {
        & $FilePath @ArgumentList
        $exitCode = $LASTEXITCODE
    }
    finally {
        Pop-Location
    }

    if ($exitCode -ne 0) {
        throw "$FilePath failed with exit code $exitCode."
    }
}

function Invoke-PsqlChecked {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Database,

        [string[]]$ExtraArguments = @()
    )

    $arguments = @(
        '-X',
        '-v', 'ON_ERROR_STOP=1',
        '-h', $HostName,
        '-p', "$effectivePort",
        '-U', $UserName,
        '-d', $Database
    ) + $ExtraArguments

    $previousErrorActionPreference = $ErrorActionPreference
    try {
        $ErrorActionPreference = 'Continue'
        $output = @(
            & $script:PsqlPath @arguments 2>&1 |
                ForEach-Object { [string]$_ }
        )
        $exitCode = $LASTEXITCODE
    }
    finally {
        $ErrorActionPreference = $previousErrorActionPreference
    }

    if ($exitCode -ne 0) {
        $output | Out-Host
        throw "psql failed while using database '$Database' (exit code $exitCode)."
    }

    return $output
}

try {
    $effectivePort = $Port
    $configuredDbPort = [Environment]::GetEnvironmentVariable(
        'DB_PORT',
        'Process'
    )
    if (-not [string]::IsNullOrEmpty($configuredDbPort)) {
        $parsedDbPort = 0
        if (
            -not [int]::TryParse($configuredDbPort, [ref]$parsedDbPort) -or
            $parsedDbPort -lt 1 -or
            $parsedDbPort -gt 65535
        ) {
            throw 'DB_PORT must be an integer between 1 and 65535.'
        }
        if (
            $PSBoundParameters.ContainsKey('Port') -and
            $Port -ne $parsedDbPort
        ) {
            throw 'DB_PORT must match the explicitly supplied -Port value.'
        }
        $effectivePort = $parsedDbPort
    }

    $configuredDbSsl = [Environment]::GetEnvironmentVariable(
        'DB_SSL',
        'Process'
    )
    if (
        -not [string]::IsNullOrEmpty($configuredDbSsl) -and
        $configuredDbSsl -cne 'true' -and
        $configuredDbSsl -cne 'false'
    ) {
        throw "DB_SSL must be 'true' or 'false'."
    }
    $dbSslEnabled = $configuredDbSsl -ceq 'true'

    if (-not $ResumeExistingDatabase) {
        if ([string]::IsNullOrWhiteSpace($AdminDatabase)) {
            throw 'AdminDatabase is required for fresh-install mode.'
        }
        if ($forbiddenDatabases -contains $AdminDatabase) {
            throw "AdminDatabase must not be '$AdminDatabase'. Choose an existing, approved maintenance database that is not protected or the target."
        }
    }

    $repositoryPath = (Resolve-Path -LiteralPath $RepositoryRoot).Path

    $psqlCommand = Get-Command psql -ErrorAction SilentlyContinue
    $nodeCommand = Get-Command node -ErrorAction Stop
    if ($null -ne $psqlCommand -and
        -not [string]::IsNullOrWhiteSpace($psqlCommand.Source)) {
        $psqlPath = $psqlCommand.Source
    }
    else {
        $psqlPath = 'C:\Program Files\PostgreSQL\18\bin\psql.exe'
    }
    $nodePath = $nodeCommand.Source

    if (-not (Test-Path -LiteralPath $psqlPath -PathType Leaf)) {
        throw "PostgreSQL executable was not found: $psqlPath"
    }
    $psqlPath = (Resolve-Path -LiteralPath $psqlPath).Path
    if ([string]::IsNullOrWhiteSpace($nodePath)) {
        throw 'Could not resolve the node executable.'
    }

    foreach ($name in $environmentNames) {
        $originalEnvironment[$name] =
            [Environment]::GetEnvironmentVariable($name, 'Process')
    }

    [Environment]::SetEnvironmentVariable('NODE_OPTIONS', $null, 'Process')
    [Environment]::SetEnvironmentVariable('DOTENV_CONFIG_PATH', $null, 'Process')
    [Environment]::SetEnvironmentVariable('PGSERVICE', $null, 'Process')
    [Environment]::SetEnvironmentVariable('PGSERVICEFILE', $null, 'Process')
    [Environment]::SetEnvironmentVariable('PGHOSTADDR', $null, 'Process')
    [Environment]::SetEnvironmentVariable('PGSSLMODE', $null, 'Process')

    $validatorPath = Join-Path $repositoryPath 'database\postgresql\fresh-install\scripts\validate-package.js'
    $packageTestPath = Join-Path $repositoryPath 'database\postgresql\fresh-install\tests\test-package.js'

    Write-Host 'Running static package validation...'
    Invoke-CheckedCommand -FilePath $nodePath `
        -ArgumentList @($validatorPath) `
        -WorkingDirectory $repositoryPath
    Invoke-CheckedCommand -FilePath $nodePath `
        -ArgumentList @($packageTestPath) `
        -WorkingDirectory $repositoryPath

    $securePassword = Read-Host 'PostgreSQL password' -AsSecureString
    if ($securePassword.Length -eq 0) {
        throw 'The PostgreSQL password must not be empty.'
    }

    $passwordPointer = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($securePassword)
    try {
        $plainPassword = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($passwordPointer)
    }
    finally {
        [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($passwordPointer)
        $passwordPointer = [IntPtr]::Zero
    }

    [Environment]::SetEnvironmentVariable('DB_USER', $UserName, 'Process')
    [Environment]::SetEnvironmentVariable('DB_PASSWORD', $plainPassword, 'Process')
    [Environment]::SetEnvironmentVariable('DB_DATABASE', $targetDatabase, 'Process')
    [Environment]::SetEnvironmentVariable('DB_HOST', $HostName, 'Process')
    [Environment]::SetEnvironmentVariable('DB_DIALECT', 'postgres', 'Process')
    [Environment]::SetEnvironmentVariable('DB_PORT', "$effectivePort", 'Process')
    [Environment]::SetEnvironmentVariable(
        'DB_SSL',
        $(if ($dbSslEnabled) { 'true' } else { 'false' }),
        'Process'
    )
    [Environment]::SetEnvironmentVariable('NODE_ENV', 'production', 'Process')
    [Environment]::SetEnvironmentVariable('PGHOST', $HostName, 'Process')
    [Environment]::SetEnvironmentVariable('PGPORT', "$effectivePort", 'Process')
    [Environment]::SetEnvironmentVariable('PGUSER', $UserName, 'Process')
    [Environment]::SetEnvironmentVariable('PGPASSWORD', $plainPassword, 'Process')
    [Environment]::SetEnvironmentVariable('PGDATABASE', $targetDatabase, 'Process')
    [Environment]::SetEnvironmentVariable(
        'PGSSLMODE',
        $(if ($dbSslEnabled) { 'verify-full' } else { 'disable' }),
        'Process'
    )
    $plainPassword = $null

    if ($ResumeExistingDatabase) {
        try {
            $identityOutput = Invoke-PsqlChecked -Database $targetDatabase `
                -ExtraArguments @('-qAt', '-c', 'SELECT current_database();')
        }
        catch {
            throw "Resume mode requires the existing database '$targetDatabase'; connection to that database failed. $($_.Exception.Message)"
        }

        $connectedDatabase = [string]::Join('', @($identityOutput)).Trim()
        if ($connectedDatabase -cne $targetDatabase) {
            throw "Resume mode connected to '$connectedDatabase' instead of the required database '$targetDatabase'."
        }
        Write-Host "Resuming validation on existing database '$targetDatabase'; no database or SQL package files will be created or reapplied."
    }
    else {
        $existsQuery = "SELECT EXISTS (SELECT 1 FROM pg_database WHERE datname = '$targetDatabase');"
        $existsOutput = Invoke-PsqlChecked -Database $AdminDatabase `
            -ExtraArguments @('-qAt', '-c', $existsQuery)
        $existsText = [string]::Join('', @($existsOutput)).Trim()

        if ($existsText -ne 'f') {
            if ($existsText -eq 't') {
                throw "Target database '$targetDatabase' already exists. It was not changed."
            }
            throw "Unexpected result checking whether '$targetDatabase' exists: '$existsText'."
        }

        Write-Host "Creating disposable database '$targetDatabase'..."
        Invoke-PsqlChecked -Database $AdminDatabase `
            -ExtraArguments @('-c', "CREATE DATABASE $targetDatabase TEMPLATE template0;") |
            Out-Host

        $packageSqlDirectory = Join-Path $repositoryPath 'database\postgresql\fresh-install\sql'
        $installFiles = @(
            '01-extensions-and-types.sql',
            '02-tables-and-sequences.sql',
            '03-defaults-and-primary-keys.sql',
            '04-foreign-keys-and-indexes.sql',
            '05-functions.sql',
            '06-views.sql',
            '07-triggers-permissions.sql'
        )

        foreach ($fileName in $installFiles) {
            $sqlPath = Join-Path $packageSqlDirectory $fileName
            if (-not (Test-Path -LiteralPath $sqlPath -PathType Leaf)) {
                throw "Required SQL file is missing: $sqlPath"
            }

            Write-Host "Installing $fileName..."
            Invoke-PsqlChecked -Database $targetDatabase `
                -ExtraArguments @('-f', $sqlPath) |
                Out-Host
        }
    }

    $runnerWorkDirectory = Join-Path ([IO.Path]::GetTempPath()) (
        'musterbox-phase4-runner-' + [Guid]::NewGuid().ToString('N')
    )
    New-Item -ItemType Directory -Path $runnerWorkDirectory -ErrorAction Stop |
        Out-Null

    $runnerPath = Join-Path $repositoryPath 'scripts\postgres-migration-runner.js'
    Write-Host 'Running the explicit PostgreSQL migration runner...'
    Invoke-CheckedCommand -FilePath $nodePath `
        -ArgumentList @($runnerPath) `
        -WorkingDirectory $runnerWorkDirectory

    $validationSql = @'
DO $validation$
DECLARE
    actual_count integer;
    actual_history text[];
    expected_history text[] := ARRAY[
        '20261121170000-reconcile-partner-code.js',
        '20261121180000-add-user-token-version.js',
        '20261121190000-reconcile-sentiment-schema.js',
        '20261206213000-enforce-platform-bootstrap-company-user-integrity.js',
        '20261121200000-create-platform-bootstrap-completions.js',
        '20261211200000-enforce-single-platform-super-admin.js',
        '20231207075353-create-sentiment-table-migration.js',
        '20260922000000-rename-tankhwapatra-code-to-partner-code.js'
    ];
    expected_history_sorted text[];
    expected_fks text[] := ARRAY[
        'platformBootstrapCompletions_companyMasterID_fkey',
        'platformBootstrapCompletions_userMasterID_fkey',
        'platformBootstrapCompletions_user_company_fkey'
    ];
    constraint_name text;
    rejected_constraint text;
    column_type text;
    token_version_nullable text;
    token_version_default text;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_extension WHERE extname = 'pgcrypto') THEN
        RAISE EXCEPTION 'Required pgcrypto extension is missing';
    END IF;

    SELECT count(*) INTO actual_count
      FROM pg_class AS c
      JOIN pg_namespace AS n ON n.oid = c.relnamespace
     WHERE n.nspname = 'public'
        AND c.relkind = 'r';
    IF actual_count <> 343 THEN
         RAISE EXCEPTION 'Expected 343 installed package tables including SequelizeMeta, found %', actual_count;
    END IF;

    SELECT count(*) INTO actual_count
      FROM pg_type AS t
      JOIN pg_namespace AS n ON n.oid = t.typnamespace
     WHERE n.nspname = 'public'
       AND t.typtype = 'e';
    IF actual_count <> 69 THEN
        RAISE EXCEPTION 'Expected 69 package enum types, found %', actual_count;
    END IF;

    SELECT count(*) INTO actual_count
      FROM pg_constraint
     WHERE connamespace = 'public'::regnamespace
       AND contype = 'f';
    IF actual_count <> 807 THEN
        RAISE EXCEPTION 'Expected 807 package foreign keys, found %', actual_count;
    END IF;

    IF to_regclass('public.countrylist') IS NULL
       OR to_regclass('public.ms_view_getform16') IS NULL
       OR to_regclass('public.ms_view_getmenulist') IS NULL
       OR to_regclass('public.userlist') IS NULL
       OR to_regclass('public.ms_view_monthnamelist') IS NULL THEN
        RAISE EXCEPTION 'One or more required package views are missing';
    END IF;

    SELECT data_type INTO column_type
      FROM information_schema.columns
     WHERE table_schema = 'public'
       AND table_name = 'platformBootstrapCompletions'
       AND column_name = 'companyMasterID';
    IF column_type IS DISTINCT FROM 'bigint' THEN
        RAISE EXCEPTION 'Bootstrap marker companyMasterID must be BIGINT';
    END IF;

    SELECT data_type INTO column_type
      FROM information_schema.columns
     WHERE table_schema = 'public'
       AND table_name = 'platformBootstrapCompletions'
       AND column_name = 'userMasterID';
    IF column_type IS DISTINCT FROM 'integer' THEN
        RAISE EXCEPTION 'Bootstrap marker userMasterID must be INTEGER';
    END IF;

    SELECT data_type INTO column_type
      FROM information_schema.columns
     WHERE table_schema = 'public'
       AND table_name = 'userMasters'
       AND column_name = 'companyMasterId';
    IF column_type IS DISTINCT FROM 'bigint' THEN
        RAISE EXCEPTION 'userMasters.companyMasterId must be BIGINT';
    END IF;

    IF NOT EXISTS (
        SELECT 1
          FROM pg_constraint
         WHERE conrelid = 'public."userMasters"'::regclass
           AND conname = 'userMasters_userMasterID_companyMasterId_key'
           AND contype = 'u'
           AND pg_get_constraintdef(oid) =
               'UNIQUE ("userMasterID", "companyMasterId")'
    ) THEN
        RAISE EXCEPTION 'Missing user/company composite unique constraint';
    END IF;

    IF (
        SELECT count(*)
          FROM pg_constraint
         WHERE conrelid = 'public."platformBootstrapCompletions"'::regclass
           AND conname = ANY (expected_fks)
           AND contype = 'f'
           AND confupdtype = 'c'
           AND confdeltype = 'r'
    ) <> 3 THEN
        RAISE EXCEPTION 'Bootstrap foreign keys must all cascade updates and restrict deletes';
    END IF;

    IF NOT EXISTS (
        SELECT 1
          FROM pg_constraint AS c
          JOIN pg_class AS referencing_table
            ON referencing_table.oid = c.conrelid
          JOIN pg_namespace AS referencing_schema
            ON referencing_schema.oid = referencing_table.relnamespace
          JOIN pg_class AS referenced_table
            ON referenced_table.oid = c.confrelid
          JOIN pg_namespace AS referenced_schema
            ON referenced_schema.oid = referenced_table.relnamespace
         WHERE referencing_schema.nspname = 'public'
           AND referencing_table.relname = 'platformBootstrapCompletions'
           AND c.conname = 'platformBootstrapCompletions_user_company_fkey'
           AND c.contype = 'f'
           AND referenced_schema.nspname = 'public'
           AND referenced_table.relname = 'userMasters'
           AND c.conkey = ARRAY[
               (SELECT attnum
                  FROM pg_attribute
                 WHERE attrelid = c.conrelid
                   AND attname = 'userMasterID'),
               (SELECT attnum
                  FROM pg_attribute
                 WHERE attrelid = c.conrelid
                   AND attname = 'companyMasterID')
           ]::smallint[]
           AND c.confkey = ARRAY[
               (SELECT attnum
                  FROM pg_attribute
                 WHERE attrelid = c.confrelid
                   AND attname = 'userMasterID'),
               (SELECT attnum
                  FROM pg_attribute
                 WHERE attrelid = c.confrelid
                   AND attname = 'companyMasterId')
           ]::smallint[]
           AND c.confupdtype = 'c'
           AND c.confdeltype = 'r'
    ) THEN
        RAISE EXCEPTION 'Bootstrap composite foreign key definition is incorrect';
    END IF;

    SELECT user_columns.data_type,
           user_columns.is_nullable,
           user_columns.column_default
      INTO column_type, token_version_nullable, token_version_default
      FROM information_schema.columns AS user_columns
     WHERE user_columns.table_schema = 'public'
       AND user_columns.table_name = 'userMasters'
       AND user_columns.column_name = 'tokenVersion';
    IF column_type IS DISTINCT FROM 'integer'
       OR token_version_nullable IS DISTINCT FROM 'NO'
       OR token_version_default IS DISTINCT FROM '0' THEN
        RAISE EXCEPTION 'userMasters.tokenVersion must be INTEGER NOT NULL DEFAULT 0';
    END IF;

    IF NOT EXISTS (
        SELECT 1
          FROM information_schema.columns
         WHERE table_schema = 'public'
           AND table_name = 'sn_codes'
           AND column_name = 'partner_code'
           AND data_type = 'character varying'
           AND character_maximum_length = 255
           AND is_nullable = 'NO'
    ) OR EXISTS (
        SELECT 1
          FROM information_schema.columns
         WHERE table_schema = 'public'
           AND table_name = 'sn_codes'
           AND column_name = 'tankhwaPatra_code'
    ) THEN
        RAISE EXCEPTION 'SN-code schema does not match the partner_code postcondition';
    END IF;

    IF NOT EXISTS (
        SELECT 1
          FROM pg_trigger AS trigger_entry
          JOIN pg_proc AS trigger_function
            ON trigger_function.oid = trigger_entry.tgfoid
          JOIN pg_namespace AS function_schema
            ON function_schema.oid = trigger_function.pronamespace
         WHERE trigger_entry.tgrelid = 'public."companyMasters"'::regclass
           AND trigger_entry.tgname = 'companymasters_createby_commit_check'
           AND function_schema.nspname = 'public'
           AND trigger_function.proname = 'enforce_company_creator_before_commit'
           AND trigger_entry.tgtype = 21
           AND trigger_entry.tgconstraint <> 0
           AND trigger_entry.tgdeferrable
           AND trigger_entry.tginitdeferred
           AND trigger_entry.tgenabled IN ('O', 'A')
           AND NOT trigger_entry.tgisinternal
    ) THEN
        RAISE EXCEPTION 'Deferred company creator integrity trigger is missing';
    END IF;

    SELECT array_agg(name::text ORDER BY name)
      INTO actual_history
      FROM public."SequelizeMeta";
    SELECT array_agg(expected.name ORDER BY expected.name)
      INTO expected_history_sorted
      FROM unnest(expected_history) AS expected(name);
    IF actual_history IS DISTINCT FROM expected_history_sorted THEN
        RAISE EXCEPTION 'Unexpected SequelizeMeta history: %', actual_history;
    END IF;

    RAISE NOTICE 'Installed schema, migration history, and ownership constraints verified';
END
$validation$;

BEGIN;

INSERT INTO public."companyMasters"
    ("companyMasterID", "companyName", "companyAddress", "createdAt", "updatedAt")
VALUES
    (2100000011, 'Phase 4 validation company A', 'Disposable fixture', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    (2100000012, 'Phase 4 validation company B', 'Disposable fixture', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO public."userMasters"
    ("userMasterID", "firstName", "userNumber", "companyMasterId", "admin", "createdAt", "updatedAt")
VALUES
    (2100000021, 'Phase4A', 'phase4-validation-a', 2100000011, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    (2100000022, 'Phase4B', 'phase4-validation-b', 2100000012, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

UPDATE public."companyMasters"
   SET "createBy" = 2100000021
 WHERE "companyMasterID" = 2100000011;
UPDATE public."companyMasters"
   SET "createBy" = 2100000022
 WHERE "companyMasterID" = 2100000012;

SET CONSTRAINTS companyMasters_createBy_commit_check IMMEDIATE;

INSERT INTO public."platformBootstrapCompletions"
    ("bootstrapKey", "companyMasterID", "userMasterID")
VALUES
    ('platform-super-admin-v1', 2100000011, 2100000021);

DELETE FROM public."platformBootstrapCompletions"
 WHERE "bootstrapKey" = 'platform-super-admin-v1'
   AND "companyMasterID" = 2100000011
   AND "userMasterID" = 2100000021;

DO $ownership$
DECLARE
    rejected_constraint text;
BEGIN
    BEGIN
        INSERT INTO public."platformBootstrapCompletions"
            ("bootstrapKey", "companyMasterID", "userMasterID")
        VALUES
            ('platform-super-admin-v1', 2100000011, 2100000022);

        RAISE EXCEPTION 'Mismatched bootstrap company/user ownership was accepted';
    EXCEPTION WHEN foreign_key_violation THEN
        GET STACKED DIAGNOSTICS rejected_constraint = CONSTRAINT_NAME;
        IF rejected_constraint <> 'platformBootstrapCompletions_user_company_fkey' THEN
            RAISE EXCEPTION 'Mismatched pair failed on unexpected constraint: %', rejected_constraint;
        END IF;
    END;
END
$ownership$;

INSERT INTO public."platformBootstrapCompletions"
    ("bootstrapKey", "companyMasterID", "userMasterID")
VALUES
    ('platform-super-admin-v1', 2100000011, 2100000021);

UPDATE public."companyMasters"
   SET "companyMasterID" = 2100000031
 WHERE "companyMasterID" = 2100000011;

DO $company_cascade$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM public."userMasters"
         WHERE "userMasterID" = 2100000021
           AND "companyMasterId" = 2100000031
    ) OR NOT EXISTS (
        SELECT 1 FROM public."platformBootstrapCompletions"
         WHERE "bootstrapKey" = 'platform-super-admin-v1'
           AND "companyMasterID" = 2100000031
           AND "userMasterID" = 2100000021
    ) THEN
        RAISE EXCEPTION 'Company ID update did not cascade to user and bootstrap marker';
    END IF;
END
$company_cascade$;

SET CONSTRAINTS companyMasters_createBy_commit_check DEFERRED;

UPDATE public."companyMasters"
   SET "createBy" = NULL
 WHERE "companyMasterID" = 2100000031;

UPDATE public."userMasters"
   SET "userMasterID" = 2100000032
 WHERE "userMasterID" = 2100000021;

UPDATE public."companyMasters"
   SET "createBy" = 2100000032
 WHERE "companyMasterID" = 2100000031;

SET CONSTRAINTS companyMasters_createBy_commit_check IMMEDIATE;

DO $user_cascade$
DECLARE
    rejected_constraint text;
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM public."platformBootstrapCompletions"
         WHERE "bootstrapKey" = 'platform-super-admin-v1'
           AND "companyMasterID" = 2100000031
           AND "userMasterID" = 2100000032
    ) THEN
        RAISE EXCEPTION 'User ID update did not cascade to bootstrap marker';
    END IF;

    SET CONSTRAINTS companyMasters_createBy_commit_check DEFERRED;
    UPDATE public."companyMasters"
       SET "createBy" = NULL
     WHERE "companyMasterID" = 2100000031;

    BEGIN
        DELETE FROM public."companyMasters"
         WHERE "companyMasterID" = 2100000031;

        RAISE EXCEPTION 'Company referenced by bootstrap ownership was deleted';
    EXCEPTION WHEN restrict_violation OR foreign_key_violation THEN
        GET STACKED DIAGNOSTICS rejected_constraint = CONSTRAINT_NAME;
        IF rejected_constraint IS DISTINCT FROM
            'platformBootstrapCompletions_companyMasterID_fkey' THEN
            RAISE EXCEPTION 'Company deletion failed on unexpected constraint: %', rejected_constraint;
        END IF;
    END;

    IF NOT EXISTS (
        SELECT 1 FROM public."companyMasters"
         WHERE "companyMasterID" = 2100000031
    ) THEN
        RAISE EXCEPTION 'Restricted company row was removed';
    END IF;

    BEGIN
        DELETE FROM public."userMasters"
         WHERE "userMasterID" = 2100000032;

        RAISE EXCEPTION 'User referenced by bootstrap ownership was deleted';
    EXCEPTION WHEN restrict_violation OR foreign_key_violation THEN
        GET STACKED DIAGNOSTICS rejected_constraint = CONSTRAINT_NAME;
        IF rejected_constraint IS DISTINCT FROM
            'platformBootstrapCompletions_userMasterID_fkey'
            AND rejected_constraint IS DISTINCT FROM
            'platformBootstrapCompletions_user_company_fkey' THEN
            RAISE EXCEPTION 'User deletion failed on unexpected constraint: %', rejected_constraint;
        END IF;
    END;

    UPDATE public."companyMasters"
       SET "createBy" = 2100000032
     WHERE "companyMasterID" = 2100000031;
    SET CONSTRAINTS companyMasters_createBy_commit_check IMMEDIATE;
END
$user_cascade$;

-- Remove only Phase 4 fixture rows in foreign-key dependency order.
SET CONSTRAINTS companyMasters_createBy_commit_check DEFERRED;

DO $fixture_cleanup$
DECLARE
    marker_before_cleanup record;
    marker_remaining record;
    marker_count_before integer;
    deleted_marker_count integer;
    marker_count_remaining integer;
    marker_remaining_details jsonb;
BEGIN
    FOR marker_before_cleanup IN
        SELECT *
          FROM public."platformBootstrapCompletions"
         WHERE "companyMasterID" = 2100000031
    LOOP
        RAISE NOTICE 'Fixture company marker before cleanup: %',
            row_to_json(marker_before_cleanup);
    END LOOP;

    SELECT count(*)
      INTO marker_count_before
      FROM public."platformBootstrapCompletions"
     WHERE "companyMasterID" = 2100000031;
    RAISE NOTICE 'Fixture company marker count before cleanup: %',
        marker_count_before;

    DELETE FROM public."platformBootstrapCompletions"
     WHERE "bootstrapKey" = 'platform-super-admin-v1'
       AND "companyMasterID" = 2100000031;

    GET DIAGNOSTICS deleted_marker_count = ROW_COUNT;
    RAISE NOTICE 'Fixture marker rows deleted: %', deleted_marker_count;

    FOR marker_remaining IN
        SELECT *
          FROM public."platformBootstrapCompletions"
         WHERE "companyMasterID" = 2100000031
    LOOP
        RAISE NOTICE 'Fixture company marker remaining after delete: %',
            row_to_json(marker_remaining);
    END LOOP;

    SELECT count(*)
      INTO marker_count_remaining
      FROM public."platformBootstrapCompletions"
     WHERE "companyMasterID" = 2100000031;
    SELECT jsonb_agg(to_jsonb(marker))
      INTO marker_remaining_details
      FROM public."platformBootstrapCompletions" AS marker
     WHERE marker."companyMasterID" = 2100000031;
    RAISE NOTICE 'Fixture company marker count after delete: %; rows: %',
        marker_count_remaining, COALESCE(marker_remaining_details::text, '[]');

    IF marker_count_remaining > 0 THEN
        RAISE EXCEPTION
            'Bootstrap marker rows still reference fixture company 2100000031 after cleanup: %',
            marker_remaining_details;
    END IF;
    IF deleted_marker_count <> 1 THEN
        RAISE EXCEPTION
            'Expected to remove exactly one bootstrap marker for fixture company 2100000031; found % before cleanup and removed %',
            marker_count_before, deleted_marker_count;
    END IF;

    UPDATE public."companyMasters"
       SET "createBy" = NULL
     WHERE ("companyMasterID" = 2100000012 AND "companyName" = 'Phase 4 validation company B')
        OR ("companyMasterID" = 2100000031 AND "companyName" = 'Phase 4 validation company A');

    DELETE FROM public."userMasters"
     WHERE ("userMasterID" = 2100000022 AND "userNumber" = 'phase4-validation-b')
        OR ("userMasterID" = 2100000032 AND "userNumber" = 'phase4-validation-a');

    FOR marker_remaining IN
        SELECT *
          FROM public."platformBootstrapCompletions"
         WHERE "companyMasterID" = 2100000031
    LOOP
        RAISE NOTICE 'Fixture company marker immediately before company delete: %',
            row_to_json(marker_remaining);
    END LOOP;

    SELECT count(*)
      INTO marker_count_remaining
      FROM public."platformBootstrapCompletions"
     WHERE "companyMasterID" = 2100000031;
    SELECT jsonb_agg(to_jsonb(marker))
      INTO marker_remaining_details
      FROM public."platformBootstrapCompletions" AS marker
     WHERE marker."companyMasterID" = 2100000031;
    RAISE NOTICE 'Fixture company marker count immediately before company delete: %; rows: %',
        marker_count_remaining, COALESCE(marker_remaining_details::text, '[]');

    IF marker_count_remaining > 0 THEN
        RAISE EXCEPTION
            'Refusing fixture company delete; bootstrap marker rows remain: %',
            marker_remaining_details;
    END IF;

    DELETE FROM public."companyMasters"
     WHERE ("companyMasterID" = 2100000012 AND "companyName" = 'Phase 4 validation company B')
        OR ("companyMasterID" = 2100000031 AND "companyName" = 'Phase 4 validation company A');
END
$fixture_cleanup$;

ROLLBACK;
'@

    $validationSqlPath = Join-Path $runnerWorkDirectory 'phase4-validation.sql'
    $validationEncoding = New-Object -TypeName System.Text.UTF8Encoding -ArgumentList $false
    [IO.File]::WriteAllText($validationSqlPath, $validationSql, $validationEncoding)

    Write-Host 'Checking installed schema and migration history...'
    try {
        Invoke-PsqlChecked -Database $targetDatabase `
            -ExtraArguments @('-f', $validationSqlPath) |
            Out-Host
    }
    catch {
        $preserveRunnerWorkDirectory = $true
        Write-Host "Generated validation SQL preserved at: $validationSqlPath"
        $generatedValidationLines = [IO.File]::ReadAllLines($validationSqlPath)
        $firstExcerptLine = 350
        $lastExcerptLine = [Math]::Min(395, $generatedValidationLines.Length)
        Write-Host "Generated validation SQL lines ${firstExcerptLine}-${lastExcerptLine}:"
        for ($lineNumber = $firstExcerptLine;
            $lineNumber -le $lastExcerptLine;
            $lineNumber++) {
            Write-Host ('{0,4}: {1}' -f $lineNumber, $generatedValidationLines[$lineNumber - 1])
        }
        throw
    }

    Write-Host "Validation succeeded for '$targetDatabase'."
    if ($ResumeExistingDatabase) {
        Write-Host "Keeping existing database '$targetDatabase'; resume mode never drops it."
    }
    else {
        $confirmation = Read-Host "Optional deletion: type exactly 'DELETE $targetDatabase' to drop the validated disposable database; anything else keeps it"
        if ($confirmation -ceq "DELETE $targetDatabase") {
            Invoke-PsqlChecked -Database $AdminDatabase `
                -ExtraArguments @('-c', "DROP DATABASE $targetDatabase;") |
                Out-Host
            Write-Host "Deleted '$targetDatabase' after successful validation and exact confirmation."
        }
        else {
            Write-Host "Keeping '$targetDatabase'. No database was dropped."
        }
    }
}
catch {
    [Console]::Error.WriteLine(
        "Validation stopped: $($_.Exception.Message) No automatic database deletion was attempted; if the target database was created, it remains for inspection."
    )
    throw
}
finally {
    if ($null -ne $originalEnvironment -and $originalEnvironment.Count -gt 0) {
        foreach ($name in $environmentNames) {
            [Environment]::SetEnvironmentVariable(
                $name,
                $originalEnvironment[$name],
                'Process'
            )
        }
    }

    try {
        Set-Location -LiteralPath $originalLocation.Path
    }
    catch {
        [Console]::Error.WriteLine("Could not restore the original working directory: $($_.Exception.Message)")
    }

    if ($null -ne $runnerWorkDirectory -and
        -not $preserveRunnerWorkDirectory -and
        (Test-Path -LiteralPath $runnerWorkDirectory -PathType Container)) {
        try {
            Remove-Item -LiteralPath $runnerWorkDirectory -Recurse -Force
        }
        catch {
            Write-Warning "Could not remove the temporary runner directory '$runnerWorkDirectory': $($_.Exception.Message)"
        }
    }

    $plainPassword = $null
    if ($passwordPointer -ne [IntPtr]::Zero) {
        [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($passwordPointer)
    }
}
