const assert = require('node:assert/strict');
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const test = require('node:test');
const { types: pgTypes } = require('pg');

const partnerMigration = require('../migrations/20261121170000-reconcile-partner-code');
const tokenMigration = require('../migrations/20261121180000-add-user-token-version');
const sentimentMigration = require('../migrations/20261121190000-reconcile-sentiment-schema');
const bootstrapMigration = require('../migrations/20261121200000-create-platform-bootstrap-completions');
const bootstrapIntegrityMigration = require('../migrations/20261206213000-enforce-platform-bootstrap-company-user-integrity');
const singlePlatformSuperAdminMigration = require('../migrations/20261211200000-enforce-single-platform-super-admin');
const {
  validateBootstrapMarkerSchema,
  validateBootstrapMarkerIntegritySchema,
  validateSentimentSchema,
} = require('../migrations/helpers/postgresSchema');
const {
  EXCLUDED_MIGRATIONS,
  MIGRATION_ORDER,
  assertMigrationHistory,
  assertMigrationInventory,
  assertPostgresConfig,
  createAllowlistedMigrations,
  createAllowlistedUmzug,
} = require('../migrations/helpers/migrationPolicy');

const phase4ValidatorSource = fs.readFileSync(
  path.resolve(__dirname, '..', 'scripts', 'Validate-MusterboxPhase4.ps1'),
  'utf8'
);

const validVarchar255 = {
  dataType: 'character varying',
  maxLength: 255,
  isNullable: 'NO',
};

test('partner code migration accepts only unambiguous old-only or target-only states', () => {
  assert.equal(
    partnerMigration.decidePartnerCodeAction({
      tankhwaPatra_code: validVarchar255,
    }),
    'rename'
  );
  assert.equal(
    partnerMigration.decidePartnerCodeAction({
      partner_code: validVarchar255,
    }),
    'already-renamed'
  );
  assert.throws(
    () =>
      partnerMigration.decidePartnerCodeAction({
        tankhwaPatra_code: validVarchar255,
        partner_code: validVarchar255,
      }),
    /Both SN-code columns exist/
  );
  assert.throws(() => partnerMigration.decidePartnerCodeAction({}), /Neither/);
  assert.throws(
    () =>
      partnerMigration.decidePartnerCodeAction({
        partner_code: { ...validVarchar255, maxLength: 100 },
      }),
    /VARCHAR\(255\) NOT NULL/
  );
});

test('tokenVersion migration accepts absent and exact definitions only', () => {
  assert.equal(tokenMigration.tokenVersionState(undefined), 'absent');
  assert.equal(
    tokenMigration.tokenVersionState({
      dataType: 'integer',
      isNullable: 'NO',
      defaultValue: '0',
    }),
    'matching'
  );
  [
    { dataType: 'bigint', isNullable: 'NO', defaultValue: '0' },
    { dataType: 'integer', isNullable: 'YES', defaultValue: '0' },
    { dataType: 'integer', isNullable: 'NO', defaultValue: '1' },
  ].forEach((column) => {
    assert.throws(
      () => tokenMigration.tokenVersionState(column),
      /incompatible/
    );
  });
});

function sentimentSnapshot(overrides = {}) {
  return {
    columns: {
      id: {
        dataType: 'bigint',
        isNullable: 'NO',
        defaultValue: `nextval('public."sentimentPunchIns_id_seq"'::regclass)`,
      },
      mood: {
        dataType: 'USER-DEFINED',
        typeName: 'enum_sentimentPunchIns_mood',
        isNullable: 'NO',
      },
      createByIp: {
        dataType: 'character varying',
        maxLength: 255,
        isNullable: 'YES',
      },
      createdAt: {
        dataType: 'timestamp with time zone',
        isNullable: 'NO',
        defaultValue: 'CURRENT_TIMESTAMP',
      },
      updatedAt: {
        dataType: 'timestamp with time zone',
        isNullable: 'NO',
        defaultValue: 'CURRENT_TIMESTAMP',
      },
      deletedAt: {
        dataType: 'timestamp with time zone',
        isNullable: 'YES',
      },
      userMasterId: {
        dataType: 'integer',
        isNullable: 'YES',
      },
      ...overrides.columns,
    },
    constraints: [
      { type: 'p', columns: ['id'] },
      {
        name: 'sentimentPunchIns_userMasterId_fkey',
        type: 'f',
        validated: true,
        referencingSchema: 'public',
        referencingTable: 'sentimentPunchIns',
        referencedSchema: 'public',
        referencedTable: 'userMasters',
        definition:
          'FOREIGN KEY ("userMasterId") REFERENCES "userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL',
        columns: ['userMasterId'],
        referencedColumns: ['userMasterID'],
        updateAction: 'c',
        deleteAction: 'n',
      },
      { type: 'n', columns: ['mood'] },
      ...(overrides.constraints || []),
    ],
  };
}

