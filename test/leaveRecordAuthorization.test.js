const test = require('node:test');
const assert = require('node:assert/strict');
const Module = require('node:module');

const users = new Map();
const leaveRecords = new Map();
const branches = new Map();
let employeeBranches = [];

const userLeaveModel = {
  async findOne(options) {
    const leave = leaveRecords.get(
      Number(options.where.UserLeaveApplicationID)
    );
    if (
      leave &&
      Number(leave.companyMasterID) === Number(options.where.companyMasterID) &&
      options.where.status.includes(leave.status)
    ) {
      return leave;
    }
    return null;
  },
};
const hrLeaveTypesModel = {
  async findOne(options) {
    return options.where.LeaveID === 25 &&
      Number(options.where.companyMasterID) === 100 &&
      options.where.status === 1
      ? { LeaveTranId: options.where.LeaveTranId }
      : null;
  },
};

const userMasterModel = {
  async findOne(options) {
    const user = users.get(Number(options.where.userMasterID));
    if (
      user &&
      Number(user.companyMasterId) === Number(options.where.companyMasterId) &&
      user.status === options.where.status
    ) {
      return user;
    }
    return null;
  },
  async findAll(options) {
    return options.where.userMasterID
      .map((id) => users.get(Number(id)))
      .filter(
        (user) =>
          user &&
          Number(user.companyMasterId) ===
            Number(options.where.companyMasterId) &&
          user.status === options.where.status
      );
  },
};

const employeeBranchModel = {
  async findOne(options) {
    return employeeBranches.find(
      (assignment) =>
        Number(assignment.userMasterID) ===
          Number(options.where.userMasterID) &&
        options.where.branchID.includes(assignment.branchID) &&
        assignment.status === 1
    );
  },
};
const branchMasterModel = {
  async findAll(options) {
    return options.where.branchMasterID
      .map((id) => branches.get(Number(id)))
      .filter(
        (branch) =>
          branch &&
          Number(branch.companyMasterID) ===
            Number(options.where.companyMasterID) &&
          options.where.status.includes(branch.status)
      );
  },
};

const originalLoad = Module._load;
Module._load = function (request, parent, isMain) {
  if (request === '../models/userleave') return userLeaveModel;
  if (request === '../models/hrLeaveTypes') return hrLeaveTypesModel;
  if (request === '../models/userMaster') return userMasterModel;
  if (request === '../models/employeeBranch') return employeeBranchModel;
  if (request === '../models/branchMaster') return branchMasterModel;
  return originalLoad.call(this, request, parent, isMain);
};

const {
  authorizeBulkLeaveTargets,
  authorizeLeaveRecord,
  authorizeLeaveUserTarget,
  authorizeManualLeaveCompany,
  authorizeOutdoorDutyRecord,
  authorizeSingleLeaveTarget,
  canAccessLeaveRecord,
  persistManualLeaveExcel,
} = require('../middleware/leaveRecordAuthorization');
Module._load = originalLoad;

function actor(overrides = {}) {
  return {
    admin: 0,
    companyMasterId: 100,
    userMasterId: 1,
    accessibleBranches: [],
    role: { roleName: 'Admin', roleType: 'companyWise' },
    ...overrides,
  };
}

function leave(overrides = {}) {
  return {
    UserLeaveApplicationID: 50,
    userMasterID: 2,
    companyMasterID: 100,
    LeaveTranId: 7,
    status: 1,
    authorizationStatus: 2,
    FromDate: '2026-03-01',
    ToDate: '2026-03-02',
    ...overrides,
  };
}

