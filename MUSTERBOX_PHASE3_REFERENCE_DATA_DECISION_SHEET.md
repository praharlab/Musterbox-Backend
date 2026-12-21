# Musterbox Phase 3 — Reference Data Decision Sheet

This sheet converts the static findings in [MUSTERBOX_PHASE3_MASTER_DATA_AUDIT.md](./MUSTERBOX_PHASE3_MASTER_DATA_AUDIT.md) into owner decisions needed before any synthetic reference data is proposed. It contains no seed values beyond IDs already hardcoded in application code. **No business meaning is inferred.**

## Registration requirements: hard blockers and conditional setup

### Payhead masters — all 10 IDs required

The registration helper inserts one `hrSalaryFields` row for each of these IDs. Their database reference is `Payheadmasters.payheadMasterId` (`integer` PK), with FK `hrSalaryFields.payheadMasterId → Payheadmasters.payheadMasterId`.

Each referenced `Payheadmasters` row must have these non-null columns:

| Exact database column | Type / constraint |
|---|---|
| `payheadMasterId` | `integer`, primary key |
| `payheadName` | `character varying(255) NOT NULL` |
| `payheadDesc` | `character varying(255) NOT NULL` |
| `status` | `integer NOT NULL`, default `1` |
| `createBy` | `bigint NOT NULL` |
| `taxApplicability` | `public.enum_Payheadmasters_taxApplicability NOT NULL`, default `NA` |
| `createdAt`, `updatedAt` | `timestamp with time zone NOT NULL` |

