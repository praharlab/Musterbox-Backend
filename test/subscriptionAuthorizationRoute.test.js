const test = require('node:test');
const assert = require('node:assert/strict');
const Module = require('node:module');

const subscriptionRecords = {
  8: { companyMasterID: 100 },
  9: { companyMasterID: 101 },
};
let controllerCalls;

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
const restoreModules = [
  replaceModule('../models/subscriptionPlan', {
    async findOne({ where }) {
      return subscriptionRecords[where.companyPlanMasterID] || null;
    },
  }),
  replaceModule('../controllers/subscription.controller', controller),
  replaceModule('../controllers/subscriptionMutations.controller', controller),
  replaceModule('../middleware/verifyChildParent', {
    verifyChildParent(_req, _res, next) {
      return next();
    },
  }),
  replaceModule('../middleware/permissionAccess', {
    permissionAccess(_req, _res, next) {
      return next();
    },
  }),
];

const subscriptionRouter = require('../routes/subscription.route');
restoreModules.forEach((restoreModule) => restoreModule());

function findHandlers(method, routePath) {
  const layer = subscriptionRouter.stack.find(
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

test('subscription plan mutations are restricted to Platform Super Admin', async () => {
  for (const routePath of ['/v1/add', '/v1/updatebyid', '/v1/statuschanges']) {
    const handler = findHandlers('post', routePath);
    const companyResponse = await dispatch(handler, {
      body: {},
      userDetails: { admin: 0, userMasterId: 1 },
    });
    assert.equal(companyResponse.statusCode, 403, routePath);

    const platformResponse = await dispatch(handler, {
      body: {},
      userDetails: { admin: 2, userMasterId: 2 },
    });
    assert.equal(platformResponse.statusCode, 200, routePath);
  }
  assert.equal(controllerCalls, 3);
});

test('subscription ID reads are limited to the caller company', async () => {
  const handler = findHandlers('get', '/v1/getbyid/:id');
  const ownCompanyResponse = await dispatch(handler, {
    params: { id: '8' },
    body: {},
    userDetails: { admin: 0, companyMasterId: 100 },
  });
  assert.equal(ownCompanyResponse.statusCode, 200);

  const childCompanyResponse = await dispatch(handler, {
    params: { id: '9' },
    body: {},
    userDetails: { admin: 0, companyMasterId: 100 },
  });
  assert.equal(childCompanyResponse.statusCode, 403);

  const platformResponse = await dispatch(handler, {
    params: { id: '9' },
    body: {},
    userDetails: { admin: 2, companyMasterId: 100 },
  });
  assert.equal(platformResponse.statusCode, 200);
  assert.equal(controllerCalls, 2);
});

test('active-plan reads reject another company ID', async () => {
  const handler = findHandlers('post', '/v1/getActiveSubscription');
  const denied = await dispatch(handler, {
    body: { companyMasterID: 101 },
    userDetails: { admin: 0, companyMasterId: 100 },
  });
  assert.equal(denied.statusCode, 403);
  assert.equal(controllerCalls, 0);

  const allowed = await dispatch(handler, {
    body: { companyMasterID: 100 },
    userDetails: { admin: 0, companyMasterId: 100 },
  });
  assert.equal(allowed.statusCode, 200);
  assert.equal(controllerCalls, 1);
});
