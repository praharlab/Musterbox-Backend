'use strict';

const BOOTSTRAP_KEY = 'platform-super-admin-v1';
const COMMIT_FAILURE_MESSAGE =
  'Bootstrap commit outcome is uncertain. Verify the bootstrap marker and its company/user records before retrying.';
const BOOTSTRAP_LOCK_SQL = `
  LOCK TABLE public."platformBootstrapCompletions", public."userMasters"
  IN SHARE ROW EXCLUSIVE MODE
`;

class PlatformBootstrapError extends Error {
  constructor(code, message, options = {}) {
    super(message, options);
    this.name = 'PlatformBootstrapError';
    this.code = code;
  }
}

function validateInput(input) {
  if (!input || typeof input !== 'object' || Array.isArray(input)) {
    throw new PlatformBootstrapError(
      'INVALID_INPUT',
      'Bootstrap input must be an object'
    );
  }

  const validated = { ...input };
  for (const field of [
    'company-name',
    'company-address',
    'first-name',
    'user-number',
  ]) {
    if (typeof validated[field] !== 'string' || !validated[field].trim()) {
      throw new PlatformBootstrapError(
        'INVALID_INPUT',
        `Missing required bootstrap field: ${field}`
      );
    }
    validated[field] = validated[field].trim();
    if (validated[field].length > 255) {
      throw new PlatformBootstrapError(
        'INVALID_INPUT',
        `Bootstrap field ${field} exceeds 255 characters`
      );
    }
  }

  if (
    validated.email !== undefined &&
    validated.email !== null &&
    validated.email !== '' &&
    (typeof validated.email !== 'string' || validated.email.length > 255)
  ) {
    throw new PlatformBootstrapError(
      'INVALID_INPUT',
      'Bootstrap email must be at most 255 characters'
    );
  }
  validated.email = validated.email ? validated.email.trim() : null;

  return validated;
}

function validatePassword(password) {
  if (typeof password !== 'string' || password.length === 0) {
    throw new PlatformBootstrapError(
      'INVALID_INPUT',
      'Password must not be empty'
    );
  }
  if (Buffer.byteLength(password, 'utf8') > 72) {
    throw new PlatformBootstrapError(
      'INVALID_INPUT',
      'Password must be no more than 72 UTF-8 bytes for bcrypt'
    );
  }
}

function hasExpectedId(actual, expected) {
  return (
    actual !== null &&
    actual !== undefined &&
    String(actual) === String(expected)
  );
}

function loadDependencies() {
  return {
    CompanyMaster: require('../models/companyMaster'),
    UserMaster: require('../models/userMaster'),
    bcrypt: require('bcrypt'),
    QueryTypes: require('sequelize').QueryTypes,
    sequelize: require('../config/database'),
  };
}

