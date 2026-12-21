const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const test = require('node:test');

const scriptPath = path.resolve(
  __dirname,
  '..',
  'scripts',
  'Validate-MusterboxPostgresRoles.ps1'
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

test('Phase 1 validator protects existing and designated databases', () => {
  [
    'postgres',
    'musterbox_phase4_disposable',
    'musterbox_phase2_test',
    'musterbox_phase2_bootstrap_test',
  ].forEach((databaseName) => {
    assert.ok(script.includes(`'${databaseName}'`));
  });
  assert.match(script, /\$protectedDatabases -contains \$TargetDatabase/);
  assert.match(script, /TargetDatabase.*already exists/s);
  assert.match(script, /CREATE \$TargetDatabase/);
  assert.doesNotMatch(script, /\bDROP\s+DATABASE\b/i);
  assert.match(script, /TargetDatabase.*retained/s);
  assert.match(
    installationDocs,
    /administrative database[\s\S]*?commonly `postgres`/
  );
});

test('Phase 1 schema installation separates provisioning and migrator identities', () => {
  assert.match(
    script,
    /Provisioning administrator and migrator must be different login identities/
  );
  assert.match(
    script,
    /migrator\.rolcreatedb OR migrator\.rolcreaterole OR migrator\.rolsuper/
  );
  assert.match(script, /musterbox_integrity_owner.*NOLOGIN/s);

  const expectedFiles = [
    '01-extensions-and-types.sql',
    '02-tables-and-sequences.sql',
    '03-defaults-and-primary-keys.sql',
    '04-foreign-keys-and-indexes.sql',
    '05-functions.sql',
    '06-views.sql',
    '07-triggers-permissions.sql',
  ];
  let priorIndex = -1;
  expectedFiles.forEach((fileName) => {
    const index = script.indexOf(`'${fileName}'`, priorIndex + 1);
    assert.ok(index > priorIndex, `${fileName} must be listed in install order`);
    priorIndex = index;
  });
  assert.match(script, /for \(\$index = 0; \$index -lt 6; \$index\+\+\)/);
  assert.match(script, /-UserName \$MigratorUserName[\s\S]*?-ExtraArguments @\('-1', '-f', \$sqlPath\)/);
  assert.match(script, /-UserName \$MigratorUserName[\s\S]*?-ExtraArguments @\('-1', '-f', \$triggerSqlPath\)/);
});

test('role preflight validates grant authority and reachable elevated memberships', () => {
  const rolePreflight = script.slice(
    script.indexOf('function Get-RolePreflightSql'),
    script.indexOf('function Get-TargetDatabasePreflightSql')
  );
  assert.match(rolePreflight, /provisioner\.rolcreatedb OR provisioner\.rolsuper/);
  assert.match(rolePreflight, /NOT provisioner\.rolsuper AND NOT EXISTS/);
  assert.match(rolePreflight, /membership\.admin_option/);
  assert.doesNotMatch(rolePreflight, /provisioner\.rolcreaterole/);
  assert.match(rolePreflight, /pg_has_role\(migrator\.oid, elevated_role\.oid, 'SET'\)/);
  assert.match(rolePreflight, /pg_has_role\(migrator\.oid, elevated_role\.oid, 'USAGE'\)/);
  assert.match(rolePreflight, /pg_has_role\(app_role\.oid, elevated_role\.oid, 'SET'\)/);
  assert.match(rolePreflight, /pg_has_role\(app_role\.oid, elevated_role\.oid, 'USAGE'\)/);
  assert.match(rolePreflight, /pg_has_role\(integrity_owner\.oid, elevated_role\.oid, 'SET'\)/);
  assert.match(rolePreflight, /pg_has_role\(integrity_owner\.oid, elevated_role\.oid, 'USAGE'\)/);
  assert.match(rolePreflight, /app_role\.rolreplication OR app_role\.rolbypassrls/);
  assert.match(rolePreflight, /integrity_owner\.rolreplication[\s\S]*integrity_owner\.rolbypassrls/);
  assert.match(rolePreflight, /membership\.roleid = integrity_owner\.oid[\s\S]*unexpected membership/);
  assert.match(rolePreflight, /roleid = '\$appRole'::regrole[\s\S]*unexpected role membership/);
  assert.doesNotMatch(script, /\bCREATE\s+ROLE\b|\bALTER\s+ROLE\b/i);
});

test('provisioner ADMIN OPTION accepts either INHERIT/SET combination', () => {
  const rolePreflight = script.slice(
    script.indexOf('function Get-RolePreflightSql'),
    script.indexOf('function Get-TargetDatabasePreflightSql')
  );
  const authorityMatch = rolePreflight.match(
    /IF NOT provisioner\.rolsuper AND NOT EXISTS \(([\s\S]*?)\) THEN/
  );
  assert.ok(authorityMatch, 'preflight must gate non-superusers on membership authority');
  const membershipPredicate = authorityMatch[1];
  assert.match(membershipPredicate, /membership\.roleid = integrity_owner\.oid/);
  assert.match(membershipPredicate, /membership\.member = provisioner\.oid/);
  assert.match(membershipPredicate, /membership\.admin_option/);
  assert.doesNotMatch(membershipPredicate, /inherit_option|set_option/i);
  assert.match(rolePreflight, /hold ADMIN OPTION on musterbox_integrity_owner/);
  assert.doesNotMatch(script, /membership\.(inherit_option|set_option)/i);
  assert.equal((script.match(/membership\.admin_option/g) || []).length, 4);
  assert.match(
    rolePreflight,
    /membership\.roleid = integrity_owner\.oid[\s\S]*?membership\.member = provisioner\.oid[\s\S]*?membership\.admin_option/
  );
  assert.match(
    script,
    /membership\.roleid = integrity_oid[\s\S]*?membership\.member = '\$ProvisioningUserName'::regrole[\s\S]*?membership\.admin_option/
  );

  const hasGrantAuthority = ({ superuser, roleid, member, adminOption }) =>
    superuser ||
    (roleid === 'musterbox_integrity_owner' &&
      member === 'provisioner' &&
      adminOption);
  [
    {
      roleid: 'musterbox_integrity_owner',
      member: 'provisioner',
      adminOption: true,
      inheritOption: true,
      setOption: true,
      expected: true,
    },
    {
      roleid: 'musterbox_integrity_owner',
      member: 'provisioner',
      adminOption: true,
      inheritOption: false,
      setOption: false,
      expected: true,
    },
    {
      roleid: 'musterbox_integrity_owner',
      member: 'provisioner',
      adminOption: false,
      inheritOption: true,
      setOption: true,
      expected: false,
    },
    {
      roleid: 'musterbox_integrity_owner',
      member: 'another_role',
      adminOption: true,
      inheritOption: true,
      setOption: true,
      expected: false,
    },
  ].forEach(({ expected, ...membership }) => {
    assert.equal(hasGrantAuthority({ superuser: false, ...membership }), expected);
  });
  assert.equal(hasGrantAuthority({ superuser: true }), true);
});

test('temporary trigger transfer privileges are scoped to file 07 and cleaned up', () => {
  const grantIndex = script.indexOf('GRANT CREATE ON SCHEMA public TO');
  const triggerInstallIndex = script.indexOf('$triggerSqlPath');
  const cleanupFinallyIndex = script.indexOf('finally {', triggerInstallIndex);
  assert.ok(grantIndex >= 0);
  assert.ok(triggerInstallIndex > grantIndex);
  assert.ok(cleanupFinallyIndex > triggerInstallIndex);
  assert.match(
    script,
    /finally \{\s*\$transferCleanupErrors = Remove-TemporaryTransferPrivileges/
  );
  assert.match(
    script,
    /function Remove-TemporaryTransferPrivileges[\s\S]*?REVOKE \$integrityOwnerRole FROM[\s\S]*?REVOKE CREATE ON SCHEMA public FROM/
  );
  assert.match(script, /temporarySchemaCreateAttempted = \$true/);
  assert.match(script, /temporaryMembershipAttempted = \$true/);
  assert.match(script, /Remove-TemporaryTransferPrivileges/);
  assert.match(script, /WITH INHERIT FALSE, SET TRUE/);
});

test('new target owner and effective ACLs are checked before schema installation', () => {
  const targetPreflight = script.slice(
    script.indexOf('function Get-TargetDatabasePreflightSql'),
    script.indexOf('function Get-RoleValidationSql')
  );
  assert.match(targetPreflight, /database_entry\.datdba <> provisioner_oid/);
  assert.match(targetPreflight, /aclexplode\(/);
  assert.match(targetPreflight, /acldefault\('d', target\.datdba\)/);
  assert.match(targetPreflight, /privilege\.grantee = 0/);
  assert.match(targetPreflight, /privilege\.privilege_type = 'CREATE'/);
  assert.match(targetPreflight, /has_database_privilege\(migrator_oid[\s\S]*'CONNECT'/);
  assert.match(targetPreflight, /has_database_privilege\(app_oid[\s\S]*'TEMPORARY'/);
  assert.match(targetPreflight, /integrity_oid[\s\S]*'CONNECT'/);

  const createIndex = script.indexOf('CREATE DATABASE');
  const ownerCheckIndex = script.indexOf('$targetPreflightSql = Get-TargetDatabasePreflightSql');
  const migratorAuthenticationIndex = script.indexOf(
    '-ExpectedUserName $MigratorUserName',
    ownerCheckIndex
  );
  const firstSchemaSqlIndex = script.indexOf('$phase = "schema installation: $fileName"');
  assert.ok(createIndex >= 0);
  assert.ok(ownerCheckIndex > createIndex);
  assert.ok(migratorAuthenticationIndex > ownerCheckIndex);
  assert.ok(firstSchemaSqlIndex > migratorAuthenticationIndex);
});

test('pre-creation checks cover package files and pgcrypto; failure precedes schema SQL', () => {
  const packagePreflightIndex = script.indexOf('$requiredFiles = @(');
  const rolePreflightIndex = script.indexOf('$preflightSql = Get-RolePreflightSql');
  const pgcryptoCheckIndex = script.indexOf('$pgcryptoAvailability = Invoke-AdminDatabase');
  const targetCreateIndex = script.indexOf('CREATE DATABASE');
  const pgcryptoInstallIndex = script.indexOf('CREATE EXTENSION IF NOT EXISTS pgcrypto');
  const firstSchemaSqlIndex = script.indexOf('$phase = "schema installation: $fileName"');
  assert.ok(packagePreflightIndex >= 0 && packagePreflightIndex < targetCreateIndex);
  assert.ok(rolePreflightIndex < targetCreateIndex);
  assert.ok(pgcryptoCheckIndex < targetCreateIndex);
  assert.match(script, /if \(\$pgcryptoAvailability\.Trim\(\) -cne 't'\)[\s\S]*throw 'pgcrypto is not available/);
  assert.match(script, /pg_available_extension_versions[\s\S]*version_entry\.trusted/);
  assert.ok(pgcryptoInstallIndex > targetCreateIndex);
  assert.ok(pgcryptoInstallIndex < firstSchemaSqlIndex);
});

test('target identity is guarded and allowlisted migrations use migrator credentials', () => {
  assert.match(
    script,
    /function Invoke-TargetDatabase[\s\S]*?Assert-DatabaseIdentity[\s\S]*?Invoke-PsqlChecked/
  );
  assert.match(
    script,
    /phase = 'allowlisted migration execution'[\s\S]*?Assert-DatabaseIdentity[\s\S]*?Invoke-MigrationRunner/
  );
  assert.match(script, /SetEnvironmentVariable\('DB_USER', \$MigratorUserName/);
  assert.match(script, /SetEnvironmentVariable\('DB_PASSWORD', \$migratorPlainPassword/);
  assert.match(script, /SetEnvironmentVariable\('DB_DATABASE', \$TargetDatabase/);
  assert.match(script, /SetEnvironmentVariable\('NODE_ENV', 'production'/);
  assert.match(script, /runnerWorkDirectory/);
});

test('catalog and behavioral validations cover role separation and pgcrypto', () => {
  [
    'public."SequelizeMeta"',
    'has_table_privilege(app_oid',
    'has_sequence_privilege(app_oid',
    'has_type_privilege(app_oid',
    'pg_default_acl',
    'PUBLIC has EXECUTE on one or more package functions',
    'non-migrator type owners',
    'musterbox_integrity_owner',
    'prosecdef',
    'search_path=pg_catalog',
    'pgcrypto',
    'extversion',
    'PUBLIC EXECUTE',
    'effective EXECUTE on a pgcrypto function',
    'companymasters_createby_commit_check',
    'creatorAfterRollback',
  ].forEach((requiredCheck) => {
    assert.ok(script.includes(requiredCheck), `${requiredCheck} check is required`);
  });
  assert.match(script, /CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA public/);
  assert.match(script, /expected 343 tables/);
  assert.match(script, /expected 340 sequences/);
  assert.match(script, /expected 69 enum types/);
});

test('documentation gives the eventual command and explains interactive inputs', () => {
  assert.match(
    installationDocs,
    /Validate-MusterboxPostgresRoles\.ps1[\s\S]*?-TargetDatabase 'musterbox_phase1_roles_disposable'/
  );
  assert.match(installationDocs, /RDS\/provisioning administrator login/);
  assert.match(installationDocs, /musterbox_migrator.*password/);
  assert.match(installationDocs, /exact confirmation/);
  assert.match(installationDocs, /never creates roles, changes passwords, or alters role attributes/);
  assert.match(installationDocs, /ADMIN OPTION/);
  assert.match(installationDocs, /`INHERIT` controls[\s\S]*`SET ROLE`/);
  assert.match(installationDocs, /neither option supplies or replaces `ADMIN OPTION`/);
  assert.match(
    installationDocs,
    /authenticates as\s+`musterbox_migrator` before any/
  );
  assert.match(installationDocs, /effective database ACLs/);
  assert.match(installationDocs, /never automatically[\s\S]*drops a database/i);
});