| Required ID | Registration source |
|---:|---|
| 1 | [registration.controller.js:79](./controllers/registration.controller.js#L79) |
| 9 | [registration.controller.js:105](./controllers/registration.controller.js#L105) |
| 16 | [registration.controller.js:66](./controllers/registration.controller.js#L66) |
| 17 | [registration.controller.js:53](./controllers/registration.controller.js#L53) |
| 24 | [registration.controller.js:132](./controllers/registration.controller.js#L132) |
| 34 | [registration.controller.js:145](./controllers/registration.controller.js#L145) |
| 43 | [registration.controller.js:92](./controllers/registration.controller.js#L92) |
| 50 | [registration.controller.js:118](./controllers/registration.controller.js#L118) |
| 78 | [registration.controller.js:158](./controllers/registration.controller.js#L158) |
| 83 | [registration.controller.js:171](./controllers/registration.controller.js#L171) |

`status = 1` is the approved clean-data expectation; registration does not filter payhead status. A missing ID causes the salary-field bulk insert to fail its FK and rolls back registration. **OWNER DECISION REQUIRED** for each ID's name, description, payroll/statutory meaning, tax applicability, active status, and approved creator metadata. Do not infer salary formulas or classifications from ID or surrounding field configuration.

Schema/model sources: [payhead.js](./models/payhead.js), [hrSalaryFields.js](./models/hrSalaryFields.js), [02-tables-and-sequences.sql:717](./database/postgresql/fresh-install/sql/02-tables-and-sequences.sql#L717), [04-foreign-keys-and-indexes.sql:6659](./database/postgresql/fresh-install/sql/04-foreign-keys-and-indexes.sql#L6659).

### Leave masters — all 9 IDs required

Registration inserts company-scoped `hrLeaveTypes` rows referencing each `hrLeaveMasters.LeaveID` through an FK.

Each referenced `hrLeaveMasters` row must have these non-null columns:

| Exact database column | Type / constraint |
|---|---|
| `LeaveID` | `integer`, primary key |
| `LeaveName` | `character varying(255) NOT NULL` |
| `LeaveDesc` | `character varying(255) NOT NULL` |
| `status` | `integer NOT NULL`, default `1` |
| `createBy` | `bigint NOT NULL` |
| `createdAt`, `updatedAt` | `timestamp with time zone NOT NULL` |

| Required ID | Registration source |
|---:|---|
| 1 | [registration.controller.js:196](./controllers/registration.controller.js#L196) |
| 5 | [registration.controller.js:203](./controllers/registration.controller.js#L203) |
| 6 | [registration.controller.js:210](./controllers/registration.controller.js#L210) |
| 7 | [registration.controller.js:224](./controllers/registration.controller.js#L224) |
| 9 | [registration.controller.js:217](./controllers/registration.controller.js#L217) |
| 18 | [registration.controller.js:231](./controllers/registration.controller.js#L231) |
| 20 | [registration.controller.js:239](./controllers/registration.controller.js#L239) |
| 21 | [registration.controller.js:246](./controllers/registration.controller.js#L246) |
| 22 | [registration.controller.js:253](./controllers/registration.controller.js#L253) |

The helper sets `hrLeaveTypes.Leave_Allow = 'Y'` for ID 18 only; that is company-specific row data, not a meaning for the master leave. **OWNER DECISION REQUIRED** for every ID's name, description, leave policy/meaning, active status, and creator metadata. IDs 5 and 18 are specifically flagged as unresolved in the package documentation. A missing master ID fails the `hrLeaveTypes` bulk insert FK and rolls back registration.

Schema/model sources: [hrLeaveMaster.js](./models/hrLeaveMaster.js), [hrLeaveTypes.js](./models/hrLeaveTypes.js), [02-tables-and-sequences.sql:9717](./database/postgresql/fresh-install/sql/02-tables-and-sequences.sql#L9717), [04-foreign-keys-and-indexes.sql:6604](./database/postgresql/fresh-install/sql/04-foreign-keys-and-indexes.sql#L6604).

### Company type ID 5

`companyTypes.companyTypeID` must equal `5`, because [registration.controller.js:614](./controllers/registration.controller.js#L614) hardcodes `companyTypeid = 5` for the new company. Required columns: `companyTypeID integer` PK, `companyTypename varchar(255) NOT NULL`, `status bigint NOT NULL`, `createBy bigint NOT NULL`, and required timestamps. The company FK is `companyMasters.companyTypeid → companyTypes.companyTypeID`.

The row's business meaning/name and creator metadata are **OWNER DECISION REQUIRED**. The clean-data documentation expects an approved active row (`status = 1`), but registration does not check status. If ID 5 is absent, company creation fails its FK and the transaction rolls back.

Sources: [companytypeMaster.js](./models/companytypeMaster.js), [companyMaster.js](./models/companyMaster.js), [02-tables-and-sequences.sql:4009](./database/postgresql/fresh-install/sql/02-tables-and-sequences.sql#L4009), [04-foreign-keys-and-indexes.sql:3414](./database/postgresql/fresh-install/sql/04-foreign-keys-and-indexes.sql#L3414).

### ProductMaster and permission dependencies

The handler requires the product ID configured as `MUSTERBOX_DEFAULT_PRODUCT_MASTER_ID`; it must parse as a positive safe integer. The actual configured value is **OWNER DECISION REQUIRED** and was not read from `.env` or any secret-bearing source. The selected `productMasters` row must exist, have `status = 1`, and have non-negative safe-integer `totalUser` and `totalTracking`; those limits are copied to the subscription.

Minimum non-null `productMasters` columns: `productMasterID integer` PK; `productName`, `productCode`, `description varchar(255)`; `totalUser`, `totalTracking`, `productPrice integer`; `status integer`; `createBy bigint`; and `createdAt`, `updatedAt timestamp with time zone`. The handler reads/validates the product in its transaction and explicitly fails before registration writes if the row is missing, inactive, or has invalid limits. **OWNER DECISION REQUIRED** for product identity/code/description, configured ID, limits, price, and creator metadata.

For permission-bearing registration, the permission prerequisites are defined by rows matching that product. They are conditional for transaction success: the handler warns/skips when there are no active permissions or no matching active forms, and can complete without rights.

- `productPermissions`: active row (`status = 1`) with matching `productMasterID`, and linked `formMasterID` and `operationID`. The three FK columns are nullable in the schema, but usable registration mappings require valid references.
- `formMasters`: matching row with `status = 1`; `defaultRight` determines whether that form is added to the Employee role. A nullable `parentFormMasterID`, if used, must reference another form.
- `operations`: referenced `operationID` must exist for generated role-permission rows. Registration does not filter operation `status`; the package's clean-data requirement expects active operation masters.

No form or operation IDs are hardcoded. **OWNER DECISION REQUIRED** for the selected product ID, permission matrix, form catalog/visibility, Employee default rights, operation IDs/names and active states. Missing permission rows or active forms do not explicitly fail registration but can leave the company roles without rights. With the package FKs installed, a non-null operation ID on a product-permission row must already reference an operation; an absent operation therefore blocks creation of that permission row, rather than producing a valid dangling permission. If a generated role-permission row nevertheless references a missing operation, its FK fails and the registration transaction rolls back.

Sources: [productConfiguration.js](./config/productConfiguration.js), [registration.controller.js:597](./controllers/registration.controller.js#L597), [registration.controller.js:742](./controllers/registration.controller.js#L742), [registration.controller.js:755](./controllers/registration.controller.js#L755), [registrationPermissions.js](./utils/registrationPermissions.js), [productMaster.js](./models/productMaster.js), [productPermission.js](./models/productPermission.js), [formMaster.js](./models/formMaster.js), [operation.js](./models/operation.js), [02-tables-and-sequences.sql:14032](./database/postgresql/fresh-install/sql/02-tables-and-sequences.sql#L14032), [04-foreign-keys-and-indexes.sql:8507](./database/postgresql/fresh-install/sql/04-foreign-keys-and-indexes.sql#L8507).

### Country, state and city

The request's `cityMasterID` is written to both the new company and its General branch. For the minimum coherent location record set:

- `countryMasters`: `countryMasterID integer` PK, `countryName varchar(255) NOT NULL`, `countryCode varchar(255) NOT NULL`, `status integer NOT NULL`, `createBy bigint NOT NULL`, timestamps.
- `stateMasters`: `stateMasterID integer` PK, `stateName varchar(255) NOT NULL`, `stateCode varchar(255) NOT NULL`, `status integer NOT NULL`, `createBy bigint NOT NULL`, nullable `countryMasterID integer`, timestamps.
- `cityMasters`: `cityMasterID integer` PK, `cityName varchar(255) NOT NULL`, `status integer NOT NULL`, `createBy bigint NOT NULL`, nullable `stateMasterID integer`, timestamps.

For a complete coherent chain, the state must reference the country and city must reference the state. Country/state IDs are not fixed by registration. **OWNER DECISION REQUIRED** for whether canonical or explicitly synthetic demo locations are allowed, their IDs/names/codes and creator metadata, and the city ID supplied to registration. Registration does not filter location status; active rows are expected for clean data. A non-null submitted city ID with no city row fails company creation's FK and rolls back. Country/state are not direct handler lookups, but invalid non-null parent references fail when those location rows are created.

Sources: [registration.controller.js:629](./controllers/registration.controller.js#L629), [registration.controller.js:859](./controllers/registration.controller.js#L859), [companyMaster.js](./models/companyMaster.js), [branchMaster.js](./models/branchMaster.js), [countrymaster.js](./models/countrymaster.js), [statemaster.js](./models/statemaster.js), [citymaster.js](./models/citymaster.js), [04-foreign-keys-and-indexes.sql:3227](./database/postgresql/fresh-install/sql/04-foreign-keys-and-indexes.sql#L3227), [04-foreign-keys-and-indexes.sql:3304](./database/postgresql/fresh-install/sql/04-foreign-keys-and-indexes.sql#L3304), [04-foreign-keys-and-indexes.sql:9475](./database/postgresql/fresh-install/sql/04-foreign-keys-and-indexes.sql#L9475).

## Optional platform Super Admin (MasterAdmin) setup

This is **not** a registration prerequisite. The platform `MasterAdmins` record is separate from `UserMaster` rows and their `createBy` values. Platform login requires an existing active MasterAdmin (`status = 1`) and valid credentials. The normal add route requires an existing active admin token, so first-admin bootstrap requires a separate owner-approved secure process. **OWNER DECISION REQUIRED** for the authorized bootstrap identity and provisioning procedure; do not substitute a synthetic admin or infer a `createBy` ID.

Source: [master_admin.js](./models/master_admin.js), [masteradmin.controller.js](./controllers/masteradmin.controller.js), [masterAdminToken.js](./middleware/masterAdminToken.js).

The PostgreSQL package is schema-only and contains no authoritative rows. The local seed script's placeholder data is not a source of business meanings for this decision sheet.

## Final decision table

| Data category | Required ID | Required fields | Source file | Business decision needed | Registration failure if missing |
|---|---|---|---|---|---|
| Payhead | `1, 9, 16, 17, 24, 34, 43, 50, 78, 83` | `payheadMasterId integer PK`; `payheadName varchar(255) NOT NULL`; `payheadDesc varchar(255) NOT NULL`; `status integer NOT NULL`; `createBy bigint NOT NULL`; `taxApplicability public.enum_Payheadmasters_taxApplicability NOT NULL`; `createdAt/updatedAt timestamp with time zone NOT NULL` | [registration.controller.js:53](./controllers/registration.controller.js#L53), [registration.controller.js:66](./controllers/registration.controller.js#L66), [registration.controller.js:79](./controllers/registration.controller.js#L79), [registration.controller.js:92](./controllers/registration.controller.js#L92), [registration.controller.js:105](./controllers/registration.controller.js#L105), [registration.controller.js:118](./controllers/registration.controller.js#L118), [registration.controller.js:132](./controllers/registration.controller.js#L132), [registration.controller.js:145](./controllers/registration.controller.js#L145), [registration.controller.js:158](./controllers/registration.controller.js#L158), [registration.controller.js:171](./controllers/registration.controller.js#L171), [payhead.js](./models/payhead.js) | **OWNER DECISION REQUIRED** for each ID: name, payroll/statutory meaning, tax applicability, active state, creator metadata | Yes — salary-field FK bulk insert rolls back if any required ID is absent |
| Leave master | `1, 5, 6, 7, 9, 18, 20, 21, 22` | `LeaveID integer PK`; `LeaveName varchar(255) NOT NULL`; `LeaveDesc varchar(255) NOT NULL`; `status integer NOT NULL`; `createBy bigint NOT NULL`; `createdAt/updatedAt timestamp with time zone NOT NULL` | [registration.controller.js:196](./controllers/registration.controller.js#L196), [registration.controller.js:203](./controllers/registration.controller.js#L203), [registration.controller.js:210](./controllers/registration.controller.js#L210), [registration.controller.js:217](./controllers/registration.controller.js#L217), [registration.controller.js:224](./controllers/registration.controller.js#L224), [registration.controller.js:231](./controllers/registration.controller.js#L231), [registration.controller.js:239](./controllers/registration.controller.js#L239), [registration.controller.js:246](./controllers/registration.controller.js#L246), [registration.controller.js:253](./controllers/registration.controller.js#L253), [hrLeaveMaster.js](./models/hrLeaveMaster.js) | **OWNER DECISION REQUIRED** for each ID: name, leave meaning/policy, active state and creator metadata; confirm ID 18 allow-flag semantics; IDs 5 and 18 are explicitly unresolved | Yes — leave-type FK bulk insert rolls back if any required ID is absent |
| Company type | `5` | `companyTypeID integer PK`; `companyTypename varchar(255) NOT NULL`; `status bigint NOT NULL`; `createBy bigint NOT NULL`; timestamps NOT NULL | [registration.controller.js:614](./controllers/registration.controller.js#L614), [companytypeMaster.js](./models/companytypeMaster.js) | **OWNER DECISION REQUIRED:** type meaning/name and creator metadata | Yes — company FK fails |
| Product master | Configured `MUSTERBOX_DEFAULT_PRODUCT_MASTER_ID` | `productMasterID integer PK`; `productName/productCode/description varchar(255) NOT NULL`; `totalUser/totalTracking/productPrice integer NOT NULL`; `status integer NOT NULL`; `createBy bigint NOT NULL`; timestamps NOT NULL | [productConfiguration.js](./config/productConfiguration.js), [productMaster.js](./models/productMaster.js) | **OWNER DECISION REQUIRED:** configured ID, product identity, non-negative limits, price, creator metadata | Yes — explicit validation or subscription FK fails |
| Product permission | Matching product; no fixed permission ID | `productPermissionID integer PK`; `productMasterID/formMasterID/operationID integer`; `status integer NOT NULL`; `createBy bigint NOT NULL`; timestamps NOT NULL | [registration.controller.js:742](./controllers/registration.controller.js#L742), [productPermission.js](./models/productPermission.js) | **OWNER DECISION REQUIRED:** product permission matrix and active rows | Not necessarily; registration can create roles with no rights |
| Form master | IDs linked from active permissions; none fixed | `formMasterID integer PK`; `status integer NOT NULL`; `createBy bigint NOT NULL`; nullable `defaultRight boolean`; nullable metadata; timestamps NOT NULL | [registration.controller.js:755](./controllers/registration.controller.js#L755), [formMaster.js](./models/formMaster.js) | **OWNER DECISION REQUIRED:** catalog, visibility and Employee default-right decisions | Not necessarily; unmatched forms are skipped; roles may lack rights |
| Operation master | IDs linked from permissions; none fixed | `operationID integer PK`; `operationName varchar(255) NOT NULL`; `status integer NOT NULL`; `createBy bigint NOT NULL`; timestamps NOT NULL | [operation.js](./models/operation.js), [rolePermission.js](./models/rolePermission.js) | **OWNER DECISION REQUIRED:** operation IDs, names, meaning and active state | Not for transaction success if omitted permissions are acceptable; required for each non-null permission-operation FK used |
| Location masters | Submitted `cityMasterID`; country/state IDs not fixed | Country: `countryMasterID integer`, `countryName/countryCode varchar(255)`, status, createBy; State: `stateMasterID integer`, `stateName/stateCode varchar(255)`, status, createBy, `countryMasterID integer`; City: `cityMasterID integer`, `cityName varchar(255)`, status, createBy, `stateMasterID integer`; required timestamps | [countrymaster.js](./models/countrymaster.js), [statemaster.js](./models/statemaster.js), [citymaster.js](./models/citymaster.js), [registration.controller.js:859](./controllers/registration.controller.js#L859) | **OWNER DECISION REQUIRED:** canonical or synthetic location policy, IDs/names/codes, city to submit, creator metadata | Yes for a supplied non-null city ID with no city row; country/state only fail if an invalid non-null FK is used |
| Platform Super Admin (optional) | No registration ID | `MasterAdmins.adminid integer PK`; first/last name, phone, email, password; `status bigint`; `createBy bigint`; timestamps | [master_admin.js](./models/master_admin.js), [masteradmin.controller.js](./controllers/masteradmin.controller.js), [masterAdminToken.js](./middleware/masterAdminToken.js) | **OWNER DECISION REQUIRED:** authorized first-admin identity and secure bootstrap procedure; not synthetic | No — not read or written by registration |
