const path = require('path');

require('dotenv').config({
  path: path.resolve(__dirname, '../.env'),
});

function configurationError(message) {
  const error = new Error(message);
  error.statusCode = 500;
  return error;
}

function parsePositiveInteger(value, name) {
  if (typeof value !== 'string' || !/^\d+$/.test(value.trim())) {
    throw configurationError(`${name} must be a positive integer.`);
  }

  const parsedValue = Number(value.trim());
  if (!Number.isSafeInteger(parsedValue) || parsedValue <= 0) {
    throw configurationError(`${name} must be a positive integer.`);
  }

  return parsedValue;
}

function getDefaultProductMasterID(env = process.env) {
  return parsePositiveInteger(
    env.MUSTERBOX_DEFAULT_PRODUCT_MASTER_ID,
    'MUSTERBOX_DEFAULT_PRODUCT_MASTER_ID'
  );
}

function getProductsWithoutSalary(env = process.env) {
  const value = env.MUSTERBOX_PRODUCTS_WITHOUT_SALARY;
  if (value === undefined) {
    return [9];
  }

  if (typeof value !== 'string' || !value.trim()) {
    throw configurationError(
      'MUSTERBOX_PRODUCTS_WITHOUT_SALARY must be a comma-separated list of positive integers.'
    );
  }

  const productMasterIDs = value.split(',').map((productMasterID) => {
    const trimmedProductMasterID = productMasterID.trim();
    return parsePositiveInteger(
      trimmedProductMasterID,
      'MUSTERBOX_PRODUCTS_WITHOUT_SALARY'
    );
  });
  if (productMasterIDs.includes(1)) {
    throw configurationError(
      'MUSTERBOX_PRODUCTS_WITHOUT_SALARY must not include product master ID 1.'
    );
  }

  return productMasterIDs;
}

function validateProductMaster(productMaster, expectedProductMasterID) {
  if (!productMaster) {
    throw configurationError(
      `Configured product master ID ${expectedProductMasterID} does not exist.`
    );
  }

  if (Number(productMaster.status) !== 1) {
    throw configurationError(
      `Configured product master ID ${expectedProductMasterID} is inactive.`
    );
  }

  const invalidLimit = ['totalUser', 'totalTracking'].find((limitName) => {
    const limit = productMaster[limitName];
    const isNumericString =
      typeof limit === 'string' && /^\d+$/.test(limit.trim());
    const numericLimit = Number(limit);
    if (
      (typeof limit !== 'number' && !isNumericString) ||
      !Number.isSafeInteger(numericLimit) ||
      numericLimit < 0
    ) {
      return true;
    }
    return false;
  });
  if (invalidLimit) {
    throw configurationError(
      `The configured product master has an invalid ${invalidLimit} limit.`
    );
  }

  return productMaster;
}

function hasSalaryFeatures(productMasterID, env = process.env) {
  const parsedProductMasterID = Number(productMasterID);
  if (
    !Number.isSafeInteger(parsedProductMasterID) ||
    parsedProductMasterID <= 0
  ) {
    throw new Error('A valid product master ID is required.');
  }

  return !getProductsWithoutSalary(env).includes(parsedProductMasterID);
}

module.exports = {
  getDefaultProductMasterID,
  getProductsWithoutSalary,
  hasSalaryFeatures,
  validateProductMaster,
};
