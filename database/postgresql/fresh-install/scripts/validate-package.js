const fs = require('fs');
const path = require('path');

const pkg = path.resolve(__dirname, '..');
const manifestPath = path.join(pkg, 'manifest.json');
const manifest = JSON.parse(fs.readFileSync(manifestPath, 'utf8'));

const failures = [];
const executableSql = manifest.sqlFiles
  .map((relative) => fs.readFileSync(path.join(pkg, relative), 'utf8'))
  .join('\n');

const migrationPolicy = require('../../../../migrations/helpers/migrationPolicy');

if (manifest.roleSeparation?.schemaObjectOwner !== 'musterbox_migrator') {
  failures.push('Schema objects must be owned by musterbox_migrator');
}
if (manifest.roleSeparation?.sequelizeMetaOwner !== 'musterbox_migrator') {
  failures.push('SequelizeMeta must be owned by musterbox_migrator');
}
if (
  manifest.roleSeparation?.integrityTriggerFunctionOwner !==
  'musterbox_integrity_owner'
) {
  failures.push(
    'The integrity trigger function must be owned by musterbox_integrity_owner'
  );
}
if (/OWNER TO postgres|Owner:\s*postgres/i.test(executableSql)) {
  failures.push('Executable SQL must not assume objects are owned by postgres');
}
const integrityFunctionOwner =
  /ALTER FUNCTION public\.enforce_company_creator_before_commit\(\)\s+OWNER TO musterbox_integrity_owner;/i;
if (
  !integrityFunctionOwner.test(executableSql) ||
  /\bOWNER TO\b/i.test(executableSql.replace(integrityFunctionOwner, ''))
) {
  failures.push(
    'Only the integrity trigger function may have an explicit owner clause'
  );
}
if (/^\s*GRANT\b[^;]*\bTO\s+musterbox_app\b[^;]*;/im.test(executableSql)) {
  failures.push('The package must not grant object privileges to musterbox_app');
}
if (/CREATE EXTENSION IF NOT EXISTS pgcrypto/i.test(executableSql)) {
  failures.push('pgcrypto must be provisioned separately by the RDS administrator');
}
if (
  !/ALTER DEFAULT PRIVILEGES FOR ROLE musterbox_migrator\s+REVOKE USAGE ON TYPES FROM PUBLIC/i.test(
    executableSql
  )
) {
  failures.push('Migrator-created types must revoke default PUBLIC USAGE');
}
if (
  !/ALTER DEFAULT PRIVILEGES FOR ROLE musterbox_migrator\s+REVOKE EXECUTE ON FUNCTIONS FROM PUBLIC/i.test(
    executableSql
  )
) {
  failures.push('Migrator-created functions must revoke default PUBLIC EXECUTE');
}
if (
  !/REVOKE ALL PRIVILEGES ON TABLE public\."SequelizeMeta"\s+FROM PUBLIC, musterbox_app/i.test(
    executableSql
  )
) {
  failures.push('SequelizeMeta must be inaccessible to PUBLIC and musterbox_app');
}

for (const relative of manifest.sqlFiles) {
  const file = path.join(pkg, relative);
  if (!fs.existsSync(file) || fs.statSync(file).size === 0) {
    failures.push(`Missing or empty SQL file: ${relative}`);
  }
}

const functionSql = ['05-functions.sql', '07-triggers-permissions.sql']
  .map((name) => fs.readFileSync(path.join(pkg, 'sql', name), 'utf8'))
  .join('\n');
const functionCount = (
  functionSql.match(/^CREATE (?:OR REPLACE )?FUNCTION\b/gm) || []
).length;
if (functionCount !== manifest.objectCounts.functions) {
  failures.push(
    `Expected ${manifest.objectCounts.functions} CREATE FUNCTION statements, found ${functionCount}`
  );
}

const tableCount = (executableSql.match(/^CREATE TABLE public\./gm) || [])
  .length;
if (tableCount !== manifest.objectCounts.tables) {
  failures.push(
    `Expected ${manifest.objectCounts.tables} tables, found ${tableCount}`
  );
}

