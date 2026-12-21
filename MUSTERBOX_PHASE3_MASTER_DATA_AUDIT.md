# Musterbox Phase 3 — Reference/Master Data Readiness Audit

**Scope:** static, read-only inspection of repository source, models, SQL package, manifest and tests for `musterbox_phase2_bootstrap_test`, schema `public` (342 tables, 340 sequences, 5 views, 342 PKs, 804 FKs per supplied context). The stated empty `companyMasters`/`userMasters` are supplied task context; no database connection or SQL execution was performed. `.env` and secret values were not inspected.

## Executive finding

Registration is not ready to run against an empty reference-data schema. The handler hardcodes company type `5`, requires an active configured product, creates product-derived role permissions, and inserts company salary/leave rows using fixed payhead and leave IDs. A non-null submitted city ID also has to resolve. None of these rows are supplied by the fresh-install SQL package. The package manifest says no records are included and runtime validation is false.

The package's [clean reference-data requirements](./database/postgresql/fresh-install/docs/CLEAN_REFERENCE_DATA_REQUIREMENTS.md) and [unresolved decisions](./database/postgresql/fresh-install/docs/UNRESOLVED_DECISIONS.md) specify categories, not authoritative values. The one repository seed script is expressly local-only and uses placeholders for a different company-creation flow; it does not supply the registration payhead/leave rows or approved business meanings.

## Registration route and transaction

The route is mounted at `/registration` in [router.js](./router.js), and [registration.router.js](./routes/registration.router.js) maps `POST /v1/register` to `postRegisterCompany` in [registration.controller.js](./controllers/registration.controller.js). No route-level authentication middleware is attached there.

`postRegisterCompany` opens one Sequelize transaction before its main `try`:

1. Reads `MUSTERBOX_DEFAULT_PRODUCT_MASTER_ID` through [productConfiguration.js](./config/productConfiguration.js), then reads that `ProductMaster` **inside the transaction**. A missing, inactive, or invalid-limit product throws before registration writes.
2. Checks for an existing active user number with `UserMaster.findAll` **outside the transaction**. A match rolls back and returns the existing duplicate response. Password salt/hash generation is not a database operation.
3. Creates `companyMasters` with hardcoded `companyTypeid = 5`, `createBy = null`, and the submitted city ID; creates the first `userMasters` row with `createBy = null`; then updates the company creator to the generated user ID. All three writes use the transaction.
4. Creates the subscription using the configured product and its validated limits, within the transaction.
5. If a biometric serial is provided, checks for a duplicate with `Biometric_Integration.findOne` **outside the transaction**. A duplicate rolls back. The optional biometric insert uses the transaction.
6. Reads active `ProductPermission` rows and corresponding active `FormMaster` rows **inside the transaction**. It builds Admin and Employee role permissions from their intersection, then creates both roles, permission mappings, and the user's Admin role within the transaction. No active product permissions warns; no matching active forms warns; individual unmatched forms are skipped. These cases may leave the newly registered roles without rights. A selected operation ID with no matching `operations` row can make the permission write fail its FK.
7. Updates `LeadMaster` status/registration status using the submitted ID and transaction. The update does not require that a lead row matched.
8. Helper functions create branch and employee-branch, General department and employee-department, General designation and employee-designation, joining details, General shift/times and employee-shift, fixed salary fields, fixed leave types, incentive types, and task stages. Every helper write receives the same transaction. The company/user-dependent rows are created in this request, not pre-seeded.
9. Commits only after all writes. Any thrown setup error rolls back if the transaction is unfinished. The SQL package's initially deferred company-creator constraint checks the final `companyMasters.createBy` at commit; it rejects a still-null creator. It does not require a pre-existing platform MasterAdmin.

Relevant behavior is covered by [registration.test.js](./test/registration.test.js), which uses stubs/fake transactions and test-only values; it is not seed data and does not validate the database.

## Prerequisites

Type names below follow the canonical PostgreSQL package schema in `database/postgresql/fresh-install/sql/02-tables-and-sequences.sql`; model names are the application Sequelize definitions. Common audit columns (`createBy`, `createByIp`, timestamps) are included where they are required. No records are present in that package.

