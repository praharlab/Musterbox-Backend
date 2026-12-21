const fs = require('fs');
const path = require('path');
const assert = require('assert');
const migrationPolicy = require('../../../../migrations/helpers/migrationPolicy');
const sentimentReconciliation = require('../../../../migrations/20261121190000-reconcile-sentiment-schema');

const pkg = path.resolve(__dirname, '..');
const migrationRoot = path.resolve(pkg, '..', '..', '..', 'migrations');
const manifest = JSON.parse(
  fs.readFileSync(path.join(pkg, 'manifest.json'), 'utf8')
);

assert.strictEqual(manifest.runtimeValidated, false);
assert.strictEqual(manifest.objectCounts.tables, 343);
assert.strictEqual(manifest.objectCounts.sequences, 340);
assert.strictEqual(manifest.objectCounts.enumTypes, 69);
assert.strictEqual(manifest.objectCounts.primaryKeys, 343);
assert.strictEqual(manifest.objectCounts.foreignKeys, 807);
assert.strictEqual(manifest.objectCounts.functions, 46);
assert.strictEqual(manifest.objectCounts.requiredViews, 5);
assert.deepStrictEqual(manifest.referenceOnlyFiles, [
  'sql/00-schema-only-reference.sql',
]);
assert.strictEqual(manifest.roleSeparation.schemaObjectOwner, 'musterbox_migrator');
assert.strictEqual(manifest.roleSeparation.sequelizeMetaOwner, 'musterbox_migrator');
assert.strictEqual(
  manifest.roleSeparation.integrityTriggerFunctionOwner,
  'musterbox_integrity_owner'
);
assert.match(
  manifest.roleSeparation.applicationObjectGrants,
  /omitted pending runtime-verified/
);
assert.strictEqual(
  manifest.requiredViewNames.length,
  manifest.objectCounts.requiredViews
);

function postgresIdentifierValue(identifier) {
  return identifier.startsWith('"')
    ? identifier.slice(1, -1).replace(/""/g, '"')
    : identifier.toLowerCase();
}

for (const relative of manifest.sqlFiles) {
  assert.ok(fs.existsSync(path.join(pkg, relative)), `Missing ${relative}`);
}

const reference = fs.readFileSync(
  path.join(pkg, 'sql', '00-schema-only-reference.sql'),
  'utf8'
);
assert.match(
  reference,
  /^CREATE FUNCTION public\.getcompanycount\(\) RETURNS integer/m
);
assert.doesNotMatch(reference, /^INSERT INTO |^COPY |^\\copy\b/m);

const functions = fs.readFileSync(
  path.join(pkg, 'sql', '05-functions.sql'),
  'utf8'
);
assert.strictEqual(
  (functions.match(/^CREATE (?:OR REPLACE )?FUNCTION\b/gm) || []).length,
  45
);
const salaryTranDefinitionIndex = functions.indexOf(
  'CREATE FUNCTION public.ms_fun_rpt_hr_salary_tran('
);
const firstSalaryTranDependentIndex = functions.indexOf(
  'CREATE FUNCTION public.ms_fun_hr_salary_tran_summary('
);
assert.ok(salaryTranDefinitionIndex !== -1, 'Missing ms_fun_rpt_hr_salary_tran function');
assert.ok(
  firstSalaryTranDependentIndex !== -1,
  'Missing ms_fun_hr_salary_tran_summary function'
);
assert.ok(
  salaryTranDefinitionIndex < firstSalaryTranDependentIndex,
  'ms_fun_rpt_hr_salary_tran must be defined before its first dependent function'
);
const expenseAuthFunction = functions.match(
  /^CREATE FUNCTION public\.ms_fun_expense_auth_data\(authuserid integer\)[\s\S]*?^\$\$;/m
);
assert.ok(expenseAuthFunction, 'Missing ms_fun_expense_auth_data function');
const executableExpenseAuthFunction = expenseAuthFunction[0].replace(
  /\/\*[\s\S]*?\*\//g,
  ''
);
assert.match(executableExpenseAuthFunction, /ExpHead\."expenseCategoryId"/);
assert.doesNotMatch(
  executableExpenseAuthFunction,
  /ExpCreate\."expenseCategoryId"/
);

