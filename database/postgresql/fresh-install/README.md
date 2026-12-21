# Musterbox PostgreSQL 18 Fresh-Install Package

**Status:** Preparation only. This package is not runtime-validated.

This package preserves the existing schema-only dump DDL and repository view definitions for later DBA review. It contains no table records and does not include a data export.

## Contents

- `sql/00-schema-only-reference.sql` - exact schema-only dump copy
- `sql/01-extensions-and-types.sql`
- `sql/02-tables-and-sequences.sql`
- `sql/03-defaults-and-primary-keys.sql`
- `sql/04-foreign-keys-and-indexes.sql`
- `sql/05-functions.sql`
- `sql/06-views.sql`
- `sql/07-triggers-permissions.sql` - includes the deferred company creator integrity check
- `manifest.json`
- `scripts/validate-package.js`
- `tests/test-package.js`
- `docs/INSTALLATION.md`
- `docs/CLEAN_REFERENCE_DATA_REQUIREMENTS.md`
- `docs/UNRESOLVED_DECISIONS.md`

## Canonical installation sequence

First follow `docs/INSTALLATION.md` to provision the database roles, grants,
and `pgcrypto` using the RDS provisioning administrator. Do not assume that
RDS provides an unrestricted role named `postgres`.

Then execute only the seven split SQL files in this order, connected as
`musterbox_migrator`:

1. `sql/01-extensions-and-types.sql`
2. `sql/02-tables-and-sequences.sql`
3. `sql/03-defaults-and-primary-keys.sql`
4. `sql/04-foreign-keys-and-indexes.sql`
5. `sql/05-functions.sql`
6. `sql/06-views.sql`
7. `sql/07-triggers-permissions.sql`

Execute each split file exactly once.

`sql/00-schema-only-reference.sql` is reference/audit material only. Never execute it as an installation step and never execute it together with the split SQL files.

The canonical package allows `companyMasters.createBy` to be NULL during a transaction, then the deferred constraint trigger in file 07 rejects any company that still has a NULL creator at commit.

Objects created by the split SQL files are owned by the connected
`musterbox_migrator` role. The trigger function in file 07 is the sole
ownership exception: its owner is `musterbox_integrity_owner`, transferred
using the temporary privileges documented in `docs/INSTALLATION.md`.
`SequelizeMeta` remains migrator-owned and file 07 explicitly removes
`PUBLIC` and application-role privileges from it.

The package intentionally grants no tables, sequences, enum types, views, or
application functions to `musterbox_app`. It is not ready to run the backend
until those exact runtime grants are separately verified and implemented.
The package revokes default `PUBLIC` function execution and type usage for
objects created by `musterbox_migrator`; it does not create blanket
application grants.

## PostgreSQL migration policy

After installing the seven SQL files, use `npm run migration:run`. This command
uses `scripts/postgres-migration-runner.js`, a PostgreSQL-only explicit
allowlist backed by pinned Umzug `2.3.0` and the existing `SequelizeMeta.name`
history convention.

The runner selects `config/config.js` using `NODE_ENV`. Its production entry
uses `DB_HOST`, `DB_PORT`, `DB_DATABASE`, `DB_USER`, `DB_PASSWORD`, and
`DB_SSL`, and fixes the dialect to PostgreSQL. Set `DB_SSL=true` to require
verified TLS; `DB_PORT` is optional. The existing development entry continues
to use `DB_DIALECT`.

The allowlist includes the guarded partner-code and tokenVersion migrations,
the sentiment-schema and bootstrap-marker reconciliations, and verification-only
baseline wrappers for the historical sentiment and partner-code migration
names. The wrappers record a historical name through Umzug storage only after
the complete expected schema postcondition has been verified. No migration
history row is written directly by application SQL.

The bootstrap marker integrity migration adds
`userMasters(userMasterID, companyMasterId)` uniqueness, widens the marker's
`companyMasterID` to `BIGINT`, and installs a composite FK that guarantees the
marker's user belongs to its company. Existing marker rows are checked before
schema changes; mismatched ownership stops the migration without rewriting
rows. The historical marker migration name is retained as a verification-only
Umzug entry after the new forward migration, preserving `SequelizeMeta`
filename history without rerunning its obsolete `INTEGER` schema.

The SQL Server punch-log migration is explicitly excluded. Unknown root
migrations and unknown `SequelizeMeta` entries stop the runner. Do not invoke
`sequelize-cli db:migrate` or any broad migration runner for PostgreSQL fresh
installs. These approved migrations are forward-only; do not use automatic
rollback to restore the legacy SN-code column, remove tokenVersion, drop
sentiment data, or remove bootstrap completion state.

## Safety

- No PostgreSQL connection is required or made.
- No SQL is executed by the package scripts.
- No migrations or seeders are executed.
- No old business records are included.
- `pgcrypto` is installed separately by the provisioning administrator and is
  not made application-owned by this package.
- The package makes no blanket object grants to `musterbox_app`.
- The package remains statically validated only; no database readiness claim is made.
- `migrations/20261121202000-add-punch-log-unique-indexes.js` is excluded from the PostgreSQL runner.
