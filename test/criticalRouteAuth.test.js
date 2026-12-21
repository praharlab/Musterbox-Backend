const test = require('node:test');
const assert = require('node:assert/strict');
const express = require('express');
const { requireJsonContentType } = require('../middleware/tpMirrorRequest');

const originalNodeEnv = process.env.NODE_ENV;
process.env.NODE_ENV = 'test';

const controllerCalls = {};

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

function requireTestIdentity(req, res, next) {
  const identities = {
    'test-user': { admin: 1, companyMasterId: 100, userMasterId: 1 },
    'test-admin': { admin: 2, companyMasterId: 100, userMasterId: 2 },
    'test-privileged-admin': {
      admin: 3,
      companyMasterId: 100,
      userMasterId: 4,
    },
    'test-asopalav-admin': {
      admin: 3,
      companyMasterId: 277,
      userMasterId: 3,
    },
  };
  const token = String(req.headers.authorization || '').replace('Bearer ', '');
  const userDetails = identities[token];
  if (!userDetails) {
    return res.status(403).json({ msg: 'Authorization Denied!' });
  }
  req.userDetails = userDetails;
  return next();
}

function recordControllerCall(name) {
  return (req, res) => {
    controllerCalls[name] = (controllerCalls[name] || 0) + 1;
    return res.status(200).json({
      handler: name,
      companyMasterId: req.userDetails.companyMasterId,
    });
  };
}

const biometricController = new Proxy(
  {
    DynamicData: recordControllerCall('DynamicData'),
    AaryavartData: recordControllerCall('AaryavartData'),
    biometricTestingAPI: recordControllerCall('biometricTestingAPI'),
    asopalavCommissionAPI(req, res) {
      controllerCalls.asopalavCommissionAPI =
        (controllerCalls.asopalavCommissionAPI || 0) + 1;
      return res
        .status(200)
        .json({ companyMasterId: req.userDetails.companyMasterId });
    },
  },
  {
    get(target, property) {
      if (property in target) {
        return target[property];
      }
      return recordControllerCall(String(property));
    },
  }
);

const tpMirrorController = {
  tpMirrorConvertImage: recordControllerCall('tpMirrorConvertImage'),
};

const restoreModules = [
  replaceModule('../controllers/biometric.controller', biometricController),
  replaceModule('../controllers/tpMirrior.controller', tpMirrorController),
  replaceModule('../middleware/tokenverify', {
    verifyToken: requireTestIdentity,
  }),
  replaceModule('../middleware/upload', {
    uploadfile: (_req, _res, next) => next(),
    uploaduserphoto: (_req, _res, next) => next(),
  }),
  replaceModule('../middleware/permissionAccess', {
    permissionAccess: (_req, _res, next) => next(),
  }),
];

const biometricRouter = require('../routes/biometric.router');
const tpMirrorRouter = require('../routes/tpMirror.router');
restoreModules.forEach((restoreModule) => restoreModule());

const app = express();
app.use('/biometric', express.json(), biometricRouter);
app.use(
  '/tpMirror',
  requireJsonContentType,
  express.json({ limit: '16mb' }),
  tpMirrorRouter
);

let server;
let baseUrl;

test.before(async () => {
  server = app.listen(0, '127.0.0.1');
  await new Promise((resolve, reject) => {
    server.once('listening', resolve);
    server.once('error', reject);
  });
  baseUrl = `http://127.0.0.1:${server.address().port}`;
});

test.after(async () => {
  if (server) {
    await new Promise((resolve, reject) => server.close(resolve));
  }
  if (originalNodeEnv === undefined) {
    delete process.env.NODE_ENV;
  } else {
    process.env.NODE_ENV = originalNodeEnv;
  }
});

const routeCases = [
  { method: 'GET', path: '/biometric/v1/DynamicData', name: 'DynamicData' },
  {
    method: 'GET',
    path: '/biometric/v1/AaryavartData',
    name: 'AaryavartData',
  },
  {
    method: 'GET',
    path: '/biometric/v1/asopalavCommissionAPI',
    name: 'asopalavCommissionAPI',
  },
  {
    method: 'GET',
    path: '/biometric/v1/biometricTestingAPI',
    name: 'biometricTestingAPI',
  },
  {
    method: 'POST',
    path: '/tpMirror/v1/tpMirrorConvertImage',
    name: 'tpMirrorConvertImage',
  },
];

async function requestRoute(route, token) {
  const headers = {};
  const options = { method: route.method, headers };
  if (token) {
    headers.authorization = `Bearer ${token}`;
  }
  if (route.method === 'POST') {
    headers['content-type'] = 'application/json';
    options.body = JSON.stringify({
      dataUrl: 'data:image/png;base64,iVBORw0KGgo=',
    });
  }
  return fetch(`${baseUrl}${route.path}`, options);
}

test('named routes reject unauthenticated and non-admin requests', async () => {
  for (const route of routeCases) {
    controllerCalls[route.name] = 0;
    const unauthenticated = await requestRoute(route);
    assert.equal(unauthenticated.status, 403, `${route.name} unauthenticated`);
    const nonAdmin = await requestRoute(route, 'test-user');
    assert.equal(nonAdmin.status, 403, `${route.name} non-admin`);
    assert.equal(
      controllerCalls[route.name],
      0,
      `${route.name} handler blocked`
    );
  }
});

test('Platform Super Admin is denied from operational admin routes', async () => {
  for (const route of routeCases) {
    controllerCalls[route.name] = 0;
    const response = await requestRoute(route, 'test-admin');
    assert.equal(response.status, 403, `${route.name} platform role`);
    assert.equal(controllerCalls[route.name], 0, `${route.name} handler blocked`);
  }
});

test('authorized non-platform admins reach protected route handlers', async () => {
  for (const route of routeCases) {
    const token =
      route.name === 'asopalavCommissionAPI'
        ? 'test-asopalav-admin'
        : 'test-privileged-admin';
    const response = await requestRoute(route, token);
    assert.equal(response.status, 200, `${route.name} authorized admin`);
    if (route.name !== 'asopalavCommissionAPI') {
      const body = await response.json();
      assert.equal(body.companyMasterId, 100, `${route.name} company context`);
    }
    assert.equal(
      controllerCalls[route.name],
      1,
      `${route.name} handler reached`
    );
  }
});

test('biometric testing route remains unavailable outside development and test', async () => {
  controllerCalls.biometricTestingAPI = 0;
  process.env.NODE_ENV = 'production';
  const response = await requestRoute(
    routeCases.find((route) => route.name === 'biometricTestingAPI')
  );
  assert.equal(response.status, 404);
  assert.equal(controllerCalls.biometricTestingAPI, 0);
});
