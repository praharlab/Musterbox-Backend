const assert = require('node:assert/strict');
const test = require('node:test');
const dotenv = require('dotenv');
const { getDatabaseConfig } = require('../migrations/helpers/migrationPolicy');

const configPath = require.resolve('../config/config');

function loadConfigurations(environmentOverrides) {
  const originalDotenvConfig = dotenv.config;
  const originalEnvironmentValues = new Map();

  Object.keys(environmentOverrides).forEach((name) => {
    originalEnvironmentValues.set(name, process.env[name]);
  });

  dotenv.config = () => ({});
  Object.entries(environmentOverrides).forEach(([name, value]) => {
    process.env[name] = value;
  });
  delete require.cache[configPath];

  try {
    return require(configPath);
  } finally {
    dotenv.config = originalDotenvConfig;
    originalEnvironmentValues.forEach((value, name) => {
      if (value === undefined) {
        delete process.env[name];
      } else {
        process.env[name] = value;
      }
    });
    delete require.cache[configPath];
  }
}

test('selects PostgreSQL production config and preserves development config', () => {
  const configurations = loadConfigurations({
    DB_HOST: 'db.example.test',
    DB_PORT: '5433',
    DB_DATABASE: 'musterbox_test',
    DB_USER: 'test_user',
    DB_PASSWORD: 'test_password',
    DB_DIALECT: 'postgres',
    DB_SSL: 'true',
  });

  assert.deepEqual(getDatabaseConfig(configurations, 'development'), {
    username: 'test_user',
    password: 'test_password',
    database: 'musterbox_test',
    host: 'db.example.test',
    dialect: 'postgres',
  });
  assert.deepEqual(getDatabaseConfig(configurations, 'production'), {
    username: 'test_user',
    password: 'test_password',
    database: 'musterbox_test',
    host: 'db.example.test',
    port: 5433,
    dialect: 'postgres',
    dialectOptions: {
      useUTC: false,
      ssl: { require: true, rejectUnauthorized: true },
    },
  });
});

test('production PostgreSQL config supports disabled SSL and an unset port', () => {
  const configurations = loadConfigurations({
    DB_HOST: 'db.example.test',
    DB_DATABASE: 'musterbox_test',
    DB_USER: 'test_user',
    DB_PASSWORD: 'test_password',
    DB_DIALECT: 'postgres',
    DB_SSL: 'false',
  });

  assert.deepEqual(getDatabaseConfig(configurations, 'production'), {
    username: 'test_user',
    password: 'test_password',
    database: 'musterbox_test',
    host: 'db.example.test',
    port: undefined,
    dialect: 'postgres',
    dialectOptions: { useUTC: false },
  });
});
