[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidatePattern('^[a-z_][a-z0-9_]{0,62}$')]
    [string]$ProvisioningUserName,

    [Parameter(Mandatory = $true)]
    [ValidatePattern('^[a-z_][a-z0-9_]{0,62}$')]
    [string]$AdminDatabase,

    [ValidatePattern('^[a-z_][a-z0-9_]{0,62}$')]
    [string]$MigratorUserName = 'musterbox_migrator',

    [ValidatePattern('^[a-z_][a-z0-9_]{0,62}$')]
    [string]$TargetDatabase = 'musterbox_phase1_roles_disposable',

    [ValidateNotNullOrEmpty()]
    [string]$HostName = 'localhost',

    [ValidateRange(1, 65535)]
    [int]$Port = 5432,

    [ValidateNotNullOrEmpty()]
    [string]$RepositoryRoot = 'D:\Musterbox-Backend'
)

$ErrorActionPreference = 'Stop'
$appRole = 'musterbox_app'
$integrityOwnerRole = 'musterbox_integrity_owner'
$protectedDatabases = @(
    'postgres',
    'musterbox_phase4_disposable',
    'musterbox_phase2_test',
    'musterbox_phase2_bootstrap_test'
)
$installFiles = @(
    '01-extensions-and-types.sql',
    '02-tables-and-sequences.sql',
    '03-defaults-and-primary-keys.sql',
    '04-foreign-keys-and-indexes.sql',
    '05-functions.sql',
    '06-views.sql',
    '07-triggers-permissions.sql'
)
$originalLocation = Get-Location
$originalEnvironment = @{}
$environmentNames = @(
    'PGPASSWORD',
    'PGHOST',
    'PGPORT',
    'PGUSER',
    'PGDATABASE',
    'PGSSLMODE',
    'PGSERVICE',
    'PGSERVICEFILE',
    'PGHOSTADDR',
    'PGOPTIONS',
    'DOTENV_CONFIG_PATH',
    'NODE_OPTIONS',
    'DB_USER',
    'DB_PASSWORD',
    'DB_DATABASE',
    'DB_HOST',
    'DB_DIALECT',
    'DB_PORT',
    'DB_SSL',
    'NODE_ENV'
)
$phase = 'argument validation'
$targetCreated = $false
$temporarySchemaCreateAttempted = $false
$temporaryMembershipAttempted = $false
$cleanupFailures = @()
$validationFailure = $null
$adminPlainPassword = $null
$migratorPlainPassword = $null
$adminSecurePassword = $null
$migratorSecurePassword = $null
$repositoryPath = $null
$psqlPath = $null
$nodePath = $null
$runnerWorkDirectory = $null

