# Fresh PostgreSQL Demo Database Blueprint

## Decision

**NO-GO: the repository does not currently demonstrate a complete, reproducible
fresh PostgreSQL initialization.** This is a source-only deployment blueprint,
not an approved schema, seed script, or claim that a database can be initialized.
The repository defines hundreds of Sequelize models but supplies only four
incremental migrations, no seeders, and no startup schema bootstrap. The
required baseline schema, complete constraints, approved reference values, and
first platform administrator still need DBA/application-owner decisions.

The target must be created empty and populated only with clean, approved demo
reference/setup data and deliberately created demo users. **Do not import or
copy old customer, employee, payroll, attendance, or other business records.**

## Scope and evidence standard

This investigation did not read `.env`, connect to PostgreSQL or SQL Server,
execute SQL, run migrations, seeders, Sequelize sync, the application or tests,
or change any source/configuration/database/AWS state. It reviewed the current
worktree, selected model definitions and application paths, all four migration
files, existing source-only reset notes, and source-defined functions/views.

The static source scan found **332 model files**, one `sequelize.define(...)`
call in each, and **4,162 explicitly declared properties** in those model
definitions. The prior bounded text scan found 958 association-call-shaped
matches; comments and inactive declarations may be included. These are counts
of source declarations, not proof of physical tables, columns, or constraints.
The per-model source files are in [`models/`](./models/).

**A complete, effective physical schema inventory is not established here.**
This report does not include a row-by-row field catalogue for all 4,162
properties; the model tables below are representative of the registration and
administrator path, not an exhaustive field-by-field catalogue.
The model catalogue must be reconciled with a schema-only export or authoritative
DBA DDL before initialization. Sequelize may infer table names, `id` and
timestamp fields, and association foreign-key attributes; model definitions can
also omit fields present in the database. Dynamic enum values and raw SQL
dependencies require separate review. Model-level `indexes` and `belongsTo`
calls do not prove that matching indexes/FKs exist in a database.

## 1. Required database-object inventory

### PostgreSQL application models

All 332 definitions under [`models/`](./models/) are potential application
tables. They span authentication/authorization, company and product setup,
HR, attendance, payroll, expenses, assets, documents, notifications, jobs,
preboarding, analytics, and other features. Which subset is required depends
on the demo workflows enabled; this repository does not provide a complete
minimal-schema profile. Do not equate every model with a table that is required
for a basic login, nor omit a model used by an enabled workflow.

For the first tenant-registration and administrator workflow, source evidence
identifies at least these model/table families:

| Purpose | Model files / source declarations | Relevant declared schema evidence |
|---|---|---|
| Company and location | [`companyMaster.js`](./models/companyMaster.js), [`companytypeMaster.js`](./models/companytypeMaster.js), [`citymaster.js`](./models/citymaster.js), [`countrymaster.js`](./models/countrymaster.js), [`branchMaster.js`](./models/branchMaster.js) | `companyMasterID` is an auto-increment integer PK; company name/address are required; status defaults to 1. Company model declares non-unique indexes for company name/type/parent. Its associations refer to city and company type; their FK columns are not explicitly declared in the attribute object. Branch has required name/code/address and status default 1, plus non-unique indexes and associations to city/company/user. |
| Tenant user and roles | [`userMaster.js`](./models/userMaster.js), [`roleMaster.js`](./models/roleMaster.js), [`userRole.js`](./models/userRole.js), [`rolePermission.js`](./models/rolePermission.js) | `userMaster` declares an auto-increment integer PK, required first name/user number/company ID/admin/createBy, `tokenVersion` integer default 0, plus nullable profile/auth fields and PostgreSQL string arrays. Role declares an enum for `roleType` and `companyAccessType`, status default 1 and paranoid deletion. User-role and role-permission declare integer PKs and non-unique indexes; association FKs are source associations, not verified DB constraints. |
| Product and tenant subscription | [`productMaster.js`](./models/productMaster.js), [`subscriptionPlan.js`](./models/subscriptionPlan.js), [`productPermission.js`](./models/productPermission.js) | Product declares integer PK, required product name/code/description and user/tracking limits/price, status default 1; its indexes are non-unique. Subscription declares integer PK, required company/product IDs, limits and dates, status default 1, with non-unique indexes and associations. Product permissions associate product/form/operation; no unique constraint is declared in the model. |
| Forms and operations | [`formMaster.js`](./models/formMaster.js), [`operation.js`](./models/operation.js) | Form declares an integer PK, nullable fields, a PostgreSQL `ARRAY(STRING)` operation field, and status default 1; a self-association adds a parent-form FK. |
| Company defaults | [`department.js`](./models/department.js), [`designation.js`](./models/designation.js), [`shift.js`](./models/shift.js), [`shiftTime.js`](./models/shiftTime.js), [`hrSalaryFields.js`](./models/hrSalaryFields.js), [`hrLeaveTypes.js`](./models/hrLeaveTypes.js), [`payhead.js`](./models/payhead.js), [`hrLeaveMaster.js`](./models/hrLeaveMaster.js) | Department/designation require tenant IDs and audit fields; shift/time and company defaults depend on associated reference rows. Salary and leave type records refer to global payhead/leave IDs. Some of these are created during registration; their global referenced rows must exist first. |
| Separate platform administrator | [`master_admin.js`](./models/master_admin.js) | `MasterAdmin` declares an auto-increment integer PK and required name, phone, email, password, status and creator fields. This is separate from the tenant `userMaster` administrator. |
| Startup schedules | [`notificationCrons.js`](./models/notificationCrons.js), [`mailCrons.js`](./models/mailCrons.js) | Production startup invokes schedule setup that reads these schedule/configuration models. The exact runtime behavior and data requirements must be verified for the selected deployment mode. |

