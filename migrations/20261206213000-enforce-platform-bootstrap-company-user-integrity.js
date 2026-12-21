const Sequelize = require('sequelize');
const {
  inspectTable,
  isInteger,
  validateBootstrapMarkerSchema,
  validateBootstrapMarkerIntegritySchema,
} = require('./helpers/postgresSchema');

const TABLE = 'platformBootstrapCompletions';
const LOCK_KEY = 731942602;
const USER_PAIR_UNIQUE_NAME = 'userMasters_userMasterID_companyMasterId_key';
const COMPANY_FK_NAME =
  'platformBootstrapCompletions_companyMasterID_fkey';

function assertUserMasterBaseSchema(snapshot) {
  const { columns, constraints } = snapshot;
  if (
    !columns.userMasterID ||
    !isInteger(columns.userMasterID) ||
    columns.userMasterID.isNullable !== 'NO' ||
    !columns.companyMasterId ||
    columns.companyMasterId.dataType !== 'bigint' ||
    columns.companyMasterId.isNullable !== 'NO'
  ) {
    throw new Error(
      'Invalid userMasters schema; expected userMasterID INTEGER and companyMasterId BIGINT, both NOT NULL'
    );
  }
  if (
    !constraints.some(
      (constraint) =>
        constraint.type === 'p' &&
        Array.isArray(constraint.columns) &&
        constraint.columns.length === 1 &&
        constraint.columns[0] === 'userMasterID'
    )
  ) {
    throw new Error('Invalid userMasters primary key');
  }
}

function hasUserPairUnique(snapshot) {
  return snapshot.constraints.some(
    (constraint) =>
      constraint.type === 'u' &&
      Array.isArray(constraint.columns) &&
      constraint.columns.length === 2 &&
      constraint.columns[0] === 'userMasterID' &&
      constraint.columns[1] === 'companyMasterId'
  );
}

function markerSchemaAction(markerSnapshot, userSnapshot) {
  assertUserMasterBaseSchema(userSnapshot);
  if (Object.keys(markerSnapshot.columns).length === 0) {
    return 'create';
  }

  const companyColumn = markerSnapshot.columns.companyMasterID;
  if (!companyColumn) {
    throw new Error(
      'Incompatible platformBootstrapCompletions schema; missing companyMasterID'
    );
  }
  if (companyColumn.dataType === 'integer') {
    validateBootstrapMarkerSchema(markerSnapshot);
    if (
      markerSnapshot.constraints.some(
        (constraint) =>
          constraint.type === 'f' &&
          Array.isArray(constraint.columns) &&
          constraint.columns.length > 1 &&
          constraint.columns.some((column) =>
            ['companyMasterID', 'userMasterID'].includes(column)
          )
      )
    ) {
      throw new Error(
        'Incompatible partial platform bootstrap ownership constraint; refusing to alter the marker schema'
      );
    }
    return 'upgrade';
  }
  if (companyColumn.dataType === 'bigint') {
    validateBootstrapMarkerIntegritySchema(markerSnapshot, userSnapshot);
    return 'already-final';
  }
  throw new Error(
    'Incompatible platformBootstrapCompletions.companyMasterID; expected INTEGER or BIGINT'
  );
}

function assertMarkerCompanyOwnership(rows) {
  if (rows.length > 0) {
    throw new Error(
      'Platform bootstrap marker references a user belonging to a different company; no schema or row changes were applied'
    );
  }
}

function assertUniqueNameAvailable(snapshot) {
  const namedConstraint = snapshot.constraints.find(
    (constraint) => constraint.name === USER_PAIR_UNIQUE_NAME
  );
  if (
    namedConstraint &&
    !(
      namedConstraint.type === 'u' &&
      Array.isArray(namedConstraint.columns) &&
      namedConstraint.columns.length === 2 &&
      namedConstraint.columns[0] === 'userMasterID' &&
      namedConstraint.columns[1] === 'companyMasterId'
    )
  ) {
    throw new Error(
      `Incompatible userMasters constraint named ${USER_PAIR_UNIQUE_NAME}`
    );
  }
}

async function ensureUserPairUnique(queryInterface, userSnapshot, transaction) {
  assertUniqueNameAvailable(userSnapshot);
  if (!hasUserPairUnique(userSnapshot)) {
    await queryInterface.addConstraint('userMasters', {
      fields: ['userMasterID', 'companyMasterId'],
      type: 'unique',
      name: USER_PAIR_UNIQUE_NAME,
      transaction,
    });
  }
}

