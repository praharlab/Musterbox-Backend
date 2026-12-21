const { inspectTable, isVarchar255 } = require('./helpers/postgresSchema');

const TABLE = 'sn_codes';
const LEGACY_COLUMN = 'tankhwaPatra_code';
const TARGET_COLUMN = 'partner_code';
const LOCK_KEY = 731942601;

function decidePartnerCodeAction(columns) {
  const hasLegacy = Boolean(columns[LEGACY_COLUMN]);
  const hasTarget = Boolean(columns[TARGET_COLUMN]);

  if (hasLegacy && hasTarget) {
    throw new Error(
      'Both SN-code columns exist; refusing to choose or alter either column'
    );
  }
  if (!hasLegacy && !hasTarget) {
    throw new Error(
      'Neither SN-code column exists; refusing to create or infer the column'
    );
  }

  const column = hasLegacy ? columns[LEGACY_COLUMN] : columns[TARGET_COLUMN];
  if (!isVarchar255(column)) {
    throw new Error(
      `SN-code ${hasLegacy ? 'legacy' : 'target'} column must be VARCHAR(255) NOT NULL`
    );
  }
  return hasLegacy ? 'rename' : 'already-renamed';
}

async function verify(sequelize, transaction) {
  const { columns } = await inspectTable(sequelize, TABLE, transaction);
  if (columns[LEGACY_COLUMN] || !isVarchar255(columns[TARGET_COLUMN])) {
    throw new Error(
      'SN-code schema postcondition failed: partner_code VARCHAR(255) NOT NULL is required and the legacy column must be absent'
    );
  }
  return true;
}

module.exports = {
  async up(queryInterface) {
    const { sequelize } = queryInterface;
    await sequelize.transaction(async (transaction) => {
      await sequelize.query('SELECT pg_advisory_xact_lock(:lockKey)', {
        replacements: { lockKey: LOCK_KEY },
        transaction,
      });

      const { columns } = await inspectTable(sequelize, TABLE, transaction);
      if (decidePartnerCodeAction(columns) === 'rename') {
        await queryInterface.renameColumn(TABLE, LEGACY_COLUMN, TARGET_COLUMN, {
          transaction,
        });
      }

      await verify(sequelize, transaction);
    });
  },

  async down() {
    throw new Error(
      'The partner_code migration is forward-only; restoring tankhwaPatra_code is prohibited'
    );
  },

  verify,
  decidePartnerCodeAction,
};