const sentimentMoods = ['sad', 'happy', 'stressed', 'angry', 'notSure', 'ok'];

test('sentiment schema validator accepts the approved final schema only', () => {
  assert.equal(
    sentimentMigration.sentimentTableAction(
      { columns: {}, constraints: [] },
      sentimentMoods
    ),
    'create'
  );
  assert.equal(
    sentimentMigration.sentimentTableAction(
      sentimentSnapshot(),
      sentimentMoods,
      'public."sentimentPunchIns_id_seq"'
    ),
    'already-final'
  );
  const unexpectedForeignKeyActions = sentimentSnapshot();
  unexpectedForeignKeyActions.constraints[1].deleteAction = 'a';
  assert.equal(
    sentimentMigration.sentimentTableAction(
      unexpectedForeignKeyActions,
      sentimentMoods,
      'public."sentimentPunchIns_id_seq"'
    ),
    'reconcile'
  );
  assert.throws(
    () =>
      sentimentMigration.sentimentTableAction(
        sentimentSnapshot({
          columns: { mood: { dataType: 'text', isNullable: 'YES' } },
        }),
        sentimentMoods,
        'public."sentimentPunchIns_id_seq"'
      ),
    /Invalid sentimentPunchIns.mood/
  );
  assert.doesNotThrow(() =>
    validateSentimentSchema(
      sentimentSnapshot(),
      sentimentMoods,
      'public."sentimentPunchIns_id_seq"'
    )
  );
  assert.throws(
    () =>
      validateSentimentSchema(
        { columns: {}, constraints: [] },
        [],
        'public."sentimentPunchIns_id_seq"'
      ),
    /sentimentPunchIns.id/
  );
  assert.throws(
    () =>
      validateSentimentSchema(
        sentimentSnapshot({
          columns: {
            mood: {
              dataType: 'USER-DEFINED',
              typeName: 'enum_sentimentPunchIns_mood',
              isNullable: 'YES',
            },
          },
        }),
        sentimentMoods,
        'public."sentimentPunchIns_id_seq"'
      ),
    /Invalid sentimentPunchIns.mood/
  );
  assert.throws(
    () =>
      validateSentimentSchema(
        sentimentSnapshot(),
        [...sentimentMoods, 'unknown'],
        'public."sentimentPunchIns_id_seq"'
      ),
    /enum definition/
  );
  assert.throws(
    () =>
      validateSentimentSchema(
        sentimentSnapshot({
          constraints: [
            {
              type: 'f',
              columns: ['userMasterId'],
              referencedTable: 'public."userMasters"',
              referencedColumns: ['userMasterID'],
              updateAction: 'a',
              deleteAction: 'n',
            },
          ],
        }),
        sentimentMoods,
        'public."sentimentPunchIns_id_seq"'
      ),
    /Invalid foreign key/
  );
});

