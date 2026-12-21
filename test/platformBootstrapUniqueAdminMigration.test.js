'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const migration = require('../migrations/20261211200000-enforce-single-platform-super-admin');

function createQueryInterface({ duplicateAdmins = [] } = {}) {
  const statements = [];
  const transaction = {};
  const sequelize = {
    async transaction(callback) {
      return callback(transaction);
    },
    async query(sql, options = {}) {
      statements.push({ sql: sql.trim(), options });
      if (sql.includes('HAVING COUNT(*) > 1')) {
        return duplicateAdmins;
      }
      return [];
    },
  };
  return { queryInterface: { sequelize }, statements, transaction };
}

test('locks userMasters and adds the permanent admin=2 unique index', async () => {
  const { queryInterface, statements, transaction } = createQueryInterface();

  await migration.up(queryInterface);

  assert.match(statements[0].sql, /pg_advisory_xact_lock/);
  assert.match(
    statements[1].sql,
    /LOCK TABLE public\."userMasters" IN SHARE ROW EXCLUSIVE MODE/
  );
  assert.match(statements[2].sql, /WHERE "admin" = 2/);
  assert.match(
    statements[3].sql,
    /CREATE UNIQUE INDEX "userMasters_single_platform_super_admin_uq"/
  );
  assert.match(statements[3].sql, /WHERE "admin" = 2/);
  for (const statement of statements) {
    assert.equal(statement.options.transaction, transaction);
    assert.equal(statement.options.logging, false);
  }
});

test('refuses to create the index when multiple platform admins already exist', async () => {
  const { queryInterface, statements } = createQueryInterface({
    duplicateAdmins: [{ admin: 2, accountCount: 2 }],
  });

  await assert.rejects(migration.up(queryInterface), /Multiple admin=2 users/);
  assert.equal(
    statements.some((statement) =>
      statement.sql.includes('CREATE UNIQUE INDEX')
    ),
    false
  );
});

test('does not allow rollback of the permanent uniqueness invariant', async () => {
  await assert.rejects(migration.down(), /cannot be removed/);
});
