# Musterbox Phase 3C — Minimum Production Master-Data Baseline Design

## Scope and evidence rules

This is a static, read-only design for a fresh PostgreSQL installation. It uses
the Phase 3 audit, decision sheet, Phase 3B investigation, current backend and
frontend source, and the schema-only PostgreSQL package. No database or
environment secrets were inspected; no SQL, migrations, application, or seed
scripts were run. This document proposes no seed script and authorizes no
production values.

Materials reviewed: [Phase 3 master-data audit](MUSTERBOX_PHASE3_MASTER_DATA_AUDIT.md),
[Phase 3 reference-data decision sheet](MUSTERBOX_PHASE3_REFERENCE_DATA_DECISION_SHEET.md),
[Phase 3B existing-master meanings](MUSTERBOX_PHASE3B_EXISTING_MASTER_MEANINGS.md),
and [fresh-install reference-data requirements](database/postgresql/fresh-install/docs/CLEAN_REFERENCE_DATA_REQUIREMENTS.md).

The package SQL defines schema, keys, and constraints, but does not provide
approved master rows. The historical dump reviewed in Phase 3B is dated
2025-08-16 and its target identity is unverified. Therefore:

- **Verified** means the current source or packaged schema establishes the
  behavior, row shape, or relationship. It does not claim that a row exists in
  a target database.
- **Historical development-dump candidate** means a value was present in the
  reviewed historical snapshot. It is not a production-approved value.
- **Owner decision required** means the code needs a value or policy, but
  current source does not establish an authoritative production choice.

Every historical candidate below still requires confirmation before use.
`createBy` is a required column on many masters; this design does not infer a
valid creator ID or assume it is a foreign key.

## End-to-end baseline distinction

