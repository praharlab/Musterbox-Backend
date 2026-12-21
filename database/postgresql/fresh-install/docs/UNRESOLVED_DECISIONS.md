# Unresolved Decisions

## DBA decisions

- Canonical PostgreSQL 18 baseline identity and dump provenance
- Verify role provisioning and ownership transfer on disposable PostgreSQL 18
- Verify `musterbox_migrator` owns all package objects except the integrity trigger function
- Verify `SequelizeMeta` is inaccessible to `musterbox_app`
- Verify extension ownership and `PUBLIC` ACLs for separately installed pgcrypto
- Verify default `PUBLIC` execute/type revocations for migrator-created objects
- Produce and runtime-test the explicit `musterbox_app` object grant allowlist
- Function `search_path`, privileges and SECURITY DEFINER status
- Unique and check constraint promotion
- Foreign-key delete/update policies
- 215 indexes and 340 sequences
- 69 enum values
- Disposable-PostgreSQL validation of the explicit allowlist, schema postconditions and `SequelizeMeta` reconciliation
- Runtime verification of overloads and temp-table behavior
- Runtime verification that the app can fire the integrity trigger after its
  function is transferred to `musterbox_integrity_owner` and `PUBLIC EXECUTE`
  is revoked

## Application-owner decisions

- Existing behavior of the 20 dump-only functions
- Exact authority for the 12 differing source/dump functions
- CTC, HRA, basic, special-all and rounding semantics
- Professional-tax state/slab/month logic
- Attendance full/half-day and shift-break calculation
- Leave monthly and closing-balance logic
- Leave IDs 5 and 18 and authorization output
- Fixed-ID replacements
- Authoritative `userlist` source
- Whether reporting-only functions are required for selected features

## SQL Server exclusion

`20261121202000-add-punch-log-unique-indexes.js` is SQL Server-specific and must not be executed against PostgreSQL.

