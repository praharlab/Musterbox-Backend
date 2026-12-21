# PostgreSQL 18 Role Provisioning and Installation

This is a documented procedure only. It has not been executed against
PostgreSQL or AWS. Validate it on a disposable PostgreSQL 18 database before
using it for deployment.

## Provisioning identities and privileges

Use the RDS-provided provisioning administrator. Do not assume a role named
`postgres` exists or has unrestricted privileges. The administrator provisions
the database and roles, installs `pgcrypto`, and grants the schema-level
prerequisites. It is never used by the backend or migration process.

Create the roles as the provisioning administrator using the PowerShell
script. It requires the target role names to be unused and asks for an exact
confirmation (`CREATE MUSTERBOX ROLES`) before making role changes:

```powershell
& 'D:\Musterbox-Backend\scripts\Provision-MusterboxPostgresRoles.ps1' `
    -ProvisioningUserName 'your_rds_provisioning_login' `
    -AdminDatabase 'postgres' `
    -HostName 'your-postgresql-host' `
    -Port 5432
```

The script connects to the explicitly selected existing administrative
database only for catalog preflight and cluster-level role creation, password
assignment, and login-attribute changes. It does not create or modify any
database. It creates all three roles as `NOLOGIN` with `NOSUPERUSER`,
`NOCREATEDB`, `NOCREATEROLE`,
`NOREPLICATION`, and `NOBYPASSRLS`. It uses psql's secure interactive
`\password` prompts for `musterbox_migrator` and `musterbox_app`, then enables
their `LOGIN` attributes only after both password prompts succeed. It never
puts a password in command arguments, SQL source, or output. Existing roles
and their passwords or attributes are never altered. If provisioning stops
after role creation, the roles are retained and remain `NOLOGIN` until the
password steps and final login step complete.

The script creates no role memberships and grants no database, schema, table,
sequence, type, view, or function privileges. Login-role passwords are set
only by the secure prompts; the integrity owner remains `NOLOGIN`.

In the dedicated application database, grant only the prerequisites below.
Substitute the actual database identifier for `target_database`.

```sql
REVOKE CREATE ON SCHEMA public FROM PUBLIC;

GRANT CONNECT ON DATABASE target_database
    TO musterbox_migrator, musterbox_app;
GRANT TEMPORARY ON DATABASE target_database TO musterbox_app;

GRANT USAGE, CREATE ON SCHEMA public TO musterbox_migrator;
GRANT USAGE ON SCHEMA public TO musterbox_app, musterbox_integrity_owner;
```

Do not grant role membership between the application and migration roles.
Do not grant `CREATE` on `public` to `musterbox_app`. The app's `TEMPORARY`
database privilege supports package functions that create temporary tables;
it does not grant permanent schema-object creation. This phase deliberately
does not grant the app any table, sequence, type, view, or function privileges.
Those are withheld until a runtime-verified least-privilege inventory exists,
so this phase alone does not make the application operational.

## Provision pgcrypto separately

As the RDS provisioning administrator, verify the extension is available and
install it in `public` before applying the split package:

```sql
CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA public;
```

The package does not create or alter the extension. The application has no
confirmed PostgreSQL `pgcrypto` function dependency, so do not transfer
extension ownership to `musterbox_app` or grant it extension privileges as
part of this phase. Review the installed extension's own `PUBLIC` ACLs before
production; the package's migrator default-privilege statements do not change
objects created by the provisioning administrator.

## Install schema as the migrator

Connect as `musterbox_migrator` and execute each split SQL file exactly once,
in this order:

1. `sql/01-extensions-and-types.sql`
2. `sql/02-tables-and-sequences.sql`
3. `sql/03-defaults-and-primary-keys.sql`
4. `sql/04-foreign-keys-and-indexes.sql`
5. `sql/05-functions.sql`
6. `sql/06-views.sql`
7. `sql/07-triggers-permissions.sql`

Because the objects are created by `musterbox_migrator`, that role owns the
package's tables, sequences, types, ordinary functions, views, indexes, and
`SequelizeMeta`. The seven executable split SQL files have no
`OWNER TO postgres` assumptions. The archival
`sql/00-schema-only-reference.sql` retains source-dump ownership metadata and
must never be executed.
`SequelizeMeta` is explicitly revoked from `PUBLIC` and `musterbox_app` in file
07; the Umzug runner must also run with the migrator credentials.

