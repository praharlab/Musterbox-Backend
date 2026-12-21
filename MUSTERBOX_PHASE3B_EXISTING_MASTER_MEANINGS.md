# Musterbox Phase 3B — Existing Master Meanings Investigation

## Scope and evidence quality

This was a read-only review of backend source, tests, SQL/schema documentation,
and the locally available `D:\Musterbox-FrontEnd` source. No database connection
was made, no SQL was executed, `.env` or secrets were not inspected, and no
application, migration, or seed script was run.

The local `D:\postgres.sql` file identifies itself as a PostgreSQL 17.5 dump
started on 2025-08-16. Its database identity is not established, so its rows are
authoritative only for that historical snapshot, not for the requested
`musterbox_phase2_bootstrap_test` database. The repository's fresh-install SQL
and the sibling DB-reference package are schema-only; they do not supply
authoritative seed rows. The frontend master screens display API results rather
than define master data. Tests use mocks and are not seed evidence.
`scripts/seedLocalMasterData.js:5-9,62-79` explicitly calls its names
placeholders to replace from production; it does not establish these IDs'
authoritative meanings.

For rows in the large SQL dump, citations below identify the exact `COPY` table
and primary key. Absolute physical line numbers in that 7.6 GB file were not
resolved; source-code behavior is cited with exact repository line numbers.

Confidence describes support for the candidate meaning, not whether the same
row currently exists in the target database:

- **High:** snapshot name/description and source behavior agree.
- **Medium:** a snapshot label or code behavior supports the candidate, but
  canonical business rules remain unverified.
- **Low:** no supported business meaning was found.

## Payhead IDs

All ten requested IDs were present with `status = 1` and
`taxApplicability = NA` in the historical `Payheadmasters` COPY rows. Names
below are snapshot values, not verified current target values. Registration
requires these IDs in `controllers/registration.controller.js` at lines
53, 66, 79, 92, 105, 118, 132, 145, 158, and 171 respectively.

| ID | Snapshot name / description | Evidence-backed candidate meaning | Other evidence and confidence |
|---:|---|---|---|
| 1 | `CTC` / `Cost To Company` | CTC total/base | `utils/commonUtilFunctions.js:8022-8024,8444-8446` uses ID 1 as CTC. **High** |
| 9 | `TDS` / `TDS` | TDS salary calculation bucket | `controllers/hrSalaryTransaction.controller.js:2270-2271`. No rates or statutory treatment established. **High** |
| 16 | `ADVANCE SALARY` / `ADVANCE SALARY` | Advance | `controllers/hrSalaryTransaction.controller.js:1943-1944` calculates from advance data. **High** |
| 17 | `COMPANY LOAN` / `COMPANY LOAN` | Loan | `controllers/hrSalaryTransaction.controller.js:1969-1970` calculates loan EMI. **High** |
| 24 | `Incentive` / `Incentive` | Incentive | `controllers/hrSalaryTransaction.controller.js:1992-1993` processes incentive data. **High** |
| 34 | `Employee Penalty` / `Employee Contribution penalty add or deduct` | Employee penalty contribution; exact add/deduct policy is unclear | `controllers/hrSalaryTransaction.controller.js:2174-2175` processes penalty data. Description is ambiguous; no formula or policy inferred. **Medium** |
| 43 | `OVERTIME` / `OVERTIME` | Overtime | `controllers/hrSalaryTransaction.controller.js:2309-2310` processes overtime. **High** |
| 50 | `GROSS` / `GROSS` | Gross salary | `utils/commonUtilFunctions.js:8029-8031,8459` uses ID 50 as Gross. **High** |
| 78 | `Attendance Penalty` / `Attendance Penalty` | Attendance-related penalty deduction | `controllers/hrSalaryTransaction.controller.js:2412-2413` calls `penaltyDeductionCalculation` with attendance/late-early penalty data. **High** |
| 83 | `GRATUITY` / `GRATUITY` | Gratuity | `utils/commonUtilFunctions.js:19395-19397` labels the branch Gratuity and filters on ID 83. It does not define a statutory formula or eligibility. **High for label; low for legal treatment** |

The row locator for each name/description is
`D:\postgres.sql` → `COPY public."Payheadmasters"` → the stated
`payheadMasterId`. These labels and code roles do not approve payroll formulas,
statutory classifications, or production use.

## Leave IDs

All nine requested IDs were present with `status = 1` and `CF_LeaveID = NULL`
in the historical `hrLeaveMasters` COPY rows. Registration references the IDs
in `controllers/registration.controller.js` at lines 196, 203, 210, 217, 224,
231, 239, 246, and 253 respectively.