async function lockTables(sequelize, transaction, includeMarker) {
  const tables = includeMarker
    ? 'public."platformBootstrapCompletions", public."userMasters"'
    : 'public."userMasters"';
  await sequelize.query(`LOCK TABLE ${tables} IN SHARE ROW EXCLUSIVE MODE`, {
    transaction,
  });
}

async function verify(sequelize, transaction) {
  const markerSnapshot = await inspectTable(sequelize, TABLE, transaction);
  const userSnapshot = await inspectTable(
    sequelize,
    'userMasters',
    transaction
  );
  validateBootstrapMarkerIntegritySchema(markerSnapshot, userSnapshot);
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

      const markerSnapshot = await inspectTable(sequelize, TABLE, transaction);
      const userSnapshot = await inspectTable(
        sequelize,
        'userMasters',
        transaction
      );
      const action = markerSchemaAction(markerSnapshot, userSnapshot);
      await lockTables(sequelize, transaction, action !== 'create');

      if (action === 'already-final') {
        await verify(sequelize, transaction);
        return;
      }

      if (action === 'upgrade') {
        const mismatchedRows = await sequelize.query(
          `SELECT marker."bootstrapKey"
             FROM public."${TABLE}" AS marker
             LEFT JOIN public."userMasters" AS user_master
               ON user_master."userMasterID" = marker."userMasterID"
            WHERE user_master."userMasterID" IS NULL
               OR marker."companyMasterID"::bigint
                    IS DISTINCT FROM user_master."companyMasterId"`,
          {
            transaction,
            type: Sequelize.QueryTypes.SELECT,
          }
        );
        assertMarkerCompanyOwnership(mismatchedRows);

        const companyForeignKey = markerSnapshot.constraints.find(
          (constraint) =>
            constraint.type === 'f' &&
            Array.isArray(constraint.columns) &&
            constraint.columns.length === 1 &&
            constraint.columns[0] === 'companyMasterID'
        );
        if (!companyForeignKey || companyForeignKey.name !== COMPANY_FK_NAME) {
          throw new Error(
            `Incompatible platform bootstrap company foreign key; expected ${COMPANY_FK_NAME}`
          );
        }

        await ensureUserPairUnique(queryInterface, userSnapshot, transaction);
        await queryInterface.removeConstraint(TABLE, COMPANY_FK_NAME, {
          transaction,
        });
        await sequelize.query(
          `ALTER TABLE public."${TABLE}"
             ALTER COLUMN "companyMasterID" TYPE BIGINT
             USING "companyMasterID"::bigint`,
          { transaction }
        );
        await sequelize.query(
          `ALTER TABLE public."${TABLE}"
             ADD CONSTRAINT "${COMPANY_FK_NAME}"
             FOREIGN KEY ("companyMasterID")
             REFERENCES public."companyMasters" ("companyMasterID")
             ON UPDATE CASCADE ON DELETE RESTRICT`,
          { transaction }
        );
        await sequelize.query(
          `ALTER TABLE public."${TABLE}"
             ADD CONSTRAINT "platformBootstrapCompletions_user_company_fkey"
             FOREIGN KEY ("userMasterID", "companyMasterID")
             REFERENCES public."userMasters" ("userMasterID", "companyMasterId")
             ON UPDATE CASCADE ON DELETE RESTRICT`,
          { transaction }
        );
      } else {
        await ensureUserPairUnique(queryInterface, userSnapshot, transaction);
        await sequelize.query(
          `CREATE TABLE public."${TABLE}" (
             "bootstrapKey" character varying(64) NOT NULL,
             "companyMasterID" bigint NOT NULL,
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
             CONSTRAINT "${COMPANY_FK_NAME}"
               FOREIGN KEY ("companyMasterID")
               REFERENCES public."companyMasters" ("companyMasterID")
               ON UPDATE CASCADE ON DELETE RESTRICT,
             CONSTRAINT "platformBootstrapCompletions_userMasterID_fkey"
               FOREIGN KEY ("userMasterID")
               REFERENCES public."userMasters" ("userMasterID")
               ON UPDATE CASCADE ON DELETE RESTRICT,
             CONSTRAINT "platformBootstrapCompletions_user_company_fkey"
               FOREIGN KEY ("userMasterID", "companyMasterID")
               REFERENCES public."userMasters" ("userMasterID", "companyMasterId")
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
      'Platform bootstrap completion integrity is permanent security state and cannot be removed by migration rollback'
    );
  },
  assertMarkerCompanyOwnership,
  assertUserMasterBaseSchema,
  hasUserPairUnique,
  markerSchemaAction,
  verify,
};
