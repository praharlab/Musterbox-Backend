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
const transactionList = [];
const restores = [];

function install(modulePath, exports) {
  restores.push(replaceModule(modulePath, exports));
}

install('../models/companyMaster', {
  async findAll() {
    return state.companies || [];
  },
  async findOne(options) {
    if (options.where.companyMasterID) {
      return state.existingCompany || null;
    }
    if (options.where.companyMasterID === undefined) {
      return state.duplicateCompany || null;
    }
    return null;
  },
  async create(values, options) {
    assert.equal(options.transaction, transactionList[0]);
    state.companyCreate = values;
    return { companyMasterID: 55, ...values };
  },
  async update(values, options) {
    assert.equal(options.transaction, transactionList[0]);
    state.companyUpdate = { values, options };
    return [1];
  },
});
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
    transactionList.push(transaction);
    return transaction;
  },
});
install('../models/companytypeMaster', {
  async findOne() {
    return { companyTypeID: 4, status: 1 };
  },
  async findAll() {
    return state.companyTypes || [];
  },
});
install('../models/productMaster', {
  async findOne() {
    return { productMasterID: 3, totalUser: 50, totalTracking: 60, status: 1 };
  },
  async findAll() {
    return state.products || [];
  },
});
install('../models/userMaster', {
  async findOne(options) {
    if (options.where.userMasterID) {
      return state.existingAdmin || null;
    }
    if (options.where.userNumber) {
      return state.existingAdmin || null;
    }
    return null;
  },
  async create(values, options) {
    assert.equal(options.transaction, transactionList[0]);
    state.userCreate = values;
    return { userMasterID: 78, ...values };
  },
  async findAll() {
    return state.activeAdminUsers || [];
  },
});
install('../models/subscriptionPlan', {
  async findOne() {
    return state.activeSubscription || null;
  },
  async create(values, options) {
    assert.equal(options.transaction, transactionList[0]);
    state.subscriptionCreate = values;
  },
  async findAll() {
    return state.subscriptions || [];
  },
});
install('../models/roleMaster', {
  async findOne() {
    return {
      roleMasterID: 81,
      roleName: 'Admin',
      roleType: 'companyWise',
      companyAccessType: 'ownCompany',
    };
  },
  async findAll() {
    return state.companyRoles || [];
  },
});
install('../models/rolePermission', {
  async findAll() {
    return state.rolePermissions || [];
  },
});
install('../models/productPermission', {
  async findAll() {
    return state.productPermissions || [];
  },
});
install('../models/formMaster', {
  async findAll() {
    return state.forms || [];
  },
});
install('../models/userRole', {
  async findOne() {
    return state.activeAdminAssignment || null;
  },
  async findAll() {
    return state.roleAssignments || [];
  },
  async create(values, options) {
    assert.equal(options.transaction, transactionList[0]);
    state.userRoleCreate = values;
  },
});
install('../models/companyServiceStatus', {
  async findAll() {
    return state.stages || [];
  },
});
install('../models/auditLogs', {
  async create(values, options) {
    assert.equal(options.transaction, transactionList[0]);
    if (state.auditError) throw state.auditError;
    state.auditCreate = values;
  },
});
install('../models/hrSalaryFieldChild', {});
install('../models/hrSalaryFields', {});
install('../models/hrLeaveTypes', {});
install('../models/citymaster', {});
install('../models/statemaster', {});
install('../models/countrymaster', {});
install('../models/incentivetype', {});
install('../models/employeeJoiningDetails', {});
install('../models/tasks_stages', {});
install('../models/companyProgress', {});
install('../models/attendancePolicy', {});
install('../models/shift', {});
install('../models/shiftTime', {});
install('../config/logger', {});
install('../response_message/message', {});
install('../utils/exportData', {});
install('../utils/commonUtilFunctions', {});
install('../utils/commonVars', {});
install('../utils/reconcileCompanyRoles', {
  async reconcileCompanyRoles(options) {
    if (state.reconcileError) throw state.reconcileError;
    assert.equal(options.transaction, transactionList[0]);
    assert.equal(options.companyMasterID, 55);
    state.reconcileOptions = options;
  },
});

const controller = require('../controllers/companymaster.controller');

restores.reverse().forEach((restore) => restore());

function resetState() {
  transactionList.length = 0;
  Object.keys(state).forEach((key) => delete state[key]);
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
    userDetails: { admin: 2, userMasterId: 7, userIpAddress: '127.0.0.1' },
    body: {
      company: {
        companyName: 'Acme Co',
        companyAddress: '1 Main St',
        companyTypeid: 4,
      },
      firstAdmin: {
        firstName: 'First',
        lastName: 'Admin',
        userNumber: '100200',
        password: 'a-secure-password',
      },
      productMasterID: 3,
      moduleFormMasterIDs: [21],
      startDate: '2026-01-01',
      endDate: '2027-01-01',
      totalUser: 40,
      totalTracking: 50,
      operationalConfiguration: {},
      ...overrides,
    },
  };
}