test('sentiment foreign key action adds only absent constraints', () => {
  const approvedForeignKey = {
    name: 'sentimentPunchIns_userMasterId_fkey',
    type: 'f',
    validated: true,
    referencingSchema: 'public',
    referencingTable: 'sentimentPunchIns',
    referencedSchema: 'public',
    referencedTable: 'userMasters',
    definition:
      'FOREIGN KEY ("userMasterId") REFERENCES "userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL',
    columns: ['userMasterId'],
    referencedColumns: ['userMasterID'],
    updateAction: 'c',
    deleteAction: 'n',
  };
  assert.equal(sentimentMigration.sentimentForeignKeyAction([]), 'add');
  assert.equal(
    sentimentMigration.sentimentForeignKeyAction([approvedForeignKey]),
    'already-correct'
  );
  [
    { referencingSchema: 'archive' },
    { referencingTable: 'otherTable' },
    { referencedSchema: 'archive' },
    { referencedTable: 'companies' },
    { columns: ['companyId'] },
    { referencedColumns: ['id'] },
    { updateAction: 'a' },
    { deleteAction: 'a' },
    { validated: false },
  ].forEach((override) => {
    assert.throws(
      () =>
        sentimentMigration.sentimentForeignKeyAction([
          { ...approvedForeignKey, ...override },
        ]),
      /does not match the approved definition/
    );
  });
});

test('sentiment FK catalog values match PostgreSQL text-array parsing', () => {
  const rawNameArray = pgTypes
    .getTypeParser(1003, 'text')('{"userMasterId"}');
  const foreignKey = {
    name: 'sentimentPunchIns_userMasterId_fkey',
    type: 'f',
    validated: pgTypes.getTypeParser(16, 'text')('t'),
    referencingSchema: 'public',
    referencingTable: 'sentimentPunchIns',
    referencedSchema: 'public',
    referencedTable: 'userMasters',
    definition:
      'FOREIGN KEY ("userMasterId") REFERENCES "userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL',
    columns: pgTypes.getTypeParser(1009, 'text')('{"userMasterId"}'),
    referencedColumns: pgTypes.getTypeParser(1009, 'text')(
      '{"userMasterID"}'
    ),
    updateAction: 'c',
    deleteAction: 'n',
  };

  assert.equal(Array.isArray(rawNameArray), false);
  assert.equal(foreignKey.validated, true);
  assert.deepEqual(foreignKey.columns, ['userMasterId']);
  assert.deepEqual(foreignKey.referencedColumns, ['userMasterID']);
  assert.equal(sentimentMigration.isExpectedForeignKey(foreignKey), true);
  assert.equal(
    sentimentMigration.sentimentForeignKeyAction([foreignKey]),
    'already-correct'
  );
  assert.throws(
    () =>
      sentimentMigration.sentimentForeignKeyAction([
        {
          ...foreignKey,
          columns: rawNameArray,
          referencedColumns: pgTypes.getTypeParser(1003, 'text')(
            '{"userMasterID"}'
          ),
        },
      ]),
    /does not match the approved definition/
  );
  assert.equal(
    sentimentMigration.isExpectedForeignKey({
      ...foreignKey,
      columns: rawNameArray,
    }),
    false
  );
});

function bootstrapSnapshot(overrides = {}) {
  return {
    columns: {
      bootstrapKey: {
        dataType: 'character varying',
        maxLength: 64,
        isNullable: 'NO',
      },
      companyMasterID: {
        dataType: 'integer',
        isNullable: 'NO',
      },
      userMasterID: {
        dataType: 'integer',
        isNullable: 'NO',
      },
      completedAt: {
        dataType: 'timestamp with time zone',
        isNullable: 'NO',
        defaultValue: 'CURRENT_TIMESTAMP',
      },
      ...overrides.columns,
    },
    constraints: [
      {
        name: 'platformBootstrapCompletions_pkey',
        type: 'p',
        columns: ['bootstrapKey'],
      },
      {
        name: 'platformBootstrapCompletions_companyMasterID_key',
        type: 'u',
        columns: ['companyMasterID'],
      },
      {
        name: 'platformBootstrapCompletions_userMasterID_key',
        type: 'u',
        columns: ['userMasterID'],
      },
      {
        name: 'platformBootstrapCompletions_bootstrapKey_check',
        type: 'c',
        definition:
          'CHECK (("bootstrapKey" = \'platform-super-admin-v1\'::character varying))',
      },
      {
        name: 'platformBootstrapCompletions_companyMasterID_fkey',
        type: 'f',
        columns: ['companyMasterID'],
        referencedTable: 'public."companyMasters"',
        referencedColumns: ['companyMasterID'],
        updateAction: 'c',
        deleteAction: 'r',
      },
      {
        name: 'platformBootstrapCompletions_userMasterID_fkey',
        type: 'f',
        columns: ['userMasterID'],
        referencedTable: 'public."userMasters"',
        referencedColumns: ['userMasterID'],
        updateAction: 'c',
        deleteAction: 'r',
      },
      ...(overrides.constraints || []),
    ],
  };
}

