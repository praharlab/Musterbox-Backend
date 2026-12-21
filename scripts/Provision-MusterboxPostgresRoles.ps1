[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidatePattern('^[a-z_][a-z0-9_]{0,62}$')]
    [string]$ProvisioningUserName,

    [Parameter(Mandatory = $true)]
    [ValidatePattern('^[a-z_][a-z0-9_]{0,62}$')]
    [string]$AdminDatabase,

    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$HostName,

    [ValidateNotNullOrEmpty()]
    [string]$PsqlExecutablePath,

    [ValidateRange(1, 65535)]
    [int]$Port = 5432
)

$ErrorActionPreference = 'Stop'
$phase = 'preflight'
$rolesCreated = $false
$psqlPath = $null
$libpqDestinationEnvironmentNames = @(
    'PGHOST',
    'PGHOSTADDR',
    'PGPORT',
    'PGDATABASE',
    'PGUSER',
    'PGSERVICE',
    'PGSERVICEFILE',
    'PGLOADBALANCEHOSTS',
    'PGTARGETSESSIONATTRS'
)

function Invoke-Psql {
    param(
        [Parameter(Mandatory = $true)]
        [string[]]$PsqlArguments,

        [switch]$Interactive
    )

    $arguments = @(
        '-X',
        '-v', 'ON_ERROR_STOP=1',
        '-h', $HostName,
        '-p', "$Port",
        '-U', $ProvisioningUserName,
        '-d', $AdminDatabase
    ) + $PsqlArguments
    $previousErrorActionPreference = $ErrorActionPreference
    $previousConnectionEnvironment = @{}

    foreach ($name in $script:libpqDestinationEnvironmentNames) {
        $previousConnectionEnvironment[$name] = [Environment]::GetEnvironmentVariable(
            $name,
            'Process'
        )
    }

    try {
        foreach ($name in $script:libpqDestinationEnvironmentNames) {
            [Environment]::SetEnvironmentVariable($name, $null, 'Process')
        }

        try {
            $ErrorActionPreference = 'Continue'
            if ($Interactive) {
                & $script:psqlPath @arguments
                $exitCode = $LASTEXITCODE
                $output = @()
            }
            else {
                $output = @(& $script:psqlPath @arguments)
                $exitCode = $LASTEXITCODE
            }
        }
        finally {
            $ErrorActionPreference = $previousErrorActionPreference
        }
    }
    finally {
        foreach ($name in $script:libpqDestinationEnvironmentNames) {
            [Environment]::SetEnvironmentVariable(
                $name,
                $previousConnectionEnvironment[$name],
                'Process'
            )
        }
    }

    if ($exitCode -ne 0) {
        throw "psql failed during phase '$phase' (exit code $exitCode)."
    }

    return [string]::Join("`n", @($output))
}

