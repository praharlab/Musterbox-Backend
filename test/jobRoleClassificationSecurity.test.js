const test = require('node:test');
const assert = require('node:assert/strict');
const Sequelize = require('sequelize');

const calls = {};
const transactionCalls = [];
const companyMaster = {
  findOne: async (options) => {
    calls.companyQuery = options;
    return calls.companyRecord || null;
  },
};
const jobRoleClassification = {
  findOne: async (options) => {
    calls.findOne = options;
    return calls.existingRecord || null;
  },
  findAndCountAll: async (options) => {
    calls.listQuery = options;
    return { rows: [], count: 0 };
  },
  create: async (values, options) => {
    calls.create = { values, options };
    return {};
  },
  update: async () => [1],
};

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
    if (originalModule) require.cache[resolvedPath] = originalModule;
    else delete require.cache[resolvedPath];
  };
}

const restoreModules = [
  replaceModule('../config/database', {
    transaction: async () => ({
      commit: async () => transactionCalls.push('commit'),
      rollback: async () => transactionCalls.push('rollback'),
    }),
  }),
  replaceModule('../models/jobRoleClassification', jobRoleClassification),
  replaceModule('../models/companyMaster', companyMaster),
  replaceModule('../response_message/message', {
    usermessage: {
      alreadyExists: () => 'exists',
      addMessage: () => 'created',
      updateMessage: () => 'updated',
      deleteMessage: () => 'deleted',
      notFoundMessage: () => 'not found',
    },
  }),
  replaceModule('../utils/exportData', { generateExcel: async () => {} }),
];

const controller = require('../controllers/jobRoleClassification.controller');
restoreModules.forEach((restoreModule) => restoreModule());

function reset() {
  Object.keys(calls).forEach((key) => delete calls[key]);
  transactionCalls.length = 0;
  calls.companyRecord = null;
  calls.existingRecord = null;
}

function responseRecorder() {
  return {
    statusCode: null,
    body: null,
    status(code) {
      this.statusCode = code;
      return this;
    },
    json(body) {
      this.body = body;
      return this;
    },
    send(body) {
      this.body = body;
      return this;
    },
  };
}

function tenantUser(overrides = {}) {
  return {
    companyMasterId: 10,
    accessibleCompanies: [10],
    userMasterId: 5,
    ...overrides,
  };
}

test.beforeEach(reset);

test('create rejects caller-supplied foreign company IDs', async () => {
  const res = responseRecorder();
  await controller.addJobRoleClassification(
    {
      body: {
        companyMasterID: 99,
        jobRoleClassificationName: 'Role',
      },
      userDetails: tenantUser(),
    },
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 403);
  assert.equal(calls.create, undefined);
  assert.deepEqual(transactionCalls, ['rollback']);
  assert.deepEqual(
    calls.companyQuery.where[Sequelize.Op.and][1].companyMasterID[
      Sequelize.Op.in
    ],
    [10]
  );
});

test('list cannot escape the caller tenant through a company filter', async () => {
  const res = responseRecorder();
  await controller.listJobRoleClassification(
    {
      body: { companyMasterID: 99 },
      userDetails: tenantUser(),
    },
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 200);
  assert.deepEqual(
    calls.listQuery.where[Sequelize.Op.and][1].companyMasterID[
      Sequelize.Op.in
    ],
    [10]
  );
});

test('edit and delete reject classifications outside the caller tenant', async () => {
  const editResponse = responseRecorder();
  await controller.editJobRoleClassificationByID(
    {
      body: { jobRoleClassificationID: 500, jobRoleClassificationName: 'X' },
      userDetails: tenantUser(),
    },
    editResponse,
    assert.fail
  );
  assert.equal(editResponse.statusCode, 404);
  assert.deepEqual(transactionCalls.pop(), 'rollback');

  const deleteResponse = responseRecorder();
  await controller.deleteJobRoleClassificationByID(
    {
      body: { jobRoleClassificationID: 500 },
      userDetails: tenantUser(),
    },
    deleteResponse,
    assert.fail
  );
  assert.equal(deleteResponse.statusCode, 404);
  assert.deepEqual(transactionCalls.pop(), 'rollback');
});

test('Platform Super Admin cannot create customer job classifications', async () => {
  calls.companyRecord = { companyMasterID: 99 };
  const res = responseRecorder();
  await controller.addJobRoleClassification(
    {
      body: {
        companyMasterID: 99,
        jobRoleClassificationName: 'Role',
      },
      userDetails: tenantUser({ admin: 2 }),
    },
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 403);
  assert.equal(calls.create, undefined);
  assert.deepEqual(transactionCalls, ['rollback']);
});