function userMasterSnapshot(includePairUnique = false) {
  return {
    columns: {
      userMasterID: {
        dataType: 'integer',
        isNullable: 'NO',
      },
      companyMasterId: {
        dataType: 'bigint',
        isNullable: 'NO',
      },
    },
    constraints: [
      { type: 'p', columns: ['userMasterID'] },
      ...(includePairUnique
        ? [{ type: 'u', columns: ['userMasterID', 'companyMasterId'] }]
        : []),
    ],
  };
}

function finalBootstrapSnapshot() {
  const snapshot = bootstrapSnapshot({
    columns: {
      companyMasterID: {
        dataType: 'bigint',
        isNullable: 'NO',
      },
    },
  });
  snapshot.constraints.push({
    name: 'platformBootstrapCompletions_user_company_fkey',
    type: 'f',
    columns: ['userMasterID', 'companyMasterID'],
    referencedTable: 'public."userMasters"',
    referencedColumns: ['userMasterID', 'companyMasterId'],
    updateAction: 'c',
    deleteAction: 'r',
  });
  return snapshot;
}

function snapshotRows(snapshot) {
  return {
    columns: Object.entries(snapshot.columns).map(([name, column]) => ({
      name,
      dataType: column.dataType,
      maxLength: column.maxLength === undefined ? null : column.maxLength,
      typeName: column.typeName || null,
      isNullable: column.isNullable,
      defaultValue: column.defaultValue || null,
    })),
    constraints: snapshot.constraints.map((constraint, index) => ({
      name: constraint.name || `constraint_${index}`,
      type: constraint.type,
      definition: constraint.definition || '',
      updateAction: constraint.updateAction || null,
      deleteAction: constraint.deleteAction || null,
      columns: constraint.columns || [],
      referencedTable: constraint.referencedTable || null,
      referencedColumns: constraint.referencedColumns || [],
    })),
  };
}

function fakeMarkerQueryInterface(markerSnapshot, userSnapshot, mismatches = []) {
  const marker = JSON.parse(JSON.stringify(markerSnapshot));
  const user = JSON.parse(JSON.stringify(userSnapshot));
  const statements = [];
  const sequelize = {
    async transaction(callback) {
      return callback({});
    },
    async query(sql, options = {}) {
      if (sql.includes('information_schema.columns')) {
        const table =
          options.replacements.tableName === 'userMasters' ? user : marker;
        return snapshotRows(table).columns;
      }
      if (sql.includes('FROM pg_constraint c')) {
        const table =
          options.replacements.qualifiedTable === 'public."userMasters"'
            ? user
            : marker;
        return snapshotRows(table).constraints;
      }
      if (sql.includes('pg_advisory_xact_lock') || sql.startsWith('LOCK TABLE')) {
        return [];
      }
      if (sql.includes('SELECT marker."bootstrapKey"')) {
        return mismatches;
      }
      if (sql.includes('ALTER COLUMN "companyMasterID" TYPE BIGINT')) {
        statements.push(sql);
        marker.columns.companyMasterID.dataType = 'bigint';
        return [];
      }
      const addedConstraint = sql.match(/ADD CONSTRAINT "([^"]+)"/);
      if (addedConstraint) {
        statements.push(sql);
        if (addedConstraint[1] ===
            'platformBootstrapCompletions_companyMasterID_fkey') {
          marker.constraints.push({
            name: addedConstraint[1],
            type: 'f',
            columns: ['companyMasterID'],
            referencedTable: 'public."companyMasters"',
            referencedColumns: ['companyMasterID'],
            updateAction: 'c',
            deleteAction: 'r',
          });
        } else if (
          addedConstraint[1] ===
          'platformBootstrapCompletions_user_company_fkey'
        ) {
          marker.constraints.push({
            name: addedConstraint[1],
            type: 'f',
            columns: ['userMasterID', 'companyMasterID'],
            referencedTable: 'public."userMasters"',
            referencedColumns: ['userMasterID', 'companyMasterId'],
            updateAction: 'c',
            deleteAction: 'r',
          });
        }
        return [];
      }
      throw new Error(`Unexpected mock SQL: ${sql}`);
    },
  };
  const queryInterface = {
    sequelize,
    async addConstraint(tableName, options) {
      statements.push(`ADD ${tableName} ${options.name}`);
      user.constraints.push({
        name: options.name,
        type: 'u',
        columns: options.fields,
      });
    },
    async removeConstraint(tableName, name) {
      statements.push(`REMOVE ${tableName} ${name}`);
      marker.constraints = marker.constraints.filter(
        (constraint) => constraint.name !== name
      );
    },
  };
  return { queryInterface, statements };
}