These are **source-level definitions only**. `Sequelize.STRING` does not specify
a database-specific length in these files; omitted `allowNull`, defaults,
timestamps, and association-generated fields need ORM/version and DDL review.
Enums in model code (including role enums) and arrays need PostgreSQL type
mapping review. The schema must be compared against all model definitions and
raw SQL, not just this core-workflow list.

### Database functions, views, triggers, and extensions

[`controllers/functions.controller.js`](./controllers/functions.controller.js)
contains PostgreSQL `CREATE OR REPLACE FUNCTION` definitions and overloads.
The active definition names include:

`getCompanyCount`, `MS_fun_getSalaryStructure` (overloads),
`MS_fun_salaryFieldChildList`, `MS_fun_gradeList`, `MS_Fun_GetSalaryMaster`,
`MS_Fun_GetLeaveTypes`, `ms_fun_leaves_name`, `ms_fun_leaves_name_auth`,
`MS_Fun_GetFinYears`, `ms_fun_getHrLeaveMonthlyTrans` (overloads),
`ms_fun_leaves_attnsum`, `MS_fun_GethrSalaryMasters`, `Ms_fun_min_to_hrs`,
`Ms_fun_shiftTimes_min`, `Ms_Fun_GetAttendanceCalc`,
`Ms_fun_AddLeaveBalanceCompanyWise`, `Ms_fun_PresendAtt_Sum_Userwise`,
`MS_Fun_FullDayHalfDayCalculation`, `ms_fun_getDayWise_attendancecalc`, and
`MS_Fun_UserLeaveClosingBalance`.

These are feature-dependent, not a complete startup bootstrap. They reference
many HR/payroll/attendance tables and must be checked against the selected
schema and PostgreSQL version. [`scripts/createDbFunctions.js`](./scripts/createDbFunctions.js)
and the `/function` route apply the definitions manually; the script includes
catalog inspection and reports failures but does not make the schema complete.
Some definitions use `DROP FUNCTION IF EXISTS`; review signatures, dependent
objects, and replacement behavior before any DBA applies them.

[`controllers/views.controller.js`](./controllers/views.controller.js)
defines five active views: `userlist`, `countrylist`, `Ms_View_GetForm16`,
`Ms_View_GetMenuList`, and `ms_view_monthnamelist`. View setup is separate from
startup and the definitions drop/recreate views. `userlist` is also defined
in [`controllers/storedprocedure.controller.js`](./controllers/storedprocedure.controller.js);
the name does not make it a stored procedure. Other view text is commented out.
Review view dependencies and the duplicate definition before installation.

No source `CREATE TRIGGER` or `CREATE PROCEDURE` declaration was found in the
reviewed `.js`/`.sql` scan. Application cron jobs are not database triggers.
No `CREATE EXTENSION` declaration was found in that scan. **No extension is
identified as a repository-declared prerequisite**; confirm required extensions
against all SQL and DBA-provisioned objects before deployment.

