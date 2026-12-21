'use strict';

const crypto = require('node:crypto');
const {
  PlatformBootstrapError,
  bootstrapPlatformSuperAdmin,
} = require('../services/platformBootstrap.service');

const ACTIVATION_SECRET_ENV = 'PLATFORM_BOOTSTRAP_ACTIVATION_SECRET';
const ACTIVATION_SECRET_HEADER = 'x-platform-bootstrap-activation';
const ALLOWED_FIELDS = new Set([
  'companyName',
  'companyAddress',
  'firstName',
  'userNumber',
  'email',
  'password',
  'confirmPassword',
]);

function isStrongActivationSecret(secret) {
  if (typeof secret !== 'string' || !/^[A-Za-z0-9_-]{43}$/.test(secret)) {
    return false;
  }

  const decoded = Buffer.from(secret, 'base64url');
  return (
    decoded.length === 32 &&
    decoded.toString('base64url') === secret &&
    new Set(decoded).size >= 20
  );
}

function activationSecretMatches(supplied, configured) {
  if (!isStrongActivationSecret(configured)) {
    return false;
  }
  const candidate =
    typeof supplied === 'string' && supplied.length <= 256 ? supplied : '';
  const candidateDigest = crypto
    .createHash('sha256')
    .update(candidate, 'utf8')
    .digest();
  const configuredDigest = crypto
    .createHash('sha256')
    .update(configured, 'utf8')
    .digest();
  const matches = crypto.timingSafeEqual(candidateDigest, configuredDigest);
  return isStrongActivationSecret(supplied) && matches;
}

function getActivationHeader(req) {
  if (typeof req.get === 'function') {
    return req.get(ACTIVATION_SECRET_HEADER);
  }
  return req.headers && req.headers[ACTIVATION_SECRET_HEADER];
}

function sendUnavailable(res) {
  return res.status(503).json({
    status: 503,
    message: 'Platform bootstrap is unavailable.',
  });
}

function createPlatformBootstrapController({
  env = process.env,
  bootstrap = bootstrapPlatformSuperAdmin,
  auditLogger = null,
} = {}) {
  async function complete(req, res) {
    const body = req.body;

    try {
      const configuredSecret = env[ACTIVATION_SECRET_ENV];
      if (!isStrongActivationSecret(configuredSecret)) {
        return sendUnavailable(res);
      }

      const suppliedSecret = getActivationHeader(req);
      if (!activationSecretMatches(suppliedSecret, configuredSecret)) {
        return res.status(403).json({
          status: 403,
          message: 'Platform bootstrap authorization denied.',
        });
      }

      if (
        typeof req.is === 'function' &&
        !req.is('application/json')
      ) {
        return res.status(415).json({
          status: 415,
          message: 'A JSON request is required.',
        });
      }

      if (
        !body ||
        typeof body !== 'object' ||
        Array.isArray(body) ||
        Object.keys(body).some((field) => !ALLOWED_FIELDS.has(field))
      ) {
        return res.status(400).json({
          status: 400,
          message: 'Invalid platform bootstrap request.',
        });
      }

      if (
        typeof body.password !== 'string' ||
        body.password !== body.confirmPassword
      ) {
        return res.status(400).json({
          status: 400,
          message: 'Password confirmation did not match.',
        });
      }

      const result = await bootstrap({
        input: {
          'company-name': body.companyName,
          'company-address': body.companyAddress,
          'first-name': body.firstName,
          'user-number': body.userNumber,
          email: body.email,
        },
        password: body.password,
      });

      return res.status(201).json({
        status: 201,
        data: {
          companyMasterID: result.companyMasterID,
          userMasterID: result.userMasterID,
        },
      });
    } catch (error) {
      if (error instanceof PlatformBootstrapError) {
        if (error.code === 'INVALID_INPUT') {
          return res.status(400).json({
            status: 400,
            message: 'Invalid platform bootstrap request.',
          });
        }
        if (
          error.code === 'ALREADY_COMPLETED' ||
          error.code === 'PLATFORM_ADMIN_EXISTS' ||
          error.code === 'USER_NUMBER_EXISTS'
        ) {
          return res.status(409).json({
            status: 409,
            message: 'Platform bootstrap cannot be completed.',
          });
        }
        if (error.code === 'COMMIT_UNCERTAIN') {
          return res.status(503).json({
            status: 503,
            message:
              'Bootstrap commit outcome is uncertain. Verify the bootstrap marker and its company/user records before retrying.',
          });
        }
        if (error.code === 'BOOTSTRAP_SCHEMA_UNAVAILABLE') {
          return sendUnavailable(res);
        }
      }

      const activeLogger = auditLogger || require('../config/logger');
      activeLogger.error('Platform Super Admin bootstrap failed.');
      return res.status(500).json({
        status: 500,
        message: 'Platform bootstrap could not be completed.',
      });
    } finally {
      if (body && typeof body === 'object') {
        body.password = '';
        body.confirmPassword = '';
      }
      if (req.headers) {
        req.headers[ACTIVATION_SECRET_HEADER] = '';
      }
    }
  }

  return { complete };
}

module.exports = {
  ACTIVATION_SECRET_ENV,
  ACTIVATION_SECRET_HEADER,
  activationSecretMatches,
  createPlatformBootstrapController,
  isStrongActivationSecret,
  ...createPlatformBootstrapController(),
};