function response() {
  return {
    statusCode: null,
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

function makeRequest(overrides = {}) {
  return {
    userDetails: actor(),
    params: {},
    body: {},
    ...overrides,
  };
}

test.beforeEach(() => {
  users.clear();
  leaveRecords.clear();
  users.set(1, { userMasterID: 1, companyMasterId: 100, status: 1 });
  users.set(2, { userMasterID: 2, companyMasterId: 100, status: 1 });
  users.set(3, { userMasterID: 3, companyMasterId: 200, status: 1 });
  branches.clear();
  branches.set(501, { branchMasterID: 501, companyMasterID: 100, status: 1 });
  employeeBranches = [];
});

test('Company Admin access is confined to the actor company', async () => {
  assert.equal(
    await canAccessLeaveRecord({ userDetails: actor() }, leave()),
    true
  );
  assert.equal(
    await canAccessLeaveRecord(
      { userDetails: actor() },
      leave({ companyMasterID: 200 })
    ),
    false
  );
});

test('Employee record access is self-only except for assigned approval checks', async () => {
  const req = {
    userDetails: actor({
      userMasterId: 2,
      role: { roleName: 'Employee', roleType: 'companyWise' },
    }),
  };
  assert.equal(await canAccessLeaveRecord(req, leave()), true);
  assert.equal(
    await canAccessLeaveRecord(req, leave({ userMasterID: 1 })),
    false
  );
  assert.equal(
    await canAccessLeaveRecord(req, leave({ userMasterID: 1 }), {
      allowAssignedApprover: true,
    }),
    true
  );
});

test('Branch-scoped access requires an active assignment in an allowed branch', async () => {
  const req = {
    userDetails: actor({
      role: { roleName: 'Admin', roleType: 'branchWise' },
      accessibleBranches: [501],
    }),
  };
  assert.equal(await canAccessLeaveRecord(req, leave()), false);

  employeeBranches = [{ userMasterID: 2, branchID: 501, status: 1 }];
  assert.equal(await canAccessLeaveRecord(req, leave()), true);
});

test('Bulk leave targets from another company are rejected before next middleware', async () => {
  const req = {
    userDetails: actor(),
    body: {
      FromDate0: '2026-03-01',
      ToDate0: '2026-03-01',
      userMasterID0: '2',
      companyMasterID0: '100',
      FromDate1: '2026-03-02',
      ToDate1: '2026-03-02',
      userMasterID1: '3',
      companyMasterID1: '200',
    },
  };
  const res = response();
  let continued = false;

  await authorizeBulkLeaveTargets(req, res, () => {
    continued = true;
  });

  assert.equal(continued, false);
  assert.equal(res.statusCode, 403);
});

test('Employee bulk leave requests cannot target another employee in the same company', async () => {
  const req = {
    userDetails: actor({
      userMasterId: 1,
      role: { roleName: 'Employee', roleType: 'companyWise' },
    }),
    body: {
      FromDate0: '2026-03-01',
      ToDate0: '2026-03-01',
      userMasterID0: '2',
      companyMasterID0: '100',
    },
  };
  const res = response();
  let continued = false;

  await authorizeBulkLeaveTargets(req, res, () => {
    continued = true;
  });

  assert.equal(continued, false);
  assert.equal(res.statusCode, 403);
});

test('JSON bulk leave targets are subject to the same tenant and owner checks', async () => {
  const req = {
    userDetails: actor(),
    body: [
      {
        FromDate: '2026-03-01',
        ToDate: '2026-03-01',
        userMasterID: 2,
        companyMasterID: 100,
      },
      {
        FromDate: '2026-03-02',
        ToDate: '2026-03-02',
        userMasterID: 3,
        companyMasterID: 200,
      },
    ],
  };
  const res = response();
  let continued = false;

  await authorizeBulkLeaveTargets(req, res, () => {
    continued = true;
  });

  assert.equal(continued, false);
  assert.equal(res.statusCode, 403);
});

test('single leave creation denies Employee requests for another employee', async () => {
  const req = {
    userDetails: actor({
      userMasterId: 1,
      role: { roleName: 'Employee', roleType: 'companyWise' },
    }),
    body: {
      FromDate: '2026-03-01',
      ToDate: '2026-03-01',
      userMasterID: 2,
      companyMasterID: 100,
    },
  };
  const res = response();
  let continued = false;

  await authorizeSingleLeaveTarget(req, res, () => {
    continued = true;
  });

  assert.equal(continued, false);
  assert.equal(res.statusCode, 403);
});

test('authorized leave creation normalizes dates before downstream SQL use', async () => {
  const req = {
    userDetails: actor(),
    body: {
      FromDate: '2026-03-01T12:00:00.000Z',
      ToDate: '2026-03-01T12:00:00.000Z',
      userMasterID: 2,
      companyMasterID: 100,
    },
  };
  const res = response();
  let continued = false;

  await authorizeSingleLeaveTarget(req, res, () => {
    continued = true;
  });

  test('outdoor-duty updates bind owner and normalize dates before controller SQL', async () => {
    leaveRecords.set(50, leave());
    const req = makeRequest({
      userDetails: actor(),
      params: { id: '50' },
      body: {
        userMasterID: 2,
        companyMasterID: 100,
        FromDate: '2026-03-01T10:00:00Z',
        ToDate: '2026-03-02T10:00:00Z',
      },
    });
    let continued = false;
    await authorizeOutdoorDutyRecord(req, response(), () => {
      continued = true;
    });
    assert.equal(continued, true);
    assert.equal(req.body.userMasterID, 2);
    assert.equal(req.body.companyMasterID, 100);
    assert.equal(req.body.FromDate, '2026-03-01');
    assert.equal(req.body.ToDate, '2026-03-02');
  });

  test('Employee cannot update another employee outdoor-duty record', async () => {
    leaveRecords.set(50, leave());
    const res = response();
    let continued = false;
    await authorizeOutdoorDutyRecord(
      makeRequest({
        userDetails: actor({
          role: { roleName: 'Employee', roleType: 'companyWise' },
        }),
        params: { id: '50' },
        body: { userMasterID: 2, FromDate: '2026-03-01', ToDate: '2026-03-02' },
      }),
      res,
      () => {
        continued = true;
      }
    );
    assert.equal(continued, false);
    assert.equal(res.statusCode, 403);
  });

  test('manual leave import targets are scoped and audit identity comes from the token', async () => {
    const req = makeRequest({
      userDetails: actor({
        role: { roleName: 'Employee', roleType: 'companyWise' },
      }),
      body: {
        companyMasterID: 200,
        manualLeaveData: [
          {
            userMasterID: 1,
            companyMasterID: 100,
            FromDate: '2026-03-01T10:00:00Z',
            ToDate: '2026-03-02T10:00:00Z',
            createBy: 999,
          },
        ],
      },
    });
    let continued = false;
    await authorizeBulkLeaveTargets(req, response(), () => {
      continued = true;
    });
    assert.equal(continued, true);
    assert.equal(req.body.companyMasterID, 100);
    assert.equal(req.body.manualLeaveData[0].companyMasterID, 100);
    assert.equal(req.body.manualLeaveData[0].createBy, 1);
  });

  test('manual leave authorization rejects a requested company outside the token scope', async () => {
    const req = makeRequest({ body: { companyMasterID: 200 } });
    const res = response();
    let continued = false;
    await authorizeManualLeaveCompany(req, res, () => {
      continued = true;
    });
    assert.equal(continued, false);
    assert.equal(res.statusCode, 403);
  });

  assert.equal(continued, true);
  assert.equal(req.body.FromDate, '2026-03-01');
  assert.equal(req.body.ToDate, '2026-03-01');
});

test('guessed cross-company leave IDs are denied before the controller', async () => {
  leaveRecords.set(
    90,
    leave({ UserLeaveApplicationID: 90, companyMasterID: 200 })
  );
  const req = {
    userDetails: actor(),
    body: { UserLeaveApplicationID: 90 },
    params: {},
  };
  const res = response();
  let continued = false;

  await authorizeLeaveRecord(req, res, () => {
    continued = true;
  });

  assert.equal(continued, false);
  assert.equal(res.statusCode, 403);
});

test('Employee cannot use a same-company guessed ID for another employee', async () => {
  leaveRecords.set(90, leave({ UserLeaveApplicationID: 90 }));
  const req = {
    userDetails: actor({
      userMasterId: 1,
      role: { roleName: 'Employee', roleType: 'companyWise' },
    }),
    body: { UserLeaveApplicationID: 90 },
    params: {},
  };
  const res = response();
  let continued = false;

  await authorizeLeaveRecord(req, res, () => {
    continued = true;
  });

  assert.equal(continued, false);
  assert.equal(res.statusCode, 403);
});

test('Employee outdoor-duty lists cannot target another employee', async () => {
  const res = response();
  let continued = false;
  await authorizeLeaveUserTarget(
    makeRequest({
      userDetails: actor({
        role: { roleName: 'Employee', roleType: 'companyWise' },
      }),
      body: { userMasterID: 2 },
    }),
    res,
    () => {
      continued = true;
    }
  );
  assert.equal(continued, false);
  assert.equal(res.statusCode, 403);
});
