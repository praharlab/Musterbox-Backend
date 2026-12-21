const test = require('node:test');
const assert = require('node:assert/strict');
const Module = require('node:module');

const roleType = { COMPANY_WISE: 'companyWise', BRANCH_WISE: 'branchWise' };
const companyAccessType = {
  OWN_COMPANY: 'ownCompany',
  OWN_PLUS_CHILD_COMPANY: 'ownPlusChildCompany',
};

let activeUser;
let childCompanies = [];
let accessibleUsers = [];
let accessibleBranches = [];

const userMasterModel = {
  async findOne() {
    return {
      ...activeUser,
      toJSON() {
        return { ...activeUser };
      },
    };
  },
  async findAll() {
    return accessibleUsers.map((userMasterID) => ({ userMasterID }));
  },
};
const branchMasterModel = {
  async findAll() {
    return accessibleBranches.map((branchMasterID) => ({ branchMasterID }));
  },
};

const originalLoad = Module._load;
Module._load = function (request, parent, isMain) {
  if (request === '../models/userMaster') return userMasterModel;
  if (request === '../models/branchMaster') return branchMasterModel;
  if (request === '../utils/commonQueries') {
    return { fetchChildCompanies: async () => childCompanies };
  }
  if (request === '../utils/dbUtils') {
    return { roleType, companyAccessType };
  }
  if (
    request === '../models/companyMaster' ||
    request === '../models/roleMaster' ||
    request === '../models/roleMasterBranchWise' ||
    request === '../models/employeeBranch' ||
    request === '../models/userRole'
  ) {
    return {};
  }
  return originalLoad.call(this, request, parent, isMain);
};

const { permissionAccess } = require('../middleware/permissionAccess');
Module._load = originalLoad;

function companyRole(
  access = companyAccessType.OWN_COMPANY,
  roleName = 'Admin'
) {
  return {
    roleMaster: {
      roleName,
      roleType: roleType.COMPANY_WISE,
      companyAccessType: access,
      roleMasterBranchWises: [],
    },
  };
}

function branchRole(branchMasterID = 501) {
  return {
    roleMaster: {
      roleType: roleType.BRANCH_WISE,
      companyAccessType: companyAccessType.OWN_COMPANY,
      roleMasterBranchWises: [{ branchMasterID }],
    },
  };
}

function setup({ admin = 0, userRoles = [companyRole()] } = {}) {
  activeUser = { admin, userRoles };
  childCompanies = [101];
  accessibleUsers = [1];
  accessibleBranches = [501];
}

function makeRequest(details = {}, fields = {}) {
  const req = {
    userDetails: {
      admin: 0,
      userMasterId: 1,
      companyMasterId: 100,
      ...details,
    },
    body: {},
    query: {},
    params: {},
    ...fields,
  };
  return req;
}

function makeResponse() {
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

test.beforeEach(() => setup());

test('registration-created Admin and Employee cannot access another company', async (t) => {
  for (const roleName of ['Admin', 'Employee']) {
    await t.test(roleName, async () => {
      setup({
        userRoles: [companyRole(companyAccessType.OWN_COMPANY, roleName)],
      });
      const req = makeRequest({}, { body: { companyMasterID: 101 } });
      const res = makeResponse();
      let continued = false;

      await permissionAccess(req, res, () => {
        continued = true;
      });

      assert.equal(continued, false);
      assert.equal(res.statusCode, 403);
      assert.deepEqual(req.userDetails.accessibleCompanies, [100]);
    });
  }
});

test('legacy own-plus-child assignment does not grant child-company access', async () => {
  activeUser.userRoles = [companyRole(companyAccessType.OWN_PLUS_CHILD_COMPANY)];
  const req = makeRequest({}, { body: { companyMasterID: 101 } });
  const res = makeResponse();
  let continued = false;

  await permissionAccess(req, res, () => {
    continued = true;
  });

  assert.equal(continued, false);
  assert.equal(res.statusCode, 403);
  assert.deepEqual(req.userDetails.accessibleCompanies, [100]);
});

test('branch-scoped users cannot target users outside assigned branches', async () => {
  const req = makeRequest({}, { params: { userMasterID: 2 } });
  activeUser.userRoles = [branchRole(501)];
  accessibleUsers = [1];
  accessibleBranches = [501];
  const res = makeResponse();
  let continued = false;

  await permissionAccess(req, res, () => {
    continued = true;
  });

  assert.equal(continued, false);
  assert.equal(res.statusCode, 403);
  assert.deepEqual(req.userDetails.accessibleBranches, [501]);
});

test('Platform Super Admin is denied by tenant operational authorization', async () => {
  setup({ admin: 2 });
  const req = makeRequest(
    { admin: 2 },
    { body: { companyMasterID: 101 }, params: { userMasterID: 999 } }
  );
  const res = makeResponse();
  let continued = false;

  await permissionAccess(req, res, () => {
    continued = true;
  });

  assert.equal(continued, false);
  assert.equal(res.statusCode, 403);
});

test('users without an explicit child-company role default to own company only', async () => {
  activeUser.userRoles = [];
  const req = makeRequest({}, { body: { companyMasterID: 101 } });
  const res = makeResponse();
  let continued = false;

  await permissionAccess(req, res, () => {
    continued = true;
  });

  assert.equal(continued, false);
  assert.deepEqual(req.userDetails.accessibleCompanies, [100]);
});
