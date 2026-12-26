const test = require('node:test');
const assert = require('node:assert/strict');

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

let controllerCalls = 0;
const controller = new Proxy(
  {},
  {
    get() {
      return (_req, res) => {
        controllerCalls += 1;
        return res.status(200).json({ status: 200 });
      };
    },
  }
);
const platformGuard = require('../middleware/requirePlatformSuperAdmin');
const restorers = [
  replaceModule('../controllers/companymaster.controller', controller),
  replaceModule('../middleware/upload', {
    uploadcompanylogo(_req, _res, next) {
      return next();
    },
    persistCompanyUploads(_req, _res, next) {
      return next();
    },
  }),
  replaceModule('../middleware/companyMasterAuthorization', {
    requireCompanyMasterAccess(_req, _res, next) {
      return next();
    },
    requireCompanyMasterReadAccess(_req, _res, next) {
      return next();
    },
    requireCompanyMasterUpdateAccess(_req, _res, next) {
      return next();
    },
    requireAccessibleCompanyChildren(_req, _res, next) {
      return next();
    },
    requireAccessibleCompanyChildrenWhenAssigned(_req, _res, next) {
      return next();
    },
    requirePlatformSuperAdmin: platformGuard,
  }),
];
const companyRouter = require('../routes/companymaster.router');
restorers.reverse().forEach((restore) => restore());

function findHandlers(method, routePath) {
  const layer = companyRouter.stack.find(
    (item) =>
      item.route &&
      item.route.path === routePath &&
      item.route.methods[method.toLowerCase()]
  );
  return layer.route.stack.map((item) => item.handle);
}

function response() {
  return {
    statusCode: null,
    body: null,
    finished: false,
    status(statusCode) {
      this.statusCode = statusCode;
      return this;
    },
    json(body) {
      this.body = body;
      this.finished = true;
      return this;
    },
  };
}

async function dispatch(handlers, req) {
  const res = response();
  for (const handler of handlers) {
    let continued = false;
    await handler(req, res, () => {
      continued = true;
    });
    if (!continued || res.finished) break;
  }
  return res;
}

test.beforeEach(() => {
  controllerCalls = 0;
});

test('company onboarding and option APIs are Platform Super Admin only', async () => {
  await Promise.all(
    [
      ['post', '/v1/onboard'],
      ['get', '/v1/onboarding/options'],
    ].map(async ([method, routePath]) => {
      const handlers = findHandlers(method, routePath);
      const companyAdmin = await dispatch(handlers, {
        body: {},
        userDetails: { admin: 0, userMasterId: 3 },
      });
      assert.equal(companyAdmin.statusCode, 403, routePath);

      const platformAdmin = await dispatch(handlers, {
        body: {},
        userDetails: { admin: 2, userMasterId: 2 },
      });
      assert.equal(platformAdmin.statusCode, 200, routePath);
    })
  );
  assert.equal(controllerCalls, 2);
});
