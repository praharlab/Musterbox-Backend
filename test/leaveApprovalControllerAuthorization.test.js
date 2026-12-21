const test = require('node:test');
const assert = require('node:assert/strict');
const Module = require('node:module');

const calls = {
  authRequestQueries: [],
  leaveQueries: [],
  leaveTransactionQueries: [],
  leaveTransactionUpdates: [],
  transactionCalls: [],
  applicantQueries: [],
};

const authorizationModel = {
  record: null,
  async findOne(options) {
    calls.authRequestQueries.push(options);
    return this.record;
  },
};
const userLeaveModel = {
  record: null,
  async findOne(options) {
    calls.leaveQueries.push(options);
    return this.record;
  },
};
const userLeaveTransactionModel = {
  record: null,
  async findOne(options) {
    calls.leaveTransactionQueries.push(options);
    return this.record;
  },
  async update(values, options) {
    calls.leaveTransactionUpdates.push({ values, options });
    return [1];
  },
};
const userMasterModel = {
  async findOne(options) {
    calls.applicantQueries.push(options);
    return { userMasterID: options.where.userMasterID };
  },
};
const hrLeaveTypesModel = {
  async findOne() {
    return { LeaveID: 1 };
  },
};
const sequelizeStub = {
  async transaction() {
    calls.transactionCalls.push('begin');
    return {
      async rollback() {
        calls.transactionCalls.push('rollback');
      },
      async commit() {
        calls.transactionCalls.push('commit');
      },
    };
  },
};

const originalLoad = Module._load;
Module._load = function (request, parent, isMain) {
  if (request === '../config/database') return sequelizeStub;
  if (request === '../models/leaveAuthorization') return authorizationModel;
  if (request === '../models/userleave') return userLeaveModel;
  if (request === '../models/userMaster') return userMasterModel;
  if (request === '../models/hrLeaveTypes') return hrLeaveTypesModel;
  if (request === '../models/userLeaveTransaction') {
    return userLeaveTransactionModel;
  }
  if (request.startsWith('../models/')) return {};
  if (request === '../utils/commonUtilFunctions') {
    return new Proxy(
      {},
      {
        get: () => async () => {},
      }
    );
  }
  if (request === '../utils/dbUtils') {
    return {
      authorizationMasterTypes: { leave: 1 },
      authorizationCriteriaType: { SEQUENCENO: 1 },
      FileUploadType: {},
    };
  }
  if (request === '../controllers/common.controller') {
    return { executeQuery: async () => [] };
  }
  if (request === '../middleware/sendemail')
    return { sendEmailForLeave: () => {} };
  if (request === '../config/firebase') return {};
  if (request === '../utils/exportData')
    return { generateExcel: async () => {} };
  if (request === '../utils/commonVars') return { userAttributes: [] };
  if (request === '../utils/labelUtils') return { appURL: '' };
  if (request === '../response_message/message') return { usermessage: {} };
  return originalLoad.call(this, request, parent, isMain);
};

const controller = require('../controllers/leaveAuthorization.controller');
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

function request(body = {}) {
  return {
    body,
    userDetails: {
      admin: 0,
      userMasterId: 7,
      companyMasterId: 100,
      role: { roleName: 'Employee', roleType: 'companyWise' },
      accessibleBranches: [],
    },
  };
}

test.beforeEach(() => {
  calls.authRequestQueries = [];
  calls.leaveQueries = [];
  calls.leaveTransactionQueries = [];
  calls.leaveTransactionUpdates = [];
  calls.transactionCalls = [];
  calls.applicantQueries = [];
  userLeaveTransactionModel.record = null;
  authorizationModel.record = null;
  userLeaveModel.record = null;
});

test('leave approval binds the request to the authenticated assigned approver', async () => {
  const res = response();
  await controller.authorizationacceptreject(
    request({ AuthorizationRequestId: 45, authstatus: 1 }),
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 403);
  assert.equal(calls.authRequestQueries[0].where.userMasterID, 7);
  assert.equal(calls.authRequestQueries[0].where.status, 1);
  assert.equal(calls.authRequestQueries[0].where.authstatus, 2);
  assert.equal(calls.transactionCalls.length, 0);
});

test('leave approval rejects invalid transitions before querying a request', async () => {
  const res = response();
  await controller.authorizationacceptreject(
    request({ AuthorizationRequestId: 45, authstatus: 3 }),
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 400);
  assert.equal(calls.authRequestQueries.length, 0);
});

