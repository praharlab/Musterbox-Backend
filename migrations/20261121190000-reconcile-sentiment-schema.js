const Sequelize = require('sequelize');
const {
  SENTIMENT_MOODS,
  assertSentimentColumnTypes,
  inspectEnum,
  inspectOwnedSequence,
  inspectTable,
  isCurrentTimestamp,
  validateSentimentSchema,
} = require('./helpers/postgresSchema');

const TABLE = 'sentimentPunchIns';
const TYPE = 'enum_sentimentPunchIns_mood';
const LOCK_KEY = 731942601;
const FK_NAME = 'sentimentPunchIns_userMasterId_fkey';

function sentimentTableAction(snapshot, enumLabels, sequenceName) {
  if (Object.keys(snapshot.columns).length === 0) {
    return 'create';
  }
  assertSentimentColumnTypes(snapshot, enumLabels, sequenceName);
  const { columns, constraints } = snapshot;
  const expectedColumnNames = [
    'id',
    'mood',
    'createByIp',
    'createdAt',
    'updatedAt',
    'deletedAt',
    'userMasterId',
  ];
  const hasExpectedColumns =
    Object.keys(columns).length === expectedColumnNames.length &&
    expectedColumnNames.every((name) =>
      Object.prototype.hasOwnProperty.call(columns, name)
    );
  const userMasterForeignKeys = constraints.filter(
    (constraint) =>
      constraint.type === 'f' &&
      Array.isArray(constraint.columns) &&
      constraint.columns.includes('userMasterId')
  );
  const schemaConstraints = constraints.filter(
    (constraint) => constraint.type !== 'n'
  );
  const isFinal =
    hasExpectedColumns &&
    schemaConstraints.length === 2 &&
    columns.mood.isNullable === 'NO' &&
    columns.createByIp.isNullable === 'YES' &&
    columns.createdAt.isNullable === 'NO' &&
    isCurrentTimestamp(columns.createdAt.defaultValue) &&
    columns.updatedAt.isNullable === 'NO' &&
    isCurrentTimestamp(columns.updatedAt.defaultValue) &&
    columns.deletedAt.isNullable === 'YES' &&
    columns.userMasterId.isNullable === 'YES' &&
    constraints.some(
      (constraint) =>
        constraint.type === 'p' &&
        Array.isArray(constraint.columns) &&
        constraint.columns.length === 1 &&
        constraint.columns[0] === 'id'
    ) &&
    userMasterForeignKeys.length === 1 &&
    isExpectedForeignKey(userMasterForeignKeys[0]);
  if (isFinal) {
    return 'already-final';
  }
  return 'reconcile';
}

function isExpectedForeignKey(constraint) {
  return (
    constraint.type === 'f' &&
    constraint.validated === true &&
    constraint.referencingSchema === 'public' &&
    constraint.referencingTable === TABLE &&
    constraint.referencedSchema === 'public' &&
    constraint.referencedTable === 'userMasters' &&
    Array.isArray(constraint.columns) &&
    constraint.columns.length === 1 &&
    constraint.columns[0] === 'userMasterId' &&
    Array.isArray(constraint.referencedColumns) &&
    constraint.referencedColumns.length === 1 &&
    constraint.referencedColumns[0] === 'userMasterID' &&
    constraint.updateAction === 'c' &&
    constraint.deleteAction === 'n'
  );
}

function sentimentForeignKeyAction(constraints) {
  const namedForeignKeys = constraints.filter(
    (constraint) => constraint.name === FK_NAME
  );
  const userMasterForeignKeys = constraints.filter(
    (constraint) =>
      constraint.type === 'f' &&
      Array.isArray(constraint.columns) &&
      constraint.columns.includes('userMasterId')
  );

  if (namedForeignKeys.length > 1 || userMasterForeignKeys.length > 1) {
    throw new Error(
      'Ambiguous sentimentPunchIns userMasterId foreign keys; refusing to alter them'
    );
  }

  const existingForeignKey =
    namedForeignKeys[0] || userMasterForeignKeys[0];
  if (!existingForeignKey) {
    return 'add';
  }
  if (!isExpectedForeignKey(existingForeignKey)) {
    const name = existingForeignKey.name || '(unnamed)';
    throw new Error(
      `Existing sentimentPunchIns foreign key ${name} does not match the approved definition: it must be a validated constraint in public.sentimentPunchIns referencing public.userMasters(userMasterID) from userMasterId with ON UPDATE CASCADE and ON DELETE SET NULL; refusing to alter it`
    );
  }
  return 'already-correct';
}

