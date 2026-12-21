const fs = require('fs');
const partner = require('../20261121170000-reconcile-partner-code');
const tokenVersion = require('../20261121180000-add-user-token-version');
const sentiment = require('../20261121190000-reconcile-sentiment-schema');
const bootstrapIntegrity = require('../20261206213000-enforce-platform-bootstrap-company-user-integrity');
const singlePlatformSuperAdmin = require('../20261211200000-enforce-single-platform-super-admin');

const MIGRATION_ORDER = [
  '20261121170000-reconcile-partner-code.js',
  '20261121180000-add-user-token-version.js',
  '20261121190000-reconcile-sentiment-schema.js',
  '20261206213000-enforce-platform-bootstrap-company-user-integrity.js',
  '20261121200000-create-platform-bootstrap-completions.js',
  '20261211200000-enforce-single-platform-super-admin.js',
  '20231207075353-create-sentiment-table-migration.js',
  '20260922000000-rename-tankhwapatra-code-to-partner-code.js',
];
const EXCLUDED_MIGRATIONS = ['20261121202000-add-punch-log-unique-indexes.js'];

function assertMigrationInventory(migrationsDirectory) {
  const found = fs
    .readdirSync(migrationsDirectory)
    .filter((name) => name.endsWith('.js'))
    .sort();
  const allowed = new Set([...MIGRATION_ORDER, ...EXCLUDED_MIGRATIONS]);
  const unknown = found.filter((name) => !allowed.has(name));
  if (unknown.length > 0) {
    throw new Error(
      `Unclassified root migrations found: ${unknown.join(', ')}`
    );
  }
  const missing = MIGRATION_ORDER.filter((name) => !found.includes(name));
  if (missing.length > 0) {
    throw new Error(
      `Allowlisted migrations are missing: ${missing.join(', ')}`
    );
  }
  return found;
}

function migrationName(executedMigration) {
  return executedMigration.file || executedMigration.name;
}

function assertMigrationHistory(executedMigrations) {
  const allowed = new Set(MIGRATION_ORDER);
  const unknown = executedMigrations
    .map(migrationName)
    .filter((name) => !name || !allowed.has(name));
  if (unknown.length > 0) {
    throw new Error(
      `Unrecognized SequelizeMeta entries found: ${unknown.join(', ')}`
    );
  }
}

function createAllowlistedMigrations(queryInterface) {
  const forwardOnly = (migration) => ({
    up: migration.up,
    down: migration.down,
  });
  const verifyOnly = (verify) => ({
    up: () => verify(queryInterface.sequelize),
    down: async () => {
      throw new Error('Baseline reconciliation migrations are forward-only');
    },
  });

  return [
    { name: MIGRATION_ORDER[0], ...forwardOnly(partner) },
    { name: MIGRATION_ORDER[1], ...forwardOnly(tokenVersion) },
    { name: MIGRATION_ORDER[2], ...forwardOnly(sentiment) },
    { name: MIGRATION_ORDER[3], ...forwardOnly(bootstrapIntegrity) },
    {
      name: MIGRATION_ORDER[4],
      ...verifyOnly(bootstrapIntegrity.verify),
    },
    { name: MIGRATION_ORDER[5], ...forwardOnly(singlePlatformSuperAdmin) },
    {
      name: MIGRATION_ORDER[6],
      ...verifyOnly(sentiment.verify),
    },
    {
      name: MIGRATION_ORDER[7],
      ...verifyOnly(partner.verify),
    },
  ];
}

function createAllowlistedUmzug(Umzug, sequelize, Sequelize) {
  const queryInterface = sequelize.getQueryInterface();
  return new Umzug({
    migrations: Umzug.migrationsList(
      createAllowlistedMigrations(queryInterface),
      [queryInterface, Sequelize]
    ),
    storage: 'sequelize',
    storageOptions: {
      sequelize,
      tableName: 'SequelizeMeta',
      columnName: 'name',
    },
    logging: false,
  });
}

function assertPostgresConfig(config) {
  if (!config || String(config.dialect).toLowerCase() !== 'postgres') {
    throw new Error(
      'The explicit migration runner only supports a PostgreSQL configuration'
    );
  }
}

function getDatabaseConfig(configurations, environment) {
  const config = configurations[environment];
  if (!config) {
    throw new Error(
      `No database configuration for environment "${environment}"`
    );
  }
  assertPostgresConfig(config);
  return config;
}

module.exports = {
  EXCLUDED_MIGRATIONS,
  MIGRATION_ORDER,
  assertMigrationHistory,
  assertMigrationInventory,
  assertPostgresConfig,
  createAllowlistedMigrations,
  createAllowlistedUmzug,
  getDatabaseConfig,
};