### Company type ID 5

- **Table/model:** `companyTypes` / [companytypeMaster.js](./models/companytypeMaster.js); referenced by [companyMaster.js](./models/companyMaster.js).
- **Required row shape:** `companyTypeID integer` PK; `companyTypename varchar(255) NOT NULL`; `status bigint NOT NULL`; `createBy bigint NOT NULL`; timestamps not null. Update/IP fields are nullable.
- **ID/status:** `companyTypeID = 5` is hardcoded in registration. The code does not read or filter the type's status; the clean-data document calls for an *approved active* type, so `status = 1` is the intended readiness condition, not an enforced registration predicate.
- **FK/failure:** `companyMasters.companyTypeid integer` references `companyTypes.companyTypeID` (`ON DELETE SET NULL`). Since registration supplies `5`, absence of that ID causes company creation to fail its FK and the transaction to roll back.
- **Synthetic values:** not safe to invent the type's meaning/name or creator provenance. A demo row is only reasonable after an owner approves what ID 5 represents and its metadata. No authoritative name or row exists in the repository.

### ProductMaster and `MUSTERBOX_DEFAULT_PRODUCT_MASTER_ID`

- **Table/model/config:** `productMasters` / [productMaster.js](./models/productMaster.js); ID selection and validation in [productConfiguration.js](./config/productConfiguration.js).
- **Required row shape:** `productMasterID integer` PK; `productName`, `productCode`, `description varchar(255) NOT NULL`; `totalUser`, `totalTracking`, `productPrice integer NOT NULL`; `status integer NOT NULL DEFAULT 1`; `createBy bigint NOT NULL`; timestamps not null. `createByIp`, update fields are nullable.
- **ID/status:** the environment key must be a positive safe integer. The handler requires that exact row, `status = 1`, and non-negative safe-integer `totalUser` and `totalTracking`; those two limits are copied into the subscription. No approved product ID/value is committed in source. Test value `1` and test limits `2500` are test fixtures only; do not treat them as seed authority. `MUSTERBOX_PRODUCTS_WITHOUT_SALARY` does not bypass this handler's fixed salary-field helper.
- **FK/failure:** `companySubscriptions.productMasterID` references the product. A missing/inactive/invalid product is an explicit pre-write error; later subscription FK failure also aborts the transaction. Product permissions may refer to this product.
- **Synthetic values:** only for an isolated demo after approval of the product identity, limits, price and required creator metadata. Arbitrary values are not authoritative; no product record is supplied.

### ProductPermission, FormMaster and Operation

- **Tables/models:** `productPermissions` / [productPermission.js](./models/productPermission.js); `formMasters` / [formMaster.js](./models/formMaster.js); `operations` / [operation.js](./models/operation.js); permission construction in [registrationPermissions.js](./utils/registrationPermissions.js).
- **Required row shapes:** permission `productPermissionID integer` PK, `status integer NOT NULL DEFAULT 1`, `createBy bigint NOT NULL`, nullable integer `productMasterID`, `formMasterID`, `operationID`; form `formMasterID integer` PK, `status integer NOT NULL DEFAULT 1`, `createBy bigint NOT NULL`, `defaultRight boolean` nullable and form metadata nullable; operation `operationID integer` PK, `operationName varchar(255) NOT NULL`, `status integer NOT NULL DEFAULT 1`, `createBy bigint NOT NULL`. Their timestamps are required by the package.
- **IDs/status:** no fixed form or operation IDs are hardcoded. Registration queries permission rows matching the selected product and `status = 1`, then forms matching their IDs and `status = 1`. It does **not** filter operation status; active operation rows are called for by the clean-data requirements, but only their existence is enforced by downstream FKs. Employee role rights are further limited to forms with `defaultRight === true`.
- **FK/failure:** product-permission FKs point to product, form and operation; role-permission FKs point to form, operation and the newly created role. `formMasters.parentFormMasterID` is a nullable self-FK. Missing permission rows, or no active forms, do not explicitly fail registration and can leave a company with no rights. Missing operation rows referenced by permissions that survive the product/form filters can fail `RolePermission.bulkCreate` and roll back. Permission/form relationships must therefore be owner-approved and internally consistent.
- **Synthetic values:** synthetic rows could make an isolated demo permission matrix, but not safely without approval of form visibility, default-right assignment and operation semantics. Repository tests use form `10`/operation `1` stubs, not authoritative IDs or seed records.

