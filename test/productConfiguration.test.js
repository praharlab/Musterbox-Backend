const test = require('node:test');
const assert = require('node:assert/strict');
const {
  getDefaultProductMasterID,
  getProductsWithoutSalary,
  hasSalaryFeatures,
  validateProductMaster,
} = require('../config/productConfiguration');
const {
  buildRolePermissionEntries,
} = require('../utils/registrationPermissions');
const { isLimitExceeded } = require('../utils/subscriptionLimits');

test('reads the configured default product master ID', () => {
  assert.equal(
    getDefaultProductMasterID({
      MUSTERBOX_DEFAULT_PRODUCT_MASTER_ID: '1',
    }),
    1
  );
  assert.equal(
    getDefaultProductMasterID({
      MUSTERBOX_DEFAULT_PRODUCT_MASTER_ID: '01',
    }),
    1
  );
});

test('rejects missing and malformed default product master IDs', () => {
  [undefined, '', '0', '-1', '1.2', '1e2', 'abc'].forEach((value) => {
    assert.throws(
      () =>
        getDefaultProductMasterID({
          MUSTERBOX_DEFAULT_PRODUCT_MASTER_ID: value,
        }),
      /MUSTERBOX_DEFAULT_PRODUCT_MASTER_ID must be a positive integer/
    );
  });
});

test('requires an existing active product and valid master limits', () => {
  assert.throws(() => validateProductMaster(null, 1), /ID 1 does not exist/);
  assert.throws(
    () =>
      validateProductMaster(
        {
          status: 0,
          totalUser: 2500,
          totalTracking: 2500,
        },
        1
      ),
    /ID 1 is inactive/
  );
  assert.throws(
    () =>
      validateProductMaster({
        status: 1,
        totalUser: 100,
        totalTracking: null,
      }),
    /invalid totalTracking limit/
  );
  assert.throws(
    () =>
      validateProductMaster(
        {
          status: 1,
          totalUser: '',
          totalTracking: 2500,
        },
        1
      ),
    /invalid totalUser limit/
  );

  const product = {
    status: 1,
    totalUser: 2500,
    totalTracking: 2500,
  };
  assert.equal(validateProductMaster(product), product);
});

test('keeps salary enabled for product 1 and disabled for product 9', () => {
  const env = { MUSTERBOX_PRODUCTS_WITHOUT_SALARY: '9' };

  assert.deepEqual(getProductsWithoutSalary(env), [9]);
  assert.deepEqual(
    getProductsWithoutSalary({ MUSTERBOX_PRODUCTS_WITHOUT_SALARY: '9, 10' }),
    [9, 10]
  );
  assert.equal(hasSalaryFeatures(1, env), true);
  assert.equal(hasSalaryFeatures(9, env), false);
  assert.equal(hasSalaryFeatures(1, {}), true);
  assert.equal(hasSalaryFeatures(9, {}), false);
  assert.throws(
    () =>
      getProductsWithoutSalary({ MUSTERBOX_PRODUCTS_WITHOUT_SALARY: '1,9' }),
    /must not include product master ID 1/
  );
  assert.throws(
    () =>
      getProductsWithoutSalary({ MUSTERBOX_PRODUCTS_WITHOUT_SALARY: '9,x' }),
    /must be a positive integer/
  );
});

test('creates only active product permissions and filters Employee defaults', () => {
  const productPermissions = [
    { status: 1, formMasterID: 10, operationID: 1 },
    { status: 1, formMasterID: 10, operationID: 1 },
    { status: 1, formMasterID: 11, operationID: 2 },
    { status: 0, formMasterID: 10, operationID: 3 },
    { status: 1, formMasterID: 12, operationID: 4 },
  ];
  const activeForms = [
    { formMasterID: 10, defaultRight: true },
    { formMasterID: 11, defaultRight: false },
  ];

  assert.deepEqual(
    buildRolePermissionEntries(
      productPermissions,
      activeForms,
      101,
      4,
      '127.0.0.1'
    ),
    [
      {
        roleMasterID: 101,
        formMasterID: 10,
        operationID: 1,
        createBy: 4,
        createByIp: '127.0.0.1',
      },
      {
        roleMasterID: 101,
        formMasterID: 11,
        operationID: 2,
        createBy: 4,
        createByIp: '127.0.0.1',
      },
    ]
  );
  assert.deepEqual(
    buildRolePermissionEntries(
      productPermissions,
      activeForms,
      102,
      4,
      '127.0.0.1',
      true
    ).map(({ formMasterID, operationID }) => ({ formMasterID, operationID })),
    [{ formMasterID: 10, operationID: 1 }]
  );
});

test('uses the active subscription limit for tracking and user counts', () => {
  ['tracking', 'users'].forEach((limit) => {
    assert.equal(isLimitExceeded(2499, 2500), false, `${limit} within limit`);
    assert.equal(isLimitExceeded(2500, 2500), true, `${limit} at limit`);
    assert.equal(isLimitExceeded(2501, 2500), true, `${limit} over limit`);
  });
});