async function bootstrapPlatformSuperAdmin({
  input,
  password,
  dependencies = loadDependencies(),
}) {
  const validatedInput = validateInput(input);
  validatePassword(password);

  const { CompanyMaster, UserMaster, bcrypt, QueryTypes, sequelize } =
    dependencies;
  const transaction = await sequelize.transaction({ logging: false });
  let commitFailed = false;

  try {
    try {
      await sequelize.query(BOOTSTRAP_LOCK_SQL, {
        transaction,
        logging: false,
      });
    } catch (error) {
      const errorCode =
        error &&
        (error.code ||
          (error.original && error.original.code) ||
          (error.parent && error.parent.code));
      if (errorCode === '42P01') {
        throw new PlatformBootstrapError(
          'BOOTSTRAP_SCHEMA_UNAVAILABLE',
          'Platform bootstrap prerequisites are unavailable',
          { cause: error }
        );
      }
      throw error;
    }

    let existingMarkers;
    try {
      existingMarkers = await sequelize.query(
        `SELECT "bootstrapKey"
           FROM public."platformBootstrapCompletions"
          LIMIT 1`,
        { transaction, type: QueryTypes.SELECT, logging: false }
      );
    } catch (error) {
      throw new PlatformBootstrapError(
        'BOOTSTRAP_SCHEMA_UNAVAILABLE',
        'Platform bootstrap prerequisites are unavailable',
        { cause: error }
      );
    }
    if (existingMarkers.length > 0) {
      throw new PlatformBootstrapError(
        'ALREADY_COMPLETED',
        'Platform Super Admin bootstrap has already been completed'
      );
    }

    const existingPlatformAdmin = await UserMaster.findOne({
      where: { admin: 2 },
      transaction,
      logging: false,
    });
    if (existingPlatformAdmin) {
      throw new PlatformBootstrapError(
        'PLATFORM_ADMIN_EXISTS',
        'An existing admin=2 user was found; refusing to create another'
      );
    }

    const existingUserNumber = await UserMaster.findOne({
      where: { userNumber: validatedInput['user-number'] },
      transaction,
      logging: false,
    });
    if (existingUserNumber) {
      throw new PlatformBootstrapError(
        'USER_NUMBER_EXISTS',
        'The supplied userNumber already exists; choose a different login number'
      );
    }

    const salt = await bcrypt.genSalt(10);
    const passwordHash = bcrypt.hashSync(password, salt);
    const company = await CompanyMaster.create(
      {
        companyName: validatedInput['company-name'],
        companyAddress: validatedInput['company-address'],
        parentCompanyMasterID: 0,
        subCompanyRequired: 0,
        status: 1,
        createBy: null,
      },
      { transaction, logging: false }
    );
    const companyMasterID = company.companyMasterID;

    const user = await UserMaster.create(
      {
        firstName: validatedInput['first-name'],
        displayName: validatedInput['first-name'],
        userNumber: validatedInput['user-number'],
        companyMasterId: companyMasterID,
        admin: 2,
        password: passwordHash,
        email: validatedInput.email,
        status: 1,
        tokenVersion: 0,
        resetpassword: 1,
        createBy: null,
      },
      { transaction, logging: false }
    );
    const userMasterID = user.userMasterID;

    await company.update(
      { createBy: userMasterID },
      { transaction, logging: false }
    );

    const persistedCompany = await CompanyMaster.findOne({
      where: { companyMasterID },
      transaction,
      logging: false,
    });
    const persistedUser = await UserMaster.findOne({
      where: { userMasterID },
      transaction,
      logging: false,
    });
    if (
      !persistedCompany ||
      !hasExpectedId(persistedCompany.createBy, userMasterID) ||
      Number(persistedCompany.status) !== 1 ||
      !persistedUser ||
      Number(persistedUser.admin) !== 2 ||
      !hasExpectedId(persistedUser.companyMasterId, companyMasterID) ||
      Number(persistedUser.status) !== 1
    ) {
      throw new Error(
        'Created company and administrator relationships failed verification'
      );
    }

    await sequelize.query(
      `INSERT INTO public."platformBootstrapCompletions"
         ("bootstrapKey", "companyMasterID", "userMasterID")
       VALUES
         (:bootstrapKey, :companyMasterID, :userMasterID)`,
      {
        replacements: {
          bootstrapKey: BOOTSTRAP_KEY,
          companyMasterID,
          userMasterID,
        },
        transaction,
        logging: false,
      }
    );

    const markers = await sequelize.query(
      `SELECT "bootstrapKey", "companyMasterID", "userMasterID"
         FROM public."platformBootstrapCompletions"
        WHERE "bootstrapKey" = :bootstrapKey`,
      {
        replacements: { bootstrapKey: BOOTSTRAP_KEY },
        transaction,
        type: QueryTypes.SELECT,
        logging: false,
      }
    );
    if (
      markers.length !== 1 ||
      markers[0].bootstrapKey !== BOOTSTRAP_KEY ||
      !hasExpectedId(markers[0].companyMasterID, companyMasterID) ||
      !hasExpectedId(markers[0].userMasterID, userMasterID)
    ) {
      throw new Error('Bootstrap marker failed verification');
    }

    try {
      await transaction.commit();
    } catch (commitError) {
      commitFailed = true;
      let rollbackFailed = false;
      if (!transaction.finished) {
        try {
          await transaction.rollback();
        } catch {
          rollbackFailed = true;
        }
      }

      throw new PlatformBootstrapError(
        'COMMIT_UNCERTAIN',
        rollbackFailed
          ? `${COMMIT_FAILURE_MESSAGE} Rollback could not be confirmed.`
          : COMMIT_FAILURE_MESSAGE,
        { cause: commitError }
      );
    }
    return { companyMasterID, userMasterID };
  } catch (error) {
    if (!commitFailed && !transaction.finished) {
      try {
        await transaction.rollback();
      } catch (rollbackError) {
        const rollbackMessage =
          rollbackError instanceof Error
            ? rollbackError.message
            : String(rollbackError);
        throw new Error(
          `${error.message}; transaction rollback also failed: ${rollbackMessage}`,
          { cause: error }
        );
      }
    }
    throw error;
  }
}

module.exports = {
  BOOTSTRAP_KEY,
  BOOTSTRAP_LOCK_SQL,
  COMMIT_FAILURE_MESSAGE,
  PlatformBootstrapError,
  bootstrapPlatformSuperAdmin,
  validateInput,
  validatePassword,
};
