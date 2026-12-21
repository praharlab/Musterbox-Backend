# Database Reset Inventory

## Status and scope

**This is an incomplete, source-only inventory—not approval to reset data.**
No database connection was made, no environment file was read, and no
database-changing command was run. Consequently, this report cannot describe
the live PostgreSQL catalog, row counts, actual constraints, or objects created
outside the repository.

The repository contains 332 JavaScript files under `models/`, each with a
`sequelize.define(...)` occurrence. A bounded static scan found:

- 331 files contain `primaryKey: true` text; `models/shortLeave.js` does not,
  so its effective Sequelize primary key was not established. Text counts do
  not distinguish commented declarations.
- Text matches for 820 `belongsTo` and 138 `hasMany` calls across 298 files.
  These counts may include commented-out code; they are not verified active
  association counts.
- No `hasOne`, `belongsToMany`, or `through:` text was found in the scan.
- 123 model files contain `paranoid: true`.
- `utils/modelsMapping.js` maps 183 models, not all 332.

The scan did **not** produce a verified per-model list of effective table
names, primary keys, foreign keys, or active associations. Sequelize defaults,
aliases, explicit `tableName` settings, field mappings, and database-side
constraints therefore remain unresolved. The 34 files below had no association
text in the scan; that does not prove they have no database relationships:

`appVersion.js`, `authorizationCriteriaMaster.js`, `authorizationMaster.js`,
`bankMaster.js`, `biometricLogs.js`, `biometricUser.js`,
`companyDocumentType.js`, `companyRegister.js`, `companyServiceStatus.js`,
`companytypeMaster.js`, `costCenter.js`, `countrymaster.js`, `documentList.js`,
`form16.js`, `hrLeaveMaster.js`, `hrToolKit.js`, `incomeTaxSlabMaster.js`,
`letterTemplateType.js`, `mailCrons.js`, `mailTemplateType.js`,
`master_admin.js`, `moduleList.js`, `notificationCrons.js`, `operation.js`,
`orgAuthorizationType.js`, `payhead.js`, `productMaster.js`, `taxRebate.js`,
`taxStandardDeduction.js`, `tdsSection.js`, `tdsslabmaster.js`,
`tdsSubSectionCategory.js`, `test.js`, and `trackingCategoryDetails.js`.

### Classification outcome

There is **no table-by-table classification** in this report: names and
relationships for all 332 models were not verified, and classification based
only on a model filename would be speculation. For reset planning, treat every
table as **unknown and preserve it** until a complete offline schema inventory
and data-owner review establish otherwise.

| Category | Evidence and current disposition |
|---|---|
| Transactional/business data | Present throughout the application model set; individual tables were not exhaustively identified. Preserve. |
| Master/reference data | Company creation uses system and product reference data, including fixed payhead and leave IDs. Preserve. |
| System/configuration data | Includes products, forms, operations, permissions, schedules, and other setup. Preserve. |
| Authentication/authorization | `MasterAdmin`, `userMaster`, roles, user-role assignments, role permissions, and related company/subscription state participate in authentication and access. Preserve. |
| Audit/log/history | Models include paranoid records and audit fields; no exhaustive table list or retention policy was established. Preserve. |
| Unknown/potentially sensitive | Includes models and database objects not classifiable from bounded source evidence, plus externally provisioned objects. Preserve. |

### SQL, functions, views, migrations, and seeds

The repository contains function definitions in `controllers/functions.controller.js`
and view definitions in `controllers/views.controller.js`. The static scan found
five active view definitions: `userlist`, `countrylist`, `Ms_View_GetForm16`,
`Ms_View_GetMenuList`, and `ms_view_monthnamelist`. `userlist` is also defined
in `controllers/storedprocedure.controller.js`; `companylist` and
`Ms_View_EmployeeDetails` are commented out. Function/view creation is exposed
through application routes and `scripts/createDbFunctions.js`; it is not shown
as part of the `app.js` startup path. Function names observed in
`functions.controller.js` include `getCompanyCount`,
`MS_fun_getSalaryStructure`, `MS_fun_salaryFieldChildList`, `MS_fun_gradeList`,
`MS_Fun_GetSalaryMaster`, `MS_Fun_GetLeaveTypes`, `ms_fun_leaves_name`,
`ms_fun_leaves_name_auth`, `MS_Fun_GetFinYears`,
`ms_fun_getHrLeaveMonthlyTrans`, `ms_fun_leaves_attnsum`,
`MS_fun_GethrSalaryMasters`, `Ms_fun_min_to_hrs`, `Ms_fun_shiftTimes_min`,
`Ms_Fun_GetAttendanceCalc`, `Ms_fun_AddLeaveBalanceCompanyWise`,
`Ms_fun_PresendAtt_Sum_Userwise`, `MS_Fun_FullDayHalfDayCalculation`,
`ms_fun_getDayWise_attendancecalc`, and `MS_Fun_UserLeaveClosingBalance`.
Some definitions are overloaded. This is not a verified live function inventory.

Function and view SQL references include:
`companyMasters`, `gradeStructures`, `gradeSalaryStructures`, `hrSalaryFields`,
`Payheadmasters`, `hrSalaryFieldChildren`, `hrSalaryMasters`, `hrLeaveTypes`,
`hrLeaveMasters`, `userMasters`, `hrLeaveMonthlyTrans`,
`employeeJoiningDetails`, `userLeaves`, `userLeaveTransactions`,
`leaveAuthorizations`, `hrLeaveBalances`, `weekoffHolidayTrans`,
`attendanceTransactions`, `shifts`, `shiftTimes`, `countryMasters`,
`form16s`, `form16children`, and `formMasters`. SQL also creates a temporary
`temp_structure` table. These are source references, not a verified list of
live database tables.

Additional SQL/migration references include `sentimentPunchIns`, `sn_codes`,
`operations`, and `rolePermissions`, as well as PostgreSQL catalog tables.
Two migrations are present:

- `migrations/20231207075353-create-sentiment-table-migration.js` creates
  `sentimentPunchIns`, with a declared FK to `userMasters`; its down migration
  drops that table.
- `migrations/20260922000000-rename-tankhwapatra-code-to-partner-code.js`
  renames a column on `sn_codes`; its down migration reverses the rename.

Existing scripts are not general reset mechanisms:

- `scripts/cleanupTestMoods.js` deletes only `sentimentPunchIns` rows with IDs
  1 and 2. That narrow test cleanup does not establish that the table or those
  IDs are safe to clear in another environment.
- `scripts/fixOperationNames.js` updates `operations` rows named `Add`.
- `scripts/seedLocalMasterData.js` inserts placeholder payhead/leave rows and
  advances sequences; it does not delete records.
- `scripts/createDbFunctions.js` applies function definitions that include
  `DROP FUNCTION IF EXISTS`; this is DDL and is not a data reset.

`seedLocalMasterData.js` documents fixed IDs needed by company creation:
payhead IDs `1, 4, 5, 9, 12, 13, 14, 15, 16, 17, 24, 25, 34, 43, 50, 66, 67,
78, 83, 92, 96, 97, 101`, and leave IDs `1, 5, 6, 7, 9, 18, 20, 21, 22, 25,
28, 29, 30, 31, 32`. Several inserted seed names are explicitly placeholders;
do not treat the seed script as a complete authoritative restoration source.

## Required completion work

Before any reset allowlist can be approved, produce an offline schema inventory
covering every live table, column, primary/foreign key, constraint, view,
function, trigger, and dependency, then reconcile it with all model and raw-SQL
references. This report does not claim that such reconciliation is complete.
