const test = require('node:test');
const assert = require('node:assert/strict');
const Module = require('node:module');

let activeUser = {
  userMasterID: 22,
  userNumber: '1000000000',
  status: 1,
  admin: 2,
  tokenVersion: 0,
  companyMaster: {
    status: 1,
    companyMasterID: 100,
    parentCompanyMasterID: 0,
  },
};

const emptyModel = new Proxy(
  {},
  {
    get() {
      return async () => [];
    },
  }
);
const originalLoad = Module._load;
Module._load = function (request, parent, isMain) {
  if (request === '../models/userMaster') {
    return {
      async findOne() {
        return activeUser;
      },
    };
  }
  if (request === '../models/subscriptionPlan') {
    return {
      async findOne() {
        return {
          startDate: '2026-01-01',
          endDate: '2027-01-01',
        };
      },
    };
  }
  if (request.startsWith('../models/')) return emptyModel;
  if (request === '../config/database') return {};
  if (request === '../config/logger') return { error() {} };
  if (request === '../response_message/message') {
    return { usermessage: new Proxy({}, { get: (_target, key) => String(key) }) };
  }
  if (request === 'bcrypt') return { compareSync: () => true };
  if (request === 'jsonwebtoken') {
    return { sign: async () => 'platform-login-token' };
  }
  if (request === '../utils/commonUtilFunctions') {
    return {
      asiaKolkataDateTime: () => '2026-12-18T00:00:00',
    };
  }
  if (request === '../utils/commonVars') {
    return { statusCodes: {} };
  }
  if (request === '../utils/dbUtils') {
    return { customizeProfileFields: [] };
  }
  if (request === './common.controller') return { executeQuery: async () => [] };
  if (request === '../middleware/sendemail') {
    return { sendEmailForOtp: async () => {} };
  }
  if (request === '../config/firebase') return {};
  if (request === 'axios') return {};
  return originalLoad.call(this, request, parent, isMain);
};

const authController = require('../controllers/auth.controller');
Module._load = originalLoad;

test.beforeEach(() => {
  activeUser = {
    userMasterID: 22,
    userNumber: '1000000000',
    status: 1,
    admin: 2,
    tokenVersion: 0,
    companyMaster: {
      status: 1,
      companyMasterID: 100,
      parentCompanyMasterID: 0,
    },
  };
});

test('Platform Super Admin can log in and receive an admin=2 token', async () => {
  const res = {
    body: null,
    json(body) {
      this.body = body;
      return this;
    },
  };

  await authController.login(
    { body: { phone: activeUser.userNumber, password: 'valid-test-password' } },
    res
  );

  assert.equal(res.body.status, 200);
  assert.equal(res.body.data.admin, 2);
  assert.equal(res.body.data.token, 'platform-login-token');
});

test('Company Admin and Employee accounts retain tenant login access', async () => {
  for (const roleName of ['Admin', 'Employee']) {
    activeUser = {
      ...activeUser,
      admin: 0,
      userRoles: [{ roleName }],
    };
    const res = {
      body: null,
      json(body) {
        this.body = body;
        return this;
      },
    };
    await authController.login(
      { body: { phone: activeUser.userNumber, password: 'valid-test-password' } },
      res
    );

    assert.equal(res.body.status, 200, roleName);
    assert.equal(res.body.data.admin, 0, roleName);
  }
});