### Startup and feature dependency boundary

[`app.js`](./app.js) authenticates to PostgreSQL before opening its listener.
It does not run migrations, `sequelize.sync()`, seeders, function installation,
or view installation at startup. Successful authentication therefore proves
connectivity/credentials only; it does not prove that required tables or
feature objects exist. In production, notification/mail scheduling is invoked
after the listener starts and can require schedule tables.

Company registration and tenant-admin creation in
[`registration.controller.js`](./controllers/registration.controller.js)
requires a configured, active product with valid limits, active product
permissions, active associated forms/operations, and a valid city. It creates
the tenant subscription, roles/permissions, tenant user, branch, department,
designation, shift and related defaults. Public job application workflows
add separate requirements, including an active posting and an active branch
for the same company. Payroll, leave, attendance, and other workflows add
their own models, functions, views, and reference rows; select these before
designing a minimum schema.

## 2. Existing migration classification

The migration directory contains only these four incremental files. None
creates a complete application baseline.

| Migration | Classification | Evidence and DBA action |
|---|---|---|
| [`20231207075353-create-sentiment-table-migration.js`](./migrations/20231207075353-create-sentiment-table-migration.js) | **PostgreSQL-compatible syntax; incomplete / conditional** | Creates `sentimentPunchIns` with a Sequelize ENUM, timestamps, soft-delete field, and an FK to `userMasters.userMasterID`. It assumes the user table exists and the enum values from `utils/dbUtils` are suitable. Review naming/type compatibility against the chosen baseline. |
| [`20260922000000-rename-tankhwapatra-code-to-partner-code.js`](./migrations/20260922000000-rename-tankhwapatra-code-to-partner-code.js) | **PostgreSQL-compatible operation; conditional / DBA review** | Renames a column on `sn_codes`. It assumes that table and old column exist and that the migration has not already been applied. This is not a fresh-baseline migration. |
| [`20261121180000-add-user-token-version.js`](./migrations/20261121180000-add-user-token-version.js) | **PostgreSQL-compatible operation; conditional / DBA review** | Adds `userMasters.tokenVersion` with default 0. The current model already declares this field. Do not apply if the baseline already includes it; migration history and catalog must be reconciled. |
| [`20261121202000-add-punch-log-unique-indexes.js`](./migrations/20261121202000-add-punch-log-unique-indexes.js) | **SQL Server-specific; incompatible with PostgreSQL initialization** | Uses `[dbo]`, `sys.indexes`, `OBJECT_ID`, `THROW`, SQL Server filtered-index syntax, and the external `DynamicAutoloomsPunchLog` / `AaryavartPunchLog` tables. **Do not apply to PostgreSQL.** It belongs to the SQL Server punch-log integration and requires its own approved migration path. |

The migration environment in [`config/config.js`](./config/config.js) only
declares a development configuration and depends on injected database
environment variables. There is no repository-provided production migration
baseline or seeder directory. Do not infer safety from filenames or run the
three PostgreSQL-compatible migrations against an empty database without a
baseline and migration-history review.

## 3. Minimum clean demo seed checklist

This is a checklist of source dependencies, **not an authoritative seed
dataset**. IDs and values need application-owner/DBA approval; do not copy old
business data.

1. **Global location/company-type references:** create approved active country,
   state/district/city rows and an active company type. Registration receives a
   city ID and hardcodes `companyTypeid = 5`; the existence and meaning of
   company-type ID 5 must be confirmed.
2. **Product and permissions:** configure
   `MUSTERBOX_DEFAULT_PRODUCT_MASTER_ID` to an existing active `ProductMaster`
   row with valid non-negative limits. Create the required active
   `ProductPermission` rows and active `FormMaster` / `Operation` rows. The
   registration validator requires usable active permissions and active
   default-right forms for the Employee role. Do not assume product ID 1 is
   the intended demo product. `MUSTERBOX_PRODUCTS_WITHOUT_SALARY` affects
   which salary defaults are created.