The `ALTER DEFAULT PRIVILEGES` revocations in files 01 and 05 must be applied
as `musterbox_migrator` before the package creates types and functions. They
are global for objects created by that role because a per-schema default ACL
revocation does not cancel a global default grant. They revoke only `PUBLIC`
privileges and do not grant anything to `musterbox_app`.

## Transfer the integrity trigger function

The trigger function keeps `SECURITY DEFINER`, `SET search_path = pg_catalog`,
and its schema-qualified reference to `public."companyMasters"`. File 07
grants its restricted owner `SELECT` on only `"companyMasterID"` and
`"createBy"`, revokes `PUBLIC EXECUTE`, and changes ownership to
`musterbox_integrity_owner`.

PostgreSQL requires the new owner to have `CREATE` on the containing schema
and the migration owner to be authorized to transfer ownership. Immediately
before applying file 07, have the RDS provisioning administrator grant those
temporary prerequisites:

```sql
GRANT CREATE ON SCHEMA public TO musterbox_integrity_owner;
GRANT musterbox_integrity_owner TO musterbox_migrator
    WITH INHERIT FALSE, SET TRUE;
```

Apply file 07 as `musterbox_migrator`, then immediately remove the temporary
privileges as the provisioning administrator:

```sql
REVOKE musterbox_integrity_owner FROM musterbox_migrator;
REVOKE CREATE ON SCHEMA public FROM musterbox_integrity_owner;
```

Do not grant the integrity-owner role to the app. Verify on PostgreSQL 18 that
the temporary transfer succeeds, the function is owned only by
`musterbox_integrity_owner`, and the deferred trigger still runs for app
inserts/updates after `PUBLIC EXECUTE` is revoked.

## Remaining installation sequence

After role and schema installation:

1. Validate using `scripts/validate-package.js` and `tests/test-package.js`.
2. Insert only DBA/application-owner-approved clean reference data.
3. Run `npm run migration:run` as `musterbox_migrator` only after reviewing the
   explicit PostgreSQL migration allowlist and confirming the
   `config/config.js` environment is PostgreSQL.
4. Run catalog and feature tests against synthetic data with each runtime
   identity.

Do not execute `sql/00-schema-only-reference.sql`; it is comparison and audit
material only. Execute the seven split SQL files exactly once.

## Function installation notes

- Preserve all 45 function signatures and overloads.
- Install independent helper functions before callers.
- Install `ms_fun_min_to_hrs`, `ms_fun_shiftTimes_min`, `ms_fun_getattendancecalc`, `ms_fun_getdaywise_attendancecalc`, `ms_fun_salaryfieldchildlist`, and leave/salary helpers before dependent functions.
- Do not use `sequelize.sync()` as a substitute.
- Do not run or translate the SQL Server punch-log migration.
- Do not run `npx sequelize-cli db:migrate` or another broad migration runner
  for this PostgreSQL installation. The dedicated runner fails on unknown
  migration files or history entries and will not load the SQL Server migration.
- Historical sentiment and partner-code migration names are reconciled only
  after their complete schema postconditions are verified through the runner.
- The bootstrap ownership migration adds the UserMaster composite unique key
  and marker composite FK. It validates existing marker/user company pairs
  before changing schema, and fails without rewriting rows when a pair
  mismatches. The prior marker migration filename is then reconciled as a
  verification-only Umzug entry; its old INTEGER table definition is not rerun.
- The approved naming, authentication, sentiment and bootstrap migrations are
  forward-only. Do not run automatic migration rollback.
- Do not apply dump-only function bodies as a substitute for a DBA-approved implementation decision without review.

The package and migrations have not been tested against a disposable PostgreSQL
database. Do not treat this preparation as deployment approval until that
validation has passed.

## Phase 1 PostgreSQL 18 disposable role validator

The dedicated validator creates a **new** database only; it refuses protected
target names and refuses to use an existing target. It never drops or recreates
a database. It may connect to the explicitly supplied administrative database
(commonly `postgres`) only to check/create the target and apply target ACLs.
That administrative database is not used for schema installation or migrations.

From PowerShell, use the actual RDS/provisioning administrator login in place
of the example role below. The script separately prompts for that login's
password, the `musterbox_migrator` password, and the exact confirmation
`CREATE musterbox_phase1_roles_disposable`:

