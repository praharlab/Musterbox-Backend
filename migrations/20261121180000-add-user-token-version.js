const Sequelize = require('sequelize');
const {
  getColumns,
  hasDefaultZero,
  isInteger,
} = require('./helpers/postgresSchema');

const TABLE = 'userMasters';
const COLUMN = 'tokenVersion';
const LOCK_KEY = 731942601;

function tokenVersionState(column) {
  if (!column) {
    return 'absent';
  }
  if (
    !isInteger(column) ||
    column.isNullable !== 'NO' ||
    !hasDefaultZero(column.defaultValue)
  ) {
    throw new Error(
      'userMasters.tokenVersion exists with an incompatible definition; expected INTEGER NOT NULL DEFAULT 0'
    );
  }
  return 'matching';
}

async function verify(sequelize, transaction) {
  const columns = await getColumns(sequelize, TABLE, transaction);
  if (tokenVersionState(columns[COLUMN]) !== 'matching') {
    throw new Error(
      'tokenVersion schema postcondition failed: INTEGER NOT NULL DEFAULT 0 is required'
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

      const columns = await getColumns(sequelize, TABLE, transaction);
      if (tokenVersionState(columns[COLUMN]) === 'absent') {
        await queryInterface.addColumn(
          TABLE,
          COLUMN,
          {
            type: Sequelize.INTEGER,
            allowNull: false,
            defaultValue: 0,
          },
          { transaction }
        );
      }

      await verify(sequelize, transaction);
    });
  },

  async down() {
    throw new Error(
      'tokenVersion is authentication security state and cannot be removed by migration rollback'
    );
  },

  verify,
  tokenVersionState,
};
