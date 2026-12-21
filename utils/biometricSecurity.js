function authorizationError(message = 'Authorization Denied!', statusCode = 403) {
  const error = new Error(message);
  error.statusCode = statusCode;
  return error;
}

function isPrivilegedBiometricAdmin(req) {
  return [3, 4].includes(Number(req && req.userDetails && req.userDetails.admin));
}

function requireBiometricAdmin(req) {
  if (!isPrivilegedBiometricAdmin(req)) {
    throw authorizationError();
  }
}

function authenticatedCompanyId(req) {
  const companyId = Number(req && req.userDetails && req.userDetails.companyMasterId);
  if (!Number.isInteger(companyId) || companyId <= 0) {
    throw authorizationError();
  }
  return companyId;
}

async function getAuthorizedBiometricIntegration(req, biometricIntegration, body) {
  requireBiometricAdmin(req);
  const companyId = authenticatedCompanyId(req);
  const requestedIntegrationId =
    body && (body.biometricIntegrationID || body.integrationID || body.integrationId);

  const where = {
    companyMasterID: companyId,
    status: 1,
  };
  if (requestedIntegrationId !== undefined && requestedIntegrationId !== null) {
    const integrationId = Number(requestedIntegrationId);
    if (!Number.isInteger(integrationId) || integrationId <= 0) {
      throw authorizationError('Unauthorized biometric integration', 403);
    }
    where.biometricIntegrationID = integrationId;
  }

  const integration = await biometricIntegration.findOne({ where, raw: true });
  if (!integration) {
    throw authorizationError('Biometric integration not found', 404);
  }
  return { integration, companyId };
}

function validateSerialAgainstIntegration(integration, serialNo) {
  if (serialNo === undefined || serialNo === null || serialNo === '') {
    return;
  }
  const serialNumbers = Array.isArray(integration.biometricSerialNo)
    ? integration.biometricSerialNo
    : [];
  if (!serialNumbers.map((value) => String(value).trim()).includes(String(serialNo).trim())) {
    throw authorizationError('Serial number did not match', 403);
  }
}

function validateSqlIdentifier(value, label = 'SQL identifier') {
  if (typeof value !== 'string' || !/^[A-Za-z_][A-Za-z0-9_]*$/.test(value)) {
    const error = new Error(`Invalid ${label}`);
    error.statusCode = 400;
    throw error;
  }
  return value;
}

function trustedAuditIdentity(req) {
  const userMasterId = Number(req && req.userDetails && req.userDetails.userMasterId);
  if (!Number.isInteger(userMasterId) || userMasterId <= 0) {
    throw authorizationError();
  }
  const forwarded = req && req.headers ? req.headers['x-forwarded-for'] : undefined;
  const createByIp =
    typeof forwarded === 'string'
      ? forwarded.split(',')[0].trim()
      : req && req.ip
        ? req.ip
        : null;
  return { userMasterId, createByIp };
}

function getUpstreamTimeoutMs() {
  const UPSTREAM_TIMEOUT_MAX_MS = 120000;
  const rawValue = process.env.HTTP_UPSTREAM_TIMEOUT_MS;
  if (typeof rawValue !== 'string' || rawValue.trim() === '') {
    return 30000;
  }
  const value = Number(rawValue);
  if (
    !Number.isFinite(value) ||
    !Number.isInteger(value) ||
    value <= 0 ||
    value > UPSTREAM_TIMEOUT_MAX_MS
  ) {
    return 30000;
  }
  return value;
}

const UPSTREAM_TIMEOUT_MAX_MS = 120000;

function isBiometricTestingEnabled(nodeEnv = process.env.NODE_ENV) {
  return nodeEnv === 'development' || nodeEnv === 'test';
}

async function insertMssqlPunchOnce(
  transaction,
  sqlModule,
  tableName,
  punch,
  serialNumber,
  inOut
) {
  const allowedTables = new Set([
    'DynamicAutoloomsPunchLog',
    'AaryavartPunchLog',
  ]);
  if (!allowedTables.has(tableName)) {
    throw new Error('Invalid biometric punch table');
  }
  if (!['IN', 'OUT', ''].includes(inOut)) {
    throw new Error('Invalid biometric punch direction');
  }

  const query =
    "BEGIN TRY\n" +
    `INSERT INTO [dbo].[${tableName}] ([EmployeeCode], [logdate], [logtime], [logdatetime], [Serialnumber], [InOut], [DataUploaded])\n` +
    "VALUES (@employeeCode, @logdate, @logtime, @logdatetime, @serialNumber, @inOut, 0)\n" +
    "END TRY\n" +
    "BEGIN CATCH\n" +
    "IF ERROR_NUMBER() NOT IN (2601, 2627) THROW;\n" +
    "END CATCH";

  return transaction
    .request()
    .input('employeeCode', sqlModule.VarChar(50), punch.employeeCode)
    .input('logdate', sqlModule.VarChar(10), punch.logdate)
    .input('logtime', sqlModule.VarChar(8), punch.logtime)
    .input('logdatetime', sqlModule.VarChar(19), punch.logdatetime)
    .input('serialNumber', sqlModule.VarChar(50), serialNumber)
    .input('inOut', sqlModule.VarChar(10), inOut)
    .query(query);
}

function controlledUpstreamError(error) {
  if (
    error &&
    (error.code === 'ECONNABORTED' ||
      error.code === 'ETIMEDOUT' ||
      error.code === 'ERR_CANCELED')
  ) {
    const timeoutError = new Error('Upstream biometric service timed out');
    timeoutError.statusCode = 504;
    return timeoutError;
  }
  const upstreamError = new Error('Upstream biometric service request failed');
  upstreamError.statusCode = 502;
  return upstreamError;
}

async function runMssqlTransaction(sqlModule, config, work) {
  let pool;
  let transaction;
  let committed = false;

  try {
    pool = await sqlModule.connect(config);
    transaction = new sqlModule.Transaction(pool);
    await transaction.begin();
    const result = await work(transaction);
    await transaction.commit();
    committed = true;
    return result;
  } catch (error) {
    if (transaction) {
      try {
        await transaction.rollback();
      } catch (rollbackError) {
        if (!error.rollbackError) error.rollbackError = rollbackError;
      }
    }
    throw error;
  } finally {
    if (pool && typeof pool.close === 'function') {
      await pool.close();
    }
  }
  void committed;
}

module.exports = {
  authorizationError,
  isPrivilegedBiometricAdmin,
  requireBiometricAdmin,
  authenticatedCompanyId,
  getAuthorizedBiometricIntegration,
  validateSerialAgainstIntegration,
  validateSqlIdentifier,
  trustedAuditIdentity,
  getUpstreamTimeoutMs,
  UPSTREAM_TIMEOUT_MAX_MS,
  isBiometricTestingEnabled,
  insertMssqlPunchOnce,
  controlledUpstreamError,
  runMssqlTransaction,
};
