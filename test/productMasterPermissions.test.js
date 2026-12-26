const test = require('node:test');
const assert = require('node:assert/strict');

function replaceModule(modulePath, exports) {
  const resolvedPath = require.resolve(modulePath);
  const originalModule = require.cache[resolvedPath];
  require.cache[resolvedPath] = {
    id: resolvedPath,
    filename: resolvedPath,
    loaded: true,
    exports,
  };
  return () => {
    if (originalModule) {
      require.cache[resolvedPath] = originalModule;
    } else {
      delete require.cache[resolvedPath];
    }
  };
}

const state = {};
const transactions = [];
const restores = [];

function install(modulePath, exports) {
  restores.push(replaceModule(modulePath, exports));
}

install('../config/database', {
  async transaction() {
    const transaction = {
      LOCK: { UPDATE: 'UPDATE' },
      finished: null,
      async commit() {
        this.finished = 'commit';
      },
      async rollback() {
        this.finished = 'rollback';
      },
    };
    transactions.push(transaction);
    return transaction;
  },
});
install('../models/productMaster', {
  async findOne(options) {
    state.productLookup = options;
    return state.product || null;
  },
  async update(values, options) {
    state.productUpdate = { values, options };
    return [1];
  },
});
install('../models/productPermission', {
  async findAll(options) {
    if (options.attributes.includes('productPermissionID')) {
      return state.allPermissionRows || [];
    }
    return state.previousPermissions || [];
  },
  async destroy(options) {
    state.productPermissionDestroy = options;
    return 1;
  },
  async bulkCreate(rows, options) {
    state.productPermissionCreate = { rows, options };
    return rows;
  },
});
install('../models/formMaster', {
  async findAll(options) {
    state.formLookup = options;
    return (state.forms || []).filter(
      (form) =>
        options.where.status !== 1 ||
        form.status === undefined ||
        form.status === 1
    );
  },
});
install('../models/operation', {
  async findAll(options) {
    state.operationLookup = options;
    return state.activeOperations || [];
  },
});
install('../models/subscriptionPlan', {
  async findAll(options) {
    state.subscriptionLookup = options;
    return state.subscriptions || [];
  },
});
install('../models/companyMaster', {
  async findAll(options) {
    state.companyLookup = options;
    return state.companies || [];
  },
});
install('../models/roleMaster', {
  async findAll(options) {
    state.roleLookup = options;
    return state.roles || [];
  },
});
install('../models/rolePermission', {
  async findAll(options) {
    state.rolePermissionLookup = options;
    return state.rolePermissions || [];
  },
  async destroy(options) {
    state.rolePermissionDestroy = options;
    return 1;
  },
});
install('../models/auditLogs', {
  async create(values, options) {
    if (state.auditError) throw state.auditError;
    state.audit = { values, options };
    return values;
  },
});
install('../utils/reconcileCompanyRoles', {
  async reconcileCompanyRoles(options) {
    state.reconciliations = state.reconciliations || [];
    state.reconciliations.push(options);
  },
});
install('../config/logger', {});
install('../response_message/message', {
  usermessage: { productupdate: 'Product updated.' },
});

delete require.cache[
  require.resolve('../controllers/productmaster.controller')
];
const controller = require('../controllers/productmaster.controller');

delete require.cache[
  require.resolve('../controllers/productmaster.controller')
];
restores.reverse().forEach((restore) => restore());

function resetState() {
  transactions.length = 0;
  Object.keys(state).forEach((key) => delete state[key]);
  state.product = {
    productMasterID: 2,
    productName: 'Gold',
    productCode: 'GOLD',
    description: 'Existing plan',
    productPrice: 100,
    totalUser: 50,
    totalTracking: 40,
    toJSON() {
      return {
        productMasterID: this.productMasterID,
        productName: this.productName,
      };
    },
  };
  state.forms = [
    { formMasterID: 10, formName: 'Attendance', operation: [1, 2] },
  ];
  state.activeOperations = [{ operationID: 1 }, { operationID: 2 }];
  state.previousPermissions = [{ formMasterID: 10, operationID: 1, status: 1 }];
  state.allPermissionRows = [{ productPermissionID: 5 }];
  state.subscriptions = [];
  state.companies = [];
  state.roles = [];
  state.rolePermissions = [];
}

function request(overrides = {}) {
  return {
    userDetails: {
      admin: 2,
      userMasterId: 7,
      userIpAddress: '127.0.0.1',
    },
    body: {
      productMasterID: 2,
      productName: 'Gold',
      productCode: 'GOLD',
      description: 'Updated plan',
      productPrice: 120,
      totalUser: 55,
      totalTracking: 45,
      formarray: [{ formMasterID: 10, operationID: 1 }],
      reconcileExistingCompanies: false,
      ...overrides,
    },
  };
}

function response() {
  return {
    statusCode: null,
    body: null,
    status(statusCode) {
      this.statusCode = statusCode;
      return this;
    },
    json(body) {
      this.body = body;
      return this;
    },
  };
}

async function submit(req) {
  const res = response();
  let forwarded;
  await controller.postUpdateProduct(req, res, (error) => {
    forwarded = error;
  });
  if (forwarded) throw forwarded;
  return res;
}

test.beforeEach(resetState);

