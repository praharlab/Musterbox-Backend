const test = require('node:test');
const assert = require('node:assert/strict');
const express = require('express');

let uploadCalls;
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

function passThrough(_req, _res, next) {
  return next();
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
  replaceModule('../controllers/employeeJoiningRequest.controller', controller),
  replaceModule('../middleware/multer', {
    configureMulter: () => passThrough,
    handleMulterErrors: passThrough,
  }),
  replaceModule('../middleware/upload', {
    uploadEmployeeJoiningRequestPhoto(req, _res, next) {
      req.body = {
        companyMasterID: Number(
          req.headers['x-test-company-master-id'] || 101
        ),
        employeeJoiningRequestID: 22,
        branchMasterID: 501,
      };
      req.files = { photo: [{ filename: 'persisted-photo.png' }] };
      return next();
    },
    persistEmployeeJoiningRequestPhoto(_req, _res, next) {
      uploadCalls += 1;
      return next();
    },
  }),
  replaceModule('../middleware/permissionAccess', {
    permissionAccess(req, res, next) {
      const companyMasterID = req.body && req.body.companyMasterID;
      if (companyMasterID && Number(companyMasterID) !== 100) {
        return res.status(403).json({ msg: 'Authorization Denied!' });
      }
      return next();
    },
  }),
  replaceModule('../middleware/employeeJoiningRequestAuthorization', {
    requireEmployeeJoiningRequestEditAccess(req, res, next) {
      if (Number(req.body.companyMasterID) !== 100) {
        return res.status(403).json({ msg: 'Authorization Denied!' });
      }
      return next();
    },
  }),
];

const employeeJoiningRequestRouter = require('../routes/employeeJoiningRequest.router');
restoreModules.forEach((restoreModule) => restoreModule());

const app = express();
app.use(
  '/employeeJoiningRequest',
  (req, _res, next) => {
    req.userDetails = { admin: 0, userMasterId: 10, companyMasterId: 100 };
    return next();
  },
  (_req, _res, next) => next(),
  employeeJoiningRequestRouter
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
    await new Promise((resolve, reject) => {
      server.close((error) => (error ? reject(error) : resolve()));
    });
  }
});

test.beforeEach(() => {
  uploadCalls = 0;
  controllerCalls = 0;
});

test('multipart tenant IDs are authorized before joining-request upload persistence', async () => {
  const form = new FormData();
  form.append('companyMasterID', '101');
  form.append('photo', new Blob(['test']), 'photo.png');
  const response = await fetch(
    `${baseUrl}/employeeJoiningRequest/v1/editAllEmployeeJoiningRequest`,
    { method: 'POST', body: form }
  );

  assert.equal(response.status, 403);
  assert.equal(uploadCalls, 0);
  assert.equal(controllerCalls, 0);
});

test('authorized multipart requests persist after company and record checks', async () => {
  const form = new FormData();
  form.append('companyMasterID', '100');
  form.append('photo', new Blob(['test']), 'photo.png');
  const response = await fetch(
    `${baseUrl}/employeeJoiningRequest/v1/editAllEmployeeJoiningRequest`,
    {
      method: 'POST',
      headers: { 'x-test-company-master-id': '100' },
      body: form,
    }
  );

  assert.equal(response.status, 200);
  assert.equal(uploadCalls, 1);
  assert.equal(controllerCalls, 1);
});