### Payhead IDs used by the registration salary helper

- **Table/model:** `Payheadmasters` / [payhead.js](./models/payhead.js); consumer [hrSalaryFields.js](./models/hrSalaryFields.js).
- **Required IDs:** `payheadMasterId = 1, 9, 16, 17, 24, 34, 43, 50, 78, 83` are hardcoded in `addHRSalaryFields` in [registration.controller.js](./controllers/registration.controller.js). Ten company-specific salary-field rows are always attempted.
- **Required row shape:** integer PK; `payheadName varchar(255) NOT NULL`, `payheadDesc varchar(255) NOT NULL`, `status integer NOT NULL DEFAULT 1`, `createBy bigint NOT NULL`, and `taxApplicability` enum not null with default `NA`; timestamps not null. `HRSalaryFields.payheadMasterId` is an integer FK.
- **Status/FK/failure:** code does not select or check payhead status; clean-data requirements call for approved active rows. The salary-field rows reference each ID through `hrSalaryFields_payheadMasterId_fkey`. Any absent referenced payhead causes the helper bulk write to fail and rolls back registration.
- **Synthetic values:** unsafe to guess; IDs may encode payroll/statutory meaning and affect salary behavior. The local-only [seedLocalMasterData.js](./scripts/seedLocalMasterData.js) labels its names as placeholders for `postAddCompany`; its actual row definitions do not provide these registration IDs. It is not authoritative.

### Leave-type IDs used by the registration helper

- **Table/model:** `hrLeaveMasters` / [hrLeaveMaster.js](./models/hrLeaveMaster.js); company-specific rows are [hrLeaveTypes.js](./models/hrLeaveTypes.js).
- **Required IDs:** `LeaveID = 1, 5, 6, 7, 9, 18, 20, 21, 22` are hardcoded in `addHRLeaveTypes`. ID `18` is written with `Leave_Allow = 'Y'`; the other rows leave that field to the model/database default.
- **Required master row shape:** `LeaveID integer` PK; `LeaveName`, `LeaveDesc varchar(255) NOT NULL`; `status integer NOT NULL DEFAULT 1`; `createBy bigint NOT NULL`; timestamps not null. `hrLeaveTypes.LeaveID` is a non-null integer FK to the master.
- **Status/FK/failure:** code does not check leave-master status; clean-data requirements call for approved active rows. A missing referenced ID makes the `hrLeaveTypes.bulkCreate` fail and rolls back registration. The package's unresolved-decisions doc explicitly flags leave IDs `5` and `18` for review.
- **Synthetic values:** do not guess names or policy meaning, especially for flagged IDs. The local-only seed script defines placeholder rows for other leave IDs, not this set; no authoritative values are present.

### Country, state and city

- **Tables/models:** `countryMasters` / [countrymaster.js](./models/countrymaster.js), `stateMasters` / [statemaster.js](./models/statemaster.js), `cityMasters` / [citymaster.js](./models/citymaster.js).
- **Required row shapes:** country: integer PK, `countryName` and `countryCode varchar(255) NOT NULL`, `status integer NOT NULL DEFAULT 1`, `createBy bigint NOT NULL`; state: integer PK, `stateName` and `stateCode varchar(255) NOT NULL`, status/createBy as above, nullable integer `countryMasterID`; city: integer PK, `cityName varchar(255) NOT NULL`, status/createBy as above, nullable integer `stateMasterID`. Each has required timestamps. SQL FKs link state to country and city to state, both `ON DELETE SET NULL`.
- **ID/status/use:** no country/state ID is hardcoded or directly looked up by registration. The request's `cityMasterID` is written to both company and General branch. Status is not filtered in this transaction; approved active location rows (`status = 1`) and a coherent country→state→city chain are appropriate data requirements.
- **FK/failure:** both company and branch city IDs reference `cityMasters.cityMasterID` (delete sets null). A supplied non-null ID without a city row fails company creation; a `NULL` city is schema-acceptable, but no city will be available for that registration. Country/state are not direct transaction prerequisites if the city row exists, though they are needed for meaningful location master data.
- **Synthetic values:** clearly marked fake locations can be reasonable in an isolated demo after approval; do not represent them as canonical geographic data. No authoritative location records are in the package.