```powershell
& 'D:\Musterbox-Backend\scripts\Validate-MusterboxPostgresRoles.ps1' `
    -ProvisioningUserName 'your_rds_provisioning_login' `
    -AdminDatabase 'postgres' `
    -MigratorUserName 'musterbox_migrator' `
    -TargetDatabase 'musterbox_phase1_roles_disposable' `
    -HostName 'localhost' `
    -Port 5432
```

The provisioning, migrator, app, and integrity-owner roles must already exist;
the validator never creates roles, changes passwords, or alters role attributes.
Before database creation it verifies the provisioning identity has `CREATEDB`
authority and either is a PostgreSQL superuser or already holds direct
`ADMIN OPTION` on `musterbox_integrity_owner`. PostgreSQL uses `ADMIN OPTION`
to authorize granting and revoking role membership. `INHERIT` controls whether
the member automatically uses the role's privileges, while `SET` controls
whether it can `SET ROLE`; neither option supplies or replaces `ADMIN OPTION`.
Any existing membership options are left unchanged. It also checks all four
roles' required attributes and reachable elevated-role paths, verifies
pgcrypto is available and installable by that provisioning identity, and
confirms the package and migration files exist. The script requires PostgreSQL
18 and available `psql` and Node.js clients.

After creating the target from `template0`, it verifies the target owner,
effective database ACLs, and intended schema grants, then authenticates as
`musterbox_migrator` before any schema SQL is applied. It provisions `pgcrypto`
as the administrator before applying SQL files 01–06 as the migrator.
Temporary transfer privileges are granted immediately before transactional SQL
file 07 and revoked on both success and failure. Approved migrations then run
separately with migrator credentials. Catalog checks
include package ownership, the trigger owner and definition, effective
application/metadata ACLs, default PUBLIC ACLs, role memberships, and pgcrypto
ownership/schema/version/PUBLIC function ACLs. Synthetic creator-trigger
records are tested in transactions; the expected invalid deferred update is
rolled back, and successful fixtures are removed afterward.

Before running, verify the host and target are the intended disposable
PostgreSQL 18 instance and that the role credentials are the intended ones.
On any failure the script reports the phase, attempts temporary-grant cleanup,
and retains the target database for investigation; it never automatically
drops a database. Failures found before target creation leave existing
databases untouched. A target-specific check that can only run after creation
stops before schema installation. A cleanup failure is reported as an
additional failure and requires manual administrator follow-up. This validator
has not been executed; RDS/PostgreSQL behavior, especially role transfer and
pgcrypto ACLs, remains to be confirmed by the disposable run.

## Disposable PostgreSQL ownership test instructions

Run these checks only against a disposable PostgreSQL database after creating
valid fixture companies/users. Substitute fixture IDs; do not use production
identifiers. The matching user must have `userMasters.companyMasterId` equal
to the supplied marker company ID.

Matching pair and transaction rollback:

```sql
BEGIN;
INSERT INTO public."platformBootstrapCompletions"
    ("bootstrapKey", "companyMasterID", "userMasterID")
VALUES
    ('platform-super-admin-v1', <matching_company_id>, <matching_user_id>);
SELECT "companyMasterID", "userMasterID"
  FROM public."platformBootstrapCompletions"
 WHERE "bootstrapKey" = 'platform-super-admin-v1';
ROLLBACK;

SELECT count(*) = 0 AS rollback_removed_marker
  FROM public."platformBootstrapCompletions"
 WHERE "bootstrapKey" = 'platform-super-admin-v1';
```

Mismatched pair rejection (the insert must fail with a foreign-key violation;
then roll back the failed transaction):

```sql
BEGIN;
INSERT INTO public."platformBootstrapCompletions"
    ("bootstrapKey", "companyMasterID", "userMasterID")
VALUES
    ('platform-super-admin-v1', <different_company_id>, <matching_user_id>);
ROLLBACK;
```

Also run the forward migration against (a) the prior INTEGER marker schema with
matching fixture data, (b) that schema with a mismatched user/company pair, and
(c) an already-final schema. Confirm the mismatched case leaves both schema and
rows unchanged and the migration transaction rolls back. These database tests
were not run as part of static implementation.

## View installation notes

Install after base tables:

- `countrylist`
- `Ms_View_GetForm16`
- `Ms_View_GetMenuList`
- `userlist`
- `ms_view_monthnamelist`

The `userlist` duplicate requires an application-owner-authoritative choice.
