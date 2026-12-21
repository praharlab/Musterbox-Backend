const test = require('node:test');
const assert = require('node:assert/strict');
const Module = require('node:module');

const employeeBranchModel = {};
let listQuery;
let currentRecordQuery;
let exportCalls;
const userTrackingModel = {
  async findAndCountAll(options) {
    listQuery = options;
    return { rows: [], count: 0 };
  },
  async findOne(options) {
    currentRecordQuery = options;
    return null;
  },
};
const sequelizeStub = {
  async transaction(work) {
    return work({ LOCK: { UPDATE: 'UPDATE' } });
  },
};

const originalLoad = Module._load;
Module._load = function (request, parent, isMain) {
  if (request === '../models/userTracking') return userTrackingModel;
  if (request === '../config/database') return sequelizeStub;
  if (request === '../utils/commonUtilFunctions') {
    return {
      accessibleUsers(userDetails) {
        const branches = userDetails.accessibleBranches || [];
        if (branches.length) {
          return {
            include: {
              model: employeeBranchModel,
              where: { status: 1, branchID: branches },
              required: true,
            },
          };
        }
        return {
          where: {
            companyMasterId: userDetails.accessibleCompanies || [],
          },
        };
      },
      asiaKolkataDateTime: (date) => date.toISOString(),
    };
  }
  if (request === '../utils/subscriptionLimits') {
    return { isLimitExceeded: () => false };
  }
  if (request === '../utils/dbUtils') {
    return { roleType: { BRANCH_WISE: 'branchWise' } };
  }
  if (request === '../response_message/message') {
    return { usermessage: {} };
  }
  if (request === '../utils/exportData') {
    return {
      generateExcel: async () => {
        exportCalls += 1;
      },
    };
  }
  if (request === '../config/logger') return {};
  if (
    request === '../models/companyMaster' ||
    request === '../models/subscriptionPlan' ||
    request === '../models/userMaster'
  ) {
    return {};
  }
  return originalLoad.call(this, request, parent, isMain);
};

const controller = require('../controllers/usertracking.controller');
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

function tenantUser(overrides = {}) {
  return {
    admin: 0,
    companyMasterId: 100,
    accessibleCompanies: [100],
    accessibleBranches: [],
    role: { roleType: 'companyWise' },
    userMasterId: 1,
    ...overrides,
  };
}

test.beforeEach(() => {
  listQuery = null;
  currentRecordQuery = null;
  exportCalls = 0;
});

test('Company Admin cannot request tracking records for an unassigned company', async () => {
  for (const companyMasterID of [101, 200]) {
    const res = response();
    await controller.getUserTrackingByCompanyId(
      {
        body: { companyMasterID },
        userDetails: tenantUser(),
      },
      res,
      assert.fail
    );

    assert.equal(res.statusCode, 403);
    assert.equal(listQuery, null);
  }
});

test('tracking list and export queries retain assigned company and branch scope', async () => {
  const res = response();
  await controller.getUserTrackingByCompanyId(
    {
      body: { exportData: true },
      userDetails: tenantUser({
        accessibleCompanies: [100, 101],
        accessibleBranches: [501],
        role: { roleType: 'branchWise' },
      }),
    },
    res,
    assert.fail
  );

  assert.equal(exportCalls, 1);
  assert.deepEqual(listQuery.where.companyMasterID, [100, 101]);
  assert.deepEqual(listQuery.include[0].include.where.branchID, [501]);
});

test('Platform Super Admin may read an explicitly requested cross-company tracking list', async () => {
  const res = response();
  await controller.getUserTrackingByCompanyId(
    {
      body: { companyMasterID: 200 },
      userDetails: tenantUser({
        admin: 2,
        accessibleCompanies: [],
        accessibleBranches: [],
      }),
    },
    res,
    assert.fail
  );

  assert.deepEqual(listQuery.where.companyMasterID, 200);
});

test('tracking updates and disables query only authorized tenant records', async () => {
  const userDetails = tenantUser();
  const updateResponse = response();
  await controller.postUpdateUserTracking(
    {
      body: { userTrackingID: 91, trackStatus: 0 },
      userDetails,
    },
    updateResponse,
    assert.fail
  );
  assert.deepEqual(currentRecordQuery.where.companyMasterID, [100]);
  assert.equal(updateResponse.statusCode, 404);

  currentRecordQuery = null;
  const disableResponse = response();
  await controller.postDisableUserTracking(
    {
      body: { userTrackingID: 92, trackStatus: 0 },
      userDetails,
    },
    disableResponse,
    assert.fail
  );
  assert.deepEqual(currentRecordQuery.where.companyMasterID, [100]);
  assert.equal(disableResponse.statusCode, 404);
});

test('direct tracking ID lookups retain the caller company scope', async () => {
  const res = response();
  await controller.getUserTrackingById(
    {
      params: { id: 93 },
      userDetails: tenantUser({ admin: 4 }),
    },
    res,
    assert.fail
  );

  assert.deepEqual(currentRecordQuery.where.companyMasterID, [100]);
});
