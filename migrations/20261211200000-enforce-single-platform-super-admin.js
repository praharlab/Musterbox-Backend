'use strict';

const Sequelize = require('sequelize');

const INDEX_NAME = 'userMasters_single_platform_super_admin_uq';
const LOCK_KEY = 731942603;

function assertNoDuplicatePlatformAdmins(rows) {
  if (rows.length > 0) {
    throw new Error(
      'Multiple admin=2 users already exist; reconcile them before applying the platform administrator uniqueness migration'
    );
  }
}

module.exports = {
  async up(queryInterface) {
    const { sequelize } = queryInterface;
    await sequelize.transaction(async (transaction) => {
      await sequelize.query('SELECT pg_advisory_xact_lock(:lockKey)', {
        replacements: { lockKey: LOCK_KEY },
        transaction,
        logging: false,
      });
      await sequelize.query(
        'LOCK TABLE public."userMasters" IN SHARE ROW EXCLUSIVE MODE',
        { transaction, logging: false }
      );

      const duplicateAdmins = await sequelize.query(
        `SELECT "admin", COUNT(*)::integer AS "accountCount"
           FROM public."userMasters"
          WHERE "admin" = 2
          GROUP BY "admin"
         HAVING COUNT(*) > 1`,
        {
          transaction,
          type: Sequelize.QueryTypes.SELECT,
          logging: false,
        }
      );
      assertNoDuplicatePlatformAdmins(duplicateAdmins);

      await sequelize.query(
        `CREATE UNIQUE INDEX "${INDEX_NAME}"
           ON public."userMasters" ("admin")
        WHERE "admin" = 2`,
        { transaction, logging: false }
      );
    });
  },

  async down() {
    throw new Error(
      'Platform Super Admin uniqueness is permanent security state and cannot be removed by migration rollback'
    );
  },
  assertNoDuplicatePlatformAdmins,
};