test('leave endpoints reject missing IDs instead of querying an unbounded pending record', async () => {
  const approvalResponse = response();
  await controller.authorizationacceptreject(
    request({ authstatus: 0 }),
    approvalResponse,
    assert.fail
  );
  assert.equal(approvalResponse.statusCode, 400);
  assert.equal(calls.authRequestQueries.length, 0);

  const cancelResponse = response();
  await controller.leavecancel(request({}), cancelResponse, assert.fail);
  assert.equal(cancelResponse.statusCode, 400);
  assert.equal(calls.leaveTransactionQueries.length, 0);
});

test('leave approval scopes the linked leave to the authenticated company', async () => {
  authorizationModel.record = {
    AuthorizationRequestId: 45,
    ReferenceID: 90,
    userMasterID: 7,
    TableName: 'userLeaves',
    status: 1,
    authstatus: 2,
  };
  const res = response();
  await controller.authorizationacceptreject(
    request({
      AuthorizationRequestId: 45,
      authstatus: 0,
    }),
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 403);
  assert.equal(calls.leaveQueries[0].where.companyMasterID, 100);
});

test('assigned approver must act on the linked leave and cannot omit approval details', async () => {
  authorizationModel.record = {
    AuthorizationRequestId: 45,
    ReferenceID: 90,
    userMasterID: 7,
    TableName: 'userLeaves',
    status: 1,
    authstatus: 2,
  };
  userLeaveModel.record = {
    UserLeaveApplicationID: 90,
    userMasterID: 2,
    companyMasterID: 100,
    LeaveTranId: 5,
    FromDate: '2026-03-01',
    ToDate: '2026-03-02',
    LeaveDays: 2,
    status: 1,
    authorizationStatus: 1,
  };
  const res = response();
  await controller.authorizationacceptreject(
    request({
      AuthorizationRequestId: 45,
      authstatus: 1,
      leavetransaction: [],
    }),
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 400);
  assert.equal(calls.authRequestQueries[0].where.userMasterID, 7);
  assert.equal(calls.leaveQueries[0].where.companyMasterID, 100);
  assert.equal(calls.applicantQueries[0].where.companyMasterId, 100);
  assert.equal(calls.transactionCalls.length, 0);
});

test('leave approval rejects negative and non-finite split amounts before writes', async () => {
  const cases = [
    { days: 2, days1: -1 },
    { days: 'not-a-number', days1: 1 },
  ];

  for (const amounts of cases) {
    calls.authRequestQueries = [];
    calls.leaveQueries = [];
    calls.leaveTransactionQueries = [];
    calls.leaveTransactionUpdates = [];
    calls.transactionCalls = [];
    calls.applicantQueries = [];
    authorizationModel.record = {
      AuthorizationRequestId: 45,
      ReferenceID: 90,
      userMasterID: 7,
      TableName: 'userLeaves',
      status: 1,
      authstatus: 2,
    };
    userLeaveModel.record = {
      UserLeaveApplicationID: 90,
      userMasterID: 2,
      companyMasterID: 100,
      LeaveTranId: 5,
      FromDate: '2026-03-01',
      ToDate: '2026-03-01',
      LeaveDays: 1,
      status: 1,
      authorizationStatus: 1,
    };

    const res = response();
    await controller.authorizationacceptreject(
      request({
        AuthorizationRequestId: 45,
        authstatus: 1,
        leavetransaction: [
          {
            ReferenceID: 90,
            userMasterID: 2,
            date: '2026-03-01',
            ...amounts,
          },
        ],
      }),
      res,
      assert.fail
    );

    assert.equal(res.statusCode, 403);
    assert.equal(calls.transactionCalls.length, 0);
    assert.equal(calls.leaveTransactionUpdates.length, 0);
  }
});

test('outdoor duty approval binds IDs to the assigned pending request', async () => {
  const res = response();
  await controller.acceptRejectOutdoorDuty(
    request({ AuthorizationRequestId: 45, authstatus: 1 }),
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 200);
  assert.equal(calls.authRequestQueries[0].where.userMasterID, 7);
  assert.equal(calls.authRequestQueries[0].where.status, 1);
  assert.equal(calls.authRequestQueries[0].where.authstatus, 2);
  assert.deepEqual(calls.transactionCalls, ['begin', 'rollback']);
});

test('leave cancellation rejects a transaction linked to another company', async () => {
  userLeaveTransactionModel.record = {
    userLeaveTransactionID: 55,
    ReferenceID: 90,
  };
  const res = response();
  await controller.leavecancel(
    request({
      userLeaveTransactionID: 55,
      updateBy: 999,
      userMasterID: 999,
    }),
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 403);
  assert.equal(calls.leaveTransactionUpdates.length, 0);
  assert.equal(calls.transactionCalls.length, 0);
  assert.equal(calls.leaveQueries[0].where.companyMasterID, 100);
});
