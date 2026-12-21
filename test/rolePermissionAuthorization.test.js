const test = require('node:test');
const assert = require('node:assert/strict');
const Module = require('node:module');

let queriedPermissions;
let createdPermissions;
const roleMasterModel = {
  async findOne({ where }) {
    return where.companyMasterID === 100 && where.roleMasterID === 77
      ? { roleMasterID: 77 }
      : null;
  },
};
const userMasterModel = {
  async findAll({ where }) {
    if (where.companyMasterId !== 100) return [];
    return where.userMasterID
      .filter((userMasterID) => [10, 11].includes(userMasterID))
      .map((userMasterID) => ({ userMasterID }));
  },
};
const branchMasterModel = {
  async findAll({ where }) {
    if (where.companyMasterID !== 100) return [];
    return where.branchMasterID
      .filter((branchMasterID) => [501, 502].includes(Number(branchMasterID)))
      .map((branchMasterID) => ({ branchMasterID }));
  },
};
const rolePermissionModel = {
  async findAll(query) {
    queriedPermissions = query;
    return [
      {
        roleMasterID: 71,
        operationID: 2,
        createBy: 9,
        createByIp: '127.0.0.1',
      },
    ];
  },
  async bulkCreate(rows) {
    createdPermissions = rows;
  },
};

const originalLoad = Module._load;
Module._load = function (request, parent, isMain) {
  if (request === '../config/database') return {};
  if (request === '../models/roleMaster') return roleMasterModel;
  if (request === '../models/rolePermission') return rolePermissionModel;
  if (request === '../models/userMaster') return userMasterModel;
  if (request === '../models/branchMaster') return branchMasterModel;
  if (request === '../utils/commonVars') return { statusCodes: { OK: 200 } };
  if (request === '../response_message/message') {
    return { usermessage: { addMessage: () => 'Permission updated' } };
  }
  if (request === '../controllers/roleMaster.controller') {
    return new Proxy(
      {},
      {
        get() {
          return () => {};
        },
      }
    );
  }
  return originalLoad.call(this, request, parent, isMain);
};

const requireCompanyAdminRole = require('../middleware/requireCompanyAdminRole');
const requireRoleManagementScope = require('../middleware/requireRoleManagementScope');
const rolePermissionController = require('../controllers/rolePermission.controller');
const rolePermissionRouter = require('../routes/rolePermission.router');
const roleMasterRouter = require('../routes/roleMaster.router');
Module._load = originalLoad;

function makeResponse() {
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

test('permission mutation route checks the Company Admin guard before its controller', () => {
  const layer = rolePermissionRouter.stack.find(
    (item) => item.route && item.route.path === '/v1/changePermissionData'
  );

  assert.ok(layer);
  assert.equal(layer.route.stack[0].handle, requireCompanyAdminRole);
});

test('Employee and Platform Super Admin cannot mutate role permissions', () => {
  for (const userDetails of [
    { admin: 0, role: { roleName: 'Employee' } },
    { admin: 2, role: { roleName: 'Admin' } },
  ]) {
    const res = makeResponse();
    let nextCalled = false;

    requireCompanyAdminRole({ userDetails }, res, () => {
      nextCalled = true;
    });

    assert.equal(res.statusCode, 403);
    assert.equal(nextCalled, false);
  }
});

test('Company Admin permission mutations are scoped to that company roles', async () => {
  queriedPermissions = null;
  createdPermissions = null;
  const res = makeResponse();

  await rolePermissionController.changePermissionData(
    {
      body: {
        formMasterID: 10,
        operationID: 2,
        wantToAdd_FormMasterID: 30,
      },
      userDetails: { companyMasterId: 100 },
    },
    res,
    (error) => {
      throw error;
    }
  );

  assert.equal(queriedPermissions.where.formMasterID, 10);
  assert.deepEqual(queriedPermissions.include[0].where, {
    companyMasterID: 100,
  });
  assert.deepEqual(createdPermissions, [
    {
      roleMasterID: 71,
      formMasterID: 30,
      operationID: 2,
      createBy: 9,
      createByIp: '127.0.0.1',
    },
  ]);
  assert.equal(res.statusCode, 200);
});

test('all role-management endpoints require Company Admin and tenant-scope guards', () => {
  const middleware = roleMasterRouter.stack.slice(0, 2).map((layer) => layer.handle);
  assert.deepEqual(middleware, [
    requireCompanyAdminRole,
    requireRoleManagementScope,
  ]);
});

test('role assignment rejects another company user and accepts own-company users', async () => {
  const req = {
    path: '/v1/AssignRoleMaster',
    body: { roleMasterID: 77, userMasterID: [200] },
    userDetails: { companyMasterId: 100 },
  };
  const denied = makeResponse();
  let deniedNext = false;

  await requireRoleManagementScope(req, denied, () => {
    deniedNext = true;
  });

  assert.equal(denied.statusCode, 403);
  assert.equal(deniedNext, false);

  req.body.userMasterID = [10, 11];
  let allowedNext = false;
  await requireRoleManagementScope(req, makeResponse(), () => {
    allowedNext = true;
  });
  assert.equal(allowedNext, true);
});

test('role lists are fixed to the caller company and foreign branches are rejected', async () => {
  const listRequest = {
    path: '/v1/listRoleMaster',
    body: { companyMasterID: 200 },
    userDetails: { companyMasterId: 100 },
  };
  let listContinued = false;
  await requireRoleManagementScope(listRequest, makeResponse(), () => {
    listContinued = true;
  });
  assert.equal(listContinued, true);
  assert.equal(listRequest.body.companyMasterID, 100);

  const branchRequest = {
    path: '/v1/postAddRoleMaster',
    body: { companyMasterID: 100, branchMasterID: [900] },
    userDetails: { companyMasterId: 100 },
  };
  const branchResponse = makeResponse();
  let branchContinued = false;
  await requireRoleManagementScope(branchRequest, branchResponse, () => {
    branchContinued = true;
  });
  assert.equal(branchResponse.statusCode, 403);
  assert.equal(branchContinued, false);
});