const validatorScript = fs.readFileSync(
  path.resolve(pkg, '..', '..', '..', 'scripts', 'Validate-MusterboxPhase4.ps1'),
  'utf8'
);
const psqlCheckedFunctionMatch = validatorScript.match(
  /function Invoke-PsqlChecked\s*\{([\s\S]*?)\n\}/
);
assert.ok(psqlCheckedFunctionMatch, 'Missing Invoke-PsqlChecked');
const psqlCheckedFunction = psqlCheckedFunctionMatch[1];
assert.match(
  psqlCheckedFunction,
  /\$previousErrorActionPreference = \$ErrorActionPreference[\s\S]*?\$ErrorActionPreference = 'Continue'/
);
assert.match(
  psqlCheckedFunction,
  /\$output = @\(\s*& \$script:PsqlPath @arguments 2>&1 \|\s*ForEach-Object \{ \[string\]\$_ \}\s*\)/
);
assert.match(psqlCheckedFunction, /\$exitCode = \$LASTEXITCODE/);
assert.match(
  psqlCheckedFunction,
  /finally \{\s*\$ErrorActionPreference = \$previousErrorActionPreference\s*\}/
);
assert.match(
  psqlCheckedFunction,
  /if \(\$exitCode -ne 0\) \{\s*\$output \| Out-Host\s*throw "psql failed/
);
assert.match(psqlCheckedFunction, /return \$output/);
const psqlStderrCases = [
  {
    stderr: 'NOTICE: Installed schema, migration history, and ownership constraints verified',
    exitCode: 0,
    throws: false,
  },
  {
    stderr: 'ERROR: relation constraint failed',
    exitCode: 1,
    throws: true,
  },
];
for (const testCase of psqlStderrCases) {
  assert.strictEqual(testCase.exitCode !== 0, testCase.throws);
}
assert.match(validatorScript, /\[switch\]\s*\$ResumeExistingDatabase/);
assert.match(
  validatorScript,
  /\$targetDatabase\s*=\s*'musterbox_phase4_disposable'/
);
const resumeBranch = validatorScript.match(
  /if \(\$ResumeExistingDatabase\) \{\s*try \{[\s\S]*?\n\s*\}\s*else\s*\{/
);
assert.ok(resumeBranch, 'Missing guarded resume-mode branch');
assert.match(resumeBranch[0], /Invoke-PsqlChecked -Database \$targetDatabase/);
assert.match(resumeBranch[0], /SELECT current_database\(\);/);
assert.match(resumeBranch[0], /\$connectedDatabase -cne \$targetDatabase/);
assert.match(resumeBranch[0], /requires the existing database/);
assert.doesNotMatch(
  resumeBranch[0],
  /\$AdminDatabase|CREATE DATABASE|DROP DATABASE|01-extensions-and-types\.sql|-f'/
);
assert.match(
  validatorScript,
  /if \(\$ResumeExistingDatabase\) \{\s*Write-Host "Keeping existing database '[^"]+'; resume mode never drops it\."/s
);
for (const { column, table } of [
  { column: 'conrelid', table: 'userMasters' },
  { column: 'conrelid', table: 'platformBootstrapCompletions' },
  { column: 'tgrelid', table: 'companyMasters' },
]) {
  assert.match(
    validatorScript,
    new RegExp(`${column}\\s*=\\s*'public\\."${table}"'::regclass`),
    `Expected quoted mixed-case ${table} regclass reference`
  );
  assert.doesNotMatch(
    validatorScript,
    new RegExp(`${column}\\s*=\\s*'public\\.${table}'::regclass`),
    `Found unquoted mixed-case ${table} regclass reference`
  );
}
const validationSqlMatch = validatorScript.match(
  /\$validationSql\s*=\s*@'\r?\n([\s\S]*?)\r?\n'@/
);
assert.ok(validationSqlMatch, 'Missing the standalone validation SQL here-string');
const validationSql = validationSqlMatch[1];
const validationDoBlockMatch = validationSql.match(
  /DO \$validation\$[\s\S]*?\$validation\$;/
);
assert.ok(validationDoBlockMatch, 'Missing the Phase 4 validation DO block');
const validationDoBlock = validationDoBlockMatch[0];
const userCascadeBlockMatch = validationSql.match(
  /DO \$user_cascade\$[\s\S]*?\$user_cascade\$;/
);
assert.ok(userCascadeBlockMatch, 'Missing the user cascade validation block');
const userCascadeBlock = userCascadeBlockMatch[0];
const companyDeleteGuardMatch = userCascadeBlock.match(
  /BEGIN\s+DELETE FROM public\."companyMasters"\s+WHERE "companyMasterID" = 2100000031;\s+RAISE EXCEPTION 'Company referenced by bootstrap ownership was deleted';\s+EXCEPTION WHEN restrict_violation OR foreign_key_violation THEN[\s\S]*?\s+END;/
);
assert.ok(
  companyDeleteGuardMatch,
  'Expected company DELETE must be wrapped in the user cascade block'
);
const companyDeleteGuard = companyDeleteGuardMatch[0];
assert.match(
  companyDeleteGuard,
  /GET STACKED DIAGNOSTICS rejected_constraint = CONSTRAINT_NAME;/
);
assert.match(
  companyDeleteGuard,
  /IF rejected_constraint IS DISTINCT FROM\s+'platformBootstrapCompletions_companyMasterID_fkey' THEN/
);
assert.match(
  companyDeleteGuard,
  /RAISE EXCEPTION 'Company deletion failed on unexpected constraint: %', rejected_constraint;/
);
assert.doesNotMatch(
  companyDeleteGuard,
  /platformBootstrapCompletions_user_company_fkey|userMasters_companyMasterId_fkey/
);
const userDeleteGuardMatch = userCascadeBlock.match(
  /BEGIN\s+DELETE FROM public\."userMasters"\s+WHERE "userMasterID" = 2100000032;\s+RAISE EXCEPTION 'User referenced by bootstrap ownership was deleted';\s+EXCEPTION WHEN restrict_violation OR foreign_key_violation THEN[\s\S]*?\s+END;/
);
assert.ok(
  userDeleteGuardMatch,
  'Expected user DELETE must catch RESTRICT and foreign-key violations'
);
const userDeleteGuard = userDeleteGuardMatch[0];
assert.match(
  userDeleteGuard,
  /GET STACKED DIAGNOSTICS rejected_constraint = CONSTRAINT_NAME;/
);
assert.match(
  userDeleteGuard,
  /IF rejected_constraint IS DISTINCT FROM\s+'platformBootstrapCompletions_userMasterID_fkey'\s+AND rejected_constraint IS DISTINCT FROM\s+'platformBootstrapCompletions_user_company_fkey' THEN/
);
assert.match(
  userDeleteGuard,
  /RAISE EXCEPTION 'User deletion failed on unexpected constraint: %', rejected_constraint;/
);
assert.doesNotMatch(
  userDeleteGuard,
  /platformBootstrapCompletions_companyMasterID_fkey|userMasters_companyMasterId_fkey/
);
assert.match(
  userCascadeBlock.slice(userDeleteGuardMatch.index + userDeleteGuard.length),
  /UPDATE public\."companyMasters"\s+SET "createBy" = 2100000032[\s\S]*?SET CONSTRAINTS companyMasters_createBy_commit_check IMMEDIATE;/
);
const fixtureCleanupStart = validationSql.indexOf(
  '-- Remove only Phase 4 fixture rows in foreign-key dependency order.'
);
const fixtureRollbackIndex = validationSql.lastIndexOf('ROLLBACK;');
assert.ok(fixtureCleanupStart !== -1, 'Missing scoped fixture cleanup block');
assert.ok(
  fixtureRollbackIndex > fixtureCleanupStart,
  'Fixture cleanup must remain inside the validation transaction'
);
const fixtureCleanup = validationSql.slice(
  fixtureCleanupStart,
  fixtureRollbackIndex
);
const fixtureCleanupBlockMatch = fixtureCleanup.match(
  /DO \$fixture_cleanup\$[\s\S]*?\$fixture_cleanup\$;/
);
assert.ok(
  fixtureCleanupBlockMatch,
  'Missing diagnostic fixture cleanup block'
);
const fixtureCleanupBlock = fixtureCleanupBlockMatch[0];
const markerCleanupIndex = fixtureCleanup.indexOf(
  'DELETE FROM public."platformBootstrapCompletions"'
);
const companyReferenceCleanupIndex = fixtureCleanup.indexOf(
  'UPDATE public."companyMasters"'
);
const userCleanupIndex = fixtureCleanup.indexOf(
  'DELETE FROM public."userMasters"'
);
const companyCleanupIndex = fixtureCleanup.indexOf(
  'DELETE FROM public."companyMasters"'
);
assert.ok(
  markerCleanupIndex !== -1 &&
    markerCleanupIndex < companyReferenceCleanupIndex &&
    companyReferenceCleanupIndex < userCleanupIndex &&
    userCleanupIndex < companyCleanupIndex,
  'Marker and user dependents must be cleaned before their fixture companies'
);
assert.match(
  fixtureCleanup,
  /"bootstrapKey" = 'platform-super-admin-v1'\s+AND "companyMasterID" = 2100000031/
);
assert.match(
  fixtureCleanupBlock,
  /FOR marker_before_cleanup IN\s+SELECT \*\s+FROM public\."platformBootstrapCompletions"\s+WHERE "companyMasterID" = 2100000031/
);
assert.match(fixtureCleanupBlock, /INTO marker_count_before/);
assert.match(
  fixtureCleanupBlock,
  /RAISE NOTICE 'Fixture company marker count before cleanup: %'/
);
assert.match(
  fixtureCleanupBlock,
  /GET DIAGNOSTICS deleted_marker_count = ROW_COUNT;/
);
assert.match(
  fixtureCleanupBlock,
  /RAISE NOTICE 'Fixture marker rows deleted: %', deleted_marker_count;/
);
assert.match(
  fixtureCleanupBlock,
  /FOR marker_remaining IN\s+SELECT \*\s+FROM public\."platformBootstrapCompletions"\s+WHERE "companyMasterID" = 2100000031/
);
assert.match(
  fixtureCleanupBlock,
  /IF marker_count_remaining > 0 THEN\s+RAISE EXCEPTION[\s\S]*?marker_remaining_details;/
);
assert.match(
  fixtureCleanupBlock,
  /IF deleted_marker_count <> 1 THEN/
);
const finalRemainingGuardIndex = fixtureCleanupBlock.lastIndexOf(
  'IF marker_count_remaining > 0 THEN'
);
const companyDeleteAfterDiagnosticsIndex = fixtureCleanupBlock.indexOf(
  'DELETE FROM public."companyMasters"'
);
assert.ok(
  finalRemainingGuardIndex !== -1 &&
    finalRemainingGuardIndex < companyDeleteAfterDiagnosticsIndex,
  'Remaining marker details must be checked before deleting fixture companies'
);
const markerDeleteFilters = Array.from(
  validationSql.matchAll(
    /DELETE FROM public\."platformBootstrapCompletions"\s+WHERE([\s\S]*?);/g
  ),
  ([, filters]) => filters
);
assert.strictEqual(markerDeleteFilters.length, 2);
assert.match(
  markerDeleteFilters[0],
  /"bootstrapKey" = 'platform-super-admin-v1'\s+AND "companyMasterID" = 2100000011\s+AND "userMasterID" = 2100000021/
);
assert.match(
  markerDeleteFilters[1],
  /"bootstrapKey" = 'platform-super-admin-v1'\s+AND "companyMasterID" = 2100000031/
);
assert.doesNotMatch(markerDeleteFilters[1], /"userMasterID"\s*=/);
const finalFixtureMarkerInsertIndex = validationSql.indexOf(
  'INSERT INTO public."platformBootstrapCompletions"',
  validationSql.indexOf('$ownership$;')
);
const fixtureCompanyIdUpdateIndex = validationSql.indexOf(
  'SET "companyMasterID" = 2100000031',
  finalFixtureMarkerInsertIndex
);
const fixtureUserIdUpdateIndex = validationSql.indexOf(
  'SET "userMasterID" = 2100000032',
  fixtureCompanyIdUpdateIndex
);
const finalFixtureMarkerDeleteIndex = validationSql.indexOf(
  'DELETE FROM public."platformBootstrapCompletions"',
  fixtureCleanupStart
);
const companyProtectionDeleteIndex =
  userCascadeBlockMatch.index + companyDeleteGuardMatch.index;
assert.ok(
  finalFixtureMarkerInsertIndex !== -1 &&
    fixtureCompanyIdUpdateIndex > finalFixtureMarkerInsertIndex &&
    fixtureUserIdUpdateIndex > fixtureCompanyIdUpdateIndex &&
    companyProtectionDeleteIndex > fixtureUserIdUpdateIndex &&
    companyProtectionDeleteIndex < finalFixtureMarkerDeleteIndex &&
    finalFixtureMarkerDeleteIndex > fixtureUserIdUpdateIndex &&
    finalFixtureMarkerDeleteIndex < companyCleanupIndex + fixtureCleanupStart,
  'Marker cleanup must follow fixture insert/cascading updates and precede company cleanup'
);
assert.match(
  validationSql.slice(finalFixtureMarkerInsertIndex, fixtureCompanyIdUpdateIndex),
  /VALUES\s*\('platform-super-admin-v1', 2100000011, 2100000021\)/
);
assert.match(
  validationSql.slice(fixtureCompanyIdUpdateIndex, fixtureUserIdUpdateIndex),
  /WHERE "companyMasterID" = 2100000011/
);
assert.match(
  validationSql.slice(fixtureUserIdUpdateIndex, finalFixtureMarkerDeleteIndex),
  /WHERE "userMasterID" = 2100000021/
);
assert.match(
  fixtureCleanup,
  /"userMasterID" = 2100000022 AND "userNumber" = 'phase4-validation-b'/
);
assert.match(
  fixtureCleanup,
  /"userMasterID" = 2100000032 AND "userNumber" = 'phase4-validation-a'/
);
assert.match(
  fixtureCleanup,
  /"companyMasterID" = 2100000012 AND "companyName" = 'Phase 4 validation company B'/
);
assert.match(
  fixtureCleanup,
  /"companyMasterID" = 2100000031 AND "companyName" = 'Phase 4 validation company A'/
);
assert.match(validatorScript, /'-v',\s*'ON_ERROR_STOP=1'/);
assert.match(validationSql, /BEGIN;[\s\S]*?ROLLBACK;\s*$/);
assert.match(validationDoBlock, /token_version_nullable text;/);
assert.match(validationDoBlock, /token_version_default text;/);
assert.doesNotMatch(validationDoBlock, /^\s*column_default\s+text;/m);
assert.match(
  validationDoBlock,
  /SELECT user_columns\.data_type,\s*user_columns\.is_nullable,\s*user_columns\.column_default\s+INTO column_type, token_version_nullable, token_version_default\s+FROM information_schema\.columns AS user_columns/
);
assert.match(
  validationDoBlock,
  /token_version_nullable IS DISTINCT FROM 'NO'/
);
assert.match(
  validationDoBlock,
  /token_version_default IS DISTINCT FROM '0'/
);
const validatorViewNames = Array.from(
  validationSql.matchAll(
    /to_regclass\('public\.(?:"((?:[^"]|"")*)"|([A-Za-z_][A-Za-z0-9_$]*))'\)/g
  ),
  ([, quotedName, unquotedName]) =>
    quotedName === undefined
      ? unquotedName.toLowerCase()
      : quotedName.replace(/""/g, '"')
);
assert.deepStrictEqual(
  [...validatorViewNames].sort(),
  [...manifest.requiredViewNames].sort()
);
assert.strictEqual(
  (validatorScript.match(/\$validationSql\s*=\s*@'/g) || []).length,
  1
);
assert.match(
  validationSql,
  /conrelid\s*=\s*'public\."userMasters"'::regclass/
);
assert.doesNotMatch(
  validationSql,
  /conrelid\s*=\s*'public\.userMasters'::regclass/
);
assert.strictEqual(
  (validationSql.match(/conname\s*=\s*'userMasters_userMasterID_companyMasterId_key'/g) || [])
    .length,
  1
);
assert.match(
  validatorScript,
  /\[IO\.File\]::WriteAllText\(\$validationSqlPath,\s*\$validationSql,\s*\$validationEncoding\)/
);
assert.match(
  validatorScript,
  /\$validationSqlPath\s*=\s*Join-Path \$runnerWorkDirectory 'phase4-validation\.sql'/
);
assert.match(
  validatorScript,
  /-ExtraArguments @\('-f', \$validationSqlPath\)/
);
assert.match(
  validatorScript,
  /\$preserveRunnerWorkDirectory = \$true\s+Write-Host "Generated validation SQL preserved at: \$validationSqlPath"\s+\$generatedValidationLines = \[IO\.File\]::ReadAllLines\(\$validationSqlPath\)/
);
assert.match(
  validatorScript,
  /\$firstExcerptLine = 350\s+\$lastExcerptLine = \[Math\]::Min\(395, \$generatedValidationLines\.Length\)/
);
assert.match(
  validatorScript,
  /-not \$preserveRunnerWorkDirectory -and\s+\(Test-Path -LiteralPath \$runnerWorkDirectory/
);
assert.doesNotMatch(
  validatorScript,
  /-ExtraArguments @\('-c', \$validationSql\)/
);

const triggerSql = fs.readFileSync(
  path.join(pkg, 'sql', '07-triggers-permissions.sql'),
  'utf8'
);
assert.match(triggerSql, /SECURITY DEFINER\s+SET search_path = pg_catalog/i);
assert.match(
  triggerSql,
  /REVOKE EXECUTE ON FUNCTION public\.enforce_company_creator_before_commit\(\)\s+FROM PUBLIC/i
);
assert.match(
  triggerSql,
  /GRANT SELECT \("companyMasterID", "createBy"\)\s+ON TABLE public\."companyMasters"\s+TO musterbox_integrity_owner/i
);
assert.match(
  triggerSql,
  /ALTER FUNCTION public\.enforce_company_creator_before_commit\(\)\s+OWNER TO musterbox_integrity_owner/i
);
const triggerNameDeclaration = triggerSql.match(
  /CREATE CONSTRAINT TRIGGER\s+("(?:[^"]|"")*"|[A-Za-z_][A-Za-z0-9_$]*)/
);
assert.ok(triggerNameDeclaration, 'Missing company creator constraint trigger');
assert.strictEqual(
  postgresIdentifierValue(triggerNameDeclaration[1]),
  'companymasters_createby_commit_check'
);
assert.strictEqual(
  (triggerSql.match(/^CREATE (?:OR REPLACE )?FUNCTION\b/gm) || []).length,
  1
);
assert.match(
  triggerSql,
  /CREATE CONSTRAINT TRIGGER companyMasters_createBy_commit_check\s+AFTER INSERT OR UPDATE ON public\."companyMasters"\s+DEFERRABLE INITIALLY DEFERRED\s+FOR EACH ROW\s+EXECUTE FUNCTION public\.enforce_company_creator_before_commit\(\)/i
);
assert.match(
  triggerSql,
  /FROM public\."companyMasters"[\s\S]*?WHERE company\."companyMasterID" = NEW\."companyMasterID"[\s\S]*?IF FOUND AND final_create_by IS NULL/i
);
assert.match(
  validationDoBlock,
  /trigger_entry\.tgrelid = 'public\."companyMasters"'::regclass/
);
assert.match(
  validationDoBlock,
  /trigger_entry\.tgname = 'companymasters_createby_commit_check'/
);
assert.doesNotMatch(
  validationDoBlock,
  /trigger_entry\.tgname = 'companyMasters_createBy_commit_check'/
);
assert.match(
  validationDoBlock,
  /JOIN pg_proc AS trigger_function\s+ON trigger_function\.oid = trigger_entry\.tgfoid\s+JOIN pg_namespace AS function_schema\s+ON function_schema\.oid = trigger_function\.pronamespace/
);
assert.match(
  validationDoBlock,
  /function_schema\.nspname = 'public'\s+AND trigger_function\.proname = 'enforce_company_creator_before_commit'/
);
assert.match(validationDoBlock, /trigger_entry\.tgtype = 21/);
assert.match(validationDoBlock, /trigger_entry\.tgconstraint <> 0/);
assert.match(validationDoBlock, /trigger_entry\.tgdeferrable/);
assert.match(validationDoBlock, /trigger_entry\.tginitdeferred/);
assert.match(validationDoBlock, /trigger_entry\.tgenabled IN \('O', 'A'\)/);
assert.match(validationDoBlock, /NOT trigger_entry\.tgisinternal/);

const tables = fs.readFileSync(
  path.join(pkg, 'sql', '02-tables-and-sequences.sql'),
  'utf8'
);
const executableSql = manifest.sqlFiles
  .map((relative) => fs.readFileSync(path.join(pkg, relative), 'utf8'))
  .join('\n');
assert.doesNotMatch(executableSql, /OWNER TO postgres|Owner:\s*postgres/i);
const integrityFunctionOwner =
  /ALTER FUNCTION public\.enforce_company_creator_before_commit\(\)\s+OWNER TO musterbox_integrity_owner;/i;
assert.match(executableSql, integrityFunctionOwner);
assert.doesNotMatch(
  executableSql.replace(integrityFunctionOwner, ''),
  /\bOWNER TO\b/i
);
assert.doesNotMatch(
  executableSql,
  /^\s*GRANT\b[^;]*\bTO\s+musterbox_app\b[^;]*;/im
);
assert.match(
  executableSql,
  /REVOKE ALL PRIVILEGES ON TABLE public\."SequelizeMeta"\s+FROM PUBLIC, musterbox_app/i
);
assert.doesNotMatch(
  executableSql,
  /CREATE EXTENSION IF NOT EXISTS pgcrypto/i
);
assert.match(
  executableSql,
  /ALTER DEFAULT PRIVILEGES FOR ROLE musterbox_migrator\s+REVOKE USAGE ON TYPES FROM PUBLIC/i
);
assert.match(
  executableSql,
  /ALTER DEFAULT PRIVILEGES FOR ROLE musterbox_migrator\s+REVOKE EXECUTE ON FUNCTIONS FROM PUBLIC/i
);
assert.ok(
  fs
    .readFileSync(path.join(pkg, 'sql', '01-extensions-and-types.sql'), 'utf8')
    .indexOf('REVOKE USAGE ON TYPES FROM PUBLIC') <
    fs
      .readFileSync(path.join(pkg, 'sql', '01-extensions-and-types.sql'), 'utf8')
      .indexOf('CREATE TYPE public.')
);
assert.ok(
  functions.indexOf('REVOKE EXECUTE ON FUNCTIONS FROM PUBLIC') <
    functions.indexOf('CREATE FUNCTION public.')
);
const executableTableCount = (executableSql.match(/^CREATE TABLE public\./gm) || [])
  .length;
assert.strictEqual(executableTableCount, manifest.objectCounts.tables);
assert.match(executableSql, /CREATE TABLE public\."SequelizeMeta"/);
assert.match(
  validatorScript,
  new RegExp(
    `AND c\\.relkind = 'r';\\s*IF actual_count <> ${manifest.objectCounts.tables} THEN\\s*RAISE EXCEPTION 'Expected ${manifest.objectCounts.tables} installed package tables including SequelizeMeta, found %'`
  )
);
assert.doesNotMatch(validatorScript, /c\.relname <> 'SequelizeMeta'/);
const companyTable = tables.match(
  /CREATE TABLE public\."companyMasters" \(([\s\S]*?)\n\);/
);
assert.ok(companyTable, 'Missing companyMasters table definition');
assert.match(companyTable[1], /"createBy" bigint,/);
assert.doesNotMatch(companyTable[1], /"createBy" bigint NOT NULL/);

assert.match(
  executableSql,
  /CREATE TABLE public\.sn_codes \([\s\S]*?"partner_code" character varying\(255\) NOT NULL/i
);
assert.doesNotMatch(executableSql, /tankhwaPatra_code|musterbox_code/i);
assert.match(
  executableSql,
  /mood public\."enum_sentimentPunchIns_mood" NOT NULL/
);
assert.match(
  executableSql,
  /"createdAt" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL/
);
assert.match(
  executableSql,
  /"updatedAt" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL/
);
assert.match(
  executableSql,
  /sentimentPunchIns_userMasterId_fkey[\s\S]*?ON UPDATE CASCADE ON DELETE SET NULL/
);
assert.match(executableSql, /sentimentPunchIns_id_seq/);
assert.match(
  executableSql,
  /sentimentPunchIns_pkey[\s\S]*?PRIMARY KEY \(id\)/
);
const sentimentSnapshot = {
  columns: {
    id: {
      dataType: 'bigint',
      isNullable: 'NO',
      defaultValue: `nextval('public."sentimentPunchIns_id_seq"'::regclass)`,
    },
    mood: {
      dataType: 'USER-DEFINED',
      typeName: 'enum_sentimentPunchIns_mood',
      isNullable: 'NO',
    },
    createByIp: {
      dataType: 'character varying',
      maxLength: 255,
      isNullable: 'YES',
    },
    createdAt: {
      dataType: 'timestamp with time zone',
      isNullable: 'NO',
      defaultValue: 'CURRENT_TIMESTAMP',
    },
    updatedAt: {
      dataType: 'timestamp with time zone',
      isNullable: 'NO',
      defaultValue: 'CURRENT_TIMESTAMP',
    },
    deletedAt: {
      dataType: 'timestamp with time zone',
      isNullable: 'YES',
    },
    userMasterId: {
      dataType: 'integer',
      isNullable: 'YES',
    },
  },
  constraints: [
    { type: 'p', columns: ['id'] },
    {
      name: 'sentimentPunchIns_userMasterId_fkey',
      type: 'f',
      validated: true,
      referencingSchema: 'public',
      referencingTable: 'sentimentPunchIns',
      referencedSchema: 'public',
      referencedTable: 'userMasters',
      definition:
        'FOREIGN KEY ("userMasterId") REFERENCES "userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL',
      columns: ['userMasterId'],
      referencedColumns: ['userMasterID'],
      updateAction: 'c',
      deleteAction: 'n',
    },
    { type: 'n', columns: ['mood'] },
  ],
};
const sentimentMoods = ['sad', 'happy', 'stressed', 'angry', 'notSure', 'ok'];
assert.strictEqual(
  sentimentReconciliation.sentimentTableAction(
    sentimentSnapshot,
    sentimentMoods,
    'public."sentimentPunchIns_id_seq"'
  ),
  'already-final'
);
assert.strictEqual(
  sentimentReconciliation.sentimentTableAction(
    {
      ...sentimentSnapshot,
      constraints: sentimentSnapshot.constraints.map((constraint) =>
        constraint.type === 'f'
          ? { ...constraint, deleteAction: 'a' }
          : constraint
      ),
    },
    sentimentMoods,
    'public."sentimentPunchIns_id_seq"'
  ),
  'reconcile'
);
const sentimentSnapshotWithExtraColumn = {
  ...sentimentSnapshot,
  columns: {
    ...sentimentSnapshot.columns,
    unrecognizedColumn: { dataType: 'text', isNullable: 'YES' },
  },
};
assert.strictEqual(
  sentimentReconciliation.sentimentTableAction(
    sentimentSnapshotWithExtraColumn,
    sentimentMoods,
    'public."sentimentPunchIns_id_seq"'
  ),
  'reconcile'
);
assert.strictEqual(
  sentimentReconciliation.sentimentForeignKeyAction(
    sentimentSnapshotWithExtraColumn.constraints
  ),
  'already-correct'
);
const sentimentReconciliationSource = fs.readFileSync(
  path.join(
    migrationRoot,
    '20261121190000-reconcile-sentiment-schema.js'
  ),
  'utf8'
);
const approvedSentimentForeignKey = {
  ...sentimentSnapshot.constraints[1],
  name: 'sentimentPunchIns_userMasterId_fkey',
};
assert.strictEqual(
  sentimentReconciliation.sentimentForeignKeyAction([]),
  'add'
);
assert.strictEqual(
  sentimentReconciliation.sentimentForeignKeyAction([
    approvedSentimentForeignKey,
  ]),
  'already-correct'
);
assert.throws(
  () =>
    sentimentReconciliation.sentimentForeignKeyAction([
      { ...approvedSentimentForeignKey, deleteAction: 'a' },
    ]),
  /does not match the approved definition/
);
assert.throws(
  () =>
    sentimentReconciliation.sentimentForeignKeyAction([
      { ...approvedSentimentForeignKey, validated: false },
    ]),
  /must be a validated constraint/
);
const foreignKeyInspectionIndex = sentimentReconciliationSource.indexOf(
  'const foreignKeyAction = sentimentForeignKeyAction(snapshot.constraints);'
);
const wholeSchemaInspectionIndex = sentimentReconciliationSource.indexOf(
  'const tableAction = sentimentTableAction('
);
assert.ok(
  foreignKeyInspectionIndex !== -1 &&
    foreignKeyInspectionIndex < wholeSchemaInspectionIndex,
  'The sentiment FK must be inspected before the whole-schema fast path'
);
assert.match(
  sentimentReconciliationSource,
  /if \(foreignKeyAction === 'add'\) \{\s*await queryInterface\.addConstraint/
);
assert.doesNotMatch(
  sentimentReconciliationSource,
  /queryInterface\.removeConstraint/
);
const postgresSchemaSource = fs.readFileSync(
  path.join(migrationRoot, 'helpers', 'postgresSchema.js'),
  'utf8'
);
assert.match(postgresSchemaSource, /c\.convalidated AS validated/);
assert.match(
  postgresSchemaSource,
  /con_namespace\.nspname AS "referencingSchema"/
);
assert.match(
  postgresSchemaSource,
  /ref_namespace\.nspname AS "referencedSchema"/
);
assert.strictEqual(
  (postgresSchemaSource.match(/SELECT a\.attname::text/g) || []).length,
  2
);
assert.match(
  sentimentReconciliationSource,
  /if \(tableAction === 'already-final'\) \{\s*return;\s*\}/
);
const sentimentHistoryMigration = fs.readFileSync(
  path.join(
    migrationRoot,
    '20231207075353-create-sentiment-table-migration.js'
  ),
  'utf8'
);
assert.match(sentimentHistoryMigration, /createTable\('sentimentPunchIns'/);
assert.match(
  sentimentHistoryMigration,
  /name: 'fk_sentimentPunchIns_userMasterId'/
);
const migrationPolicySource = fs.readFileSync(
  path.join(migrationRoot, 'helpers', 'migrationPolicy.js'),
  'utf8'
);
assert.match(
  migrationPolicySource,
  /\{\s*name: MIGRATION_ORDER\[4\],[\s\S]*?\.\.\.verifyOnly\(bootstrapIntegrity\.verify\),\s*\}/
);
assert.match(
  migrationPolicySource,
  /\{\s*name: MIGRATION_ORDER\[5\],\s*\.\.\.forwardOnly\(singlePlatformSuperAdmin\)\s*\}/
);
assert.match(
  migrationPolicySource,
  /\{\s*name: MIGRATION_ORDER\[6\],[\s\S]*?\.\.\.verifyOnly\(sentiment\.verify\),\s*\}/
);
assert.match(
  migrationPolicySource,
  /\{\s*name: MIGRATION_ORDER\[7\],[\s\S]*?\.\.\.verifyOnly\(partner\.verify\),\s*\}/
);
assert.match(
  executableSql,
  /CREATE TABLE public\."userMasters" \([\s\S]*?"tokenVersion" integer DEFAULT 0 NOT NULL/
);
assert.match(
  executableSql,
  /CREATE TABLE public\."platformBootstrapCompletions" \([\s\S]*?"bootstrapKey" character varying\(64\) NOT NULL[\s\S]*?"completedAt" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL[\s\S]*?platform-super-admin-v1/
);
assert.match(
  executableSql,
  /CREATE TABLE public\."platformBootstrapCompletions" \([\s\S]*?"companyMasterID" bigint NOT NULL/
);
assert.match(
  executableSql,
  /userMasters_userMasterID_companyMasterId_key[\s\S]*?UNIQUE \("userMasterID", "companyMasterId"\)/
);
assert.match(
  executableSql,
  /platformBootstrapCompletions_companyMasterID_fkey/
);
assert.match(executableSql, /platformBootstrapCompletions_userMasterID_fkey/);
assert.match(
  executableSql,
  /platformBootstrapCompletions_companyMasterID_fkey[\s\S]*?ON UPDATE CASCADE ON DELETE RESTRICT/
);
assert.match(
  executableSql,
  /platformBootstrapCompletions_userMasterID_fkey[\s\S]*?ON UPDATE CASCADE ON DELETE RESTRICT/
);
assert.match(
  executableSql,
  /platformBootstrapCompletions_user_company_fkey[\s\S]*?FOREIGN KEY \("userMasterID", "companyMasterID"\) REFERENCES public\."userMasters"\("userMasterID", "companyMasterId"\) ON UPDATE CASCADE ON DELETE RESTRICT/
);

assert.deepStrictEqual(
  manifest.allowlistedMigrations.map((name) =>
    name.replace(/^migrations\//, '')
  ),
  migrationPolicy.MIGRATION_ORDER
);
assert.deepStrictEqual(
  manifest.excludedMigrations.map((name) => name.replace(/^migrations\//, '')),
  migrationPolicy.EXCLUDED_MIGRATIONS
);
assert.doesNotThrow(() =>
  migrationPolicy.assertMigrationInventory(
    migrationRoot
  )
);
assert.doesNotThrow(() =>
  migrationPolicy.assertMigrationHistory(
    migrationPolicy.MIGRATION_ORDER.map((name) => ({ name }))
  )
);
assert.throws(
  () => migrationPolicy.assertMigrationHistory([{ name: 'unrecognized.js' }]),
  /Unrecognized SequelizeMeta entries/
);
assert.strictEqual(
  migrationPolicy.MIGRATION_ORDER.includes(
    '20261121202000-add-punch-log-unique-indexes.js'
  ),
  false
);

const views = fs.readFileSync(path.join(pkg, 'sql', '06-views.sql'), 'utf8');
const executableViewNames = Array.from(
  views.matchAll(
    /^[ \t]*CREATE[ \t]+(?:OR[ \t]+REPLACE[ \t]+)?VIEW[ \t]+(?:public\.)?("(?:[^"]|"")*"|[A-Za-z_][A-Za-z0-9_$]*)/gim
  ),
  ([, identifier]) => postgresIdentifierValue(identifier)
);
assert.deepStrictEqual(
  [...executableViewNames].sort(),
  [...manifest.requiredViewNames].sort()
);

console.log('Static fresh-install package tests passed.');
