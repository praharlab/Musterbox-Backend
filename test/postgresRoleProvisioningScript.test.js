const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const test = require('node:test');

const scriptPath = path.resolve(
  __dirname,
  '..',
  'scripts',
  'Provision-MusterboxPostgresRoles.ps1'
);
const script = fs.readFileSync(scriptPath, 'utf8');
const installationDocs = fs.readFileSync(
  path.resolve(
    __dirname,
    '..',
    'database',
    'postgresql',
    'fresh-install',
    'docs',
    'INSTALLATION.md'
  ),
  'utf8'
);

test('provisions only the documented three roles with least-privilege attributes', () => {
  [
    'musterbox_migrator',
    'musterbox_app',
    'musterbox_integrity_owner',
  ].forEach((roleName) => {
    assert.match(
      script,
      new RegExp(
        `CREATE ROLE ${roleName}\\s+NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION NOBYPASSRLS;`
      )
    );
  });
  assert.match(script, /ALTER ROLE musterbox_migrator LOGIN/);
  assert.match(script, /ALTER ROLE musterbox_app LOGIN/);
  assert.doesNotMatch(script, /ALTER ROLE musterbox_integrity_owner LOGIN/);
  assert.match(script, /current_setting\('server_version_num'\).*<> 18/);
});

test('pins psql to explicit connection arguments and neutralizes libpq destination overrides', () => {
  const destinationEnvironment = [
    'PGHOST',
    'PGHOSTADDR',
    'PGPORT',
    'PGDATABASE',
    'PGUSER',
    'PGSERVICE',
    'PGSERVICEFILE',
    'PGLOADBALANCEHOSTS',
    'PGTARGETSESSIONATTRS',
  ];
  destinationEnvironment.forEach((name) => {
    assert.ok(script.includes(`'${name}'`), `${name} must be neutralized`);
  });

  const psqlHelper = script.slice(
    script.indexOf('function Invoke-Psql'),
    script.indexOf('\ntry {')
  );
  assert.match(psqlHelper, /'-h', \$HostName/);
  assert.match(psqlHelper, /'-p', "\$Port"/);
  assert.match(psqlHelper, /'-U', \$ProvisioningUserName/);
  assert.match(psqlHelper, /'-d', \$AdminDatabase/);
  assert.match(
    psqlHelper,
    /SetEnvironmentVariable\(\$name, \$null, 'Process'\)/
  );
  assert.match(
    psqlHelper,
    /SetEnvironmentVariable\([\s\S]*?\$previousConnectionEnvironment\[\$name\][\s\S]*?'Process'\s*\)/
  );
  assert.ok(
    psqlHelper.indexOf('SetEnvironmentVariable($name, $null, \'Process\')') <
      psqlHelper.indexOf('& $script:psqlPath @arguments')
  );
  assert.ok(
    psqlHelper.lastIndexOf('$previousConnectionEnvironment[$name]') >
      psqlHelper.indexOf('& $script:psqlPath @arguments')
  );
  assert.equal((script.match(/& \$script:psqlPath @arguments/g) || []).length, 2);
});

test('resolves an explicit psql executable before PATH and the PostgreSQL 18 default', () => {
  assert.match(script, /\[string\]\$PsqlExecutablePath/);
  assert.match(
    script,
    /if \(\$PsqlExecutablePath\)[\s\S]*?Resolve-Path -LiteralPath \$PsqlExecutablePath/
  );
  assert.match(
    script,
    /Get-Command -Name 'psql\.exe' -CommandType Application -ErrorAction SilentlyContinue/
  );
  assert.match(
    script,
    /'C:\\Program Files\\PostgreSQL\\18\\bin\\psql\.exe'/
  );
  assert.ok(
    script.indexOf('if ($PsqlExecutablePath)') <
      script.indexOf("Get-Command -Name 'psql.exe'")
  );
  assert.ok(
    script.indexOf("Get-Command -Name 'psql.exe'") <
      script.indexOf("'C:\\Program Files\\PostgreSQL\\18\\bin\\psql.exe'")
  );
  assert.match(
    script,
    /Test-Path -LiteralPath \$psqlPath -PathType Leaf/
  );
  assert.match(
    script,
    /Supply -PsqlExecutablePath or add PostgreSQL 18 bin to PATH/
  );
  assert.ok(
    script.indexOf('$psqlPath =') <
      script.indexOf('$preflightSql =')
  );
});