async function submit(req) {
  const res = response();
  await controller.postOnboardCompany(req, res, (error) => {
    throw error;
  });
  return res;
}

test.beforeEach(resetState);

test('new company onboarding creates tenant administration and subscription atomically', async () => {
  const res = await submit(request());

  assert.equal(res.body.status, 200);
  assert.equal(res.body.data.companyMasterID, 55);
  assert.equal(transactionList[0].finished, 'commit');
  assert.equal(state.companyCreate.parentCompanyMasterID, 0);
  assert.equal(state.userCreate.admin, 0);
  assert.equal(state.userCreate.resetpassword, 1);
  assert.notEqual(state.userCreate.password, 'a-secure-password');
  assert.equal(state.userRoleCreate.userMasterID, 78);
  assert.equal(state.userRoleCreate.roleMasterID, 81);
  assert.equal(state.subscriptionCreate.totalUser, 40);
  assert.equal(state.subscriptionCreate.totalTracking, 50);
  assert.equal(state.subscriptionCreate.startDate, '2026-01-01');
  assert.deepEqual(state.reconcileOptions.formMasterIDs, [21]);
  assert.equal(JSON.stringify(res.body).includes('a-secure-password'), false);
  assert.equal(state.auditCreate.newValue.recoveredCompany, false);
});

test('recovery attaches missing tenant setup without creating a company duplicate', async () => {
  state.existingCompany = { companyMasterID: 55, status: 1 };
  const res = await submit(
    request({
      companyMasterID: 55,
      company: undefined,
    })
  );

  assert.equal(res.body.status, 200);
  assert.equal(state.companyCreate, undefined);
  assert.equal(transactionList[0].finished, 'commit');
  assert.equal(state.auditCreate.newValue.recoveredCompany, true);
});

test('recovery preserves an existing Company Admin without requiring a password', async () => {
  state.existingCompany = { companyMasterID: 55, status: 1 };
  state.activeAdminAssignment = { userMasterID: 88, roleMasterID: 81 };
  state.existingAdmin = { userMasterID: 88, companyMasterId: 55, admin: 0 };
  const res = await submit(
    request({
      companyMasterID: 55,
      company: undefined,
      firstAdmin: undefined,
    })
  );

  assert.equal(res.body.status, 200);
  assert.equal(res.body.data.userMasterID, 88);
  assert.equal(state.userCreate, undefined);
  assert.equal(state.userRoleCreate, undefined);
  assert.equal(transactionList[0].finished, 'commit');
});

test('recovery repairs role permissions without duplicating an active subscription or admin', async () => {
  state.existingCompany = { companyMasterID: 55, status: 1 };
  state.activeSubscription = {
    companyMasterID: 55,
    productMasterID: 3,
    startDate: '2026-01-01',
    endDate: '2027-01-01',
    totalUser: 40,
    totalTracking: 50,
    status: 1,
  };
  state.activeAdminAssignment = { userMasterID: 88, roleMasterID: 81 };
  state.existingAdmin = { userMasterID: 88, companyMasterId: 55, admin: 0 };
  const res = await submit(
    request({
      companyMasterID: 55,
      company: undefined,
      firstAdmin: undefined,
      startDate: '2026-01-01',
      endDate: '2027-01-01',
    })
  );

  assert.equal(res.body.status, 200);
  assert.equal(state.userCreate, undefined);
  assert.equal(state.userRoleCreate, undefined);
  assert.equal(state.subscriptionCreate, undefined);
  assert.equal(state.reconcileOptions.companyMasterID, 55);
  assert.equal(state.auditCreate.newValue.subscriptionReused, true);
  assert.equal(transactionList[0].finished, 'commit');
});

test('recovery attaches an existing same-company admin to the repaired Admin role', async () => {
  state.existingCompany = { companyMasterID: 55, status: 1 };
  state.existingAdmin = { userMasterID: 88, companyMasterId: 55, admin: 0 };
  const res = await submit(
    request({
      companyMasterID: 55,
      company: undefined,
      firstAdmin: {
        firstName: 'First',
        lastName: 'Admin',
        userNumber: '100200',
      },
    })
  );

  assert.equal(res.body.status, 200);
  assert.equal(state.userCreate, undefined);
  assert.equal(state.userRoleCreate.userMasterID, 88);
  assert.equal(state.userRoleCreate.roleMasterID, 81);
});

test('onboarding accepts a non-empty initial password without a minimum length', async () => {
  const res = await submit(
    request({
      firstAdmin: {
        firstName: 'First',
        lastName: 'Admin',
        userNumber: '100200',
        password: 'x',
      },
    })
  );

  assert.equal(res.body.status, 200);
  assert.notEqual(state.userCreate.password, 'x');
});

test('onboarding rejects blank or excessively long initial passwords', async () => {
  const blankPassword = await submit(
    request({
      firstAdmin: {
        firstName: 'First',
        lastName: 'Admin',
        userNumber: '100200',
        password: '   ',
      },
    })
  );
  assert.equal(blankPassword.statusCode, 400);
  assert.equal(transactionList[0].finished, 'rollback');

  resetState();
  const longPassword = await submit(
    request({
      firstAdmin: {
        firstName: 'First',
        lastName: 'Admin',
        userNumber: '100200',
        password: 'x'.repeat(129),
      },
    })
  );
  assert.equal(longPassword.statusCode, 400);
  assert.equal(transactionList[0].finished, 'rollback');
});

