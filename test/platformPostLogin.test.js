const test = require('node:test');
const assert = require('node:assert/strict');
const Module = require('node:module');
const path = require('node:path');
const jwt = require('jsonwebtoken');
const {
  platformPostLogin,
} = require('../controllers/platformPostLogin.controller');
const {
  isPlatformProvisioningRequest,
} = require('../middleware/platformProvisioningAllowlist');
const {
  isPlatformPostLoginRequest,
} = require('../middleware/platformPostLoginAccess');

test('post-login exception matches only the exact authenticated endpoint', () => {
  assert.equal(
    isPlatformPostLoginRequest({
      method: 'POST',
      originalUrl: '/auth/v1/platform-postlogin',
    }),
    true
  );
  assert.equal(
    isPlatformPostLoginRequest({
      method: 'GET',
      originalUrl: '/auth/v1/platform-postlogin',
    }),
    false
  );
  assert.equal(
    isPlatformPostLoginRequest({
      method: 'POST',
      originalUrl: '/auth/v1/finalcheckpermission',
    }),
    false
  );
  assert.equal(
    isPlatformPostLoginRequest({
      method: 'POST',
      originalUrl: '/auth/v1/platform-postlogin/extra',
    }),
    false
  );
  assert.equal(
    isPlatformProvisioningRequest({
      method: 'POST',
      originalUrl: '/auth/v1/platform-postlogin',
    }),
    false
  );
});

test('post-login response uses verified identity and provisioning-only navigation', () => {
  let responseBody;
  const res = {
    json(body) {
      responseBody = body;
      return this;
    },
    status(code) {
      this.statusCode = code;
      return this;
    },
  };

  platformPostLogin(
    {
      platformPostLoginAuthorized: true,
      userDetails: { userMasterId: 37, admin: 2 },
      body: { userMasterID: 999 },
    },
    res
  );

  assert.equal(responseBody.status, 200);
  assert.deepEqual(responseBody.data.identity, {
    userMasterID: 37,
    admin: 2,
    role: 'PlatformSuperAdmin',
  });
  assert.deepEqual(
    responseBody.data.navigation.map(({ key }) => key),
    [
      'company-management',
      'company-onboarding',
      'product-plans',
      'company-subscriptions',
    ]
  );
  assert.ok(
    responseBody.data.navigation.every((item) =>
      item.permissions.every((permission) => !/formmaster|operation/i.test(permission))
    )
  );
});

test('post-login controller rejects requests without Platform Super Admin authorization', () => {
  let statusCode;
  const res = {
    status(code) {
      statusCode = code;
      return this;
    },
    json() {
      return this;
    },
  };

  platformPostLogin(
    {
      platformPostLoginAuthorized: false,
      userDetails: { userMasterId: 37, admin: 0 },
    },
    res
  );

  assert.equal(statusCode, 403);
});

test('Platform Super Admin middleware permits only the dedicated post-login exception', async () => {
  const originalLoad = Module._load;
  const originalSecret = process.env.SECRETKEY;
  const userDetails = {
    admin: 2,
    tokenVersion: 0,
    companyMaster: {
      status: 1,
      companyMasterID: 14,
      parentCompanyMasterID: 0,
    },
    toJSON: () => ({ userRoles: [] }),
  };
  const mocks = {
    '../models/companyMaster': {},
    '../models/userMaster': { findOne: async () => userDetails },
    '../utils/commonVars': { roles: {} },
    '../utils/dbUtils': {
      roleType: { COMPANY_WISE: 'company' },
      companyAccessType: { OWN_COMPANY: 'own-company' },
    },
    '../models/roleMaster': {},
    sequelize: {},
    '../models/userRole': {},
    './permissionAccess': { permissionAccess: (_req, _res, next) => next() },
    './platformProvisioningAllowlist': {
      isPlatformProvisioningRequest: () => false,
    },
  };
  const tokenverifyPath = path.resolve(__dirname, '../middleware/tokenverify.js');

  Module._load = function (request, parent, isMain) {
    if (
      parent &&
      path.resolve(parent.filename) === tokenverifyPath &&
      Object.prototype.hasOwnProperty.call(mocks, request)
    ) {
      return mocks[request];
    }
    return originalLoad.call(this, request, parent, isMain);
  };
  process.env.SECRETKEY = 'platform-postlogin-test-secret';

  try {
    const { verifyToken } = require('../middleware/tokenverify');
    const token = jwt.sign(
      { token: { usermasterid: 37, tokenVersion: 0 } },
      process.env.SECRETKEY
    );

    async function run(method, originalUrl) {
      let nextCalled = false;
      let statusCode;
      const req = {
        method,
        originalUrl,
        headers: { authorization: `Bearer ${token}` },
      };
      const res = {
        status(code) {
          statusCode = code;
          return this;
        },
        json() {
          return this;
        },
      };

      await verifyToken(req, res, () => {
        nextCalled = true;
      });
      return { nextCalled, req, statusCode };
    }

    const postLogin = await run('POST', '/auth/v1/platform-postlogin');
    assert.equal(postLogin.nextCalled, true);
    assert.equal(postLogin.req.platformPostLoginAuthorized, true);

    const ordinaryPermissionLookup = await run(
      'POST',
      '/auth/v1/finalcheckpermission'
    );
    assert.equal(ordinaryPermissionLookup.nextCalled, false);
    assert.equal(ordinaryPermissionLookup.statusCode, 403);

    const wrongMethod = await run('GET', '/auth/v1/platform-postlogin');
    assert.equal(wrongMethod.nextCalled, false);
    assert.equal(wrongMethod.statusCode, 403);
  } finally {
    Module._load = originalLoad;
    if (originalSecret === undefined) {
      delete process.env.SECRETKEY;
    } else {
      process.env.SECRETKEY = originalSecret;
    }
  }
});