test('bootstrap marker validator rejects absent or incompatible schema', () => {
  assert.equal(
    bootstrapMigration.bootstrapMarkerAction({
      columns: {},
      constraints: [],
    }),
    'create'
  );
  assert.equal(
    bootstrapMigration.bootstrapMarkerAction(bootstrapSnapshot()),
    'matching'
  );
  assert.doesNotThrow(() => validateBootstrapMarkerSchema(bootstrapSnapshot()));
  assert.throws(
    () =>
      validateBootstrapMarkerSchema({
        columns: {},
        constraints: [],
      }),
    /platformBootstrapCompletions.bootstrapKey/
  );
  assert.throws(
    () =>
      validateBootstrapMarkerSchema(
        bootstrapSnapshot({
          columns: {
            completedAt: {
              dataType: 'timestamp with time zone',
              isNullable: 'NO',
              defaultValue: null,
            },
          },
        })
      ),
    /Invalid platformBootstrapCompletions.completedAt/
  );
});

test('bootstrap integrity migration upgrades legacy schema and accepts the final schema', async () => {
  const user = userMasterSnapshot();
  assert.equal(
    bootstrapIntegrityMigration.markerSchemaAction(
      { columns: {}, constraints: [] },
      user
    ),
    'create'
  );
  assert.equal(
    bootstrapIntegrityMigration.markerSchemaAction(bootstrapSnapshot(), user),
    'upgrade'
  );
  assert.equal(
    bootstrapIntegrityMigration.markerSchemaAction(
      finalBootstrapSnapshot(),
      userMasterSnapshot(true)
    ),
    'already-final'
  );

  const { queryInterface, statements } = fakeMarkerQueryInterface(
    bootstrapSnapshot(),
    user
  );
  await bootstrapIntegrityMigration.up(queryInterface);
  assert.ok(
    statements.some((statement) =>
      statement.includes('ALTER COLUMN "companyMasterID" TYPE BIGINT')
    )
  );
  assert.ok(
    statements.some((statement) =>
      statement.includes('FOREIGN KEY ("userMasterID", "companyMasterID")')
    )
  );
  assert.ok(
    statements.some((statement) =>
      statement.includes('userMasters_userMasterID_companyMasterId_key')
    )
  );

  const alreadyFinal = fakeMarkerQueryInterface(
    finalBootstrapSnapshot(),
    userMasterSnapshot(true)
  );
  await bootstrapIntegrityMigration.up(alreadyFinal.queryInterface);
  assert.deepEqual(alreadyFinal.statements, []);
  assert.doesNotThrow(() =>
    validateBootstrapMarkerIntegritySchema(
      finalBootstrapSnapshot(),
      userMasterSnapshot(true)
    )
  );
  assert.throws(
    () =>
      bootstrapIntegrityMigration.markerSchemaAction(
        {
          columns: {
            companyMasterID: {
              dataType: 'text',
              isNullable: 'NO',
            },
          },
          constraints: [],
        },
        user
      ),
    /expected INTEGER or BIGINT/
  );
});