test('module options expose only active forms and their active configured actions', async () => {
  state.forms = [
    { formMasterID: 10, formName: 'Attendance', operation: [1, 2] },
    { formMasterID: 11, formName: 'Inactive', status: 0, operation: [1] },
  ];
  state.activeOperations = [{ operationID: 1, operationName: 'View' }];
  const res = response();
  await controller.getProductModuleOptions({}, res, (error) => {
    throw error;
  });

  assert.equal(res.body.status, 200);
  assert.deepEqual(res.body.data, [
    {
      formMasterID: 10,
      formName: 'Attendance',
      description: undefined,
      parentFormMasterID: undefined,
      parentFormName: null,
      defaultRight: undefined,
      operations: [{ operationID: 1, operationName: 'View' }],
    },
  ]);
});

test('product updates validate active FormMaster action mappings and are atomic', async () => {
  state.activeOperations = [{ operationID: 1 }];
  const invalid = await submit(
    request({ formarray: [{ formMasterID: 10, operationID: 2 }] })
  );
  assert.equal(invalid.statusCode, 400);
  assert.equal(transactions[0].finished, 'rollback');
  assert.equal(state.productUpdate, undefined);

  resetState();
  const valid = await submit(
    request({
      formarray: [
        { formMasterID: 10, operationID: 1 },
        { formMasterID: 10, operationID: 2 },
      ],
    })
  );
  assert.equal(valid.body.status, 200);
  assert.equal(transactions[0].finished, 'commit');
  assert.equal(state.productUpdate.values.productPrice, 120);
  assert.deepEqual(
    state.productPermissionCreate.rows.map(
      ({ formMasterID, operationID, productMasterID, createBy }) => ({
        formMasterID,
        operationID,
        productMasterID,
        createBy,
      })
    ),
    [
      { formMasterID: 10, operationID: 1, productMasterID: 2, createBy: 7 },
      { formMasterID: 10, operationID: 2, productMasterID: 2, createBy: 7 },
    ]
  );
  assert.equal(state.audit.values.operation, 'Update');
});

test('permission additions do not grant current subscribers without explicit opt-in', async () => {
  state.subscriptions = [{ companyMasterID: 20 }];
  state.companies = [{ companyMasterID: 20 }];
  state.roles = [{ roleMasterID: 80 }];
  state.rolePermissions = [
    { rolePermissionID: 100, formMasterID: 10, operationID: 1 },
  ];

  const res = await submit(
    request({
      formarray: [
        { formMasterID: 10, operationID: 1 },
        { formMasterID: 10, operationID: 2 },
      ],
    })
  );

  assert.equal(res.body.status, 200);
  assert.deepEqual(state.rolePermissionDestroy, undefined);
  assert.equal(state.reconciliations, undefined);
  assert.equal(res.body.data.existingCompaniesReconciled, false);
  assert.equal(transactions[0].finished, 'commit');
});

test('omitting permissions preserves existing product entitlements', async () => {
  const res = await submit(request({ formarray: undefined }));

  assert.equal(res.body.status, 200);
  assert.equal(state.productPermissionDestroy, undefined);
  assert.equal(state.productPermissionCreate, undefined);
  assert.deepEqual(res.body.data.permissions, [
    { formMasterID: 10, operationID: 1 },
  ]);
  assert.equal(transactions[0].finished, 'commit');
});

test('removed product permissions are revoked from subscribed tenant roles', async () => {
  state.subscriptions = [{ companyMasterID: 20 }];
  state.companies = [{ companyMasterID: 20 }, { companyMasterID: 21 }];
  state.roles = [{ roleMasterID: 80 }];
  state.rolePermissions = [
    { rolePermissionID: 100, formMasterID: 10, operationID: 1 },
    { rolePermissionID: 101, formMasterID: 10, operationID: 2 },
  ];

  const res = await submit(request({ formarray: [] }));

  assert.equal(res.body.status, 200);
  assert.ok(state.subscriptionLookup);
  assert.ok(state.companyLookup);
  assert.ok(state.roleLookup);
  assert.ok(state.rolePermissionLookup);
  assert.deepEqual(
    state.rolePermissionDestroy.where.rolePermissionID,
    [100, 101]
  );
  assert.equal(state.rolePermissionDestroy.transaction, transactions[0]);
  assert.equal(state.rolePermissionDestroy.user.userMasterId, 7);
  assert.equal(state.reconciliations, undefined);
});

test('explicit reconciliation applies new product permissions to existing subscribers', async () => {
  state.subscriptions = [{ companyMasterID: 20 }];
  state.companies = [{ companyMasterID: 20 }, { companyMasterID: 21 }];

  const res = await submit(
    request({
      formarray: [
        { formMasterID: 10, operationID: 1 },
        { formMasterID: 10, operationID: 2 },
      ],
      reconcileExistingCompanies: true,
    })
  );

  assert.equal(res.body.status, 200);
  assert.deepEqual(
    state.reconciliations.map((item) => item.companyMasterID).sort(),
    [20, 21]
  );
  assert.ok(
    state.reconciliations.every((item) => item.transaction === transactions[0])
  );
  assert.equal(res.body.data.existingCompaniesReconciled, true);
});

test('product update rolls back if audit logging fails', async () => {
  state.auditError = new Error('audit failed');
  let forwarded;
  const res = response();
  await controller.postUpdateProduct(request(), res, (error) => {
    forwarded = error;
  });

  assert.equal(forwarded, state.auditError);
  assert.equal(transactions[0].finished, 'rollback');
  assert.equal(res.body, null);
});