| ID | Snapshot `LeaveName` / `LeaveDesc` | Evidence-backed candidate meaning | Other evidence and confidence |
|---:|---|---|---|
| 1 | `P` / `PRESENT` | Present | Output field `Present` is sourced from Leave ID 1 in `controllers/hrLeavesMonthlyTrans.controller.js:7713-7714`. **High** |
| 5 | `A` / `ABSENT` | Absent | Output field `Absent` is sourced from Leave ID 5 in `controllers/hrLeavesMonthlyTrans.controller.js:7715-7716`. **High** |
| 6 | `CO` / `COMP. OFF` | Compensatory off | `controllers/hrLeavesMonthlyTrans.controller.js:5264` locates ID 6 for comp-off balance creation. **High** |
| 7 | `WH` / `WEEKLY HOLIDAY` | Weekly holiday / week-off bucket | Output field `WeekOff` is sourced from Leave ID 7 in `controllers/hrLeavesMonthlyTrans.controller.js:7717-7718`. **High** |
| 9 | `PH` / `PAID HOLIDAYS` | Paid holiday | Output field `Holiday` is sourced from Leave ID 9 in `controllers/hrLeavesMonthlyTrans.controller.js:7719-7720`. **High** |
| 18 | `L.W.P.` / `Leave Without Pay` | Leave without pay | `utils/commonUtilFunctions.js:18881-18883` returns the display label `L.W.P` for ID 18. **High** |
| 20 | `Working Hours` / `Working Hours` | Working-hours value bucket | `utils/commonUtilFunctions.js:32206-32217` passes `showworkingminutes` for ID 20. This supports behavior, not an approved leave policy. **Medium** |
| 21 | `Overtime Hours` / `Overtime Hours` | Overtime-hours value bucket | `utils/commonUtilFunctions.js:32219-32230` passes `otminutes` for ID 21. **Medium** |
| 22 | `Attendance Penalty` / `Attendance Penalty` | Attendance-penalty value bucket | `utils/commonUtilFunctions.js:32232-32243` passes penalty minutes for ID 22. **Medium** |

The row locator for each name/description is
`D:\postgres.sql` → `COPY public."hrLeaveMasters"` → the stated `LeaveID`.
Runtime labels differ slightly from master wording for IDs 7, 9, and 18
(`WeekOff` vs. `WEEKLY HOLIDAY`, `Holiday` vs. `PAID HOLIDAYS`, and `L.W.P`
vs. `L.W.P.`); the code does not establish that the strings must be identical.

**Related conflict:** the registration helper sets `Leave_Allow: 'Y'` only for
ID 18 (`controllers/registration.controller.js:231-234`), while the legacy
company-master helper also sets it for ID 6
(`controllers/companymaster.controller.js:528-531,550-553`). The historical
rows do not settle which tenant leave-allowance policy is intended.

## Company type ID 5

The historical `companyTypes` row with primary key `companyTypeID = 5` is
`General`, `status = 1` (`D:\postgres.sql` →
`COPY public."companyTypes"` → ID 5). Registration hardcodes
`companyTypeid = 5` in `controllers/registration.controller.js:614`.
This is **high confidence that the historical row is labelled General**, but
does not prove that `General` is the approved business meaning for the target
company.

## Product, permissions, forms, and operations

The historical dump contains one `ProductMaster` row:

| ID | Name | Code | Description | User / tracking limits | Price | Status |
|---:|---|---|---|---:|---:|---:|
| 1 | `Tankhwa Patra` | `01` | `basic plan` | 2500 / 2500 | 100 | 1 |

Its row locator is `D:\postgres.sql` → `COPY public."productMasters"` →
`productMasterID = 1`. The configured `MUSTERBOX_DEFAULT_PRODUCT_MASTER_ID`
was not inspected; `config/productConfiguration.js:25-30` reads it from the
environment. Thus ID 1 is a historical candidate only, not a confirmed
registration choice. **Confidence is high for the snapshot row values and low
for selecting it as the target's intended product.** The code's default
salary-exclusion list contains ID 9
(`config/productConfiguration.js:34-56`), but that is configuration behavior,
not evidence that a ProductMaster ID 9 exists.

Historical permission/catalog data for product 1:

- **Confidence:** high for the historical row counts and links; low for treating
  them as the approved target permission policy.
- **931 `ProductPermission` rows**, all `status = 1`, covering **398 distinct
  FormMaster IDs** and seven operation IDs.
- Mapping counts by operation: ID 2 `Create` (196), ID 3 `Edit` (172), ID 4
  `View` (369), ID 5 `Delete` (163), ID 6 `Show Menu` (27), ID 8 `Download`
  (3), and ID 9 `Sync` (1). These sum to 931. The ProductPermission COPY rows
  do not reference operation ID 1.
- **401 FormMaster rows**, 400 with `status = 1` and one with `status = 2`.
  Historical FormMaster ID 10 is `VisitPurpose`, `defaultRight = false`,
  `status = 1`, parent ID 119. Its product-1 permissions map to operation IDs
  2, 3, 4, and 5.