test('attempts to disable both login roles if post-provision verification fails', () => {
  const verificationPhase = script.indexOf("$phase = 'post-provision verification'");
  const outerCatchIndex = script.lastIndexOf('\ncatch {', script.indexOf('$failureMessage ='));
  const catchBlock = script.slice(outerCatchIndex);

  assert.ok(verificationPhase >= 0);
  assert.ok(outerCatchIndex > verificationPhase);
  assert.match(catchBlock, /if \(\$phase -ceq 'post-provision verification'\)/);
  assert.match(
    catchBlock,
    /ALTER ROLE musterbox_migrator NOLOGIN;[\s\S]*ALTER ROLE musterbox_app NOLOGIN;/
  );
  assert.match(catchBlock, /Invoke-Psql[\s\S]*?'-1', '-c', \$disableLoginsSql/);
  assert.match(catchBlock, /recovery succeeded:[\s\S]*both login roles were set to NOLOGIN/);
  assert.match(catchBlock, /recovery to NOLOGIN[\s\S]*failed:/);
});

test('uses secure psql password prompts and enables logins only after both succeed', () => {
  const migratorPasswordIndex = script.indexOf('\\password musterbox_migrator');
  const appPasswordIndex = script.indexOf('\\password musterbox_app');
  const enableLoginsIndex = script.indexOf('ALTER ROLE musterbox_migrator LOGIN');

  assert.ok(migratorPasswordIndex >= 0);
  assert.ok(appPasswordIndex > migratorPasswordIndex);
  assert.ok(enableLoginsIndex > appPasswordIndex);
  assert.match(script, /-Interactive[\s\S]*?-c', '\\password musterbox_migrator'/);
  assert.match(script, /-Interactive[\s\S]*?-c', '\\password musterbox_app'/);
  assert.doesNotMatch(script, /PGPASSWORD|Read-Host -AsSecureString|PASSWORD\s+'[^']+'/i);
  assert.doesNotMatch(script, /-Password\b|--password\b/i);
});

test('refuses existing roles and makes no database or object privilege changes', () => {
  const preflightIndex = script.indexOf('$preflightResult = Invoke-Psql');
  const createIndex = script.indexOf('CREATE ROLE musterbox_migrator');
  assert.ok(preflightIndex >= 0 && preflightIndex < createIndex);
  assert.match(script, /'target-role-exists'/);
  assert.match(script, /Confirmation did not match; no roles were created/);
  assert.match(script, /Type CREATE MUSTERBOX ROLES/);
  assert.match(script, /Invoke-Psql -PsqlArguments @\('-1', '-c', \$createRolesSql\)/);
  assert.match(script, /Invoke-Psql -PsqlArguments @\('-1', '-c', \$enableLoginSql\)/);
  assert.doesNotMatch(script, /\bCREATE\s+DATABASE\b|\bDROP\s+DATABASE\b/i);
  assert.doesNotMatch(script, /\bGRANT\b|\bREVOKE\b/i);
  assert.doesNotMatch(script, /CREATE ROLE[\s\S]*?ALTER ROLE musterbox_integrity_owner LOGIN/);
});

test('verifies final role attributes and leaves partial provisioning non-login', () => {
  assert.match(script, /NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION NOBYPASSRLS/);
  assert.match(script, /rolcanlogin[\s\S]*NOT rolsuper[\s\S]*NOT rolcreatedb[\s\S]*NOT rolcreaterole/);
  assert.match(script, /unexpected-membership/);
  assert.match(script, /Newly created roles[\s\S]*were not dropped/);
  assert.match(script, /any login role not enabled by the final step remains NOLOGIN/);
});

test('documents the script and keeps database grants separate', () => {
  assert.match(installationDocs, /Provision-MusterboxPostgresRoles\.ps1/);
  assert.match(installationDocs, /CREATE MUSTERBOX ROLES/);
  assert.ok(installationDocs.includes('roles as `NOLOGIN`'));
  ['NOSUPERUSER', 'NOCREATEDB', 'NOCREATEROLE', 'NOREPLICATION', 'NOBYPASSRLS'].forEach(
    (attribute) => assert.ok(installationDocs.includes(`\`${attribute}\``))
  );
  assert.match(installationDocs, /secure interactive/);
  assert.ok(installationDocs.includes('`\\password` prompts'));
  assert.match(installationDocs, /does not create or modify any\s+database/i);
  assert.match(
    installationDocs,
    /creates no role memberships and grants no database, schema, table,[\s\S]*sequence, type, view, or function privileges/i
  );
  assert.match(installationDocs, /GRANT CONNECT ON DATABASE target_database/);
});