if (
  !/CREATE TABLE public\.sn_codes \([\s\S]*?"partner_code" character varying\(255\) NOT NULL/i.test(
    executableSql
  )
) {
  failures.push(
    'Executable SQL must define sn_codes.partner_code as VARCHAR(255) NOT NULL'
  );
}
if (/tankhwaPatra_code|musterbox_code/i.test(executableSql)) {
  failures.push(
    'Executable SQL must not define a legacy or interim SN-code column'
  );
}

const sentimentTable = executableSql.match(
  /CREATE TABLE public\."sentimentPunchIns" \(([\s\S]*?)\n\);/i
);
if (
  !sentimentTable ||
  !/mood public\."enum_sentimentPunchIns_mood" NOT NULL/i.test(
    sentimentTable[1]
  ) ||
  !/"createdAt" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL/i.test(
    sentimentTable[1]
  ) ||
  !/"updatedAt" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL/i.test(
    sentimentTable[1]
  )
) {
  failures.push(
    'Sentiment table must match approved nullability and timestamp defaults'
  );
}
if (
  !/sentimentPunchIns_userMasterId_fkey[\s\S]*?ON UPDATE CASCADE ON DELETE SET NULL/i.test(
    executableSql
  )
) {
  failures.push(
    'Sentiment user foreign key must use ON UPDATE CASCADE / ON DELETE SET NULL'
  );
}
if (
  !/CREATE TABLE public\."userMasters" \([\s\S]*?"tokenVersion" integer DEFAULT 0 NOT NULL/i.test(
    executableSql
  )
) {
  failures.push('userMasters.tokenVersion must be INTEGER NOT NULL DEFAULT 0');
}
if (
  !/CREATE TABLE public\."platformBootstrapCompletions" \([\s\S]*?"bootstrapKey" character varying\(64\) NOT NULL[\s\S]*?"completedAt" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL[\s\S]*?platform-super-admin-v1/i.test(
    executableSql
  )
) {
  failures.push('Missing fixed-key platform bootstrap completion table');
}
if (
  !/CREATE TABLE public\."platformBootstrapCompletions" \([\s\S]*?"companyMasterID" bigint NOT NULL/i.test(
    executableSql
  )
) {
  failures.push(
    'Bootstrap marker companyMasterID must be BIGINT NOT NULL'
  );
}
if (
  !/userMasters_userMasterID_companyMasterId_key[\s\S]*?UNIQUE \("userMasterID", "companyMasterId"\)/i.test(
    executableSql
  )
) {
  failures.push(
    'Missing UserMaster composite unique constraint for bootstrap company ownership'
  );
}
[
  'platformBootstrapCompletions_pkey',
  'platformBootstrapCompletions_companyMasterID_key',
  'platformBootstrapCompletions_userMasterID_key',
  'platformBootstrapCompletions_companyMasterID_fkey',
  'platformBootstrapCompletions_userMasterID_fkey',
  'platformBootstrapCompletions_user_company_fkey',
].forEach((constraint) => {
  if (!executableSql.includes(constraint)) {
    failures.push(`Missing bootstrap marker constraint: ${constraint}`);
  }
});
if (
  !/platformBootstrapCompletions_companyMasterID_fkey[\s\S]*?ON UPDATE CASCADE ON DELETE RESTRICT/i.test(
    executableSql
  ) ||
  !/platformBootstrapCompletions_userMasterID_fkey[\s\S]*?ON UPDATE CASCADE ON DELETE RESTRICT/i.test(
    executableSql
  ) ||
  !/platformBootstrapCompletions_user_company_fkey[\s\S]*?FOREIGN KEY \("userMasterID", "companyMasterID"\) REFERENCES public\."userMasters"\("userMasterID", "companyMasterId"\) ON UPDATE CASCADE ON DELETE RESTRICT/i.test(
    executableSql
  )
) {
  failures.push(
    'Bootstrap marker foreign keys must be restrictive and update-cascading'
  );
}

if (manifest.migrationRunner !== 'scripts/postgres-migration-runner.js') {
  failures.push(
    'Manifest must identify the PostgreSQL-specific migration runner'
  );
}
if (
  JSON.stringify(
    manifest.allowlistedMigrations.map((name) =>
      name.replace(/^migrations\//, '')
    )
  ) !== JSON.stringify(migrationPolicy.MIGRATION_ORDER)
) {
  failures.push('Manifest migration allowlist does not match the runner');
}
if (
  JSON.stringify(
    manifest.excludedMigrations.map((name) => name.replace(/^migrations\//, ''))
  ) !== JSON.stringify(migrationPolicy.EXCLUDED_MIGRATIONS)
) {
  failures.push('Manifest migration exclusions do not match the runner');
}
try {
  migrationPolicy.assertMigrationInventory(
    path.resolve(pkg, '..', '..', '..', 'migrations')
  );
} catch (error) {
  failures.push(error.message);
}

const viewSql = fs.readFileSync(path.join(pkg, 'sql', '06-views.sql'), 'utf8');
const executableViewNames = Array.from(
  viewSql.matchAll(
    /^[ \t]*CREATE[ \t]+(?:OR[ \t]+REPLACE[ \t]+)?VIEW[ \t]+(?:public\.)?("(?:[^"]|"")*"|[A-Za-z_][A-Za-z0-9_$]*)/gim
  ),
  ([, identifier]) =>
    identifier.startsWith('"')
      ? identifier.slice(1, -1).replace(/""/g, '"')
      : identifier.toLowerCase()
);
if (
  !Array.isArray(manifest.requiredViewNames) ||
  manifest.requiredViewNames.length !== manifest.objectCounts.requiredViews ||
  JSON.stringify([...executableViewNames].sort()) !==
    JSON.stringify([...manifest.requiredViewNames].sort())
) {
  failures.push(
    'Executable view names and PostgreSQL identifier casing must match manifest.requiredViewNames'
  );
}

const triggerSql = fs.readFileSync(
  path.join(pkg, 'sql', '07-triggers-permissions.sql'),
  'utf8'
);
if (
  !/CREATE CONSTRAINT TRIGGER companyMasters_createBy_commit_check[\s\S]*?DEFERRABLE INITIALLY DEFERRED/i.test(
    triggerSql
  )
) {
  failures.push('Missing deferred company creator constraint trigger');
}
if (
  !/FROM public\."companyMasters"[\s\S]*?WHERE company\."companyMasterID" = NEW\."companyMasterID"[\s\S]*?IF FOUND AND final_create_by IS NULL/i.test(
    triggerSql
  )
) {
  failures.push('Company creator trigger must check the final current row');
}

if (manifest.runtimeValidated !== false)
  failures.push('Manifest must state runtimeValidated=false');

console.log(`Package files checked: ${manifest.sqlFiles.length}`);
console.log(`Functions found: ${functionCount}`);
console.log(`Required views checked: 5`);

if (failures.length) {
  console.error('Validation failures:');
  for (const failure of failures) console.error(`- ${failure}`);
  process.exit(1);
}

console.log('Static package validation passed.');