- Historical Operation ID 1 is `Create`, `status = 2`; ID 2 is also `Create`,
  `status = 1`. IDs 3, 4, 5, 6, 8, and 9 are respectively `Edit`, `View`,
  `Delete`, `Show Menu`, `Download`, and `Sync`, all `status = 1`. No Operation
  ID 7 row appeared in this snapshot.
  These are high-confidence mappings within the dump only; the target's
  operation names/statuses remain unverified.

Model definitions are in `models/productMaster.js:7-40`,
`models/productPermission.js:14-43`, `models/formMaster.js:5-35`, and
`models/operation.js:5-15`. Registration tests use synthetic stubs:
product ID 1 with 2500 limits, FormMaster ID 10 with `defaultRight: true`, and
ProductPermission FormMaster ID 10 / Operation ID 1
(`test/registration.test.js:150-178`). That differs from the historical
snapshot's FormMaster ID 10 (`defaultRight = false`) and its operation-2
`Create` mapping; the fixture is not authoritative.

There is a second operation-name conflict: `scripts/fixOperationNames.js:2-15`
comments that a local database had an `Add` operation and frontend components
filter for `Create`; the historical dump instead has two `Create` rows, one
inactive and one active. The script is mutating and was not run; its comment
does not identify the ID or prove the current target contents.

The frontend does not supply an authoritative mapping: the payhead and leave
screens show ID/name/description/status from API results
(`D:\Musterbox-FrontEnd\src\app\views\app\superadminmenus\payheadmaster\listpayheadmaster\listpayheadmaster.component.ts:25-27,105-109`;
`D:\Musterbox-FrontEnd\src\app\views\app\superadminmenus\LeaveMaster\list-leave-master\list-leave-master.component.ts:27-29,106-109`).
The product list component uses `companyTypeID` / `companyTypename` props
(`D:\Musterbox-FrontEnd\src\app\views\app\superadminmenus\product_master\list-product-master\list-product-master.component.ts:27-28`),
so it is not reliable product-name evidence.

An older blueprint says registration requires active permission/default-right
forms and that the salary-exclusion setting affects created defaults
(`DATABASE_FRESH_POSTGRES_BLUEPRINT.md:160-168`). The completed Phase 3 audit
records different current registration behavior: missing permissions/forms
can be skipped, and fixed defaults are written. Treat the older blueprint as
conflicting historical documentation, not the current source of truth.

## Country, state, and city

The historical dump includes a concrete active hierarchy:

| Table / ID | Snapshot value | Status |
|---|---|---:|
| `countryMasters.countryMasterID = 103` | India, code `91` | 1 |
| `stateMasters.stateMasterID = 1681` | Andhra Pradesh, code `AP`, country ID 103 | 1 |
| `cityMasters.cityMasterID = 30` | Addanki, state ID 1681 | 1 |

Confidence is high that these linked rows exist in the historical dump, and
low that they are the intended target-company location.

These are row locators in `D:\postgres.sql` under the corresponding
`COPY public."countryMasters"`, `COPY public."stateMasters"`, and
`COPY public."cityMasters"` blocks. They demonstrate a referentially linked
historical example, not an approved company location or seed choice. Source
models define the relationships and fields in `models/countrymaster.js:5-15`,
`models/statemaster.js:6-44`, and `models/citymaster.js:6-39`.

The same country snapshot contains `demo` (ID 254) and `test` (ID 255), both
active, plus edited country labels (IDs 1 and 2). This and the mismatch between
the dump and the requested target mean the location data should not be copied
or treated as a clean approved catalog. The registration test's `cityMasterID: 1` in
`test/registration.test.js:251-259` is only request-fixture data, not proof of
the intended city.

## Remaining `OWNER DECISION REQUIRED` values

- Confirm whether `D:\postgres.sql` is relevant to the requested target; identify
  the authoritative current master-data source before relying on any snapshot
  row.
- Confirm business meaning and approved names/descriptions for all required
  payheads. Specifically decide ID 34's add/deduct semantics, ID 78's
  relationship to ID 34, and ID 83's approved gratuity treatment; no formulas,
  tax classifications, or statutory rules are established here.
- Confirm the intended meaning and tenant policy for company type ID 5
  (`General`).
- Choose the product and confirm the environment-configured product ID,
  product limits, price, and which permission set is approved. Do not infer
  rights from the 931 historical mappings.
- Resolve the duplicate `Create` operation IDs/statuses and approve the
  FormMaster default-right catalog. In particular, reconcile test-fixture
  FormMaster 10 / Operation 1 with the historical `VisitPurpose` /
  Operation 2–5 mappings.
- Confirm leave names/meanings and `Leave_Allow` behavior, especially the
  ID 6 versus ID 18 legacy/current helper discrepancy and the policy meaning
  of IDs 20–22.
- Choose the company's country/state/city from an approved clean catalog.
  The India / Andhra Pradesh / Addanki hierarchy is evidence from a historical
  dump only; the `demo` and `test` country rows must not be used as evidence of
  approved reference data.