test('bootstrap ownership mismatch fails before any schema mutation', async () => {
  const mismatch = [{ bootstrapKey: 'platform-super-admin-v1' }];
  assert.throws(
    () => bootstrapIntegrityMigration.assertMarkerCompanyOwnership(mismatch),
    /different company; no schema or row changes were applied/
  );
  assert.doesNotThrow(() =>
    bootstrapIntegrityMigration.assertMarkerCompanyOwnership([])
  );

  const { queryInterface, statements } = fakeMarkerQueryInterface(
    bootstrapSnapshot(),
    userMasterSnapshot(),
    mismatch
  );
  await assert.rejects(
    bootstrapIntegrityMigration.up(queryInterface),
    /different company; no schema or row changes were applied/
  );
  assert.deepEqual(statements, []);
});

test('migration policy permits only the PostgreSQL allowlist and rejects unknown history', () => {
  const root = path.resolve(__dirname, '..', 'migrations');
  const inventory = assertMigrationInventory(root);
  assert.ok(inventory.includes(EXCLUDED_MIGRATIONS[0]));
  assert.equal(MIGRATION_ORDER.includes(EXCLUDED_MIGRATIONS[0]), false);
  const ownershipIntegrityIndex = MIGRATION_ORDER.indexOf(
    '20261206213000-enforce-platform-bootstrap-company-user-integrity.js'
  );
  const markerVerificationIndex = MIGRATION_ORDER.indexOf(
    '20261121200000-create-platform-bootstrap-completions.js'
  );
  const singlePlatformSuperAdminIndex = MIGRATION_ORDER.indexOf(
    '20261211200000-enforce-single-platform-super-admin.js'
  );
  assert.ok(ownershipIntegrityIndex < markerVerificationIndex);
  assert.ok(markerVerificationIndex < singlePlatformSuperAdminIndex);
  assert.doesNotThrow(() =>
    assertMigrationHistory(MIGRATION_ORDER.map((file) => ({ file })))
  );
  assert.throws(
    () => assertMigrationHistory([{ file: EXCLUDED_MIGRATIONS[0] }]),
    /Unrecognized SequelizeMeta/
  );
  class FakeUmzug {
    constructor(options) {
      this.options = options;
    }

    static migrationsList(migrations, params) {
      return { list: migrations, params };
    }
  }
  const fakeSequelize = {
    getQueryInterface() {
      return { sequelize: fakeSequelize };
    },
  };
  const fakeUmzug = createAllowlistedUmzug(FakeUmzug, fakeSequelize, {
    fake: 'sequelize-constructor',
  });
  assert.equal(fakeUmzug.options.storage, 'sequelize');
  assert.equal(fakeUmzug.options.storageOptions.tableName, 'SequelizeMeta');
  assert.equal(fakeUmzug.options.storageOptions.columnName, 'name');
  assert.deepStrictEqual(
    fakeUmzug.options.migrations.list.map((migration) => migration.name),
    MIGRATION_ORDER
  );
  assert.equal(
    fakeUmzug.options.migrations.list.some(
      (migration) => migration.name === EXCLUDED_MIGRATIONS[0]
    ),
    false
  );
  const allowlisted = createAllowlistedMigrations({
    sequelize: {},
  });
  assert.strictEqual(
    allowlisted.find(
      (migration) =>
        migration.name ===
        '20261206213000-enforce-platform-bootstrap-company-user-integrity.js'
    ).up,
    bootstrapIntegrityMigration.up
  );
  assert.strictEqual(
    allowlisted.find(
      (migration) =>
        migration.name ===
        '20261211200000-enforce-single-platform-super-admin.js'
    ).up,
    singlePlatformSuperAdminMigration.up
  );
  assert.notStrictEqual(
    allowlisted.find(
      (migration) =>
        migration.name ===
        '20261121200000-create-platform-bootstrap-completions.js'
    ).up,
    bootstrapMigration.up
  );
  const temporaryDirectory = fs.mkdtempSync(
    path.join(os.tmpdir(), 'musterbox-migrations-')
  );
  try {
    fs.writeFileSync(
      path.join(temporaryDirectory, '20260101000000-unknown.js'),
      'module.exports = {};'
    );
    assert.throws(
      () => assertMigrationInventory(temporaryDirectory),
      /Unclassified root migrations/
    );
  } finally {
    fs.rmSync(temporaryDirectory, { recursive: true, force: true });
  }
  assert.doesNotThrow(() => assertPostgresConfig({ dialect: 'postgres' }));
  assert.throws(
    () => assertPostgresConfig({ dialect: 'mssql' }),
    /only supports a PostgreSQL/
  );
});

