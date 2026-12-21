const Sequelize = require('sequelize');

const SENTIMENT_MOODS = ['sad', 'happy', 'stressed', 'angry', 'notSure', 'ok'];

async function select(sequelize, sql, replacements, transaction) {
  return sequelize.query(sql, {
    replacements,
    transaction,
    type: Sequelize.QueryTypes.SELECT,
  });
}

async function inspectTable(sequelize, tableName, transaction) {
  const columnRows = await select(
    sequelize,
    `SELECT column_name AS name, data_type AS "dataType",
            character_maximum_length AS "maxLength", udt_name AS "typeName",
            is_nullable AS "isNullable", column_default AS "defaultValue"
       FROM information_schema.columns
      WHERE table_schema = 'public' AND table_name = :tableName
      ORDER BY ordinal_position`,
    { tableName },
    transaction
  );
  const constraintRows = await select(
    sequelize,
    `SELECT c.conname AS name, c.contype AS type,
            pg_get_constraintdef(c.oid) AS definition,
            c.convalidated AS validated,
            c.confupdtype::text AS "updateAction",
            c.confdeltype::text AS "deleteAction",
            con_namespace.nspname AS "referencingSchema",
            con_relation.relname AS "referencingTable",
            ref_namespace.nspname AS "referencedSchema",
            ref_relation.relname AS "referencedTable",
            ARRAY(
              SELECT a.attname::text
                FROM unnest(c.conkey) WITH ORDINALITY AS k(attnum, position)
                JOIN pg_attribute a
                  ON a.attrelid = c.conrelid AND a.attnum = k.attnum
               ORDER BY k.position
            ) AS columns,
            ARRAY(
              SELECT a.attname::text
                FROM unnest(c.confkey) WITH ORDINALITY AS k(attnum, position)
                JOIN pg_attribute a
                  ON a.attrelid = c.confrelid AND a.attnum = k.attnum
               ORDER BY k.position
            ) AS "referencedColumns"
       FROM pg_constraint c
       JOIN pg_class con_relation ON con_relation.oid = c.conrelid
       JOIN pg_namespace con_namespace
         ON con_namespace.oid = con_relation.relnamespace
       LEFT JOIN pg_class ref_relation ON ref_relation.oid = c.confrelid
       LEFT JOIN pg_namespace ref_namespace
         ON ref_namespace.oid = ref_relation.relnamespace
      WHERE c.conrelid = to_regclass(:qualifiedTable)`,
    { qualifiedTable: `public."${tableName}"` },
    transaction
  );
  return {
    columns: Object.fromEntries(
      columnRows.map((column) => [column.name, column])
    ),
    constraints: constraintRows,
  };
}

async function inspectEnum(sequelize, typeName, transaction) {
  return select(
    sequelize,
    `SELECT e.enumlabel AS label
       FROM pg_type t
       JOIN pg_enum e ON e.enumtypid = t.oid
      WHERE t.typname = :typeName
      ORDER BY e.enumsortorder`,
    { typeName },
    transaction
  );
}

async function inspectOwnedSequence(
  sequelize,
  tableName,
  columnName,
  transaction
) {
  const rows = await select(
    sequelize,
    `SELECT pg_get_serial_sequence(:qualifiedTable, :columnName) AS name`,
    {
      qualifiedTable: `public."${tableName}"`,
      columnName,
    },
    transaction
  );
  return rows[0] && rows[0].name;
}

function isVarchar255(column) {
  return (
    column &&
    column.dataType === 'character varying' &&
    Number(column.maxLength) === 255 &&
    column.isNullable === 'NO'
  );
}

function isInteger(column) {
  return column && column.dataType === 'integer';
}

function isCurrentTimestamp(value) {
  let normalized = String(value || '')
    .toLowerCase()
    .replace(/::timestamp(?: with time zone)?/g, '')
    .replace(/\s/g, '');
  while (normalized.startsWith('(') && normalized.endsWith(')')) {
    normalized = normalized.slice(1, -1);
  }
  return normalized === 'current_timestamp' || normalized === 'now()';
}

