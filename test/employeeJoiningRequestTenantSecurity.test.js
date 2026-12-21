const test = require('node:test');
const assert = require('node:assert/strict');
const Module = require('node:module');

let queriedWhere;
let listQuery;
let updateQuery;
let requestRecord;
let rollbackCount;
let createCalls;

const employeeJoiningRequestModel = {
  async findOne({ where }) {
    queriedWhere = where;
    if (!requestRecord || requestRecord.employeeJoiningRequestID !== where.employeeJoiningRequestID) {
      return null;
    }
    const companyScope = where.companyMasterID;
    if (
      companyScope &&
      !(Array.isArray(companyScope) ? companyScope : [companyScope])
        .map(Number)
        .includes(Number(requestRecord.companyMasterID))
    ) {
      return null;
    }
    return requestRecord;
  },
  async findAndCountAll(options) {
    listQuery = options;
    return { rows: [], count: 0 };
  },
  async update(_values, options) {
    updateQuery = options;
    return [1];
  },
  async create() {
    createCalls += 1;
    return { employeeJoiningRequestID: 23 };
  },
};

const sequelizeStub = {
  async transaction() {
    return {
      rollback: async () => {
        rollbackCount += 1;
      },
      commit: async () => {},
    };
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
  if (request === '../models/employeeJoiningRequest') {
    return employeeJoiningRequestModel;
  }
  if (request === '../config/database') return sequelizeStub;
  if (request === '../config/logger') return {};
  if (request === '../response_message/message') {
    return { usermessage: {} };
  }
  if (request === '../utils/dbUtils') {
    return {
      JoiningRequestStatus: { Approved: 'Approved' },
      roleType: { BRANCH_WISE: 'branchWise' },
    };
  }
  if (request === '../utils/commonUtilFunctions') {
    return { accessibleUsers: () => ({}) };
  }
  if (request === '../utils/subscriptionLimits') {
    return { isLimitExceeded: () => false };
  }
  if (
    request === '../utils/exportData' ||
    request === '../utils/base64Topng' ||
    request === '../utils/pdfGenerate' ||
    request.startsWith('../models/')
  ) {
    return emptyModel;
  }
  return originalLoad.call(this, request, parent, isMain);
};

const controller = require('../controllers/employeeJoiningRequest.controller');
Module._load = originalLoad;

function response() {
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

function request(userDetails) {
  return {
    body: {
      employeeJoiningRequestID: 22,
      JoiningRequestStatus: 'Rejected',
    },
    userDetails: {
      userMasterId: 1,
      companyMasterId: 100,
      admin: 0,
      accessibleCompanies: [100],
      accessibleBranches: [],
      role: { roleName: 'Admin', roleType: 'companyWise' },
      ...userDetails,
    },
  };
}

test.beforeEach(() => {
  queriedWhere = null;
  listQuery = null;
  updateQuery = null;
  createCalls = 0;
  requestRecord = {
    employeeJoiningRequestID: 22,
    companyMasterID: 200,
    branchMasterID: 501,
  };
  rollbackCount = 0;
});

test('Company Admin cannot approve or reject another company joining request', async () => {
  const res = response();
  await controller.editStatusEmployeeJoiningRequest(
    request({}),
    res,
    assert.fail
  );

  assert.equal(queriedWhere.employeeJoiningRequestID, 22);
  assert.deepEqual(queriedWhere.companyMasterID, [100]);
  assert.equal(res.statusCode, 403);
  assert.equal(rollbackCount, 1);
});

test('Employee cannot approve or reject another company joining request', async () => {
  const res = response();
  await controller.editStatusEmployeeJoiningRequest(
    request({ role: { roleName: 'Employee', roleType: 'companyWise' } }),
    res,
    assert.fail
  );

  assert.deepEqual(queriedWhere.companyMasterID, [100]);
  assert.equal(res.statusCode, 403);
  assert.equal(rollbackCount, 1);
});

test('joining-request list defaults to the caller company', async () => {
  const res = response();
  await controller.getallEmployeeJoiningRequest(
    {
      query: {},
      userDetails: request({}).userDetails,
    },
    res,
    assert.fail
  );

  assert.deepEqual(listQuery.where.companyMasterID, [100]);
});

test('joining-request ID lookup cannot return a child-company record', async () => {
  requestRecord.companyMasterID = 101;
  const res = response();
  await controller.getEmployeeJoiningRequestById(
    {
      params: { id: 22 },
      userDetails: request({}).userDetails,
    },
    res,
    assert.fail
  );

  assert.deepEqual(queriedWhere.companyMasterID, [100]);
  assert.equal(res.body.data, undefined);
});

test('joining-request edits cannot update another company by guessed ID', async () => {
  const res = response();
  const req = request({});
  req.body = {
    employeeJoiningRequestID: 22,
    companyMasterID: 101,
    nestedbody: '[]',
  };
  req.files = {};
  await controller.editAllEmployeeJoiningRequest(req, res, assert.fail);

  assert.equal(res.statusCode, 403);
  assert.equal(updateQuery, null);
});

test('joining-request creation rejects an unassigned company before writes', async () => {
  const res = response();
  const req = request({});
  req.body = { companyMasterID: 101, branchMasterID: 501, nestedbody: '[]' };
  req.files = {};
  await controller.addemployeeJoiningRequest(req, res, assert.fail);

  assert.equal(res.statusCode, 403);
  assert.equal(createCalls, 0);
  assert.equal(rollbackCount, 1);
});

test('image removal rejects a guessed request ID from another company', async () => {
  const res = response();
  await controller.removeImages(
    {
      body: { employeeJoiningRequestID: 22, imageType: 'photo' },
      userDetails: request({}).userDetails,
    },
    res,
    assert.fail
  );

  assert.deepEqual(queriedWhere.companyMasterID, [100]);
  assert.equal(res.statusCode, 403);
});

test('joining-request form downloads are scoped to the caller company', async () => {
  const res = response();
  await controller.employeejoiningRequestFormDownload(
    {
      query: { employeeJoiningRequestID: 22 },
      userDetails: request({}).userDetails,
    },
    res,
    assert.fail
  );

  assert.deepEqual(queriedWhere.companyMasterID, [100]);
  assert.equal(res.body.data, undefined);
});

test('branch-scoped users cannot change requests from an unassigned branch', async () => {
  requestRecord.companyMasterID = 100;
  const res = response();
  await controller.editStatusEmployeeJoiningRequest(
    request({
      role: { roleType: 'branchWise' },
      accessibleBranches: [500],
    }),
    res,
    assert.fail
  );

  assert.deepEqual(queriedWhere.companyMasterID, [100]);
  assert.equal(res.statusCode, 403);
  assert.equal(rollbackCount, 1);
});