test('migration history remains migrator-owned and inaccessible to the runtime role', () => {
  const packageRoot = path.resolve(
    __dirname,
    '..',
    'database',
    'postgresql',
    'fresh-install'
  );
  const manifest = JSON.parse(
    fs.readFileSync(path.join(packageRoot, 'manifest.json'), 'utf8')
  );
  const packageSql = manifest.sqlFiles
    .map((relative) =>
      fs.readFileSync(path.join(packageRoot, relative), 'utf8')
    )
    .join('\n');
  const migrationPolicySource = fs.readFileSync(
    path.join(__dirname, '..', 'migrations', 'helpers', 'migrationPolicy.js'),
    'utf8'
  );

  assert.equal(manifest.roleSeparation.sequelizeMetaOwner, 'musterbox_migrator');
  assert.match(packageSql, /CREATE TABLE public\."SequelizeMeta"/);
  assert.match(
    packageSql,
    /REVOKE ALL PRIVILEGES ON TABLE public\."SequelizeMeta"\s+FROM PUBLIC, musterbox_app/i
  );
  assert.doesNotMatch(
    packageSql,
    /^\s*GRANT\b[^;]*\bTO\s+musterbox_app\b[^;]*;/im
  );
  assert.match(
    migrationPolicySource,
    /tableName:\s*'SequelizeMeta'/
  );
});

test('Phase 4 validator matches production config and the ordered migration allowlist', () => {
  const expectedHistoryMatch = phase4ValidatorSource.match(
    /expected_history text\[\] := ARRAY\[([\s\S]*?)\];/
  );
  assert.ok(expectedHistoryMatch, 'Missing expected migration history');
  const expectedHistory = Array.from(
    expectedHistoryMatch[1].matchAll(/'([^']+\.js)'/g),
    ([, migrationName]) => migrationName
  );
  assert.deepEqual(expectedHistory, MIGRATION_ORDER);

  assert.match(
    phase4ValidatorSource,
    /SELECT array_agg\(expected\.name ORDER BY expected\.name\)[\s\S]*?FROM unnest\(expected_history\) AS expected\(name\)/
  );
  assert.match(
    phase4ValidatorSource,
    /SetEnvironmentVariable\('NODE_ENV', 'production', 'Process'\)/
  );
  assert.match(phase4ValidatorSource, /DB_PORT/);
  assert.match(phase4ValidatorSource, /DB_SSL/);
  assert.match(phase4ValidatorSource, /'verify-full'/);
  assert.match(phase4ValidatorSource, /'disable'/);
  assert.doesNotMatch(
    phase4ValidatorSource,
    /current backend config does not support DB_PORT or DB_SSL/
  );

  assert.match(
    phase4ValidatorSource,
    /if \(\$forbiddenDatabases -contains \$AdminDatabase\)/
  );
  assert.match(
    phase4ValidatorSource,
    /if \(\$connectedDatabase -cne \$targetDatabase\)/
  );
  assert.match(
    phase4ValidatorSource,
    /if \(\$confirmation -ceq "DELETE \$targetDatabase"\)/
  );
});

test('approved security and naming migrations cannot be rolled back destructively', async () => {
  await Promise.all(
    [
      partnerMigration,
      tokenMigration,
      sentimentMigration,
      bootstrapMigration,
      bootstrapIntegrityMigration,
      singlePlatformSuperAdminMigration,
    ].map((migration) =>
      assert.rejects(
        migration.down(),
        /forward-only|cannot be removed|drops application data/i
      )
    )
  );

  const baselineWrappers = createAllowlistedMigrations({
    sequelize: {},
  });
  await Promise.all(
    [
      '20261121200000-create-platform-bootstrap-completions.js',
      '20231207075353-create-sentiment-table-migration.js',
      '20260922000000-rename-tankhwapatra-code-to-partner-code.js',
    ].map((migrationName) => {
      const migration = baselineWrappers.find(
        (entry) => entry.name === migrationName
      );
      return assert.rejects(migration.down(), /forward-only/);
    })
  );
});