test('onboarding options return live companies with setup and subscription status', async () => {
  state.companies = [
    { companyMasterID: 5, companyName: 'sam', status: 1 },
    { companyMasterID: 6, companyName: 'Incomplete roles', status: 1 },
  ];
  state.products = [{ productMasterID: 3, productName: 'Standard', status: 1 }];
  state.productPermissions = [
    { productMasterID: 3, formMasterID: 21, operationID: 1 },
  ];
  state.forms = [{ formMasterID: 21, formName: 'Attendance', status: 1 }];
  state.rolePermissions = [
    { roleMasterID: 81, formMasterID: 21, operationID: 1 },
  ];
  state.companyRoles = [
    { roleMasterID: 81, companyMasterID: 5, roleName: 'Admin' },
    { roleMasterID: 82, companyMasterID: 5, roleName: 'Employee' },
  ];
  state.roleAssignments = [
    { roleMasterID: 81, userMasterID: 88 },
    { roleMasterID: 82, userMasterID: 89 },
  ];
  state.activeAdminUsers = [{ userMasterID: 88, companyMasterId: 5 }];
  state.subscriptions = [{ companyMasterID: 5, productMasterID: 3, status: 1 }];

  const res = response();
  await controller.getOnboardingOptions({}, res, (error) => {
    throw error;
  });

  assert.equal(res.body.status, 200);
  assert.equal(res.body.data.companies[0].hasAdmin, true);
  assert.equal(res.body.data.companies[0].setupStatus, 'Complete');
  assert.equal(res.body.data.companies[0].subscription.productMasterID, 3);
  assert.equal(res.body.data.companies[1].hasAdmin, false);
  assert.equal(res.body.data.companies[1].setupStatus, 'Incomplete');
  assert.equal(res.body.data.products[0].modules[0].formName, 'Attendance');
});

test('rejects duplicate company names and already completed recovery', async () => {
  state.duplicateCompany = { companyMasterID: 10 };
  const duplicate = await submit(request());
  assert.equal(duplicate.statusCode, 409);
  assert.equal(transactionList[0].finished, 'rollback');

  resetState();
  state.existingCompany = { companyMasterID: 55, status: 1 };
  state.activeSubscription = { companyMasterID: 55, status: 1 };
  const alreadySubscribed = await submit(
    request({ companyMasterID: 55, company: undefined })
  );
  assert.equal(alreadySubscribed.statusCode, 409);
  assert.equal(transactionList[0].finished, 'rollback');
  assert.equal(state.userCreate, undefined);
});

test('transaction rolls back if any required onboarding write fails', async () => {
  state.auditError = new Error('audit write failed');
  const res = response();
  let forwardedError;
  await controller.postOnboardCompany(request(), res, (error) => {
    forwardedError = error;
  });

  assert.equal(transactionList[0].finished, 'rollback');
  assert.equal(res.body, null);
  assert.equal(forwardedError, state.auditError);
  assert.equal(state.subscriptionCreate.totalUser, 40);
});

test('Platform Super Admin status changes are validated, transactional, and audited', async () => {
  state.existingCompany = {
    companyMasterID: 55,
    companyName: 'Acme Co',
    status: 1,
  };
  const res = response();
  await controller.poststatuschange(
    {
      userDetails: { admin: 2, userMasterId: 7, userIpAddress: '127.0.0.1' },
      body: { companyMasterID: 55, status: '0' },
    },
    res,
    (error) => {
      throw error;
    }
  );

  assert.equal(res.statusCode, 200);
  assert.deepEqual(state.companyUpdate.values.status, 0);
  assert.equal(state.companyUpdate.options.where.companyMasterID, 55);
  assert.equal(transactionList[0].finished, 'commit');
  assert.equal(state.auditCreate.operation, 'Update');
  assert.deepEqual(state.auditCreate.oldValue, { status: 1 });
  assert.deepEqual(state.auditCreate.newValue, { status: 0 });
});

test('status changes reject invalid IDs and non-platform callers', async () => {
  const invalidID = response();
  await controller.poststatuschange(
    {
      userDetails: { admin: 2, userMasterId: 7 },
      body: { companyMasterID: 'invalid', status: '1' },
    },
    invalidID,
    (error) => {
      throw error;
    }
  );
  assert.equal(invalidID.statusCode, 400);
  assert.equal(transactionList.length, 0);

  const companyAdmin = response();
  await controller.poststatuschange(
    {
      userDetails: { admin: 0, userMasterId: 8 },
      body: { companyMasterID: 55, status: '1' },
    },
    companyAdmin,
    (error) => {
      throw error;
    }
  );
  assert.equal(companyAdmin.statusCode, 403);
  assert.equal(transactionList.length, 0);
});
