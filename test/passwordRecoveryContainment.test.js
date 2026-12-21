const test = require('node:test');
const assert = require('node:assert/strict');
const express = require('express');

const controllerCalls = [];

function controllerHandler(name) {
  return (req, res) => {
    controllerCalls.push(name);
    const status = name === 'resetpassword' || name === 'login' ? 200 : 500;
    return res.status(status).json({ controller: name });
  };
}

function createController() {
  return new Proxy(
    {},
    {
      get(_target, name) {
        return controllerHandler(String(name));
      },
    }
  );
}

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

function passThrough(_req, _res, next) {
  next();
}

const restoreModules = [
  replaceModule('../controllers/auth.controller', createController()),
  replaceModule('../controllers/masteradmin.controller', createController()),
  replaceModule('../controllers/companyContact.controller', createController()),
  replaceModule('../middleware/tokenverify', { verifyToken: passThrough }),
  replaceModule('../middleware/permissionAccess', {
    permissionAccess: passThrough,
  }),
  replaceModule('../middleware/upload', {
    uploadfile: passThrough,
    uploaduserphoto: passThrough,
    uploadUserPhotoToMemory: passThrough,
    persistUserPhoto: passThrough,
    faceUpload: passThrough,
    uploadUserDocument: passThrough,
  }),
];

const authRouter = require('../routes/auth.router');
const masterAdminRouter = require('../routes/masteradmin.router');
const companyContactRouter = require('../routes/companycontact.router');
const passwordRecoveryUnavailableRouter = require('../routes/passwordRecoveryUnavailable.router');

restoreModules.forEach((restoreModule) => restoreModule());

const app = express();
app.use(express.json());
app.use('/auth', authRouter);
app.use('/masterAdmin', passThrough, masterAdminRouter);
app.use('/companycontact', passThrough, companyContactRouter);

const unauthenticatedApp = express();
unauthenticatedApp.use(passwordRecoveryUnavailableRouter);
unauthenticatedApp.use('/masterAdmin', (_req, res) =>
  res.status(403).json({ message: 'Authorization Denied!' })
);
unauthenticatedApp.use('/companycontact', (_req, res) =>
  res.status(403).json({ message: 'Authorization Denied!' })
);

let server;
let baseUrl;
let unauthenticatedServer;
let unauthenticatedBaseUrl;

test.before(async () => {
  server = app.listen(0, '127.0.0.1');
  await new Promise((resolve, reject) => {
    server.once('listening', resolve);
    server.once('error', reject);
  });
  baseUrl = `http://127.0.0.1:${server.address().port}`;

  unauthenticatedServer = unauthenticatedApp.listen(0, '127.0.0.1');
  await new Promise((resolve, reject) => {
    unauthenticatedServer.once('listening', resolve);
    unauthenticatedServer.once('error', reject);
  });
  unauthenticatedBaseUrl = `http://127.0.0.1:${unauthenticatedServer.address().port}`;
});

test.after(async () => {
  if (server) {
    await new Promise((resolve, reject) => {
      server.close((error) => (error ? reject(error) : resolve()));
    });
  }
  if (unauthenticatedServer) {
    await new Promise((resolve, reject) => {
      unauthenticatedServer.close((error) =>
        error ? reject(error) : resolve()
      );
    });
  }
});

const temporarilyDisabledEndpoints = [
  '/auth/v1/reset',
  '/auth/v1/forgot',
  '/auth/v1/forgotpasswordOtpMARS',
  '/auth/v1/checkPasswordTokenMARS',
  '/auth/v1/changepasswordMultipleEmp',
  '/companycontact/v1/changeallpassword',
  '/masterAdmin/v1/forgot',
  '/masterAdmin/v1/reset',
];

test('all temporarily disabled password endpoints return HTTP 503', async () => {
  await Promise.all(
    temporarilyDisabledEndpoints.map(async (endpoint) => {
      const response = await fetch(`${baseUrl}${endpoint}`, {
        method: 'POST',
      });
      assert.equal(response.status, 503, endpoint);
      assert.deepEqual(await response.json(), {
        status: 503,
        message: 'This operation is temporarily unavailable.',
      });
    })
  );
});

test('disabled routes do not execute password-changing controllers', () => {
  assert.deepEqual(controllerCalls, []);
});

test('protected disabled endpoints return 503 before authentication middleware', async () => {
  const protectedEndpoints = [
    '/masterAdmin/v1/forgot',
    '/masterAdmin/v1/reset',
    '/companycontact/v1/changeallpassword',
  ];

  await Promise.all(
    protectedEndpoints.map(async (endpoint) => {
      const response = await fetch(`${unauthenticatedBaseUrl}${endpoint}`, {
        method: 'POST',
      });
      assert.equal(response.status, 503, endpoint);
      assert.deepEqual(await response.json(), {
        status: 503,
        message: 'This operation is temporarily unavailable.',
      });
    })
  );
});

test('first-login password change and unrelated login remain available', async () => {
  const resetResponse = await fetch(`${baseUrl}/auth/v1/resetpassword`, {
    method: 'POST',
  });
  assert.equal(resetResponse.status, 200);
  assert.deepEqual(await resetResponse.json(), {
    controller: 'resetpassword',
  });

  const loginResponse = await fetch(`${baseUrl}/auth/v1/login`, {
    method: 'POST',
  });
  assert.equal(loginResponse.status, 200);
  assert.deepEqual(await loginResponse.json(), { controller: 'login' });

  assert.ok(controllerCalls.includes('resetpassword'));
  assert.ok(controllerCalls.includes('login'));
});
