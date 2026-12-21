const test = require('node:test');
const assert = require('node:assert/strict');
const Module = require('node:module');
const biometricSecurity = require('../utils/biometricSecurity');

const originalNodeEnv = process.env.NODE_ENV;
process.env.NODE_ENV = 'test';

let attendanceQuery;
let logQuery;
let userQuery;
let executionStatusQuery;
const userMasterModel = {
  async findOne(options) {
    userQuery = options;
    return null;
  },
};
const employeeBranchModel = {};
const attendanceTransaction = {
  async findAll(options) {
    attendanceQuery = options;
    return [{ AttendanceTransID: 3113312, userMasterID: 52 }];
  },
};
const attendanceLogs = {
  async findAll(options) {
    logQuery = options;
    return [];
  },
};
const executionStatusModel = {
  async findOne(options) {
    executionStatusQuery = options;
    return null;
  },
  async create() {},
  async destroy() {},
};
const shiftModel = {
  async findOne() {
    return { shiftID: 1 };
  },
};
const biometricIntegrationModel = {
  async findOne() {
    return null;
  },
};
const modelStub = new Proxy(
  {},
  {
    get(_target, property) {
      if (property === 'findAll' || property === 'findOne') {
        return async () => [];
      }
      return () => {};
    },
  }
);
const utilityStub = new Proxy(
  {},
  {
    get(_target, property) {
      if (property === 'accessibleUsers') {
        return ({ accessibleBranches }) => ({
          include: {
            model: employeeBranchModel,
            where: { status: 1, branchID: accessibleBranches },
            required: true,
          },
        });
      }
      return () => {};
    },
  }
);
const databaseStub = new Proxy(
  {},
  {
    get() {
      return () => {};
    },
  }
);

const originalLoad = Module._load;
Module._load = function (request, parent, isMain) {
  if (request === '../models/attendanceTransaction') {
    return attendanceTransaction;
  }
  if (request === '../models/attendancelogs') {
    return attendanceLogs;
  }
  if (request === '../models/executionstatus') {
    return executionStatusModel;
  }
  if (request === '../models/shift') {
    return shiftModel;
  }
  if (request === '../models/biometricIntegration') {
    return biometricIntegrationModel;
  }
  if (request === '../models/userMaster') {
    return userMasterModel;
  }
  if (request.startsWith('../models/')) {
    return modelStub;
  }
  if (request === '../config/database') {
    return databaseStub;
  }
  if (request === '../config/biometricIntegrationdb') {
    return () => ({});
  }
  if (request === '../utils/biometricSecurity') {
    return biometricSecurity;
  }
  if (
    request === '../utils/biometricSyncValidation' ||
    request === '../utils/commonUtilFunctions' ||
    request === '../utils/exportData' ||
    request === './common.controller'
  ) {
    return utilityStub;
  }
  if (request === '../utils/dbUtils') {
    return {
      attendaceTransType: { biometricNotValidated: 3113312 },
      roleType: { BRANCH_WISE: 'branchWise' },
    };
  }
  return originalLoad.call(this, request, parent, isMain);
};

const biometricController = require('../controllers/biometric.controller');
Module._load = originalLoad;

function response() {
  return {
    statusCode: undefined,
    body: undefined,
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

test.after(() => {
  if (originalNodeEnv === undefined) {
    delete process.env.NODE_ENV;
  } else {
    process.env.NODE_ENV = originalNodeEnv;
  }
});

test('biometric testing query and logs are constrained to the authenticated company employee', async () => {
  attendanceQuery = undefined;
  logQuery = undefined;
  const res = response();
  let nextError;

  await biometricController.biometricTestingAPI(
    { userDetails: { admin: 3, companyMasterId: 100 } },
    res,
    (error) => {
      nextError = error;
    }
  );

  assert.equal(nextError, undefined);
  assert.equal(res.statusCode, 200);
  assert.equal(attendanceQuery.where.AttendanceTransID, 3113312);
  assert.equal(attendanceQuery.include[0].model, userMasterModel);
  assert.equal(attendanceQuery.include[0].as, 'userMaster');
  assert.equal(attendanceQuery.include[0].required, true);
  assert.deepEqual(attendanceQuery.include[0].where, { companyMasterId: 100 });
  assert.deepEqual(logQuery.where, {
    AttendanceTransID: 3113312,
    userMasterID: 52,
  });
});

test('biometric testing controller rejects non-admins before querying attendance', async () => {
  attendanceQuery = undefined;
  let nextError;

  await biometricController.biometricTestingAPI(
    { userDetails: { admin: 1, companyMasterId: 100 } },
    response(),
    (error) => {
      nextError = error;
    }
  );

  assert.equal(attendanceQuery, undefined);
  assert.equal(nextError.statusCode, 403);
});

test('Company Admin cannot validate another company biometric logs', async () => {
  executionStatusQuery = undefined;
  const res = response();
  await biometricController.biometricvalidator(
    {
      body: { companyMasterID: 200 },
      userDetails: {
        admin: 3,
        companyMasterId: 100,
        accessibleCompanies: [100],
        role: { roleType: 'companyWise' },
      },
    },
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 403);
  assert.equal(executionStatusQuery, undefined);
});

test('Platform Super Admin cannot validate a customer biometric dataset', async () => {
  logQuery = undefined;
  const res = response();
  await biometricController.biometricvalidator(
    {
      body: { companyMasterID: 200 },
      userDetails: {
        admin: 2,
        companyMasterId: 100,
        accessibleCompanies: [],
        accessibleBranches: [],
        userMasterId: 2,
      },
    },
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 403);
  assert.equal(logQuery, undefined);
});

test('branch-scoped biometric validation filters attendance to assigned branches', async () => {
  logQuery = undefined;
  const res = response();
  await biometricController.biometricvalidator(
    {
      body: { companyMasterID: 100 },
      userDetails: {
        admin: 3,
        companyMasterId: 100,
        accessibleCompanies: [100],
        accessibleBranches: [501],
        role: { roleType: 'branchWise' },
        userMasterId: 7,
        userIpAddress: '127.0.0.1',
      },
    },
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 200);
  assert.equal(logQuery.include[0].where.companyMasterId, 100);
  assert.deepEqual(
    logQuery.include[0].include[0].where.branchID,
    [501]
  );
});

test('manual attendance logs enforce company and branch scope on target users', async () => {
  userQuery = undefined;
  const res = response();
  await biometricController.addManualLog(
    {
      body: {
        userMasterID: 2001,
        dateTime: '2026-12-06T09:00:00',
        date: '2026-12-06',
      },
      userDetails: {
        admin: 3,
        companyMasterId: 100,
        accessibleCompanies: [100],
        accessibleBranches: [501],
        role: { roleType: 'branchWise' },
        userMasterId: 7,
      },
    },
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 403);
  assert.deepEqual(userQuery.where.companyMasterId, [100]);
  assert.deepEqual(userQuery.include[0].where.branchID, [501]);
});
