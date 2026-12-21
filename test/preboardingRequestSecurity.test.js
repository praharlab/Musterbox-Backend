const test = require('node:test');
const assert = require('node:assert/strict');

const calls = {};
const preboardingRequest = {
  findOne: async (options) => {
    calls.requestQuery = options;
    return calls.requestRecord || null;
  },
  findAndCountAll: async (options) => {
    calls.listQuery = options;
    return { rows: [], count: 0 };
  },
  create: async () => {
    calls.create = true;
    return { toJSON: () => ({ preboardingRequestID: 1 }) };
  },
  update: async (values, options) => {
    calls.update = { values, options };
    return [1];
  },
  findAll: async (options) => {
    calls.findAll = options;
    return [];
  },
  getTableName: () => 'preboardingRequest',
};
const preboarding = {
  findOne: async (options) => {
    calls.preboardingQueries.push(options);
    return calls.preboardingRecord || null;
  },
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
  replaceModule('../config/database', {}),
  replaceModule('../config/erpdatabase', { user: {} }),
  replaceModule('../config/logger', {}),
  replaceModule('../models/preboardingrequest', preboardingRequest),
  replaceModule('../models/preboarding', preboarding),
  replaceModule('../models/userMaster', {
    findOne: async () => null,
  }),
  replaceModule('../models/companyMaster', {}),
  replaceModule('../models/designation', {}),
  replaceModule('../models/branchMaster', {}),
  replaceModule('../models/formMaster', {}),
  replaceModule('../models/rolePermission', {}),
  replaceModule('../models/roleMaster', {}),
  replaceModule('../models/userRole', {}),
  replaceModule('../models/countrymaster', {}),
  replaceModule('../models/UserInbox', {
    create: async () => {},
    destroy: async () => {},
  }),
  replaceModule('../response_message/message', {
    usermessage: {
      addMessage: () => 'created',
      updateMessage: () => 'updated',
    },
  }),
  replaceModule('../utils/commonUtilFunctions', {
    sendNotification: async () => {},
    accessibleUsers: () => ({}),
  }),
  replaceModule('../utils/commonVars', { userAttributes: [] }),
  replaceModule('../utils/dbUtils', {
    mailTemplateTypes: {},
    preboardingStatusTypes: { HRROUND: 'HR Round' },
    roleType: { BRANCH_WISE: 'branchWise' },
  }),
];

const controller = require('../controllers/preboardingrequest.controller');
restoreModules.forEach((restoreModule) => restoreModule());

function reset() {
  Object.keys(calls).forEach((key) => delete calls[key]);
  calls.preboardingQueries = [];
  calls.preboardingRecord = null;
  calls.requestRecord = null;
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
  };
}

function tenantUser() {
  return {
    userMasterId: 7,
    companyMasterId: 10,
    accessibleCompanies: [10],
    accessibleBranches: [],
    role: { roleType: 'companyWise' },
  };
}

test.beforeEach(reset);

test('publicly guessed candidate IDs cannot create preboarding requests', async () => {
  const res = responseRecorder();
  await controller.postAddPreboardingRequest(
    {
      body: { preboardingID: 501, requeststatus: 'Interview' },
      userDetails: tenantUser(),
    },
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 403);
  assert.equal(calls.create, undefined);
});

test('request assignment rejects a user from another company', async () => {
  calls.preboardingRecord = {
    preboardingID: 501,
    companyMasterID: 10,
  };
  const res = responseRecorder();
  await controller.postAddPreboardingRequest(
    {
      body: {
        preboardingID: 501,
        userMasterID: 99,
        requeststatus: 'Interview',
      },
      userDetails: tenantUser(),
    },
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 403);
  assert.equal(calls.create, undefined);
});

test('request updates reject candidates outside the caller tenant', async () => {
  calls.requestRecord = {
    preboardingRequestID: 20,
    preboardingID: 501,
  };
  const res = responseRecorder();
  await controller.postUpdatePreboardingRequest(
    {
      body: { preboardingRequestID: 20, remarks: 'changed' },
      userDetails: tenantUser(),
    },
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 403);
  assert.equal(calls.update, undefined);
});

test('request reads reject candidates outside the caller tenant', async () => {
  const res = responseRecorder();
  await controller.getPreboardingRequestByPreboardingId(
    { params: { id: 501 }, userDetails: tenantUser() },
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 403);
  assert.equal(calls.findAll, undefined);
});
