const test = require('node:test');
const assert = require('node:assert/strict');
const Module = require('node:module');

let queriedWhere;
let existingRequest;

const originalLoad = Module._load;
Module._load = function (request, parent, isMain) {
  if (request === '../models/employeeJoiningRequest') {
    return {
      async findOne({ where }) {
        queriedWhere = where;
        if (
          !existingRequest ||
          Number(existingRequest.employeeJoiningRequestID) !==
            Number(where.employeeJoiningRequestID) ||
          !(
            Array.isArray(where.companyMasterID)
              ? where.companyMasterID
              : [where.companyMasterID]
          )
            .map(Number)
            .includes(Number(existingRequest.companyMasterID))
        ) {
          return null;
        }
        return existingRequest;
      },
    };
  }
  if (request === '../utils/dbUtils') {
    return { roleType: { BRANCH_WISE: 'branchWise' } };
  }
  return originalLoad.call(this, request, parent, isMain);
};

const {
  requireEmployeeJoiningRequestEditAccess,
} = require('../middleware/employeeJoiningRequestAuthorization');
Module._load = originalLoad;

function response() {
  return {
    statusCode: null,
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
    body: {
      employeeJoiningRequestID: 22,
      companyMasterID: 100,
      branchMasterID: 501,
    },
    userDetails: {
      companyMasterId: 100,
      accessibleCompanies: [100],
      accessibleBranches: [501],
      role: { roleType: 'branchWise' },
    },
    ...overrides,
  };
}

test.beforeEach(() => {
  queriedWhere = null;
  existingRequest = {
    employeeJoiningRequestID: 22,
    companyMasterID: 100,
    branchMasterID: 501,
  };
});

test('joining-request edits verify both company and assigned branch before upload persistence', async () => {
  const req = request();
  const res = response();
  let continued = false;
  await requireEmployeeJoiningRequestEditAccess(req, res, () => {
    continued = true;
  });

  assert.equal(continued, true);
  assert.deepEqual(queriedWhere.companyMasterID, 100);
  assert.deepEqual(
    queriedWhere.branchMasterID,
    { [require('sequelize').Op.in]: [501] }
  );
});

test('joining-request edits reject a guessed ID from a child company', async () => {
  existingRequest.companyMasterID = 101;
  const req = request();
  const res = response();
  let continued = false;
  await requireEmployeeJoiningRequestEditAccess(req, res, () => {
    continued = true;
  });

  assert.equal(continued, false);
  assert.equal(res.statusCode, 403);
});

test('joining-request edits reject unassigned branch IDs before lookup', async () => {
  const req = request({
    body: {
      employeeJoiningRequestID: 22,
      companyMasterID: 100,
      branchMasterID: 502,
    },
  });
  const res = response();
  let continued = false;
  await requireEmployeeJoiningRequestEditAccess(req, res, () => {
    continued = true;
  });

  assert.equal(continued, false);
  assert.equal(res.statusCode, 403);
  assert.equal(queriedWhere, null);
});