function hasDefaultZero(value) {
  return /^0(?:::integer)?$/i.test(
    String(value || '')
      .replace(/[()']/g, '')
      .trim()
  );
}

function normalizedName(value) {
  return String(value || '')
    .replace(/"/g, '')
    .replace(/^public\./i, '')
    .toLowerCase();
}

function sameColumns(left, right) {
  return (
    Array.isArray(left) &&
    left.length === right.length &&
    right.every((column, index) => left[index] === column)
  );
}

function assertForeignKey(
  constraints,
  {
    column,
    referencedTable,
    referencedColumn,
    updateAction,
    deleteAction,
    referencingSchema,
    referencingTable,
    referencedSchema,
    requireValidated = false,
  }
) {
  const matching = constraints.filter(
    (constraint) =>
      constraint.type === 'f' &&
      sameColumns(constraint.columns, [column])
  );

  if (
    matching.length !== 1 ||
    (referencingSchema &&
      matching[0].referencingSchema !== referencingSchema) ||
    (referencingTable &&
      matching[0].referencingTable !== referencingTable) ||
    (referencedSchema &&
      matching[0].referencedSchema !== referencedSchema) ||
    normalizedName(matching[0].referencedTable) !==
      normalizedName(referencedTable) ||
    !sameColumns(matching[0].referencedColumns, [referencedColumn]) ||
    matching[0].updateAction !== updateAction ||
    matching[0].deleteAction !== deleteAction ||
    (requireValidated && matching[0].validated !== true)
  ) {
    throw new Error(
      `Invalid foreign key on ${column}; expected ${referencedTable}.${referencedColumn} with approved actions`
    );
  }
  return matching[0];
}

function assertCompositeForeignKey(
  constraints,
  {
    columns,
    referencedTable,
    referencedColumns,
    updateAction,
    deleteAction,
  }
) {
  const matching = constraints.filter(
    (constraint) =>
      constraint.type === 'f' && sameColumns(constraint.columns, columns)
  );
  if (
    matching.length !== 1 ||
    normalizedName(matching[0].referencedTable) !==
      normalizedName(referencedTable) ||
    !sameColumns(matching[0].referencedColumns, referencedColumns) ||
    matching[0].updateAction !== updateAction ||
    matching[0].deleteAction !== deleteAction
  ) {
    throw new Error(
      `Invalid composite foreign key on ${columns.join(', ')}; expected ${referencedTable}(${referencedColumns.join(', ')}) with approved actions`
    );
  }
  return matching[0];
}

function assertPrimaryKey(constraints, columns) {
  if (
    !constraints.some(
      (constraint) =>
        constraint.type === 'p' && sameColumns(constraint.columns, columns)
    )
  ) {
    throw new Error(`Missing primary key on ${columns.join(', ')}`);
  }
}

function assertUnique(constraints, columns) {
  if (
    !constraints.some(
      (constraint) =>
        constraint.type === 'u' && sameColumns(constraint.columns, columns)
    )
  ) {
    throw new Error(`Missing unique constraint on ${columns.join(', ')}`);
  }
}

function assertSentimentColumnTypes(snapshot, enumLabels, ownedSequenceName) {
  const { columns } = snapshot;
  const expectedColumns = {
    id: (column) =>
      column.dataType === 'bigint' &&
      column.isNullable === 'NO' &&
      /nextval\(/i.test(column.defaultValue || ''),
    mood: (column) =>
      column.dataType === 'USER-DEFINED' &&
      column.typeName === 'enum_sentimentPunchIns_mood',
    createByIp: (column) =>
      column.dataType === 'character varying' &&
      Number(column.maxLength) === 255,
    createdAt: (column) => column.dataType === 'timestamp with time zone',
    updatedAt: (column) => column.dataType === 'timestamp with time zone',
    deletedAt: (column) => column.dataType === 'timestamp with time zone',
    userMasterId: (column) => column.dataType === 'integer',
  };

  Object.entries(expectedColumns).forEach(([name, predicate]) => {
    if (!columns[name] || !predicate(columns[name])) {
      throw new Error(`Invalid sentimentPunchIns.${name} definition`);
    }
  });
  if (
    !/sentimentPunchIns_id_seq/i.test(columns.id.defaultValue || '') ||
    normalizedName(ownedSequenceName) !== 'sentimentpunchins_id_seq'
  ) {
    throw new Error(
      'Invalid sentimentPunchIns.id sequence; expected the owned sentimentPunchIns_id_seq'
    );
  }
  if (
    enumLabels.length !== SENTIMENT_MOODS.length ||
    !SENTIMENT_MOODS.every((mood, index) => enumLabels[index] === mood)
  ) {
    throw new Error('Invalid sentiment mood enum definition');
  }
}

function validateSentimentSchema(snapshot, enumLabels, ownedSequenceName) {
  assertSentimentColumnTypes(snapshot, enumLabels, ownedSequenceName);
  const { columns, constraints } = snapshot;
  const expectedFinalState = {
    mood: (column) => column.isNullable === 'NO',
    createByIp: (column) => column.isNullable === 'YES',
    createdAt: (column) =>
      column.isNullable === 'NO' && isCurrentTimestamp(column.defaultValue),
    updatedAt: (column) =>
      column.isNullable === 'NO' && isCurrentTimestamp(column.defaultValue),
    deletedAt: (column) => column.isNullable === 'YES',
    userMasterId: (column) => column.isNullable === 'YES',
  };
  Object.entries(expectedFinalState).forEach(([name, predicate]) => {
    if (!predicate(columns[name])) {
      throw new Error(`Invalid sentimentPunchIns.${name} definition`);
    }
  });
  assertPrimaryKey(constraints, ['id']);
  assertForeignKey(constraints, {
    column: 'userMasterId',
    referencedTable: 'userMasters',
    referencedColumn: 'userMasterID',
    updateAction: 'c',
    deleteAction: 'n',
    referencingSchema: 'public',
    referencingTable: 'sentimentPunchIns',
    referencedSchema: 'public',
    requireValidated: true,
  });
}

function validateBootstrapMarkerSchema(snapshot) {
  const { columns, constraints } = snapshot;
  const expectedColumns = {
    bootstrapKey: (column) =>
      column.dataType === 'character varying' &&
      Number(column.maxLength) === 64 &&
      column.isNullable === 'NO',
    companyMasterID: (column) =>
      isInteger(column) && column.isNullable === 'NO',
    userMasterID: (column) => isInteger(column) && column.isNullable === 'NO',
    completedAt: (column) =>
      column.dataType === 'timestamp with time zone' &&
      column.isNullable === 'NO' &&
      isCurrentTimestamp(column.defaultValue),
  };

  Object.entries(expectedColumns).forEach(([name, predicate]) => {
    if (!columns[name] || !predicate(columns[name])) {
      throw new Error(
        `Invalid platformBootstrapCompletions.${name} definition`
      );
    }
  });

  const check = constraints.find(
    (constraint) =>
      constraint.type === 'c' &&
      /bootstrapkey/i.test(constraint.definition || '') &&
      /platform-super-admin-v1/.test(constraint.definition || '')
  );
  if (!check) {
    throw new Error('Missing fixed platform bootstrap key constraint');
  }

  assertPrimaryKey(constraints, ['bootstrapKey']);
  assertUnique(constraints, ['companyMasterID']);
  assertUnique(constraints, ['userMasterID']);
  assertForeignKey(constraints, {
    column: 'companyMasterID',
    referencedTable: 'companyMasters',
    referencedColumn: 'companyMasterID',
    updateAction: 'c',
    deleteAction: 'r',
  });
  assertForeignKey(constraints, {
    column: 'userMasterID',
    referencedTable: 'userMasters',
    referencedColumn: 'userMasterID',
    updateAction: 'c',
    deleteAction: 'r',
  });
}

function validateBootstrapMarkerIntegritySchema(markerSnapshot, userSnapshot) {
  const { columns, constraints } = markerSnapshot;
  const userColumns = userSnapshot.columns;
  const expectedMarkerColumns = {
    bootstrapKey: (column) =>
      column.dataType === 'character varying' &&
      Number(column.maxLength) === 64 &&
      column.isNullable === 'NO',
    companyMasterID: (column) =>
      column.dataType === 'bigint' && column.isNullable === 'NO',
    userMasterID: (column) =>
      isInteger(column) && column.isNullable === 'NO',
    completedAt: (column) =>
      column.dataType === 'timestamp with time zone' &&
      column.isNullable === 'NO' &&
      isCurrentTimestamp(column.defaultValue),
  };
  Object.entries(expectedMarkerColumns).forEach(([name, predicate]) => {
    if (!columns[name] || !predicate(columns[name])) {
      throw new Error(
        `Invalid platformBootstrapCompletions.${name} definition`
      );
    }
  });
  if (
    !userColumns.userMasterID ||
    !isInteger(userColumns.userMasterID) ||
    userColumns.userMasterID.isNullable !== 'NO' ||
    !userColumns.companyMasterId ||
    userColumns.companyMasterId.dataType !== 'bigint' ||
    userColumns.companyMasterId.isNullable !== 'NO'
  ) {
    throw new Error(
      'Invalid userMasters key/company columns; expected userMasterID INTEGER and companyMasterId BIGINT, both NOT NULL'
    );
  }

  const check = constraints.find(
    (constraint) =>
      constraint.type === 'c' &&
      /bootstrapkey/i.test(constraint.definition || '') &&
      /platform-super-admin-v1/.test(constraint.definition || '')
  );
  if (!check) {
    throw new Error('Missing fixed platform bootstrap key constraint');
  }

  assertPrimaryKey(constraints, ['bootstrapKey']);
  assertUnique(constraints, ['companyMasterID']);
  assertUnique(constraints, ['userMasterID']);
  assertPrimaryKey(userSnapshot.constraints, ['userMasterID']);
  assertUnique(userSnapshot.constraints, [
    'userMasterID',
    'companyMasterId',
  ]);
  assertForeignKey(constraints, {
    column: 'companyMasterID',
    referencedTable: 'companyMasters',
    referencedColumn: 'companyMasterID',
    updateAction: 'c',
    deleteAction: 'r',
  });
  assertForeignKey(constraints, {
    column: 'userMasterID',
    referencedTable: 'userMasters',
    referencedColumn: 'userMasterID',
    updateAction: 'c',
    deleteAction: 'r',
  });
  assertCompositeForeignKey(constraints, {
    columns: ['userMasterID', 'companyMasterID'],
    referencedTable: 'userMasters',
    referencedColumns: ['userMasterID', 'companyMasterId'],
    updateAction: 'c',
    deleteAction: 'r',
  });
}

module.exports = {
  SENTIMENT_MOODS,
  assertCompositeForeignKey,
  assertForeignKey,
  assertSentimentColumnTypes,
  getColumns: (sequelize, tableName, transaction) =>
    inspectTable(sequelize, tableName, transaction).then(
      (snapshot) => snapshot.columns
    ),
  hasDefaultZero,
  inspectEnum,
  inspectOwnedSequence,
  inspectTable,
  isCurrentTimestamp,
  isInteger,
  isVarchar255,
  validateBootstrapMarkerSchema,
  validateBootstrapMarkerIntegritySchema,
  validateSentimentSchema,
};
