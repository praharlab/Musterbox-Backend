const logger = require('../config/logger');
const crypto = require('crypto');
const path = require('path');
require('dotenv').config({
  path: path.resolve(__dirname, '../.env'),
});
const validateKey = (req, res, next) => {
  const expectedKey = process.env.WINSTON_API_KEY;
  const suppliedKey = req.header('x-api-key');
  if (
    typeof expectedKey === 'string' &&
    expectedKey.length > 0 &&
    typeof suppliedKey === 'string' &&
    suppliedKey.length > 0 &&
    Buffer.byteLength(expectedKey) === Buffer.byteLength(suppliedKey) &&
    crypto.timingSafeEqual(Buffer.from(expectedKey), Buffer.from(suppliedKey))
  ) {
    logger.info(`API Key Match`);
    return next();
  }

  logger.info('API key Not Match!');
  return res.status(401).json({ message: 'API key Not Match!' });
};

module.exports = { validateKey };