try {
    if ($PsqlExecutablePath) {
        $psqlPath = (Resolve-Path -LiteralPath $PsqlExecutablePath -ErrorAction Stop).ProviderPath
    }
    else {
        $psqlCommand = Get-Command -Name 'psql.exe' -CommandType Application -ErrorAction SilentlyContinue
        if ($psqlCommand) {
            $psqlPath = $psqlCommand.Source
        }
        else {
            $standardPostgreSql18PsqlPath = 'C:\Program Files\PostgreSQL\18\bin\psql.exe'
            if (Test-Path -LiteralPath $standardPostgreSql18PsqlPath -PathType Leaf) {
                $psqlPath = (Resolve-Path -LiteralPath $standardPostgreSql18PsqlPath).ProviderPath
            }
        }
    }

    if (-not $psqlPath -or -not (Test-Path -LiteralPath $psqlPath -PathType Leaf)) {
        throw 'psql.exe was not found. Supply -PsqlExecutablePath or add PostgreSQL 18 bin to PATH.'
    }

    $preflightSql = @"
SELECT CASE
    WHEN current_user <> '$ProvisioningUserName' THEN 'wrong-user'
    WHEN current_database() <> '$AdminDatabase' THEN 'wrong-database'
    WHEN current_setting('server_version_num')::integer / 10000 <> 18 THEN 'wrong-version'
    WHEN NOT EXISTS (
        SELECT 1
          FROM pg_catalog.pg_roles
         WHERE rolname = current_user
           AND (rolsuper OR rolcreaterole)
    ) THEN 'missing-createrole'
    WHEN EXISTS (
        SELECT 1
          FROM pg_catalog.pg_roles
         WHERE rolname IN (
             'musterbox_migrator',
             'musterbox_app',
             'musterbox_integrity_owner'
         )
    ) THEN 'target-role-exists'
    ELSE 'ready'
END;
"@
    $preflightResult = Invoke-Psql `
        -PsqlArguments @('-qAt', '-c', $preflightSql)
    if ($preflightResult.Trim() -cne 'ready') {
        throw "Preflight refused role provisioning: $($preflightResult.Trim())."
    }

    $confirmation = Read-Host 'Type CREATE MUSTERBOX ROLES to create the three roles'
    if ($confirmation -cne 'CREATE MUSTERBOX ROLES') {
        throw 'Confirmation did not match; no roles were created.'
    }

    $phase = 'transactional role creation'
    $createRolesSql = @'
CREATE ROLE musterbox_migrator
    NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION NOBYPASSRLS;
CREATE ROLE musterbox_app
    NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION NOBYPASSRLS;
CREATE ROLE musterbox_integrity_owner
    NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION NOBYPASSRLS;
'@
    Invoke-Psql -PsqlArguments @('-1', '-c', $createRolesSql) | Out-Null
    $rolesCreated = $true

    $phase = 'musterbox_migrator password prompt'
    Invoke-Psql `
        -Interactive `
        -PsqlArguments @('-c', '\password musterbox_migrator') |
        Out-Null

    $phase = 'musterbox_app password prompt'
    Invoke-Psql `
        -Interactive `
        -PsqlArguments @('-c', '\password musterbox_app') |
        Out-Null

    $phase = 'enabling login roles'
    $enableLoginSql = @'
ALTER ROLE musterbox_migrator LOGIN;
ALTER ROLE musterbox_app LOGIN;
'@
    Invoke-Psql -PsqlArguments @('-1', '-c', $enableLoginSql) | Out-Null

    $phase = 'post-provision verification'
    $verificationSql = @'
SELECT CASE
    WHEN (
        SELECT count(*)
          FROM pg_catalog.pg_roles
         WHERE rolname IN (
             'musterbox_migrator',
             'musterbox_app',
             'musterbox_integrity_owner'
         )
    ) <> 3 THEN 'role-count-mismatch'
    WHEN NOT (
        SELECT bool_and(
            rolcanlogin
            AND NOT rolsuper
            AND NOT rolcreatedb
            AND NOT rolcreaterole
            AND NOT rolreplication
            AND NOT rolbypassrls
        )
          FROM pg_catalog.pg_roles
         WHERE rolname IN ('musterbox_migrator', 'musterbox_app')
    ) THEN 'login-role-attributes-mismatch'
    WHEN NOT (
        SELECT NOT rolcanlogin
            AND NOT rolsuper
            AND NOT rolcreatedb
            AND NOT rolcreaterole
            AND NOT rolreplication
            AND NOT rolbypassrls
          FROM pg_catalog.pg_roles
         WHERE rolname = 'musterbox_integrity_owner'
    ) THEN 'integrity-owner-attributes-mismatch'
    WHEN EXISTS (
        SELECT 1
          FROM pg_catalog.pg_auth_members AS membership
          JOIN pg_catalog.pg_roles AS member_role
            ON member_role.oid = membership.member
          JOIN pg_catalog.pg_roles AS granted_role
            ON granted_role.oid = membership.roleid
         WHERE member_role.rolname IN (
                   'musterbox_migrator',
                   'musterbox_app',
                   'musterbox_integrity_owner'
               )
            OR granted_role.rolname IN (
                   'musterbox_migrator',
                   'musterbox_app',
                   'musterbox_integrity_owner'
               )
    ) THEN 'unexpected-membership'
    ELSE 'verified'
END;
'@
    $verificationResult = Invoke-Psql `
        -PsqlArguments @('-qAt', '-c', $verificationSql)
    if ($verificationResult.Trim() -cne 'verified') {
        throw "Post-provision verification failed: $($verificationResult.Trim())."
    }

    Write-Host 'Musterbox roles were provisioned and verified.'
    Write-Host 'No database, schema, or application-object privileges were granted.'
}
catch {
    $failureMessage = $_.Exception.Message
    if ($rolesCreated) {
        if ($phase -ceq 'post-provision verification') {
            $disableLoginsSql = @'
ALTER ROLE musterbox_migrator NOLOGIN;
ALTER ROLE musterbox_app NOLOGIN;
'@
            try {
                Invoke-Psql `
                    -PsqlArguments @('-1', '-c', $disableLoginsSql) |
                    Out-Null
                Write-Error -ErrorAction Continue (
                    'Post-provision verification failed; recovery succeeded: ' +
                    'both login roles were set to NOLOGIN.'
                )
            }
            catch {
                Write-Error -ErrorAction Continue (
                    'Post-provision verification failed and recovery to NOLOGIN ' +
                    "failed: $($_.Exception.Message)"
                )
            }
        }

        Write-Error -ErrorAction Continue (
            "Role provisioning failed during phase '$phase'. Newly created roles " +
            'were not dropped; any login role not enabled by the final step remains NOLOGIN. ' +
            $failureMessage
        )
    }
    else {
        Write-Error -ErrorAction Continue "Role provisioning failed during phase '$phase'. $failureMessage"
    }
    exit 1
}
