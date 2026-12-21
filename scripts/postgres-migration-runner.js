const path = require('path');
const Sequelize = require('sequelize');
// eslint-disable-next-line import/no-unresolved
const Umzug = require('umzug');
const configurations = require('../config/config');
const {
  MIGRATION_ORDER,
  assertMigrationHistory,
  assertMigrationInventory,
  createAllowlistedUmzug,
  getDatabaseConfig,
} = require('../migrations/helpers/migrationPolicy');

async function main() {
  const environment = process.env.NODE_ENV || 'development';
  const config = getDatabaseConfig(configurations, environment);
  const sequelize = config.use_env_variable
    ? new Sequelize(process.env[config.use_env_variable], config)
    : new Sequelize(config.database, config.username, config.password, {
        ...config,
        logging: false,
      });

  try {
    const migrationsDirectory = path.resolve(__dirname, '..', 'migrations');
    assertMigrationInventory(migrationsDirectory);

    const umzug = createAllowlistedUmzug(Umzug, sequelize, Sequelize);

    assertMigrationHistory(await umzug.executed());
    await umzug.up({ migrations: MIGRATION_ORDER });
    const executed = await umzug.executed();
    assertMigrationHistory(executed);

    const executedNames = new Set(
      executed.map((migration) => migration.file || migration.name)
    );
    const missing = MIGRATION_ORDER.filter((name) => !executedNames.has(name));
    if (missing.length > 0) {
      throw new Error(
        `Allowlisted migrations were not recorded by SequelizeMeta: ${missing.join(', ')}`
      );
    }
    console.log('PostgreSQL allowlisted migrations completed successfully.');
  } finally {
    await sequelize.close();
  }
}

if (require.main === module) {
  main().catch((error) => {
    console.error('PostgreSQL migration runner failed:', error.message);
    process.exitCode = 1;
  });
}

module.exports = { main };
