# Database Reset Plan

## Decision

**Do not reset this database yet. No reset script is provided.** The required
complete table/constraint inventory and dependency analysis could not be
established without live database metadata. No approved allowlist can safely be
inferred from the model names or the bounded source scan.

This investigation was read-only: it did not connect to PostgreSQL, read
`.env`, execute SQL, or modify database data or schema.

## Preserve by default

Preserve all tables, rows, schema objects, functions, and views until an
offline schema inventory and explicit data-owner approval identify the
intended reset scope.

In particular, preserve:

- System/product/reference rows used to populate the UI and create companies.
- The fixed payhead and leave records documented in
  `DATABASE_RESET_INVENTORY.md`; the repository seed contains placeholders and
  is not a complete restore source.
- Authentication and permission state: platform-admin credentials,
  company/user rows, active subscriptions, roles, user-role mappings,
  role-permission rows, forms, operations, and product permissions. Removing
  these may prevent UI login, company creation, or authorization.
- Audit, history, and soft-deleted records until retention requirements are
  decided.
- Functions, views, constraints, indexes, enum types, and other schema objects.

The platform `MasterAdmin` model stores login credentials separately from
company `userMaster` accounts. The token-verification middleware resolves
`userMaster` and its company, so the exact UI bootstrap/login flow must be
verified before changing either account set.

## Dependency and cascade analysis

No complete dependency graph or cycle analysis is available. Model association
text alone is insufficient because it may include commented declarations,
implicit foreign-key naming, associations outside the model folder, and
differences between Sequelize metadata and the live PostgreSQL constraints.
The sentiment migration declares a `sentimentPunchIns` to `userMasters`
relationship, but that one migration is not a complete FK inventory.

The source scan also found raw SQL, database functions, and views referencing
tables beyond the set covered by `modelsMapping.js`. Some called functions do
not have definitions in the repository and may be provisioned externally.
Startup itself authenticates to the database before listening; the repository
does not show startup migrations, seed execution, or automatic function/view
creation. Feature operations can still require those database objects.

Therefore:

- No deletion order is approved.
- No cascade behavior is approved.
- Do not use `TRUNCATE ... CASCADE`, `DROP`, or assumptions that a Sequelize
  association reflects the live constraint.
- Do not reset authorization, system reference, audit, or unknown tables as a
  side effect of clearing business records.

## Candidate table disposition

| Disposition | Tables |
|---|---|
| Safe candidates for clearing now | **None established.** |
| Preserve | All tables and rows by default, especially system/reference, authentication/authorization, audit/history, and any table used by SQL functions/views. |
| Requires owner decision and schema evidence | Every proposed business/transactional table, all company-scoped master data, logs/history, and any external or unmapped table. |

The two rows targeted by `cleanupTestMoods.js` are only a narrow, pre-existing
test cleanup; they are not approved as a general reset candidate.

## Conditions for a future reset script

Only after completing and reviewing the inventory should a reset script be
created. It must:

1. Default to dry-run and require both `--execute` and a second exact
   confirmation phrase to modify records.
2. Use a reviewed, explicit table allowlist grouped by reset category; reject
   unknown tables and require a distinct opt-in for each category.
3. Check the connected database identity against a separately supplied expected
   database name and an additional environment/host guard; never print
   connection credentials.
4. Report exact affected tables and row counts before execution. If counts
   cannot be determined, fail closed instead of reporting a success-shaped
   estimate.
5. Compute and verify the FK dependency order and cycles from authoritative
   schema metadata; refuse execution for unapproved cascades or unresolved
   dependencies.
6. Preserve schema objects and required system/reference/auth data, use a
   transaction where the selected operations support it, and produce a
   machine-readable and human-readable execution report.
7. Be tested against a disposable restored copy, including rollback and
   wrong-database refusal cases. It must not be run as part of this investigation.

## Next evidence needed

Provide a schema-only PostgreSQL export (no row data and no credentials) from
the target database and a data-owner-approved reset category/table list. That
can be reviewed offline without this investigation connecting to the
database. Reconcile it with the incomplete source inventory before creating an
allowlist or executable reset script.
