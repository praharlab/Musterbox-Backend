const test = require('node:test');
const assert = require('node:assert/strict');
const Module = require('node:module');

const users = new Map([
  [1, { userMasterID: 1, companyMasterId: 100, status: 1 }],
  [2, { userMasterID: 2, companyMasterId: 100, status: 1 }],
  [3, { userMasterID: 3, companyMasterId: 200, status: 1 }],
]);
const authorizationDetails = new Map([
  [
    10,
    {
      AuthorizationDetailsId: 10,
      AuthorizationMasterID: 1,
      userMasterID: 2,
      AuthorizedByUserMasterId: [1],
      companyMasterID: 100,
    },
  ],
  [
    20,
    {
      AuthorizationDetailsId: 20,
      AuthorizationMasterID: 1,
      userMasterID: 3,
      AuthorizedByUserMasterId: [3],
      companyMasterID: 200,
    },
  ],
]);

const authorizationDetailsModel = {
  async findOne(options) {
    const record = authorizationDetails.get(
      Number(options.where.AuthorizationDetailsId)
    );
    return record &&
      Number(record.companyMasterID) === Number(options.where.companyMasterID)
      ? record
      : null;
  },
};
const userMasterModel = {
  async findAll(options) {
    return options.where.userMasterID
      .map((id) => users.get(Number(id)))
      .filter(
        (user) =>
          user &&
          Number(user.companyMasterId) ===
            Number(options.where.companyMasterId) &&
          options.where.status.includes(user.status)
      );
  },
};
const branchMasterModel = {
  async findOne() {
    return null;
  },
};

const originalLoad = Module._load;
Module._load = function (request, parent, isMain) {
  if (request === '../models/AuthorizationDetails')
    return authorizationDetailsModel;
  if (request === '../models/userMaster') return userMasterModel;
  if (request === '../models/branchMaster') return branchMasterModel;
  return originalLoad.call(this, request, parent, isMain);
};
const authorizeAuthorizationDetailsScope = require('../middleware/authorizationDetailsScope');
Module._load = originalLoad;
const requireCompanyAdminRole = require('../middleware/requireCompanyAdminRole');

function request(path, body = {}, overrides = {}) {
  return {
    path,
    method: 'POST',
    body,
    params: {},
    userDetails: {
      userMasterId: 1,
      companyMasterId: 100,
      userIpAddress: '127.0.0.1',
    },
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
    json(payload) {
      this.payload = payload;
      return this;
    },
  };
}

async function runMiddleware(req) {
  const res = response();
  let continued = false;
  await authorizeAuthorizationDetailsScope(req, res, () => {
    continued = true;
  });
  return { req, res, continued };
}

test('authorization configuration rejects guessed IDs from another company', async () => {
  const { res, continued } = await runMiddleware(
    request('/v1/updatebyid', { AuthorizationDetailsId: 20 })
  );
  assert.equal(continued, false);
  assert.equal(res.statusCode, 403);
});

test('authorization configuration binds accepted writes to the actor company', async () => {
  const { req, continued } = await runMiddleware(
    request('/v1/updatebyid', {
      AuthorizationDetailsId: 10,
      companyMasterID: 200,
      AuthorizedByUserMasterId: [2],
    })
  );
  assert.equal(continued, true);
  assert.equal(req.body.companyMasterID, 100);
});

test('approver assignment rejects user IDs belonging to another company', async () => {
  const { res, continued } = await runMiddleware(
    request('/v1/add', {
      userMasterID: [2],
      AuthorizedByUserMasterId: [3],
      companyMasterID: 100,
    })
  );
  assert.equal(continued, false);
  assert.equal(res.statusCode, 403);
});

test('approver replacement requires both users to belong to the actor company', async () => {
  const { res, continued } = await runMiddleware(
    request('/v1/replaceAuth', {
      findID: 1,
      replaceID: 3,
      criteria: [1],
    })
  );
  assert.equal(continued, false);
  assert.equal(res.statusCode, 403);
});

test('authorization configuration routes apply the Company Admin gate first', () => {
  const fakeController = new Proxy(
    {},
    {
      get: () => function controllerHandler() {},
    }
  );
  Module._load = function (request, parent, isMain) {
    if (request === '../controllers/authorizationDetails.controller')
      return fakeController;
    return originalLoad.call(this, request, parent, isMain);
  };
  const router = require('../routes/authorizationDetails.router');
  Module._load = originalLoad;

  assert.equal(router.stack[0].handle.name, 'requireCompanyAdminRole');
  assert.equal(
    router.stack[1].handle.name,
    'authorizeAuthorizationDetailsScope'
  );
});

test('only Company Admin can enter authorization configuration routes', () => {
  const res = response();
  let continued = false;
  requireCompanyAdminRole(
    { userDetails: { admin: 0, role: { roleName: 'Employee' } } },
    res,
    () => {
      continued = true;
    }
  );
  assert.equal(continued, false);
  assert.equal(res.statusCode, 403);

  requireCompanyAdminRole(
    { userDetails: { admin: 0, role: { roleName: 'Admin' } } },
    response(),
    () => {
      continued = true;
    }
  );
  assert.equal(continued, true);
});