async function verify(sequelize, transaction) {
  const snapshot = await inspectTable(sequelize, TABLE, transaction);
  const enumRows = await inspectEnum(sequelize, TYPE, transaction);
  const sequenceName = await inspectOwnedSequence(
    sequelize,
    TABLE,
    'id',
    transaction
  );
  validateSentimentSchema(
    snapshot,
    enumRows.map((row) => row.label),
    sequenceName
  );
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

      let enumRows = await inspectEnum(sequelize, TYPE, transaction);
      if (enumRows.length === 0) {
        await sequelize.query(
          `CREATE TYPE public."${TYPE}" AS ENUM (${SENTIMENT_MOODS.map(
            (mood) => `'${mood}'`
          ).join(', ')})`,
          { transaction }
        );
        enumRows = await inspectEnum(sequelize, TYPE, transaction);
      }
      if (
        enumRows.length !== SENTIMENT_MOODS.length ||
        !SENTIMENT_MOODS.every((mood, index) => enumRows[index].label === mood)
      ) {
        throw new Error(
          'Existing sentiment mood enum does not match the approved definition'
        );
      }

      let snapshot = await inspectTable(sequelize, TABLE, transaction);
      const foreignKeyAction = sentimentForeignKeyAction(snapshot.constraints);
      const tableAction = sentimentTableAction(
        snapshot,
        enumRows.map((row) => row.label),
        await inspectOwnedSequence(sequelize, TABLE, 'id', transaction)
      );
      if (tableAction === 'already-final') {
        return;
      }
      if (tableAction === 'create') {
        await sequelize.query(
          `CREATE TABLE public."${TABLE}" (
             id BIGSERIAL PRIMARY KEY,
             mood public."${TYPE}" NOT NULL,
             "createByIp" character varying(255),
             "createdAt" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
             "updatedAt" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
             "deletedAt" timestamp with time zone,
             "userMasterId" integer
           )`,
          { transaction }
        );
        snapshot = await inspectTable(sequelize, TABLE, transaction);
      }

      assertSentimentColumnTypes(
        snapshot,
        enumRows.map((row) => row.label),
        await inspectOwnedSequence(sequelize, TABLE, 'id', transaction)
      );

      const nullCounts = await sequelize.query(
        `SELECT
           COUNT(*) FILTER (WHERE mood IS NULL)::integer AS "nullMoods",
           COUNT(*) FILTER (WHERE "createdAt" IS NULL)::integer AS "nullCreatedAt",
           COUNT(*) FILTER (WHERE "updatedAt" IS NULL)::integer AS "nullUpdatedAt"
         FROM public."${TABLE}"`,
        { transaction, type: Sequelize.QueryTypes.SELECT }
      );
      const counts = nullCounts[0];
      if (
        Number(counts.nullMoods) > 0 ||
        Number(counts.nullCreatedAt) > 0 ||
        Number(counts.nullUpdatedAt) > 0
      ) {
        throw new Error(
          'Existing sentimentPunchIns rows contain NULL mood or timestamp values; no values were changed'
        );
      }

      await sequelize.query(
        `ALTER TABLE public."${TABLE}"
           ALTER COLUMN mood SET NOT NULL,
           ALTER COLUMN "createdAt" SET DEFAULT CURRENT_TIMESTAMP,
           ALTER COLUMN "createdAt" SET NOT NULL,
           ALTER COLUMN "updatedAt" SET DEFAULT CURRENT_TIMESTAMP,
           ALTER COLUMN "updatedAt" SET NOT NULL`,
        { transaction }
      );

      if (foreignKeyAction === 'add') {
        await queryInterface.addConstraint(TABLE, {
          fields: ['userMasterId'],
          type: 'foreign key',
          name: FK_NAME,
          references: {
            table: 'userMasters',
            field: 'userMasterID',
          },
          onUpdate: 'CASCADE',
          onDelete: 'SET NULL',
          transaction,
        });
      }

      await verify(sequelize, transaction);
    });
  },

  async down() {
    throw new Error(
      'Sentiment reconciliation is forward-only; the historical down migration drops application data'
    );
  },

  verify,
  isExpectedForeignKey,
  sentimentForeignKeyAction,
  sentimentTableAction,
};