3. **Global payhead and leave references:** tenant registration references
   payhead IDs `[17, 16, 1, 43, 9, 50, 24, 34, 78, 83]` and leave IDs
   `[1, 5, 6, 9, 7, 18, 20, 21, 22]`. The alternate company-master creation
   path references a broader payhead set
   `[1, 4, 5, 9, 12, 13, 14, 15, 16, 17, 24, 25, 34, 43, 50, 66, 67, 78, 83,
   92, 96, 97, 101]` and leave set
   `[1, 5, 6, 7, 9, 18, 20, 21, 22, 25, 28, 29, 30, 31, 32]`. The exact
   master-row meanings, sides, statutory applicability, and suitability for a
   demo must be approved. [`seedLocalMasterData.js`](./scripts/seedLocalMasterData.js)
   inserts only a subset with explicit placeholder names and is not an
   authoritative or complete seed; **do not run it as a production/demo seed**.
4. **Tenant administrator:** use the supported registration flow only after
   its required product and reference records are ready. It creates a tenant
   `userMaster` administrator and company defaults. It also hardcodes
   `createBy = 4`; confirm whether this is an FK, audit convention, or invalid
   assumption in the baseline, and remove/replace that dependency through an
   approved implementation path before relying on registration.
5. **Platform administrator:** create a separate `MasterAdmin` account through
   a controlled bootstrap procedure with an approved one-time password/hash
   process. The normal `/masterAdmin/v1/add` route is token-protected, so it
   cannot create the first platform administrator without an existing one.
   Never place a plaintext password or production credential in this report
   or source tree.
6. **Optional workflow fixtures:** only if the demo includes them, create
   synthetic job posting/branch data, preboarding reference records, and
   feature-specific schedule/configuration. Use clearly synthetic identities
   and values. Do not load old employee, payroll, attendance, or application
   records.

## 4. Unresolved dependencies and hardcoded IDs

- `registration.controller.js`: `companyTypeid = 5` and `createBy = 4`.
  The creator ID may not exist and its FK semantics are unverified.
- Product configuration requires a chosen `MUSTERBOX_DEFAULT_PRODUCT_MASTER_ID`
  and matching active product permissions/forms/operations.
- The company-master path depends on the larger fixed payhead/leave ID sets
  above; the local seed script does not fill all required payhead IDs.
- `userExpense.controller.js` hardcodes company ID 28 for an ERP sync. Keep
  ERP/MSSQL integration disabled or explicitly approved and isolated; do not
  create a demo company with that ID to satisfy it.
- Other user/company-specific logic has fixed IDs (including user 1486/company
  3 and company-specific rules around IDs 277, 298, and 300, as recorded in
  existing source audit notes). These are not demo seed requirements and need
  owner review before enabling the related workflows.
- Biometric configuration and ERP integration use SQL Server through the
  `mssql` driver. The punch log tables `DynamicAutoloomsPunchLog` and
  `AaryavartPunchLog`, plus the `SoftechAttendance` database/table setup, are
  SQL Server objects, not PostgreSQL objects.
- Functions/views reference broad HR, payroll, attendance, and reference
  tables. Some database objects may be provisioned outside this repository.
  Their exact signatures, grants, dependencies, and live existence are
  unverified.
- No complete FK/unique-constraint inventory, schema dependency graph, cycle
  analysis, canonical reference dataset, or external-object list is present.
  Model associations/index declarations are insufficient evidence of the
  actual PostgreSQL catalog.
- Local uploads, SMTP, Firebase, biometric APIs, and other external services
  are feature-specific and are not database seed substitutes. ERP and other
  SQL Server-backed workflows must not be enabled by accident.

## 5. Proposed safe initialization sequence

This is a review sequence, not executable SQL:

1. Select the exact demo workflows and create a feature-to-model/function/view
   dependency list. Confirm an empty, dedicated demo database identity and
   supported PostgreSQL version, port, TLS policy, role grants, and backup
   plan with the DBA.
2. Produce an offline schema catalogue from all 332 model files and raw SQL,
   including effective table/column names, types, nullability, defaults,
   primary/foreign keys, unique constraints, indexes, enums, and dependencies.
   Reconcile it with approved application-version DDL. Resolve model conflicts,
   implicit columns, and out-of-repository database objects.
3. Have the DBA prepare and review a complete PostgreSQL baseline schema for
   the selected release and workflows. This repository does not provide that
   baseline. Do not use `sequelize.sync()` as a substitute.
