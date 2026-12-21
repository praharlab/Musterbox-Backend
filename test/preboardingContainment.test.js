const test = require('node:test');
const assert = require('node:assert/strict');

const controllerCalls = [];
const controllerHandlers = new Map();

function controllerHandler(name) {
  if (!controllerHandlers.has(name)) {
    controllerHandlers.set(name, (..._args) => controllerCalls.push(name));
  }
  return controllerHandlers.get(name);
}

const preboardingController = new Proxy(
  {},
  {
    get(_target, name) {
      return controllerHandler(String(name));
    },
  }
);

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
    if (originalModule) require.cache[resolvedPath] = originalModule;
    else delete require.cache[resolvedPath];
  };
}

function verifyToken(_req, _res, next) {
  next();
}

function permissionAccess(_req, _res, next) {
  next();
}

const restoreModules = [
  replaceModule('../controllers/preboarding.controller', preboardingController),
  replaceModule('../middleware/tokenverify', { verifyToken }),
  replaceModule('../middleware/permissionAccess', { permissionAccess }),
];

const preboardingRouter = require('../routes/preboarding.router');
restoreModules.forEach((restoreModule) => restoreModule());

const disabledRoutes = [
  {
    method: 'get',
    path: '/v1/preBoardingFormDownload',
    controller: 'preBoardingFormDownload',
  },
  {
    method: 'post',
    path: '/v1/getPreboardingOfferLetter',
    controller: 'getPreboardingOfferLetter',
  },
];

function routeFor(method, path) {
  const layer = preboardingRouter.stack.find(
    (candidate) =>
      candidate.route &&
      candidate.route.path === path &&
      candidate.route.methods[method]
  );
  assert.ok(layer, `${method.toUpperCase()} ${path} is registered`);
  return layer.route;
}

function responseRecorder() {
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

test('preboarding PII endpoints return a fixed security-maintenance 503', async () => {
  for (const { method, path, controller } of disabledRoutes) {
    const route = routeFor(method, path);
    assert.equal(route.stack.length, 1, `${method.toUpperCase()} ${path}`);

    const res = responseRecorder();
    await route.stack[0].handle(
      {
        query: {
          preboardingID: 'candidate-123',
          preboardingMasterID: 'company-456',
        },
        body: {
          preboardingID: 'candidate-123',
          offerLetterID: 'offer-789',
          email: 'candidate@example.test',
          companyName: 'Sensitive Company',
          filePath: 'C:\\private\\offer.pdf',
        },
      },
      res,
      assert.fail
    );

    assert.equal(res.statusCode, 503);
    assert.deepEqual(res.body, {
      status: 503,
      message: 'This feature is temporarily unavailable for security maintenance.',
    });
    const responseText = JSON.stringify(res.body);
    for (const privateValue of [
      'candidate-123',
      'company-456',
      'candidate@example.test',
      'Sensitive Company',
      'C:\\private\\offer.pdf',
    ]) {
      assert.equal(responseText.includes(privateValue), false);
    }

    assert.notEqual(route.stack[0].handle, controllerHandler(controller));
  }

  assert.deepEqual(controllerCalls, []);
});

test('unrelated preboarding routes and handlers remain registered', () => {
  const unchangedRoutes = [
    {
      method: 'post',
      path: '/v1/add',
      handlers: [controllerHandler('postAddPreboarding')],
    },
    {
      method: 'get',
      path: '/v1/getbyid/:id',
      handlers: [
        verifyToken,
        permissionAccess,
        controllerHandler('getPreboardingById'),
      ],
    },
    {
      method: 'post',
      path: '/v1/updateOfferLetter',
      handlers: [
        verifyToken,
        permissionAccess,
        controllerHandler('updatePreboardingOfferLetter'),
      ],
    },
    {
      method: 'get',
      path: '/offer-response/:signedData',
      handlers: [controllerHandler('getOfferResponse')],
    },
  ];

  for (const { method, path, handlers } of unchangedRoutes) {
    const matchingRoutes = preboardingRouter.stack
      .filter(
        (layer) =>
          layer.route &&
          layer.route.path === path &&
          layer.route.methods[method]
      )
      .map((layer) => layer.route);

    assert.ok(matchingRoutes.length > 0, `${method.toUpperCase()} ${path}`);
    for (const route of matchingRoutes) {
      assert.deepEqual(
        route.stack.map((layer) => layer.handle),
        handlers
      );
    }
  }
});
