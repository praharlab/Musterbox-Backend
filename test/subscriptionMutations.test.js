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

const transactions = [];
const state = {
  activePlan: null,
  planRecord: null,
  activeProduct: {
    productMasterID: 2,
    status: 1,
    totalUser: 100,
    totalTracking: 200,
  },
  productPermissions: [],
  forms: [],
  rolePermissions: [],
  roleCount: 2,
  writes: [],
  reconciliations: [],
};
const restorers = [
  replaceModule('../config/database', {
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
  }),
  replaceModule('../models/companyMaster', {
    async findOne(options) {
      state.writes.push({ model: 'company', options });
      return {
        companyMasterID: Number(options.where.companyMasterID),
        status: 1,
      };
    },
    async findAll(options) {
      state.writes.push({ model: 'company.findAll', options });
      return [{ companyMasterID: 14 }];
    },
  }),
  replaceModule('../models/productMaster', {
    async findOne(options) {
      state.writes.push({ model: 'product', options });
      return state.activeProduct;
    },
  }),
  replaceModule('../models/subscriptionPlan', {
    async findOne(options) {
      state.writes.push({ model: 'subscription.find', options });
      if (options.where.companyPlanMasterID) return state.planRecord;
      return state.activePlan;
    },
    async update(values, options) {
      state.writes.push({ model: 'subscription.update', values, options });
    },
    async create(values, options) {
      state.writes.push({ model: 'subscription.create', values, options });
    },
  }),
  replaceModule('../models/roleMaster', {
    async findAll(options) {
      state.writes.push({ model: 'roles.find', options });
      return state.roleCount === 2
        ? [
            { roleMasterID: 71, companyMasterID: 14, roleName: 'Admin' },
            { roleMasterID: 72, companyMasterID: 14, roleName: 'Employee' },
          ]
        : [{ roleMasterID: 71, companyMasterID: 14, roleName: 'Admin' }];
    },
  }),
  replaceModule('../models/rolePermission', {
    async findAll(options) {
      state.writes.push({ model: 'rolePermissions', options });
      return state.rolePermissions;
    },
  }),
  replaceModule('../models/productPermission', {
    async findAll(options) {
      state.writes.push({ model: 'productPermissions', options });
      return state.productPermissions;
    },
  }),
  replaceModule('../models/formMaster', {
    async findAll(options) {
      state.writes.push({ model: 'forms', options });
      return state.forms;
    },
  }),
  replaceModule('../utils/reconcileCompanyRoles', {
    async reconcileCompanyRoles(options) {
      state.reconciliations.push(options);
    },
  }),
  replaceModule('../utils/commonUtilFunctions', {
    async add_WeekOffHoliday_With_Transaction(...args) {
      state.writes.push({ model: 'weekoff', transaction: args[7] });
    },
  }),
  replaceModule('../response_message/message', {
    usermessage: {
      addMessage: () => 'Subscription added',
      updateMessage: () => 'Subscription updated',
    },
  }),
];

const controller = require('../controllers/subscriptionMutations.controller');

restorers.reverse().forEach((restore) => restore());

function resetState() {
  transactions.length = 0;
  state.activePlan = { productMasterID: 2 };
  state.planRecord = {
    companyMasterID: 14,
    productMasterID: 1,
    status: 1,
    async update(values, options) {
      state.writes.push({
        model: 'subscription.instanceUpdate',
        values,
        options,
      });
      this.productMasterID = values.productMasterID;
    },
  };
  state.activeProduct = {
    productMasterID: 2,
    status: 1,
    totalUser: 100,
    totalTracking: 200,
  };
  state.roleCount = 2;
  state.productPermissions = [];
  state.forms = [];
  state.rolePermissions = [];
  state.writes = [];
  state.reconciliations = [];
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

function request(overrides = {}) {
  return {
    userDetails: { userMasterId: 99, userIpAddress: '127.0.0.1' },
    body: {
      companyMasterID: 14,
      companyPlanMasterID: 23,
      productMasterID: 2,
      startDate: '2026-01-01',
      endDate: '2027-01-01',
      totalUser: 80,
      totalTracking: 150,
      status: 1,
      ...overrides,
    },
  };
}

test.beforeEach(resetState);

test('subscription plan change updates entitlements in the same transaction', async () => {
  const res = response();
  await controller.postUpdateSubscription(request(), res, (error) => {
    throw error;
  });

  assert.equal(res.body.status, 200);
  assert.equal(transactions[0].finished, 'commit');
  assert.equal(state.reconciliations.length, 1);
  assert.equal(state.reconciliations[0].companyMasterID, 14);
  assert.equal(state.reconciliations[0].productMasterID, 2);
  assert.equal(state.reconciliations[0].transaction, transactions[0]);
  assert.ok(
    state.writes
      .filter((write) => write.model === 'subscription.instanceUpdate')
      .every((write) => write.options.transaction === transactions[0])
  );
  assert.ok(
    state.writes
      .filter((write) => write.model === 'weekoff')
      .every((write) => write.transaction === transactions[0])
  );
});

test('subscription renewal keeps the existing roles without regenerating them', async () => {
  state.planRecord.productMasterID = 2;
  const res = response();
  await controller.postUpdateSubscription(request(), res, (error) => {
    throw error;
  });

  assert.equal(res.body.status, 200);
  assert.equal(state.reconciliations.length, 0);
  assert.equal(transactions[0].finished, 'commit');
});

test('same-plan renewal preserves complete product permission assignments', async () => {
  state.planRecord.productMasterID = 2;
  state.productPermissions = [{ formMasterID: 9, operationID: 1, status: 1 }];
  state.forms = [{ formMasterID: 9, defaultRight: true, status: 1 }];
  state.rolePermissions = [
    { roleMasterID: 71, formMasterID: 9, operationID: 1 },
    { roleMasterID: 72, formMasterID: 9, operationID: 1 },
  ];
  const res = response();
  await controller.postUpdateSubscription(request(), res, (error) => {
    throw error;
  });

  assert.equal(res.body.status, 200);
  assert.equal(state.reconciliations.length, 0);
  assert.equal(transactions[0].finished, 'commit');
});

test('same-plan renewal repairs missing expected role permissions', async () => {
  state.planRecord.productMasterID = 2;
  state.productPermissions = [{ formMasterID: 9, operationID: 1, status: 1 }];
  state.forms = [{ formMasterID: 9, defaultRight: true, status: 1 }];
  const res = response();
  await controller.postUpdateSubscription(request(), res, (error) => {
    throw error;
  });

  assert.equal(res.body.status, 200);
  assert.equal(state.reconciliations.length, 1);
  assert.equal(state.reconciliations[0].transaction, transactions[0]);
});

test('inactive products and over-plan limits roll back subscription writes', async () => {
  state.activeProduct = null;
  const inactiveProductResponse = response();
  await controller.postAddSubscription(
    request(),
    inactiveProductResponse,
    (error) => {
      throw error;
    }
  );
  assert.equal(inactiveProductResponse.statusCode, 400);
  assert.equal(transactions[0].finished, 'rollback');
  assert.equal(
    state.writes.some((write) => write.model === 'subscription.create'),
    false
  );

  resetState();
  const limitResponse = response();
  await controller.postAddSubscription(
    request({ totalUser: 101 }),
    limitResponse,
    (error) => {
      throw error;
    }
  );
  assert.equal(limitResponse.statusCode, 400);
  assert.equal(transactions[0].finished, 'rollback');
});
