const test = require('node:test');
const assert = require('node:assert/strict');
const jwt = require('jsonwebtoken');

const originalSecret = process.env.SECRETKEY;
process.env.SECRETKEY = 'tokenverify-auth-status-test-secret';

function replaceModule(modulePath, exports) {
  const resolvedPath = require.resolve(modulePath);
  const originalModule = require.cache[resolvedPath];
  require.cache[resolvedPath] = {
    id: resolvedPath,
    filename: resolvedPath,
    loaded: true,
    exports,
  };
  return () => {
    if (originalModule) {
      require.cache[resolvedPath] = originalModule;
    } else {
      delete require.cache[resolvedPath];
    }
  };
}

let tokenVersion = 4;
const userMaster = {
  findOne: async () => ({
    admin: 2,
    tokenVersion,
    companyMaster: {
      status: 1,
      companyMasterID: 100,
      parentCompanyMasterID: 0,
    },
    toJSON: () => ({ userRoles: [] }),
  }),
};

const restoreModules = [
  replaceModule('../models/companyMaster', {}),
  replaceModule('../models/userMaster', userMaster),
  replaceModule('../models/roleMaster', {}),
  replaceModule('../models/userRole', {}),
  replaceModule('../middleware/permissionAccess', {
    permissionAccess: (_req, _res, next) => next(),
  }),
];

const { verifyToken } = require('../middleware/tokenverify');
restoreModules.forEach((restoreModule) => restoreModule());

function signedToken(overrides = {}, options = {}) {
  return jwt.sign(
    {
      token: {
        usermasterid: 42,
        tokenVersion: 4,
        ...overrides,
      },
    },
    process.env.SECRETKEY,
    options
  );
}

async function runMiddleware({ authorization, method = 'GET', path = '/auth/v1/user-pages' }) {
  const req = {
    headers: authorization ? { authorization } : {},
    method,
    originalUrl: path,
  };
  const result = { status: null, body: null, nextCalled: false };
  const res = {
    status(status) {
      result.status = status;
      return this;
    },
    json(body) {
      result.body = body;
      return this;
    },
  };

  await verifyToken(req, res, () => {
    result.nextCalled = true;
  });
  return { ...result, req };
}

test('marks missing, invalid, expired, and revoked credentials as authentication failures', async () => {
  const expiredToken = signedToken({}, { expiresIn: -1 });
  const invalidToken = 'not-a-valid-jwt';
  tokenVersion = 5;

  for (const authorization of [
    undefined,
    `Bearer ${invalidToken}`,
    `Bearer ${expiredToken}`,
    `Bearer ${signedToken()}`,
  ]) {
    const result = await runMiddleware({ authorization });
    assert.equal(result.status, 403);
    assert.equal(result.body.code, 'AUTHENTICATION_REQUIRED');
    assert.equal(result.nextCalled, false);
  }
});

test('keeps Platform Super Admin authorization denials distinct from authentication failures', async () => {
  tokenVersion = 4;
  const result = await runMiddleware({
    authorization: `Bearer ${signedToken()}`,
  });

  assert.equal(result.status, 403);
  assert.deepEqual(result.body, { msg: 'Authorization Denied!' });
  assert.equal(result.nextCalled, false);
});

test('continues to authorize the dedicated Platform post-login endpoint', async () => {
  const result = await runMiddleware({
    authorization: `Bearer ${signedToken()}`,
    method: 'POST',
    path: '/auth/v1/platform-postlogin',
  });

  assert.equal(result.status, null);
  assert.equal(result.nextCalled, true);
  assert.equal(result.req.platformPostLoginAuthorized, true);
});

test.after(() => {
  if (originalSecret === undefined) {
    delete process.env.SECRETKEY;
  } else {
    process.env.SECRETKEY = originalSecret;
  }
});