### Other transaction dependencies and non-prerequisites

- `LeadMaster.update` sets status to `0` and `registrationStatus` to `Registered`, but does not check affected-row count; a missing lead row does not itself fail registration. The optional biometric lookup is not a master-data requirement; a duplicate serial causes rollback.
- The handler creates its own subscription, roles, role-permission rows, user-role, branch, department, designation, joining, shift, salary/leave company rows, incentive types and task stages. Their company/user/role FKs are satisfied by rows created earlier in this same transaction. Their external reference dependencies are the product, permissions/forms/operations, location city, payheads and leave masters detailed above.
- The user-number collision check is not transactional and only finds active user rows; it is not reference data. With the supplied empty `userMasters`, there is no existing user-number prerequisite.

## Platform MasterAdmin bootstrap — separate from UserMaster creators

- **Table/model:** `MasterAdmins` / [master_admin.js](./models/master_admin.js); package DDL in `sql/02-tables-and-sequences.sql`.
- **Required columns:** `adminid integer` PK; `first_name`, `last_name`, `phone`, `email_id`, `password varchar(255) NOT NULL`; `status bigint NOT NULL`; `createBy bigint NOT NULL`; required timestamps. Reset token and update/IP fields are nullable. No `MasterAdmins` creator FK appears in the package.
- **Active condition and route behavior:** [masteradmin.controller.js](./controllers/masteradmin.controller.js) login looks up `email_id` and accepts only `status = 1` plus a valid password hash. `/masteradmin/v1/add` is protected by [masterAdminToken.js](./middleware/masterAdminToken.js), which requires a valid token for an existing active MasterAdmin; the add handler also sets `createBy` from that existing admin. Thus the first platform admin needs a separately controlled bootstrap method/record; the protected add endpoint cannot create the first record from an empty table.
- **Registration dependency:** none. `POST /registration/v1/register` does not read or write `MasterAdmins`; its initial null creators are linked to the newly created `UserMaster` inside the transaction. The `createBy = 4` noted as unresolved in the clean-data document is not used by this registration path and must not be conflated with a platform admin ID.
- **Synthetic values:** no. This is a privileged identity and password-hash bootstrap, not demo reference data. The owner/security-approved bootstrap procedure and authorized identity are unresolved; no credentials or hashes were inspected or included.

## Readiness decision

**NO-GO** for preparing an actionable synthetic demo seed plan until the owners approve:

1. What company type ID `5` means and its approved name/status/creator metadata.
2. Which product ID is configured, and the product's approved identity, limits, price and creator metadata.
3. The form/operation catalog, active product permission matrix, Employee `defaultRight` choices and operation semantics.
4. Names and payroll/statutory meaning of all ten payheads; names/policies for all nine leave IDs, particularly IDs `5` and `18`.
5. Whether fake location rows are acceptable for this demo and the city ID to submit.
6. The privileged first-MasterAdmin bootstrap identity and secure provisioning procedure, separately from any `UserMaster.createBy` policy.
7. Whether the reported empty master tables and target SQL package schema are confirmed as the intended demo baseline; no runtime validation of the package was performed.

**Safest next action:** obtain those owner decisions and an approved synthetic-versus-authoritative data boundary, then draft a reviewed, non-executed seed-data specification. Do not seed, connect to the target database, or bootstrap a MasterAdmin until the decisions and procedure are approved.