function ConvertTo-PlainText {
    param(
        [Parameter(Mandatory = $true)]
        [System.Security.SecureString]$Password
    )

    $pointer = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($Password)
    try {
        return [Runtime.InteropServices.Marshal]::PtrToStringBSTR($pointer)
    }
    finally {
        [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($pointer)
    }
}

function Invoke-PsqlRaw {
    param(
        [Parameter(Mandatory = $true)]
        [string]$UserName,

        [Parameter(Mandatory = $true)]
        [string]$Password,

        [Parameter(Mandatory = $true)]
        [string]$Database,

        [string[]]$ExtraArguments = @()
    )

    $previousPassword = [Environment]::GetEnvironmentVariable(
        'PGPASSWORD',
        'Process'
    )
    [Environment]::SetEnvironmentVariable(
        'PGPASSWORD',
        $Password,
        'Process'
    )

    try {
        $arguments = @(
            '-X',
            '-v', 'ON_ERROR_STOP=1',
            '-h', $HostName,
            '-p', "$Port",
            '-U', $UserName,
            '-d', $Database
        ) + $ExtraArguments
        $previousErrorActionPreference = $ErrorActionPreference
        try {
            $ErrorActionPreference = 'Continue'
            $output = @(
                & $script:psqlPath @arguments 2>&1 |
                    ForEach-Object { [string]$_ }
            )
            $exitCode = $LASTEXITCODE
        }
        finally {
            $ErrorActionPreference = $previousErrorActionPreference
        }
        return [pscustomobject]@{
            Output   = [string]::Join("`n", @($output))
            ExitCode = $exitCode
        }
    }
    finally {
        [Environment]::SetEnvironmentVariable(
            'PGPASSWORD',
            $previousPassword,
            'Process'
        )
    }
}

function Invoke-PsqlChecked {
    param(
        [Parameter(Mandatory = $true)]
        [string]$UserName,

        [Parameter(Mandatory = $true)]
        [string]$Password,

        [Parameter(Mandatory = $true)]
        [string]$Database,

        [string[]]$ExtraArguments = @()
    )

    $result = Invoke-PsqlRaw `
        -UserName $UserName `
        -Password $Password `
        -Database $Database `
        -ExtraArguments $ExtraArguments
    if ($result.ExitCode -ne 0) {
        if (-not [string]::IsNullOrWhiteSpace($result.Output)) {
            Write-Host $result.Output
        }
        throw "psql failed during phase '$phase' while connected to '$Database' (exit code $($result.ExitCode))."
    }
    return $result.Output
}

function Assert-DatabaseIdentity {
    param(
        [Parameter(Mandatory = $true)]
        [string]$ExpectedDatabase,

        [Parameter(Mandatory = $true)]
        [string]$ExpectedUserName,

        [Parameter(Mandatory = $true)]
        [string]$Password
    )

    $identityOutput = Invoke-PsqlChecked `
        -UserName $ExpectedUserName `
        -Password $Password `
        -Database $ExpectedDatabase `
        -ExtraArguments @(
            '-qAt',
            '-c',
            "SELECT current_database() || '|' || current_user || '|' || current_setting('server_version_num');"
        )
    $identityParts = $identityOutput.Trim() -split '\|'
    if (
        $identityParts.Count -ne 3 -or
        $identityParts[0] -cne $ExpectedDatabase -or
        $identityParts[1] -cne $ExpectedUserName
    ) {
        throw "Database identity check failed for '$ExpectedDatabase' as '$ExpectedUserName'."
    }
    if (
        -not $identityParts[2].StartsWith('180', [StringComparison]::Ordinal)
    ) {
        throw "Expected PostgreSQL 18 at '$HostName`:$Port'; received server_version_num '$($identityParts[2])'."
    }
}

function Invoke-AdminDatabase {
    param(
        [string[]]$ExtraArguments
    )

    Assert-DatabaseIdentity `
        -ExpectedDatabase $AdminDatabase `
        -ExpectedUserName $ProvisioningUserName `
        -Password $adminPlainPassword
    return Invoke-PsqlChecked `
        -UserName $ProvisioningUserName `
        -Password $adminPlainPassword `
        -Database $AdminDatabase `
        -ExtraArguments $ExtraArguments
}

function Invoke-TargetDatabase {
    param(
        [Parameter(Mandatory = $true)]
        [string]$UserName,

        [Parameter(Mandatory = $true)]
        [string]$Password,

        [string[]]$ExtraArguments = @()
    )

    Assert-DatabaseIdentity `
        -ExpectedDatabase $TargetDatabase `
        -ExpectedUserName $UserName `
        -Password $Password
    return Invoke-PsqlChecked `
        -UserName $UserName `
        -Password $Password `
        -Database $TargetDatabase `
        -ExtraArguments $ExtraArguments
}

function Remove-TemporaryTransferPrivileges {
    $errors = @()

    if ($temporaryMembershipAttempted) {
        try {
            Invoke-TargetDatabase `
                -UserName $ProvisioningUserName `
                -Password $adminPlainPassword `
                -ExtraArguments @(
                    '-c',
                    "REVOKE $integrityOwnerRole FROM $MigratorUserName;"
                ) | Out-Null
            $script:temporaryMembershipAttempted = $false
        }
        catch {
            $errors += "Role-membership cleanup failed: $($_.Exception.Message)"
        }
    }

    if ($temporarySchemaCreateAttempted) {
        try {
            Invoke-TargetDatabase `
                -UserName $ProvisioningUserName `
                -Password $adminPlainPassword `
                -ExtraArguments @(
                    '-c',
                    "REVOKE CREATE ON SCHEMA public FROM $integrityOwnerRole;"
                ) | Out-Null
            $script:temporarySchemaCreateAttempted = $false
        }
        catch {
            $errors += "Schema CREATE cleanup failed: $($_.Exception.Message)"
        }
    }

    return $errors
}

function Invoke-MigrationRunner {
    $runnerPath = Join-Path $repositoryPath 'scripts\postgres-migration-runner.js'
    $previousLocation = Get-Location
    try {
        [Environment]::SetEnvironmentVariable('DB_USER', $MigratorUserName, 'Process')
        [Environment]::SetEnvironmentVariable('DB_PASSWORD', $migratorPlainPassword, 'Process')
        [Environment]::SetEnvironmentVariable('DB_DATABASE', $TargetDatabase, 'Process')
        [Environment]::SetEnvironmentVariable('DB_HOST', $HostName, 'Process')
        [Environment]::SetEnvironmentVariable('DB_DIALECT', 'postgres', 'Process')
        [Environment]::SetEnvironmentVariable('DB_PORT', "$Port", 'Process')
        [Environment]::SetEnvironmentVariable('DB_SSL', 'false', 'Process')
        [Environment]::SetEnvironmentVariable('NODE_ENV', 'production', 'Process')
        [Environment]::SetEnvironmentVariable('PGHOST', $HostName, 'Process')
        [Environment]::SetEnvironmentVariable('PGPORT', "$Port", 'Process')
        [Environment]::SetEnvironmentVariable('PGUSER', $MigratorUserName, 'Process')
        [Environment]::SetEnvironmentVariable('PGPASSWORD', $migratorPlainPassword, 'Process')
        [Environment]::SetEnvironmentVariable('PGDATABASE', $TargetDatabase, 'Process')
        [Environment]::SetEnvironmentVariable('PGSSLMODE', 'disable', 'Process')
        [Environment]::SetEnvironmentVariable('DOTENV_CONFIG_PATH', $null, 'Process')
        [Environment]::SetEnvironmentVariable('NODE_OPTIONS', $null, 'Process')
        [Environment]::SetEnvironmentVariable('PGSERVICE', $null, 'Process')
        [Environment]::SetEnvironmentVariable('PGSERVICEFILE', $null, 'Process')
        [Environment]::SetEnvironmentVariable('PGHOSTADDR', $null, 'Process')

        Set-Location -LiteralPath $runnerWorkDirectory
        $previousErrorActionPreference = $ErrorActionPreference
        try {
            $ErrorActionPreference = 'Continue'
            & $nodePath $runnerPath 2>&1 |
                ForEach-Object { Write-Host ([string]$_) }
            $exitCode = $LASTEXITCODE
        }
        finally {
            $ErrorActionPreference = $previousErrorActionPreference
        }
    }
    finally {
        Set-Location -LiteralPath $previousLocation.Path
    }

    if ($exitCode -ne 0) {
        throw "PostgreSQL migration runner failed during phase '$phase' (exit code $exitCode)."
    }
}

function Get-RolePreflightSql {
    return @"
DO `$role_preflight`$
DECLARE
    provisioner record;
    migrator record;
    app_role record;
    integrity_owner record;
BEGIN
    SELECT * INTO provisioner FROM pg_roles WHERE rolname = '$ProvisioningUserName';
    SELECT * INTO migrator FROM pg_roles WHERE rolname = '$MigratorUserName';
    SELECT * INTO app_role FROM pg_roles WHERE rolname = '$appRole';
    SELECT * INTO integrity_owner FROM pg_roles WHERE rolname = '$integrityOwnerRole';

    IF current_user <> '$ProvisioningUserName' THEN
        RAISE EXCEPTION 'Provisioning connection did not authenticate as $ProvisioningUserName';
    END IF;
    IF provisioner.rolname IS NULL
       OR NOT (provisioner.rolcreatedb OR provisioner.rolsuper) THEN
        RAISE EXCEPTION 'Provisioning identity must already exist and have CREATEDB authority';
    END IF;
    IF NOT provisioner.rolsuper AND NOT EXISTS (
        SELECT 1
          FROM pg_auth_members AS membership
         WHERE membership.roleid = integrity_owner.oid
           AND membership.member = provisioner.oid
           AND membership.admin_option
    ) THEN
        RAISE EXCEPTION 'Provisioning identity must be superuser or hold ADMIN OPTION on musterbox_integrity_owner';
    END IF;
    IF migrator.rolname IS NULL OR NOT migrator.rolcanlogin
       OR migrator.rolcreatedb OR migrator.rolcreaterole OR migrator.rolsuper THEN
        RAISE EXCEPTION 'musterbox_migrator must be LOGIN without SUPERUSER, CREATEDB, or CREATEROLE';
    END IF;
    IF app_role.rolname IS NULL OR NOT app_role.rolcanlogin
       OR app_role.rolsuper OR app_role.rolcreatedb OR app_role.rolcreaterole
       OR app_role.rolreplication OR app_role.rolbypassrls THEN
        RAISE EXCEPTION 'musterbox_app must be LOGIN without elevated role attributes';
    END IF;
    IF integrity_owner.rolname IS NULL OR integrity_owner.rolcanlogin
       OR integrity_owner.rolsuper OR integrity_owner.rolcreatedb
       OR integrity_owner.rolcreaterole OR integrity_owner.rolreplication
       OR integrity_owner.rolbypassrls THEN
        RAISE EXCEPTION 'musterbox_integrity_owner must be NOLOGIN without elevated role attributes';
    END IF;
    IF EXISTS (
        SELECT 1
          FROM pg_roles AS elevated_role
         WHERE (elevated_role.rolsuper OR elevated_role.rolcreatedb
                OR elevated_role.rolcreaterole)
           AND (
               pg_has_role(migrator.oid, elevated_role.oid, 'SET')
               OR pg_has_role(migrator.oid, elevated_role.oid, 'USAGE')
           )
    ) THEN
        RAISE EXCEPTION 'musterbox_migrator has a reachable path to SUPERUSER, CREATEDB, or CREATEROLE';
    END IF;
    IF EXISTS (
        SELECT 1
          FROM pg_roles AS elevated_role
         WHERE (elevated_role.rolsuper OR elevated_role.rolcreatedb
                OR elevated_role.rolcreaterole OR elevated_role.rolreplication
                OR elevated_role.rolbypassrls)
           AND (
               pg_has_role(app_role.oid, elevated_role.oid, 'SET')
               OR pg_has_role(app_role.oid, elevated_role.oid, 'USAGE')
           )
    ) THEN
        RAISE EXCEPTION 'musterbox_app has a reachable path to an elevated role';
    END IF;
    IF EXISTS (
        SELECT 1
          FROM pg_roles AS elevated_role
         WHERE (elevated_role.rolsuper OR elevated_role.rolcreatedb
                OR elevated_role.rolcreaterole OR elevated_role.rolreplication
                OR elevated_role.rolbypassrls)
           AND (
               pg_has_role(integrity_owner.oid, elevated_role.oid, 'SET')
               OR pg_has_role(integrity_owner.oid, elevated_role.oid, 'USAGE')
           )
    ) THEN
        RAISE EXCEPTION 'musterbox_integrity_owner has a reachable path to an elevated role';
    END IF;
    IF EXISTS (
        SELECT 1
          FROM pg_auth_members AS membership
         WHERE (
             membership.roleid = integrity_owner.oid
             OR membership.member = integrity_owner.oid
         )
           AND NOT (
               membership.roleid = integrity_owner.oid
               AND membership.member = provisioner.oid
               AND membership.admin_option
           )
    ) THEN
        RAISE EXCEPTION 'Integrity-owner role has unexpected membership; refusing to alter it';
    END IF;
    IF EXISTS (
        SELECT 1
          FROM pg_auth_members
         WHERE roleid = '$appRole'::regrole
            OR member = '$appRole'::regrole
    ) THEN
        RAISE EXCEPTION 'musterbox_app has unexpected role membership';
    END IF;
    IF EXISTS (
        SELECT 1
          FROM pg_shdepend
         WHERE refclassid = 'pg_authid'::regclass
           AND refobjid = '$integrityOwnerRole'::regrole
           AND dbid <> 0
    ) THEN
        RAISE EXCEPTION 'Integrity-owner role already has database object dependencies; refusing a cluster-wide temporary membership';
    END IF;
END
`$role_preflight`$;
"@
}

function Get-TargetDatabasePreflightSql {
    return @"
DO `$target_database_preflight`$
DECLARE
    provisioner_oid oid := '$ProvisioningUserName'::regrole;
    migrator_oid oid := '$MigratorUserName'::regrole;
    app_oid oid := '$appRole'::regrole;
    integrity_oid oid := '$integrityOwnerRole'::regrole;
    database_entry record;
    public_schema_owner oid;
BEGIN
    SELECT * INTO database_entry
      FROM pg_database
     WHERE datname = current_database();
    IF database_entry.datdba <> provisioner_oid
       OR database_entry.datistemplate
       OR NOT database_entry.datallowconn THEN
        RAISE EXCEPTION 'Target database owner or connection/template state is incorrect';
    END IF;
    IF NOT has_database_privilege(provisioner_oid, current_database(), 'CONNECT')
       OR NOT has_database_privilege(provisioner_oid, current_database(), 'CREATE')
       OR NOT has_database_privilege(provisioner_oid, current_database(), 'TEMPORARY') THEN
        RAISE EXCEPTION 'Provisioning owner lacks expected database privileges';
    END IF;
    IF NOT has_database_privilege(migrator_oid, current_database(), 'CONNECT')
       OR has_database_privilege(migrator_oid, current_database(), 'CREATE')
       OR has_database_privilege(migrator_oid, current_database(), 'TEMPORARY') THEN
        RAISE EXCEPTION 'Migrator database privileges are not CONNECT-only';
    END IF;
    IF NOT has_database_privilege(app_oid, current_database(), 'CONNECT')
       OR NOT has_database_privilege(app_oid, current_database(), 'TEMPORARY')
       OR has_database_privilege(app_oid, current_database(), 'CREATE') THEN
        RAISE EXCEPTION 'Application database privileges are not CONNECT and TEMPORARY';
    END IF;
    IF has_database_privilege(integrity_oid, current_database(), 'CONNECT')
       OR has_database_privilege(integrity_oid, current_database(), 'CREATE')
       OR has_database_privilege(integrity_oid, current_database(), 'TEMPORARY') THEN
        RAISE EXCEPTION 'Integrity owner has unexpected database privileges';
    END IF;
    IF EXISTS (
        SELECT 1
          FROM pg_database AS target
          CROSS JOIN LATERAL aclexplode(
              COALESCE(target.datacl, acldefault('d', target.datdba))
          ) AS privilege
         WHERE target.datname = current_database()
           AND (
               privilege.grantee = 0
               OR privilege.grantee NOT IN (
                   provisioner_oid, migrator_oid, app_oid
               )
               OR privilege.is_grantable
           )
    ) THEN
        RAISE EXCEPTION 'Target database ACL contains PUBLIC, unexpected-role, or grant-option privileges';
    END IF;

    SELECT schema_entry.nspowner
      INTO public_schema_owner
      FROM pg_namespace AS schema_entry
     WHERE schema_entry.nspname = 'public';
    IF public_schema_owner IS NULL
       OR (
           public_schema_owner <> 'pg_database_owner'::regrole
           AND public_schema_owner <> provisioner_oid
       ) THEN
        RAISE EXCEPTION 'Public schema owner is not the database owner or pg_database_owner';
    END IF;
    IF NOT has_schema_privilege(provisioner_oid, 'public', 'CREATE')
       OR EXISTS (
           SELECT 1
             FROM pg_namespace AS schema_entry
             CROSS JOIN LATERAL aclexplode(
                 COALESCE(schema_entry.nspacl, acldefault('n', schema_entry.nspowner))
             ) AS privilege
            WHERE schema_entry.nspname = 'public'
              AND privilege.grantee = 0
              AND privilege.privilege_type = 'CREATE'
       ) THEN
        RAISE EXCEPTION 'Provisioning schema authority or PUBLIC CREATE revocation is incorrect';
    END IF;
    IF NOT has_schema_privilege(migrator_oid, 'public', 'USAGE')
       OR NOT has_schema_privilege(migrator_oid, 'public', 'CREATE')
       OR NOT has_schema_privilege(app_oid, 'public', 'USAGE')
       OR has_schema_privilege(app_oid, 'public', 'CREATE')
       OR NOT has_schema_privilege(integrity_oid, 'public', 'USAGE')
       OR has_schema_privilege(integrity_oid, 'public', 'CREATE') THEN
        RAISE EXCEPTION 'Target public schema privileges do not match the role design';
    END IF;
END
`$target_database_preflight`$;
"@
}

function Get-RoleValidationSql {
    return @"
DO `$phase1_role_validation`$
DECLARE
    migrator_oid oid := '$MigratorUserName'::regrole;
    app_oid oid := '$appRole'::regrole;
    integrity_oid oid := '$integrityOwnerRole'::regrole;
    extension_owner_oid oid := '$ProvisioningUserName'::regrole;
    extension_schema text;
    extension_owner text;
    extension_version text;
    invalid_objects text;
    public_extension_functions text;
    actual_count integer;
    failures text[] := ARRAY[]::text[];
BEGIN
    SELECT count(*) INTO actual_count
      FROM pg_class
     WHERE relnamespace = 'public'::regnamespace
       AND relkind = 'r';
    IF actual_count <> 343 THEN
        failures := array_append(failures, format('expected 343 tables, found %s', actual_count));
    END IF;
    SELECT count(*) INTO actual_count
      FROM pg_class
     WHERE relnamespace = 'public'::regnamespace
       AND relkind = 'S';
    IF actual_count <> 340 THEN
        failures := array_append(failures, format('expected 340 sequences, found %s', actual_count));
    END IF;
    SELECT count(*) INTO actual_count
      FROM pg_class
     WHERE relnamespace = 'public'::regnamespace
       AND relkind = 'v';
    IF actual_count <> 5 THEN
        failures := array_append(failures, format('expected 5 views, found %s', actual_count));
    END IF;
    SELECT count(*) INTO actual_count
      FROM pg_type
     WHERE typnamespace = 'public'::regnamespace
       AND typtype = 'e';
    IF actual_count <> 69 THEN
        failures := array_append(failures, format('expected 69 enum types, found %s', actual_count));
    END IF;
    SELECT count(*) INTO actual_count
      FROM pg_proc AS routine
     WHERE routine.pronamespace = 'public'::regnamespace
       AND NOT EXISTS (
           SELECT 1
             FROM pg_depend AS extension_dependency
            WHERE extension_dependency.classid = 'pg_proc'::regclass
              AND extension_dependency.objid = routine.oid
              AND extension_dependency.refclassid = 'pg_extension'::regclass
              AND extension_dependency.deptype = 'e'
       );
    IF actual_count <> 46 THEN
        failures := array_append(failures, format('expected 46 package functions, found %s', actual_count));
    END IF;

    SELECT string_agg(format('%s (%s)', relation.relname, pg_get_userbyid(relation.relowner)), ', ')
      INTO invalid_objects
      FROM pg_class AS relation
     WHERE relation.relnamespace = 'public'::regnamespace
       AND relation.relkind IN ('r', 'p', 'S', 'v', 'm', 'i', 'I')
       AND relation.relowner <> migrator_oid
       AND NOT EXISTS (
           SELECT 1
             FROM pg_depend AS extension_dependency
            WHERE extension_dependency.classid = 'pg_class'::regclass
              AND extension_dependency.objid = relation.oid
              AND extension_dependency.refclassid = 'pg_extension'::regclass
              AND extension_dependency.deptype = 'e'
       );
    IF invalid_objects IS NOT NULL THEN
        failures := array_append(failures, 'non-migrator relation owners: ' || invalid_objects);
    END IF;

    SELECT string_agg(format('%s (%s)', type_entry.typname, pg_get_userbyid(type_entry.typowner)), ', ')
      INTO invalid_objects
      FROM pg_type AS type_entry
     WHERE type_entry.typnamespace = 'public'::regnamespace
       AND type_entry.typtype <> 'p'
       AND type_entry.typowner <> migrator_oid;
    IF invalid_objects IS NOT NULL THEN
        failures := array_append(failures, 'non-migrator type owners: ' || invalid_objects);
    END IF;

    SELECT string_agg(format('%s (%s)', routine.oid::regprocedure, pg_get_userbyid(routine.proowner)), ', ')
      INTO invalid_objects
      FROM pg_proc AS routine
     WHERE routine.pronamespace = 'public'::regnamespace
       AND NOT EXISTS (
           SELECT 1
             FROM pg_depend AS extension_dependency
            WHERE extension_dependency.classid = 'pg_proc'::regclass
              AND extension_dependency.objid = routine.oid
              AND extension_dependency.refclassid = 'pg_extension'::regclass
              AND extension_dependency.deptype = 'e'
       )
       AND (
           (routine.proname = 'enforce_company_creator_before_commit'
            AND routine.proowner <> integrity_oid)
           OR
           (routine.proname <> 'enforce_company_creator_before_commit'
            AND routine.proowner <> migrator_oid)
       );
    IF invalid_objects IS NOT NULL THEN
        failures := array_append(failures, 'unexpected package function owners: ' || invalid_objects);
    END IF;

    IF NOT EXISTS (
        SELECT 1
          FROM pg_proc AS trigger_function
         WHERE trigger_function.oid =
               'public.enforce_company_creator_before_commit()'::regprocedure
           AND trigger_function.proowner = integrity_oid
           AND trigger_function.prosecdef
           AND trigger_function.proconfig @> ARRAY['search_path=pg_catalog']
    ) THEN
        failures := array_append(failures, 'integrity trigger owner, SECURITY DEFINER, or search_path is incorrect');
    END IF;

    IF has_function_privilege(app_oid, 'public.enforce_company_creator_before_commit()', 'EXECUTE') THEN
        failures := array_append(failures, 'musterbox_app can directly execute the integrity trigger function');
    END IF;
    IF EXISTS (
        SELECT 1
          FROM pg_proc AS routine
          CROSS JOIN LATERAL aclexplode(
              COALESCE(routine.proacl, acldefault('f', routine.proowner))
          ) AS privilege
         WHERE routine.pronamespace = 'public'::regnamespace
           AND privilege.grantee = 0
           AND privilege.privilege_type = 'EXECUTE'
           AND NOT EXISTS (
               SELECT 1
                 FROM pg_depend AS extension_dependency
                WHERE extension_dependency.classid = 'pg_proc'::regclass
                  AND extension_dependency.objid = routine.oid
                  AND extension_dependency.refclassid = 'pg_extension'::regclass
                  AND extension_dependency.deptype = 'e'
           )
    ) THEN
        failures := array_append(failures, 'PUBLIC has EXECUTE on one or more package functions');
    END IF;
    IF EXISTS (
        SELECT 1
          FROM pg_proc AS routine
         WHERE routine.pronamespace = 'public'::regnamespace
           AND NOT EXISTS (
               SELECT 1
                 FROM pg_depend AS extension_dependency
                WHERE extension_dependency.classid = 'pg_proc'::regclass
                  AND extension_dependency.objid = routine.oid
                  AND extension_dependency.refclassid = 'pg_extension'::regclass
                  AND extension_dependency.deptype = 'e'
           )
           AND has_function_privilege(app_oid, routine.oid, 'EXECUTE')
    ) THEN
        failures := array_append(failures, 'musterbox_app has effective EXECUTE on a package function');
    END IF;
    IF EXISTS (
        SELECT 1
          FROM pg_type AS type_entry
          CROSS JOIN LATERAL aclexplode(
              COALESCE(type_entry.typacl, acldefault('T', type_entry.typowner))
          ) AS privilege
         WHERE type_entry.typnamespace = 'public'::regnamespace
            AND type_entry.typtype <> 'p'
           AND privilege.grantee = 0
           AND privilege.privilege_type = 'USAGE'
            AND NOT EXISTS (
                SELECT 1
                  FROM pg_depend AS extension_dependency
                 WHERE extension_dependency.classid = 'pg_type'::regclass
                   AND extension_dependency.objid = type_entry.oid
                   AND extension_dependency.refclassid = 'pg_extension'::regclass
                   AND extension_dependency.deptype = 'e'
            )
    ) THEN
        failures := array_append(failures, 'PUBLIC has USAGE on one or more package types');
    END IF;
    IF EXISTS (
        SELECT 1
          FROM pg_type AS type_entry
         WHERE type_entry.typnamespace = 'public'::regnamespace
            AND type_entry.typtype <> 'p'
           AND has_type_privilege(app_oid, type_entry.oid, 'USAGE')
    ) THEN
         failures := array_append(failures, 'musterbox_app has effective USAGE on a public type');
    END IF;
    IF NOT EXISTS (
        SELECT 1
          FROM pg_default_acl AS default_acl
         WHERE default_acl.defaclrole = migrator_oid
           AND default_acl.defaclnamespace = 0
           AND default_acl.defaclobjtype = 'f'
    ) OR EXISTS (
        SELECT 1
          FROM pg_default_acl AS default_acl
          CROSS JOIN LATERAL aclexplode(default_acl.defaclacl) AS privilege
         WHERE default_acl.defaclrole = migrator_oid
           AND default_acl.defaclobjtype = 'f'
           AND privilege.grantee = 0
           AND privilege.privilege_type = 'EXECUTE'
    ) THEN
        failures := array_append(failures, 'migrator default function ACL does not revoke PUBLIC EXECUTE');
    END IF;
    IF EXISTS (
        SELECT 1
          FROM pg_default_acl AS default_acl
          CROSS JOIN LATERAL aclexplode(default_acl.defaclacl) AS privilege
         WHERE default_acl.defaclrole = migrator_oid
           AND default_acl.defaclobjtype = 'T'
           AND privilege.grantee = 0
           AND privilege.privilege_type = 'USAGE'
    ) THEN
        failures := array_append(failures, 'migrator default type ACL does not revoke PUBLIC USAGE');
    END IF;
    IF EXISTS (
        SELECT 1
          FROM pg_class AS relation
         WHERE relation.relnamespace = 'public'::regnamespace
           AND relation.relkind IN ('r', 'p', 'v', 'm', 'f')
           AND (
               has_table_privilege(app_oid, relation.oid, 'SELECT')
               OR has_table_privilege(app_oid, relation.oid, 'INSERT')
               OR has_table_privilege(app_oid, relation.oid, 'UPDATE')
               OR has_table_privilege(app_oid, relation.oid, 'DELETE')
               OR has_table_privilege(app_oid, relation.oid, 'TRUNCATE')
               OR has_table_privilege(app_oid, relation.oid, 'REFERENCES')
               OR has_table_privilege(app_oid, relation.oid, 'TRIGGER')
               OR has_any_column_privilege(app_oid, relation.oid, 'SELECT')
               OR has_any_column_privilege(app_oid, relation.oid, 'INSERT')
               OR has_any_column_privilege(app_oid, relation.oid, 'UPDATE')
               OR has_any_column_privilege(app_oid, relation.oid, 'REFERENCES')
           )
    ) THEN
        failures := array_append(failures, 'musterbox_app has effective table, view, or column privileges in public');
    END IF;
    IF EXISTS (
        SELECT 1
          FROM pg_class AS sequence_entry
         WHERE sequence_entry.relnamespace = 'public'::regnamespace
           AND sequence_entry.relkind = 'S'
           AND (
               has_sequence_privilege(app_oid, sequence_entry.oid, 'USAGE')
               OR has_sequence_privilege(app_oid, sequence_entry.oid, 'SELECT')
               OR has_sequence_privilege(app_oid, sequence_entry.oid, 'UPDATE')
           )
    ) THEN
        failures := array_append(failures, 'musterbox_app has effective sequence privileges in public');
    END IF;
    IF EXISTS (
        SELECT 1
          FROM pg_type AS type_entry
         WHERE type_entry.typnamespace = 'public'::regnamespace
           AND type_entry.typtype <> 'p'
           AND has_type_privilege(app_oid, type_entry.oid, 'USAGE')
    ) THEN
        failures := array_append(failures, 'musterbox_app has effective USAGE on a public type');
    END IF;

    IF NOT EXISTS (
        SELECT 1
          FROM pg_class AS metadata
         WHERE metadata.oid = 'public."SequelizeMeta"'::regclass
           AND metadata.relowner = migrator_oid
    ) THEN
        failures := array_append(failures, 'SequelizeMeta is not owned by musterbox_migrator');
    END IF;
    IF has_table_privilege(app_oid, 'public."SequelizeMeta"', 'SELECT')
       OR has_table_privilege(app_oid, 'public."SequelizeMeta"', 'INSERT')
       OR has_table_privilege(app_oid, 'public."SequelizeMeta"', 'UPDATE')
       OR has_table_privilege(app_oid, 'public."SequelizeMeta"', 'DELETE')
       OR has_table_privilege(app_oid, 'public."SequelizeMeta"', 'TRUNCATE')
       OR has_table_privilege(app_oid, 'public."SequelizeMeta"', 'REFERENCES')
       OR has_table_privilege(app_oid, 'public."SequelizeMeta"', 'TRIGGER')
       OR has_any_column_privilege(app_oid, 'public."SequelizeMeta"', 'SELECT') THEN
        failures := array_append(failures, 'musterbox_app has effective SequelizeMeta access');
    END IF;

    IF has_schema_privilege(app_oid, 'public', 'CREATE')
       OR NOT has_schema_privilege(app_oid, 'public', 'USAGE') THEN
        failures := array_append(failures, 'musterbox_app schema privileges are incorrect');
    END IF;
    IF has_database_privilege(app_oid, current_database(), 'CONNECT') = false
       OR has_database_privilege(app_oid, current_database(), 'TEMPORARY') = false THEN
        failures := array_append(failures, 'musterbox_app must retain only its required database CONNECT/TEMPORARY prerequisites');
    END IF;

    IF NOT EXISTS (
        SELECT 1
          FROM pg_roles
         WHERE oid = integrity_oid
           AND NOT rolcanlogin
    ) THEN
        failures := array_append(failures, 'musterbox_integrity_owner is not NOLOGIN');
    END IF;
    IF EXISTS (
        SELECT 1
          FROM pg_auth_members AS membership
         WHERE (membership.roleid = integrity_oid OR membership.member = integrity_oid)
           AND NOT (
               membership.roleid = integrity_oid
               AND membership.member = '$ProvisioningUserName'::regrole
               AND membership.admin_option
           )
    ) THEN
        failures := array_append(failures, 'unexpected integrity-owner membership remains after cleanup');
    END IF;
    IF NOT has_schema_privilege(integrity_oid, 'public', 'USAGE')
       OR has_schema_privilege(integrity_oid, 'public', 'CREATE')
       OR has_database_privilege(integrity_oid, current_database(), 'CONNECT')
       OR has_database_privilege(integrity_oid, current_database(), 'TEMPORARY')
       OR NOT has_column_privilege(
           integrity_oid, 'public."companyMasters"', 'companyMasterID', 'SELECT'
       )
       OR NOT has_column_privilege(
           integrity_oid, 'public."companyMasters"', 'createBy', 'SELECT'
       ) THEN
        failures := array_append(failures, 'integrity-owner effective schema/database/column privileges are incorrect');
    END IF;
    IF EXISTS (
        SELECT 1
          FROM pg_attribute AS column_entry
         WHERE column_entry.attrelid = 'public."companyMasters"'::regclass
           AND column_entry.attnum > 0
           AND NOT column_entry.attisdropped
           AND column_entry.attname NOT IN ('companyMasterID', 'createBy')
           AND has_column_privilege(
               integrity_oid,
               column_entry.attrelid,
               column_entry.attname,
               'SELECT'
           )
    ) OR has_table_privilege(integrity_oid, 'public."companyMasters"', 'INSERT')
      OR has_table_privilege(integrity_oid, 'public."companyMasters"', 'UPDATE')
      OR has_table_privilege(integrity_oid, 'public."companyMasters"', 'DELETE')
      OR has_table_privilege(integrity_oid, 'public."companyMasters"', 'TRUNCATE')
      OR has_table_privilege(integrity_oid, 'public."companyMasters"', 'REFERENCES')
      OR has_table_privilege(integrity_oid, 'public."companyMasters"', 'TRIGGER')
      OR has_any_column_privilege(integrity_oid, 'public."companyMasters"', 'INSERT')
      OR has_any_column_privilege(integrity_oid, 'public."companyMasters"', 'UPDATE')
      OR has_any_column_privilege(integrity_oid, 'public."companyMasters"', 'REFERENCES') THEN
        failures := array_append(failures, 'integrity-owner has privileges beyond its required SELECT columns');
    END IF;

    SELECT extension_namespace.nspname,
           pg_get_userbyid(extension_entry.extowner),
           extension_entry.extversion
      INTO extension_schema, extension_owner, extension_version
      FROM pg_extension AS extension_entry
      JOIN pg_namespace AS extension_namespace
        ON extension_namespace.oid = extension_entry.extnamespace
     WHERE extension_entry.extname = 'pgcrypto';
    IF extension_schema IS DISTINCT FROM 'public'
       OR extension_owner IS DISTINCT FROM '$ProvisioningUserName'
       OR extension_version IS NULL THEN
        failures := array_append(
            failures,
            format(
                'pgcrypto expected owner $ProvisioningUserName and schema public; found owner %, schema %, version %',
                extension_owner, extension_schema, extension_version
            )
        );
    END IF;
    SELECT string_agg(routine.oid::regprocedure::text, ', ')
      INTO public_extension_functions
      FROM pg_proc AS routine
      JOIN pg_depend AS extension_dependency
        ON extension_dependency.classid = 'pg_proc'::regclass
       AND extension_dependency.objid = routine.oid
       AND extension_dependency.refclassid = 'pg_extension'::regclass
       AND extension_dependency.refobjid = (
           SELECT oid FROM pg_extension WHERE extname = 'pgcrypto'
       )
       AND extension_dependency.deptype = 'e'
      CROSS JOIN LATERAL aclexplode(
          COALESCE(routine.proacl, acldefault('f', routine.proowner))
      ) AS privilege
     WHERE privilege.grantee = 0
       AND privilege.privilege_type = 'EXECUTE';
    IF public_extension_functions IS NOT NULL THEN
        failures := array_append(
            failures,
            'pgcrypto functions have PUBLIC EXECUTE: ' || public_extension_functions
        );
    END IF;
    IF EXISTS (
        SELECT 1
          FROM pg_proc AS routine
          JOIN pg_depend AS extension_dependency
            ON extension_dependency.classid = 'pg_proc'::regclass
           AND extension_dependency.objid = routine.oid
           AND extension_dependency.refclassid = 'pg_extension'::regclass
           AND extension_dependency.refobjid = (
               SELECT oid FROM pg_extension WHERE extname = 'pgcrypto'
           )
           AND extension_dependency.deptype = 'e'
         WHERE has_function_privilege(app_oid, routine.oid, 'EXECUTE')
    ) THEN
        failures := array_append(failures, 'musterbox_app has effective EXECUTE on a pgcrypto function');
    END IF;

    IF cardinality(failures) > 0 THEN
        RAISE EXCEPTION 'Phase 1 role validation failed: %',
            array_to_string(failures, '; ');
    END IF;
END
`$phase1_role_validation`$;
"@
}

try {
    if ($ProvisioningUserName -eq $MigratorUserName) {
        throw 'Provisioning administrator and migrator must be different login identities.'
    }
    if ($AdminDatabase -eq $TargetDatabase) {
        throw 'AdminDatabase and TargetDatabase must be different databases.'
    }
    if ($protectedDatabases -contains $TargetDatabase) {
        throw "Protected database '$TargetDatabase' cannot be used as the target."
    }
    if (
        $ProvisioningUserName -eq $appRole -or
        $ProvisioningUserName -eq $integrityOwnerRole -or
        $MigratorUserName -eq $appRole -or
        $MigratorUserName -eq $integrityOwnerRole
    ) {
        throw 'Provisioning, migrator, application, and integrity-owner identities must remain separate.'
    }

    $repositoryPath = (Resolve-Path -LiteralPath $RepositoryRoot).Path
    $packageSqlDirectory = Join-Path $repositoryPath 'database\postgresql\fresh-install\sql'
    $requiredFiles = @(
        (Join-Path $repositoryPath 'database\postgresql\fresh-install\scripts\validate-package.js'),
        (Join-Path $repositoryPath 'database\postgresql\fresh-install\tests\test-package.js'),
        (Join-Path $repositoryPath 'scripts\postgres-migration-runner.js')
    )
    foreach ($fileName in $installFiles) {
        $requiredFiles += (Join-Path $packageSqlDirectory $fileName)
    }
    foreach ($requiredPath in $requiredFiles) {
        if (-not (Test-Path -LiteralPath $requiredPath -PathType Leaf)) {
            throw "Required validation or installation file is missing: $requiredPath"
        }
    }

    $psqlCommand = Get-Command psql -ErrorAction SilentlyContinue
    $nodeCommand = Get-Command node -ErrorAction Stop
    if (
        $null -ne $psqlCommand -and
        -not [string]::IsNullOrWhiteSpace($psqlCommand.Source)
    ) {
        $psqlPath = $psqlCommand.Source
    }
    else {
        $psqlPath = 'C:\Program Files\PostgreSQL\18\bin\psql.exe'
    }
    $nodePath = $nodeCommand.Source
    if (-not (Test-Path -LiteralPath $psqlPath -PathType Leaf)) {
        throw "PostgreSQL client was not found: $psqlPath"
    }
    if ([string]::IsNullOrWhiteSpace($nodePath)) {
        throw 'Could not resolve the node executable.'
    }
    $psqlPath = (Resolve-Path -LiteralPath $psqlPath).Path

    foreach ($name in $environmentNames) {
        $originalEnvironment[$name] =
            [Environment]::GetEnvironmentVariable($name, 'Process')
    }
    foreach ($name in @(
        'PGPASSWORD',
        'PGHOST',
        'PGPORT',
        'PGUSER',
        'PGDATABASE',
        'PGSSLMODE',
        'PGSERVICE',
        'PGSERVICEFILE',
        'PGHOSTADDR',
        'PGOPTIONS',
        'DOTENV_CONFIG_PATH',
        'NODE_OPTIONS'
    )) {
        [Environment]::SetEnvironmentVariable($name, $null, 'Process')
    }

    Write-Host 'Running static package validation...'
    & $nodePath (Join-Path $repositoryPath 'database\postgresql\fresh-install\scripts\validate-package.js')
    if ($LASTEXITCODE -ne 0) {
        throw 'Fresh-install package validator failed.'
    }
    & $nodePath (Join-Path $repositoryPath 'database\postgresql\fresh-install\tests\test-package.js')
    if ($LASTEXITCODE -ne 0) {
        throw 'Fresh-install package static tests failed.'
    }

    $adminSecurePassword = Read-Host 'RDS provisioning administrator password' -AsSecureString
    $migratorSecurePassword = Read-Host 'musterbox_migrator password' -AsSecureString
    if ($adminSecurePassword.Length -eq 0 -or $migratorSecurePassword.Length -eq 0) {
        throw 'Both passwords must be provided.'
    }
    $adminPlainPassword = ConvertTo-PlainText -Password $adminSecurePassword
    $migratorPlainPassword = ConvertTo-PlainText -Password $migratorSecurePassword
    $adminSecurePassword.Dispose()
    $migratorSecurePassword.Dispose()
    $adminSecurePassword = $null
    $migratorSecurePassword = $null

    $phase = 'provisioning identity preflight'
    $preflightSql = Get-RolePreflightSql
    $preflightOutput = Invoke-AdminDatabase `
        -ExtraArguments @('-c', $preflightSql)
    if (-not [string]::IsNullOrWhiteSpace($preflightOutput)) {
        Write-Host $preflightOutput
    }

    $phase = 'pgcrypto availability preflight'
    $pgcryptoAvailability = Invoke-AdminDatabase `
        -ExtraArguments @(
            '-qAt',
            '-c',
            "SELECT EXISTS (SELECT 1 FROM pg_available_extensions AS available_entry JOIN pg_available_extension_versions AS version_entry ON version_entry.name = available_entry.name AND version_entry.version = available_entry.default_version WHERE available_entry.name = 'pgcrypto' AND available_entry.default_version IS NOT NULL AND (version_entry.trusted OR EXISTS (SELECT 1 FROM pg_roles WHERE rolname = current_user AND rolsuper)));"
        )
    if ($pgcryptoAvailability.Trim() -cne 't') {
        throw 'pgcrypto is not available on the target PostgreSQL installation.'
    }

    $phase = 'target database existence check'
    $existsOutput = Invoke-AdminDatabase `
        -ExtraArguments @(
            '-qAt',
            '-c',
            "SELECT EXISTS (SELECT 1 FROM pg_database WHERE datname = '$TargetDatabase');"
        )
    $existsText = $existsOutput.Trim()
    if ($existsText -ceq 't') {
        throw "Target '$TargetDatabase' already exists. It was not changed."
    }
    if ($existsText -cne 'f') {
        throw "Could not safely determine whether target '$TargetDatabase' exists."
    }

    $confirmation = Read-Host "Type exactly 'CREATE $TargetDatabase' to create this new disposable database"
    if ($confirmation -cne "CREATE $TargetDatabase") {
        throw 'Creation was not confirmed; no database was created.'
    }

    $phase = 'target database creation'
    Assert-DatabaseIdentity `
        -ExpectedDatabase $AdminDatabase `
        -ExpectedUserName $ProvisioningUserName `
        -Password $adminPlainPassword
    Invoke-PsqlChecked `
        -UserName $ProvisioningUserName `
        -Password $adminPlainPassword `
        -Database $AdminDatabase `
        -ExtraArguments @(
            '-c',
            "CREATE DATABASE `"$TargetDatabase`" TEMPLATE template0;"
        ) | Out-Host
    $targetCreated = $true

    $phase = 'target database ACL and schema provisioning'
    $databaseAclSql = @"
REVOKE CONNECT, TEMPORARY ON DATABASE "$TargetDatabase" FROM PUBLIC;
GRANT CONNECT ON DATABASE "$TargetDatabase"
    TO "$ProvisioningUserName", "$MigratorUserName", "$appRole";
GRANT TEMPORARY ON DATABASE "$TargetDatabase" TO "$appRole";
"@
    Invoke-AdminDatabase -ExtraArguments @('-c', $databaseAclSql) | Out-Null
    $schemaAclSql = @"
REVOKE CREATE ON SCHEMA public FROM PUBLIC;
GRANT USAGE, CREATE ON SCHEMA public TO "$MigratorUserName";
GRANT USAGE ON SCHEMA public TO "$appRole", "$integrityOwnerRole";
"@
    Invoke-TargetDatabase `
        -UserName $ProvisioningUserName `
        -Password $adminPlainPassword `
        -ExtraArguments @('-c', $schemaAclSql) | Out-Null

    $phase = 'target database owner and effective ACL preflight'
    $targetPreflightSql = Get-TargetDatabasePreflightSql
    Invoke-TargetDatabase `
        -UserName $ProvisioningUserName `
        -Password $adminPlainPassword `
        -ExtraArguments @('-c', $targetPreflightSql) | Out-Host
    Assert-DatabaseIdentity `
        -ExpectedDatabase $TargetDatabase `
        -ExpectedUserName $MigratorUserName `
        -Password $migratorPlainPassword

    $phase = 'separate pgcrypto provisioning'
    Invoke-TargetDatabase `
        -UserName $ProvisioningUserName `
        -Password $adminPlainPassword `
        -ExtraArguments @(
            '-c',
            'CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA public;'
        ) | Out-Null

    for ($index = 0; $index -lt 6; $index++) {
        $fileName = $installFiles[$index]
        $sqlPath = Join-Path $packageSqlDirectory $fileName
        if (-not (Test-Path -LiteralPath $sqlPath -PathType Leaf)) {
            throw "Required SQL file is missing: $sqlPath"
        }
        $phase = "schema installation: $fileName"
        Write-Host "Applying $fileName as $MigratorUserName..."
        Invoke-TargetDatabase `
            -UserName $MigratorUserName `
            -Password $migratorPlainPassword `
            -ExtraArguments @('-1', '-f', $sqlPath) | Out-Host
    }

    $phase = 'temporary trigger ownership transfer and SQL 07'
    $temporarySchemaCreateAttempted = $true
    $temporaryMembershipAttempted = $true
    $temporaryGrantSql = @"
GRANT CREATE ON SCHEMA public TO "$integrityOwnerRole";
GRANT "$integrityOwnerRole" TO "$MigratorUserName"
    WITH INHERIT FALSE, SET TRUE;
"@
    try {
        Invoke-TargetDatabase `
            -UserName $ProvisioningUserName `
            -Password $adminPlainPassword `
            -ExtraArguments @('-c', $temporaryGrantSql) | Out-Null

        $triggerSqlPath = Join-Path $packageSqlDirectory $installFiles[6]
        if (-not (Test-Path -LiteralPath $triggerSqlPath -PathType Leaf)) {
            throw "Required SQL file is missing: $triggerSqlPath"
        }
        Write-Host "Applying $($installFiles[6]) as $MigratorUserName in a transaction..."
        Invoke-TargetDatabase `
            -UserName $MigratorUserName `
            -Password $migratorPlainPassword `
            -ExtraArguments @('-1', '-f', $triggerSqlPath) | Out-Host
    }
    finally {
        $transferCleanupErrors = Remove-TemporaryTransferPrivileges
        if ($transferCleanupErrors.Count -gt 0) {
            throw "Temporary ownership-transfer cleanup failed: $([string]::Join('; ', $transferCleanupErrors))"
        }
    }

    $phase = 'schema installation postconditions'
    $postconditionSql = @'
DO $phase1_install_check$
BEGIN
    IF NOT EXISTS (
        SELECT 1
          FROM pg_proc AS function_entry
         WHERE function_entry.oid =
               'public.enforce_company_creator_before_commit()'::regprocedure
           AND function_entry.proowner = 'musterbox_integrity_owner'::regrole
           AND function_entry.prosecdef
           AND function_entry.proconfig @> ARRAY['search_path=pg_catalog']
    ) THEN
        RAISE EXCEPTION 'Integrity trigger ownership or definition is incorrect';
    END IF;
    IF EXISTS (
        SELECT 1
          FROM pg_auth_members AS membership
         WHERE (
             membership.roleid = 'musterbox_integrity_owner'::regrole
             OR membership.member = 'musterbox_integrity_owner'::regrole
         )
           AND NOT (
               membership.roleid = 'musterbox_integrity_owner'::regrole
               AND membership.member = '$ProvisioningUserName'::regrole
               AND membership.admin_option
           )
    ) THEN
        RAISE EXCEPTION 'Unexpected integrity-owner membership remains';
    END IF;
    IF has_schema_privilege('musterbox_integrity_owner', 'public', 'CREATE') THEN
        RAISE EXCEPTION 'Temporary integrity-owner schema CREATE remains';
    END IF;
END
$phase1_install_check$;
'@
    Invoke-TargetDatabase `
        -UserName $ProvisioningUserName `
        -Password $adminPlainPassword `
        -ExtraArguments @('-c', $postconditionSql) | Out-Host

    $phase = 'behavioral company creator trigger validation'
    $fixtureCompanyId = 2100000311
    $fixtureUserId = 2100000312
    $fixtureUserNumber = 'phase1-role-validation'
    $fixturePrecheckSql = @'
SELECT EXISTS (
    SELECT 1 FROM public."companyMasters" WHERE "companyMasterID" = {0}
) OR EXISTS (
    SELECT 1 FROM public."userMasters"
     WHERE "userMasterID" = {1} OR "userNumber" = '{2}'
);
'@
    $fixturePrecheckSql = $fixturePrecheckSql -f `
        $fixtureCompanyId, $fixtureUserId, $fixtureUserNumber
    $fixturePrecheck = Invoke-TargetDatabase `
        -UserName $MigratorUserName `
        -Password $migratorPlainPassword `
        -ExtraArguments @(
            '-qAt',
            '-c',
            $fixturePrecheckSql
        )
    if ($fixturePrecheck.Trim() -cne 'f') {
        throw 'Phase 1 trigger test fixture IDs already exist; refusing to overwrite them.'
    }

    $fixtureSetupSql = @"
BEGIN;
INSERT INTO public."companyMasters"
    ("companyMasterID", "companyName", "companyAddress", "createdAt", "updatedAt")
VALUES
    ($fixtureCompanyId, 'Phase 1 role validation', 'Disposable fixture', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO public."userMasters"
    ("userMasterID", "firstName", "userNumber", "companyMasterId", "admin", "createdAt", "updatedAt")
VALUES
    ($fixtureUserId, 'Phase1', '$fixtureUserNumber', $fixtureCompanyId, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
UPDATE public."companyMasters"
   SET "createBy" = $fixtureUserId
 WHERE "companyMasterID" = $fixtureCompanyId;
COMMIT;
"@
    Invoke-TargetDatabase `
        -UserName $MigratorUserName `
        -Password $migratorPlainPassword `
        -ExtraArguments @('-c', $fixtureSetupSql) | Out-Host

    $invalidCreatorSql = @"
BEGIN;
UPDATE public."companyMasters"
   SET "createBy" = NULL
 WHERE "companyMasterID" = $fixtureCompanyId;
COMMIT;
"@
    Assert-DatabaseIdentity `
        -ExpectedDatabase $TargetDatabase `
        -ExpectedUserName $MigratorUserName `
        -Password $migratorPlainPassword
    $invalidCreatorResult = Invoke-PsqlRaw `
        -UserName $MigratorUserName `
        -Password $migratorPlainPassword `
        -Database $TargetDatabase `
        -ExtraArguments @('-v', 'VERBOSITY=verbose', '-c', $invalidCreatorSql)
    if (
        $invalidCreatorResult.ExitCode -eq 0 -or
        $invalidCreatorResult.Output -notmatch '23502' -or
        $invalidCreatorResult.Output -notmatch 'companymasters_createby_commit_check'
    ) {
        throw 'Deferred creator trigger did not reject a NULL final createBy with the expected constraint error.'
    }

    $creatorAfterRollbackSql = 'SELECT ("createBy" = {0})::text FROM public."companyMasters" WHERE "companyMasterID" = {1};' -f `
        $fixtureUserId, $fixtureCompanyId
    $creatorAfterRollback = Invoke-TargetDatabase `
        -UserName $MigratorUserName `
        -Password $migratorPlainPassword `
        -ExtraArguments @(
            '-qAt',
            '-c',
            $creatorAfterRollbackSql
        )
    if ($creatorAfterRollback.Trim() -cne 't') {
        throw 'Failed trigger transaction did not roll back the company creator update.'
    }

    $fixtureCleanupSql = @"
BEGIN;
SET CONSTRAINTS companyMasters_createBy_commit_check DEFERRED;
UPDATE public."companyMasters"
   SET "createBy" = NULL
 WHERE "companyMasterID" = $fixtureCompanyId;
DELETE FROM public."userMasters"
 WHERE "userMasterID" = $fixtureUserId
   AND "userNumber" = '$fixtureUserNumber';
DELETE FROM public."companyMasters"
 WHERE "companyMasterID" = $fixtureCompanyId
   AND "companyName" = 'Phase 1 role validation';
COMMIT;
"@
    Invoke-TargetDatabase `
        -UserName $MigratorUserName `
        -Password $migratorPlainPassword `
        -ExtraArguments @('-c', $fixtureCleanupSql) | Out-Null

    $phase = 'allowlisted migration execution'
    Assert-DatabaseIdentity `
        -ExpectedDatabase $TargetDatabase `
        -ExpectedUserName $MigratorUserName `
        -Password $migratorPlainPassword
    $runnerWorkDirectory = Join-Path ([IO.Path]::GetTempPath()) (
        'musterbox-phase1-migrations-' + [Guid]::NewGuid().ToString('N')
    )
    New-Item -ItemType Directory -Path $runnerWorkDirectory -ErrorAction Stop |
        Out-Null
    Invoke-MigrationRunner

    $phase = 'PostgreSQL catalog and effective privilege validation'
    $catalogSql = Get-RoleValidationSql
    Invoke-TargetDatabase `
        -UserName $ProvisioningUserName `
        -Password $adminPlainPassword `
        -ExtraArguments @('-c', $catalogSql) | Out-Host

    Write-Host "Phase 1 PostgreSQL 18 validation succeeded for '$TargetDatabase'."
    Write-Host "No database was dropped. The disposable database has been retained."
}
catch {
    $validationFailure = $_.Exception
}
finally {
    $remainingTransferErrors = Remove-TemporaryTransferPrivileges
    if ($remainingTransferErrors.Count -gt 0) {
        $cleanupFailures += $remainingTransferErrors
    }

    if ($null -ne $adminSecurePassword) {
        $adminSecurePassword.Dispose()
    }
    if ($null -ne $migratorSecurePassword) {
        $migratorSecurePassword.Dispose()
    }
    $adminPlainPassword = $null
    $migratorPlainPassword = $null

    if ($originalEnvironment.Count -gt 0) {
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
        $cleanupFailures += "Could not restore the original working directory: $($_.Exception.Message)"
    }
    if (
        -not [string]::IsNullOrWhiteSpace($runnerWorkDirectory) -and
        (Test-Path -LiteralPath $runnerWorkDirectory -PathType Container)
    ) {
        try {
            Remove-Item -LiteralPath $runnerWorkDirectory -Recurse -Force
        }
        catch {
            $cleanupFailures += "Could not remove temporary migration directory: $($_.Exception.Message)"
        }
    }
}

if ($null -ne $validationFailure -or $cleanupFailures.Count -gt 0) {
    $message = "Validation stopped during phase '$phase'."
    if ($null -ne $validationFailure) {
        $message += " $($validationFailure.Message)"
    }
    if ($cleanupFailures.Count -gt 0) {
        $message += " Cleanup issues: $([string]::Join('; ', $cleanupFailures))"
    }
    if ($targetCreated) {
        $message += " Target '$TargetDatabase' was retained; no automatic database deletion was attempted."
    }
    throw $message
}
