const {
  inspectTable,
  validateBootstrapMarkerSchema,
} = require('./helpers/postgresSchema');

const TABLE = 'platformBootstrapCompletions';
const LOCK_KEY = 731942601;

function bootstrapMarkerAction(snapshot) {
  if (Object.keys(snapshot.columns).length === 0) {
    return 'create';
  }
  validateBootstrapMarkerSchema(snapshot);
  return 'matching';
}

async function verify(sequelize, transaction) {
  const snapshot = await inspectTable(sequelize, TABLE, transaction);
  validateBootstrapMarkerSchema(snapshot);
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

      const snapshot = await inspectTable(sequelize, TABLE, transaction);
      if (bootstrapMarkerAction(snapshot) === 'create') {
        await sequelize.query(
          `CREATE TABLE public."${TABLE}" (
             "bootstrapKey" character varying(64) NOT NULL,
             "companyMasterID" integer NOT NULL,
             "userMasterID" integer NOT NULL,
             "completedAt" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
             CONSTRAINT "platformBootstrapCompletions_pkey"
               PRIMARY KEY ("bootstrapKey"),
             CONSTRAINT "platformBootstrapCompletions_bootstrapKey_check"
               CHECK ("bootstrapKey" = 'platform-super-admin-v1'),
             CONSTRAINT "platformBootstrapCompletions_companyMasterID_key"
               UNIQUE ("companyMasterID"),
             CONSTRAINT "platformBootstrapCompletions_userMasterID_key"
               UNIQUE ("userMasterID"),
             CONSTRAINT "platformBootstrapCompletions_companyMasterID_fkey"
               FOREIGN KEY ("companyMasterID")
               REFERENCES public."companyMasters" ("companyMasterID")
               ON UPDATE CASCADE ON DELETE RESTRICT,
             CONSTRAINT "platformBootstrapCompletions_userMasterID_fkey"
               FOREIGN KEY ("userMasterID")
               REFERENCES public."userMasters" ("userMasterID")
               ON UPDATE CASCADE ON DELETE RESTRICT
           )`,
          { transaction }
        );
      }

      await verify(sequelize, transaction);
    });
  },

  async down() {
    throw new Error(
      'Platform bootstrap completion is permanent security state and cannot be removed by migration rollback'
    );
  },

  verify,
  bootstrapMarkerAction,
};