4. Review migration history against that baseline. Consider only the three
   PostgreSQL-compatible migrations when their preconditions are satisfied;
   never include the SQL Server punch-index migration in PostgreSQL execution.
5. Review and install only the required PostgreSQL functions/views after their
   dependent tables exist. Resolve duplicate view definitions and review every
   `DROP ... IF EXISTS` statement before application.
6. Insert only approved, clean global reference/product/permission rows. Verify
   all hardcoded IDs and sequences without copying business records. Bootstrap
   the platform administrator through a separately approved secure process.
7. Create the tenant and tenant administrator through the approved registration
   path, or a reviewed one-time demo provisioning procedure. Create only
   synthetic workflow fixtures required for the chosen demo.
8. Validate schema constraints, grants, object signatures, startup schedule
   behavior, and selected workflows against a disposable clean database before
   calling the database demo-ready. Keep SQL Server integrations disabled
   unless separately approved.

## 6. DBA sign-off checklist

- [ ] Database is new, dedicated, and verified to contain no imported old
  customer/employee/payroll/attendance/business records.
- [ ] PostgreSQL version, role ownership, least-privilege grants, port, TLS,
  backup/recovery, and network access are approved.
- [ ] Complete baseline DDL and all 332 model definitions/raw SQL have been
  reconciled; actual columns, PK/FK/unique constraints, indexes, defaults,
  enums, and timestamp/soft-delete behavior are documented.
- [ ] Required application schema is complete for the selected workflows;
  no reliance on automatic Sequelize sync is assumed.
- [ ] The four migrations are reconciled with the schema/history; the
  SQL Server-specific migration is excluded.
- [ ] Required function/view definitions are reviewed for signatures,
  dependencies, duplicate definitions, grants, and destructive drops.
- [ ] No PostgreSQL extension is assumed without an identified application
  dependency and DBA approval.
- [ ] Clean city/company-type/product/permission/form/operation/payhead/leave
  reference records are approved; IDs 5, 4, and all referenced global IDs are
  resolved.
- [ ] A separate, secure platform `MasterAdmin` bootstrap and tenant Admin
  creation procedure are approved.
- [ ] ERP, biometric, and other SQL Server dependencies are disabled or
  separately isolated and approved; production hardcoded company IDs are not
  used as demo seed data.
- [ ] Only synthetic demo fixtures are loaded; smoke tests cover the selected
  workflows and readiness behavior.

## 7. Files inspected and limitations

In addition to the files linked above, the investigation inspected
[`app.js`](./app.js), [`config/database.js`](./config/database.js),
[`config/config.js`](./config/config.js), [`config/productConfiguration.js`](./config/productConfiguration.js),
[`cron.js`](./cron.js), [`controllers/masteradmin.controller.js`](./controllers/masteradmin.controller.js),
[`routes/masteradmin.router.js`](./routes/masteradmin.router.js),
[`controllers/punchInOutNotificationSchedule.controller.js`](./controllers/punchInOutNotificationSchedule.controller.js),
[`controllers/autoMailSchedule.controller.js`](./controllers/autoMailSchedule.controller.js),
[`controllers/biometricconfigurationdb.controller.js`](./controllers/biometricconfigurationdb.controller.js),
[`utils/dbUtils.js`](./utils/dbUtils.js), and the complete four-file
[`migrations/`](./migrations/) directory. All 332 filenames under
[`models/`](./models/) were enumerated; selected core model definitions were
read directly. Existing [`DATABASE_RESET_INVENTORY.md`](./DATABASE_RESET_INVENTORY.md)
and [`DATABASE_RESET_PLAN.md`](./DATABASE_RESET_PLAN.md) were read as
pre-existing, explicitly incomplete source-only notes and were not changed.
No `seeders/` files were found.

This report does not establish a live PostgreSQL catalog, prove that all
functions/views compile against a fresh schema, resolve every dynamic model or
raw SQL reference, or provide verified seed values. A DBA must confirm those
items from reviewed DDL/schema metadata and application owners before any
initialization. No tests or database actions were run.

### Repository state at completion

Branch and HEAD are reported in the completion message. The worktree was
already dirty before this report was created; its pre-existing changes and
untracked files were left untouched. This report is the only file created for
this blueprint task.