The registration handler creates the company, first `UserMaster`, active
subscription, company-scoped Admin and Employee roles, Admin `UserRole`, and
other company-scoped setup rows in one transaction
([registration.controller.js:573-616, 630-735, 776-892](controllers/registration.controller.js#L573)).
These transaction-created rows are not pre-seeded master data.

For the transaction to complete against an empty reference schema, the
hard-coded company type, configured product, ten payheads, and nine leave
masters must exist. A submitted non-null city ID must also resolve. The handler
does not fail solely because there are no active product permissions or
matching forms; it warns and can create roles with no rights. Thus “registration
commits” and “the new admin has useful authorized access” are separate
readiness criteria.

For company type, payhead, leave, and location masters, `status = 1` is the
recommended clean-reference baseline, but registration does not filter those
rows by status; for company type and a submitted city it enforces existence
through foreign keys. Product status and limits, by contrast, are explicitly
validated.

## Proposed records and dependencies

### Company type

| Table / primary key | Candidate and minimum record | Required for | Evidence, source, and dependencies |
|---|---|---|---|
| `companyTypes.companyTypeID` (integer PK) | `companyTypeID = 5`. Historical candidate: `companyTypename = General`, `status = 1`. Required non-null fields also include `createBy` and timestamps. | **Required** for first-company registration: registration hardcodes `companyTypeid = 5`. | **Verified:** [registration.controller.js:614-646](controllers/registration.controller.js#L614), [companytypeMaster.js:5-30](models/companytypeMaster.js#L5), package schema [02-tables-and-sequences.sql:4009-4022](database/postgresql/fresh-install/sql/02-tables-and-sequences.sql#L4009), FK [04-foreign-keys-and-indexes.sql:3410-3414](database/postgresql/fresh-install/sql/04-foreign-keys-and-indexes.sql#L3410). **Historical development-dump candidate:** `General` at ID 5 ([Phase 3B:90-97](MUSTERBOX_PHASE3B_EXISTING_MASTER_MEANINGS.md#L90)). **Owner decision required:** confirm meaning, name, active status, and creator metadata. Missing ID 5 violates `companyMasters.companyTypeid → companyTypes.companyTypeID`. Code does not check the company-type status. |

### Product and permission-bearing access

| Table / primary key | Candidate and minimum record | Required for | Evidence, source, and dependencies |
|---|---|---|---|
| `productMasters.productMasterID` (integer PK) | One row matching `MUSTERBOX_DEFAULT_PRODUCT_MASTER_ID`. Historical candidate ID 1: `Tankhwa Patra`, code `01`, description `basic plan`, `totalUser = 2500`, `totalTracking = 2500`, `productPrice = 100`, `status = 1`. Required fields include the product name/code/description, limits, price, `createBy`, and timestamps. | **Required** for first-company registration and login subscription. The configured ID must be a positive safe integer; the row must be active and both limits non-negative safe integers. | **Verified:** [productConfiguration.js:10-30,65-95](config/productConfiguration.js#L10), [registration.controller.js:597-603, 689-704](controllers/registration.controller.js#L597), package schema [02-tables-and-sequences.sql:14032-14050](database/postgresql/fresh-install/sql/02-tables-and-sequences.sql#L14032). The handler copies its limits into the subscription. Subscription references the product. **Historical development-dump candidate:** ID 1 and values above ([Phase 3B:99-115](MUSTERBOX_PHASE3B_EXISTING_MASTER_MEANINGS.md#L99)). **Owner decision required:** select/configure the actual product and approve identity, limits, price, and creator metadata. The configured environment value was intentionally not read. |
| `formMasters.formMasterID` (integer PK) | No exact production form IDs or names are established. Select only forms needed for the initial company-administration tasks; active forms must have `status = 1`. `defaultRight` controls whether a form can enter the Employee role. | **Optional for transaction commit; required for each permissioned UI/workflow** the company admin must use. | **Verified:** [registration.controller.js:742-765, 799-826](controllers/registration.controller.js#L742), [registrationPermissions.js:1-37](utils/registrationPermissions.js#L1), [formMaster.js:5-35](models/formMaster.js#L5). Historical catalog: 401 forms, 400 active; ID 10 was `VisitPurpose`, active but `defaultRight = false` ([Phase 3B:126-138](MUSTERBOX_PHASE3B_EXISTING_MASTER_MEANINGS.md#L126)). It is an example, not a recommended minimum. Product-permission rows reference forms; optional parent forms require their own valid row. **Owner decision required:** screen/form catalog, default-right choices, and minimum admin task coverage. |
| `operations.operationID` (integer PK) | No production operation IDs are approved. Historical product-1 mappings used IDs 2 `Create`, 3 `Edit`, 4 `View`, 5 `Delete`, 6 `Show Menu`, 8 `Download`, and 9 `Sync`. Historical ID 1 was another `Create` but inactive; ID 7 was absent. | **Optional for transaction commit if no permissions are configured; required for every permission mapping used to grant access.** | **Verified:** [registration.controller.js:742-797](controllers/registration.controller.js#L742), [registrationPermissions.js:10-35](utils/registrationPermissions.js#L10), [operation.js:5-19](models/operation.js#L5), permission-operation FK [04-foreign-keys-and-indexes.sql:8514-8518](database/postgresql/fresh-install/sql/04-foreign-keys-and-indexes.sql#L8514). **Historical development-dump candidate:** names/IDs above ([Phase 3B:118-151](MUSTERBOX_PHASE3B_EXISTING_MASTER_MEANINGS.md#L118)). Registration does not filter operation status; use of active operations is the clean-data expectation. **Owner decision required:** canonical operation IDs/names/status and the duplicate `Create` resolution. |
| `productPermissions.productPermissionID` (integer PK) | No permission IDs or rights are proposed. Create only owner-approved rows linking the selected product to approved forms and operations, with `status = 1`. | **Optional for registration commit; required for each authorized admin capability.** | **Verified:** [registration.controller.js:742-797](controllers/registration.controller.js#L742), [productPermission.js:7-43](models/productPermission.js#L7), package FKs to product, form, and operation [04-foreign-keys-and-indexes.sql:8503-8529](database/postgresql/fresh-install/sql/04-foreign-keys-and-indexes.sql#L8503). Registration intersects active product permissions with active forms to construct role rights; unmatched or absent data can leave roles without permissions. **Historical development-dump candidate:** product 1 had 931 active permission rows across 398 forms and seven operation IDs ([Phase 3B:118-132](MUSTERBOX_PHASE3B_EXISTING_MASTER_MEANINGS.md#L118)). **Do not copy the 931 rows. Owner decision required:** the narrow product permission matrix for initial tasks. |

The intended graph for any permitted Admin capability is:
`productMasters` → `productPermissions` → active `formMasters` and existing
`operations` → generated company `rolePermissions` → generated Admin
`roleMasters` → generated `userRoles`. The generated company roles and mappings
are created during registration; the master records on the left are not.
Registration copies all mapped operations for the Admin role and restricts the
Employee role to active forms with `defaultRight === true`. A permission row
may be absent without preventing registration, so the baseline must explicitly
test the chosen admin workflows rather than treating a successful signup as
proof of access.

### Payhead masters — all ten are registration blockers

Registration always inserts ten company-scoped `hrSalaryFields` rows, each
referencing a `Payheadmasters.payheadMasterId`. The mapped field-side/show
settings below describe current handler behavior only; they do not approve
payroll calculations, tax treatment, or formulas.

| `Payheadmasters.payheadMasterId` | Historical dump candidate (`payheadName` / description) | Verified source-code use | Status, dependency, and decision |
|---:|---|---|---|
| 1 | `CTC` / `Cost To Company` | Registration [registration.controller.js:79](controllers/registration.controller.js#L79); CTC use [commonUtilFunctions.js:8022-8024, 8444-8446](utils/commonUtilFunctions.js#L8022). | **Required**. Historical candidate; owner approval required for name, description, active status, tax applicability, and creator. FK from `hrSalaryFields.payheadMasterId`. |
| 9 | `TDS` / `TDS` | Registration [registration.controller.js:105](controllers/registration.controller.js#L105); salary transaction [hrSalaryTransaction.controller.js:2270-2271](controllers/hrSalaryTransaction.controller.js#L2270). | **Required**. Historical candidate; no statutory rate/treatment inferred. FK from `hrSalaryFields.payheadMasterId`. |
| 16 | `ADVANCE SALARY` / `ADVANCE SALARY` | Registration [registration.controller.js:66](controllers/registration.controller.js#L66); advance calculation [hrSalaryTransaction.controller.js:1943-1944](controllers/hrSalaryTransaction.controller.js#L1943). | **Required**. Historical candidate; owner approval required. FK from `hrSalaryFields.payheadMasterId`. |
| 17 | `COMPANY LOAN` / `COMPANY LOAN` | Registration [registration.controller.js:53](controllers/registration.controller.js#L53); loan EMI handling [hrSalaryTransaction.controller.js:1969-1970](controllers/hrSalaryTransaction.controller.js#L1969). | **Required**. Historical candidate; no loan policy inferred. FK from `hrSalaryFields.payheadMasterId`. |
| 24 | `Incentive` / `Incentive` | Registration [registration.controller.js:132](controllers/registration.controller.js#L132); incentive handling [hrSalaryTransaction.controller.js:1992-1993](controllers/hrSalaryTransaction.controller.js#L1992). | **Required**. Historical candidate; owner approval required. FK from `hrSalaryFields.payheadMasterId`. |
| 34 | `Employee Penalty` / `Employee Contribution penalty add or deduct` | Registration [registration.controller.js:145](controllers/registration.controller.js#L145); penalty handling [hrSalaryTransaction.controller.js:2174-2175](controllers/hrSalaryTransaction.controller.js#L2174). | **Required**. Historical candidate; wording is ambiguous and add/deduct policy is not established. FK from `hrSalaryFields.payheadMasterId`. |
| 43 | `OVERTIME` / `OVERTIME` | Registration [registration.controller.js:92](controllers/registration.controller.js#L92); overtime handling [hrSalaryTransaction.controller.js:2309-2310](controllers/hrSalaryTransaction.controller.js#L2309). | **Required**. Historical candidate; no overtime formula or policy inferred. FK from `hrSalaryFields.payheadMasterId`. |
| 50 | `GROSS` / `GROSS` | Registration [registration.controller.js:118](controllers/registration.controller.js#L118); gross use [commonUtilFunctions.js:8029-8031, 8459](utils/commonUtilFunctions.js#L8029). | **Required**. Historical candidate; owner approval required. FK from `hrSalaryFields.payheadMasterId`. |
| 78 | `Attendance Penalty` / `Attendance Penalty` | Registration [registration.controller.js:158](controllers/registration.controller.js#L158); attendance penalty calculation [hrSalaryTransaction.controller.js:2412-2413](controllers/hrSalaryTransaction.controller.js#L2412). | **Required**. Historical candidate; no penalty policy inferred. FK from `hrSalaryFields.payheadMasterId`. |
| 83 | `GRATUITY` / `GRATUITY` | Registration [registration.controller.js:171](controllers/registration.controller.js#L171); gratuity branch [commonUtilFunctions.js:19395-19397](utils/commonUtilFunctions.js#L19395). | **Required**. Historical candidate; code label does not establish legal treatment, eligibility, or formula. FK from `hrSalaryFields.payheadMasterId`. |

Verified table shape is defined in [payhead.js:5-40](models/payhead.js#L5)
and [02-tables-and-sequences.sql:717-732](database/postgresql/fresh-install/sql/02-tables-and-sequences.sql#L717);
the FK is [04-foreign-keys-and-indexes.sql:6655-6659](database/postgresql/fresh-install/sql/04-foreign-keys-and-indexes.sql#L6655).
The historical snapshot had these rows active with `taxApplicability = NA`
([Phase 3B:33-52](MUSTERBOX_PHASE3B_EXISTING_MASTER_MEANINGS.md#L33)); this is
not authority to set the production tax classification. Although product
configuration has a salary-feature helper, this registration handler still
calls `addHRSalaryFields` unconditionally
([registration.controller.js:886-891](controllers/registration.controller.js#L886)).
Missing any referenced payhead can fail the bulk insert and roll back
registration.

### Leave masters — all nine are registration blockers

Registration inserts nine company-scoped `hrLeaveTypes` rows referencing
`hrLeaveMasters.LeaveID`. The names below are historical candidates; short
codes and usage descriptions are included to identify source behavior only,
not to define a leave or attendance policy.

| `hrLeaveMasters.LeaveID` | Historical dump candidate (`LeaveName` / `LeaveDesc`) | Verified source-code use | Status, dependency, and decision |
|---:|---|---|---|
| 1 | `P` / `PRESENT` | Registration [registration.controller.js:196](controllers/registration.controller.js#L196); monthly output Present [hrLeavesMonthlyTrans.controller.js:7713-7714](controllers/hrLeavesMonthlyTrans.controller.js#L7713). | **Required**. Historical candidate; owner approval required. FK from `hrLeaveTypes.LeaveID`. |
| 5 | `A` / `ABSENT` | Registration [registration.controller.js:203](controllers/registration.controller.js#L203); monthly output Absent [hrLeavesMonthlyTrans.controller.js:7715-7716](controllers/hrLeavesMonthlyTrans.controller.js#L7715). | **Required**. Historical candidate; explicitly unresolved in package notes. FK from `hrLeaveTypes.LeaveID`. |
| 6 | `CO` / `COMP. OFF` | Registration [registration.controller.js:210](controllers/registration.controller.js#L210); comp-off balance lookup [hrLeavesMonthlyTrans.controller.js:5264](controllers/hrLeavesMonthlyTrans.controller.js#L5264). | **Required**. Historical candidate; owner must confirm meaning and reconcile legacy `Leave_Allow` behavior. FK from `hrLeaveTypes.LeaveID`. |
| 7 | `WH` / `WEEKLY HOLIDAY` | Registration [registration.controller.js:224](controllers/registration.controller.js#L224); monthly output WeekOff [hrLeavesMonthlyTrans.controller.js:7717-7718](controllers/hrLeavesMonthlyTrans.controller.js#L7717). | **Required**. Historical candidate; attendance mapping does not establish weekly-holiday policy. FK from `hrLeaveTypes.LeaveID`. |
| 9 | `PH` / `PAID HOLIDAYS` | Registration [registration.controller.js:217](controllers/registration.controller.js#L217); monthly output Holiday [hrLeavesMonthlyTrans.controller.js:7719-7720](controllers/hrLeavesMonthlyTrans.controller.js#L7719). | **Required**. Historical candidate; no holiday calendar/policy inferred. FK from `hrLeaveTypes.LeaveID`. |
| 18 | `L.W.P.` / `Leave Without Pay` | Registration [registration.controller.js:231-234](controllers/registration.controller.js#L231); display label use [commonUtilFunctions.js:18881-18883](utils/commonUtilFunctions.js#L18881). | **Required**. Historical candidate; explicitly unresolved in package notes. Registration sets company-specific `hrLeaveTypes.Leave_Allow = 'Y'` for this ID. FK from `hrLeaveTypes.LeaveID`. |
| 20 | `Working Hours` / `Working Hours` | Registration [registration.controller.js:239](controllers/registration.controller.js#L239); passes `showworkingminutes` [commonUtilFunctions.js:32206-32217](utils/commonUtilFunctions.js#L32206). | **Required**. Historical candidate; behavior is a value bucket, not an approved leave policy. FK from `hrLeaveTypes.LeaveID`. |
| 21 | `Overtime Hours` / `Overtime Hours` | Registration [registration.controller.js:246](controllers/registration.controller.js#L246); passes `otminutes` [commonUtilFunctions.js:32219-32230](utils/commonUtilFunctions.js#L32219). | **Required**. Historical candidate; no overtime policy inferred. FK from `hrLeaveTypes.LeaveID`. |
| 22 | `Attendance Penalty` / `Attendance Penalty` | Registration [registration.controller.js:253](controllers/registration.controller.js#L253); passes penalty minutes [commonUtilFunctions.js:32232-32243](utils/commonUtilFunctions.js#L32232). | **Required**. Historical candidate; no penalty policy inferred. FK from `hrLeaveTypes.LeaveID`. |

Verified shape is in [hrLeaveMaster.js:5-40](models/hrLeaveMaster.js#L5)
and [02-tables-and-sequences.sql:9717-9732](database/postgresql/fresh-install/sql/02-tables-and-sequences.sql#L9717);
the FK is [04-foreign-keys-and-indexes.sql:6600-6604](database/postgresql/fresh-install/sql/04-foreign-keys-and-indexes.sql#L6600).
The dump showed these IDs active with `CF_LeaveID = NULL`
([Phase 3B:65-86](MUSTERBOX_PHASE3B_EXISTING_MASTER_MEANINGS.md#L65)); this
does not approve their leave meanings or policy. Registration itself only
sets `Leave_Allow = 'Y'` for ID 18. A legacy company-master helper sets it for
ID 6 as well ([Phase 3B:84-86](MUSTERBOX_PHASE3B_EXISTING_MASTER_MEANINGS.md#L84)).
Owner approval is needed before treating either behavior as policy. Missing
any referenced leave master can fail registration.

### Company location

| Table / primary key | Candidate and minimum record | Required for | Evidence, source, and dependencies |
|---|---|---|---|
| `cityMasters.cityMasterID` (integer PK) | The submitted registration `cityMasterID`, if non-null. Historical example only: ID 30, `Addanki`, status 1. | **Conditional**: a supplied non-null city ID must exist for company/branch inserts. | **Verified:** request city is copied to company and General branch [registration.controller.js:584, 630-646, 852-859](controllers/registration.controller.js#L584); company/branch FKs [04-foreign-keys-and-indexes.sql:3399-3403, 3223-3227](database/postgresql/fresh-install/sql/04-foreign-keys-and-indexes.sql#L3399), city-to-state FK [04-foreign-keys-and-indexes.sql:3300-3304](database/postgresql/fresh-install/sql/04-foreign-keys-and-indexes.sql#L3300). **Historical development-dump candidate:** ID 30 ([Phase 3B:173-184](MUSTERBOX_PHASE3B_EXISTING_MASTER_MEANINGS.md#L173)). **Owner decision required:** choose a real approved location or authorize explicitly synthetic demo location data. |
| `stateMasters.stateMasterID` (integer PK) | No required ID is hardcoded. Historical example: ID 1681, `Andhra Pradesh`, code `AP`, country ID 103. | **Workflow/reference data** for a coherent city hierarchy; not a direct registration lookup. | **Verified:** model relationship [statemaster.js:6-44](models/statemaster.js#L6); state-to-country FK [04-foreign-keys-and-indexes.sql:9471-9475](database/postgresql/fresh-install/sql/04-foreign-keys-and-indexes.sql#L9471). **Historical development-dump candidate:** [Phase 3B:173-184](MUSTERBOX_PHASE3B_EXISTING_MASTER_MEANINGS.md#L173). If `cityMasters.stateMasterID` is non-null, its state must exist. Owner approves jurisdiction and creator metadata. |
| `countryMasters.countryMasterID` (integer PK) | No required ID is hardcoded. Historical example: ID 103, `India`, code `91`. | **Workflow/reference data** for a coherent hierarchy; not a direct registration lookup. | **Verified:** model [countrymaster.js:5-15](models/countrymaster.js#L5); the parent link is defined by [04-foreign-keys-and-indexes.sql:9471-9475](database/postgresql/fresh-install/sql/04-foreign-keys-and-indexes.sql#L9471). **Historical development-dump candidate:** [Phase 3B:173-184](MUSTERBOX_PHASE3B_EXISTING_MASTER_MEANINGS.md#L173). Required as the parent if the selected state has non-null `countryMasterID`. Owner approves country and creator metadata. |

For a complete location reference chain, initialize the approved
country → state → city records with their parent FKs and active status. The
historical India / Andhra Pradesh / Addanki chain is evidence only, not a
recommended default. A nullable city can be omitted at the schema level, but
the registration UI/request should provide an approved active city if the
workflow requires a selected location; current registration only checks the
city FK, not its status. The frontend master screens display API values;
they do not define approved names or IDs (see the Phase 3B frontend references
for payhead and leave lists at [Phase 3B:154-160](MUSTERBOX_PHASE3B_EXISTING_MASTER_MEANINGS.md#L154)).

### First company admin login and initial access

These are created by registration, not platform reference rows:

| Table / primary key | Minimum generated row/value | Required for | Evidence and dependencies |
|---|---|---|---|
| `companyMasters.companyMasterID` (integer PK) | Company payload; company type 5; submitted city if any; company status defaults active. `createBy` is first null and updated to the generated user ID within the transaction. | **Required** for registration and login. | [registration.controller.js:630-680](controllers/registration.controller.js#L630); company type/city FKs above. Company row is created before user and linked after user creation. |
| `userMasters.userMasterID` (integer PK) | Registration creates the first user with submitted `userNumber`, password hash, company ID, `admin = 0`, and status default 1. Login input is phone/userNumber plus password. | **Required** for first company-user login. | [registration.controller.js:651-688](controllers/registration.controller.js#L651); [userMaster.js:12-100](models/userMaster.js#L12); login [auth.controller.js:64-109, 134-180](controllers/auth.controller.js#L64). Login also requires active company and a current active subscription. The generated user is associated with the Admin role below. |
| `companySubscriptions.companyPlanMasterID` (integer PK) | Registration creates a subscription using selected product limits and a start date now / end date one year later. | **Required** for the first login path used by `admin = 0`. | [registration.controller.js:689-704](controllers/registration.controller.js#L689), [subscriptionPlan.js:7-22](models/subscriptionPlan.js#L7), [auth.controller.js:134-152](controllers/auth.controller.js#L134). Login filters for subscription status 1 and a date range covering the current date. Product FK points to `productMasters`; company FK points to `companyMasters`. |
| `roleMasters.roleMasterID` (integer PK) | Registration creates company-scoped `Admin` and `Employee` roles. | **Required** for initial role/access configuration; not pre-seeded. | [registration.controller.js:776-826](controllers/registration.controller.js#L776), [roleMaster.js:7-34](models/roleMaster.js#L7); forms/permissions determine generated rights. |
| `userRoles.userRoleID` (integer PK) | Registration associates the first user with the new Admin role. | **Required** for the Admin role association; not pre-seeded. | [registration.controller.js:829-839](controllers/registration.controller.js#L829), [userRole.js:7-31](models/userRole.js#L7). Depends on the just-created user and role. |
| `rolePermissions.rolePermissionID` (integer PK) | Registration generates role rights from the product-permission/form intersection. | **Optional for login and registration commit; required for any admin feature guarded by permissions.** | [registration.controller.js:742-797, 799-826](controllers/registration.controller.js#L742), [rolePermission.js:7-25](models/rolePermission.js#L7), [registrationPermissions.js:1-37](utils/registrationPermissions.js#L1). Depends on generated role plus approved forms and operations. No product permissions/forms can result in zero rights without blocking registration. |

The `/auth/v1/login` route authenticates by user number and password. With
registration's `admin = 0`, this user takes the company/subscription login
branch (not the special `admin` 2/3/4 branch), so a valid password alone is not
enough: the company must be active and have a status-1 subscription whose date
range is current. The role assignment calls the role `Admin`, but the exact
minimum permission set for the admin's required screens is not established by
code and must be approved and verified as an access workflow. Do not change
the generated user type or pre-seed duplicate users as a workaround.

## Separate platform MasterAdmin bootstrap

| Table / primary key | Candidate and minimum record | Required for | Evidence, source, and dependencies |
|---|---|---|---|
| `MasterAdmins.adminid` (integer PK) | No person, email, password, or fixed ID is proposed. A controlled first-admin record must provide non-empty first name, last name, phone, email, a securely provisioned password hash, `status = 1`, required `createBy`, and timestamps. | **Not required** for first-company registration or company-user login. **Required** for platform MasterAdmin login and protected platform-admin functions. | **Verified:** schema [02-tables-and-sequences.sql:219-235](database/postgresql/fresh-install/sql/02-tables-and-sequences.sql#L219), model [master_admin.js:4-45](models/master_admin.js#L4), login status/hash check [masteradmin.controller.js:53-99](controllers/masteradmin.controller.js#L53). The ordinary add endpoint sets creator from the authenticated admin; its route is protected by [masterAdminToken.js:4-37](middleware/masterAdminToken.js#L4), so it cannot bootstrap the first admin by itself. **Owner/security decision required:** authorized identity, bootstrap mechanism, creator provenance, and credential custody. Never substitute a synthetic account or expose a hash/secret in a seed artifact. |

The Phase 3 package's clean-reference-data note calls for one controlled
platform-administrator bootstrap record, but this is operationally separate
from company registration. The code creates company `createBy` from the first
company user; it does not require a pre-existing MasterAdmin for that path.
The unresolved clean-data note's `createBy = 4` is not a registration
prerequisite and must not be used without its own FK/meaning review
([CLEAN_REFERENCE_DATA_REQUIREMENTS.md:31-38](database/postgresql/fresh-install/docs/CLEAN_REFERENCE_DATA_REQUIREMENTS.md#L31)).

## Initialization boundary

| Data group | Safe baseline treatment |
|---|---|
| Schema, PK/FK structure, generated company defaults | Already covered by the SQL package / registration flow. Do not invent extra master rows where the handler creates company-scoped data itself. |
| Country/state/city catalogs | Can be platform reference data only from an approved authoritative geographic source. The historical examples are not safe to copy by default; synthetic locations need explicit approval. |
| Operations and forms | Can be platform-owned reference catalogs after product/UX owners approve their stable names, IDs, and meaning. The historical operation conflict and form rights prevent assuming snapshot rows are approved. |
| Product and product permissions | Product identity/limits/price are commercial decisions; permission mappings are security policy. Require product and access-owner approval. Use only a minimum reviewed permission set, never all 931 historical rows by default. |
| Company type 5 | Hardcoded dependency, but its meaning/name is a business decision. Historical `General` is a candidate only. |
| Payheads and leave masters | Required IDs are source-code dependencies, but labels, tax treatment, leave meaning, status, and creator metadata require HR/payroll/business-owner approval. No payroll formulas, statutory treatment, eligibility, accrual, or leave policy is inferred here. |
| MasterAdmin | Privileged identity/bootstrap. Not ordinary reference data; requires explicit owner/security approval and a controlled credential procedure. |

The PostgreSQL clean-reference-data document lists categories but supplies no
values ([CLEAN_REFERENCE_DATA_REQUIREMENTS.md:1-37](database/postgresql/fresh-install/docs/CLEAN_REFERENCE_DATA_REQUIREMENTS.md#L1)).
The frontend payhead and leave list components render API result fields rather
than supplying canonical data; their visible labels are not seed authority
([ListpayheadmasterComponent:25-28,105-109](../Musterbox-FrontEnd/src/app/views/app/superadminmenus/payheadmaster/listpayheadmaster/listpayheadmaster.component.ts#L25),
[ListLeaveMasterComponent:5-15,103-108](../Musterbox-FrontEnd/src/app/views/app/superadminmenus/LeaveMaster/list-leave-master/list-leave-master.component.ts#L5)).

## A. Minimum records required to register the first company

1. One `companyTypes` row with `companyTypeID = 5`; `status = 1` is the clean
   baseline, although registration only requires the row to satisfy the FK.
   The name and business meaning still need approval.
2. One active `productMasters` row matching the approved positive
   `MUSTERBOX_DEFAULT_PRODUCT_MASTER_ID`, with valid non-negative limits and
   approved product metadata.
3. Ten `Payheadmasters` rows: IDs
   `1, 9, 16, 17, 24, 34, 43, 50, 78, 83`.
4. Nine `hrLeaveMasters` rows: IDs
   `1, 5, 6, 7, 9, 18, 20, 21, 22`.
5. A `cityMasters` row if registration submits a non-null city ID; for a
   coherent location catalogue, include its approved state and country
   ancestors.

Product permission, form, and operation rows are not strict transaction
blockers in current code. They are required before promising usable
permission-protected admin workflows.

## B. Minimum records required for first admin login

No separate admin account needs to be seeded. Registration creates the company
and first user, hashes the submitted password, creates its one-year
subscription, and links that user to the generated company Admin role. Login
requires a status-1 user, correct user number/password, active company, and a
current status-1 subscription. The product row is therefore also a login
prerequisite. For actual initial administration, the owner-approved
ProductPermission → FormMaster → Operation set must grant the required
capabilities; without it, signup can succeed with no useful rights.

## C. Additional records required for core HRMS workflows

- The registration-required payhead and leave master records listed above
  make its initial company salary-field and leave-type inserts possible.
- Before processing payroll, owners must approve payhead semantics,
  tax/statutory handling, formulas, salary-field configuration, rounding, and
  applicable jurisdiction. The labels and code branches are not enough to
  derive these rules.
- Before operational leave/attendance workflows, owners must approve leave
  meaning, eligibility, accrual/limits, holidays, `Leave_Allow` behavior, and
  attendance/working-hour/penalty treatment. In particular, resolve the
  ID 6-versus-18 `Leave_Allow` discrepancy and the unresolved IDs 5 and 18.
- For each HRMS screen or operation enabled for a company, approve the
  smallest matching form/operation permission set. Add further records only
  for explicitly selected workflows, not by copying the historical catalog.
- Initialize the selected company's approved location hierarchy if the
  workflow requires location selection.

## D. Decisions that genuinely require owner approval

1. Confirm production meaning/name/status and creator provenance for company
   type ID 5.
2. Select the configured product ID and approve product name/code/description,
   limits, price, and creator provenance.
3. Approve an initial admin task list and its exact FormMaster, Operation, and
   ProductPermission matrix, including Employee `defaultRight` policy if
   relevant. Resolve duplicate historical `Create` operation rows. Do not
   select all 931 historical permissions.
4. Approve names/descriptions, status, creator metadata, and payroll meaning
   for each required payhead. In particular, decide ID 34's add/deduct
   semantics, the relationship of IDs 34 and 78, and ID 83's treatment.
   Separately approve tax and statutory rules; none are supplied here.
5. Approve names/descriptions and policy meaning for each required leave ID;
   decide whether historical names are relevant; resolve leave IDs 5 and 18,
   ID 6 versus ID 18 `Leave_Allow`, and the meaning of IDs 20-22.
6. Choose the company's approved country/state/city or explicitly approve
   synthetic demo locations and the city ID registration should submit.
7. Separately approve the first MasterAdmin identity, creator provenance, and
   secure bootstrap/credential custody process. This decision is not needed to
   register or log in the first company user.
8. Confirm the authoritative current master-data source. The reviewed
   development dump and its row values are historical candidates, not a
   production baseline.

## E. Recommended implementation order

1. Record the owner decisions above and an authoritative source for values;
   keep privileged bootstrap and permission decisions as explicit approvals.
2. Establish the approved geographic catalog and create the selected
   country/state/city chain if location selection is part of registration.
3. Create the approved company type 5 and product row; configure the matching
   product ID without exposing secrets.
4. Create only the approved FormMaster and Operation catalog entries needed
   for first-admin tasks, then create the selected product's minimal active
   ProductPermission mappings.
5. Create all ten payhead and nine leave-master records with approved
   metadata. Do not encode unapproved formulas or leave policy in their
   descriptions or defaults.
6. Use the normal registration flow to create the company, first user,
   subscription, roles, and company-scoped defaults; do not pre-seed
   duplicates of these generated rows.
7. Verify, in an approved test environment, company registration commit,
   login via user number/password, active subscription checks, and each
   explicitly approved Admin workflow. Treat “registration succeeded” as
   distinct from “admin access is complete.”
8. Bootstrap MasterAdmin separately using the approved secure procedure, only
   if platform administration is being brought online.
