const test = require('node:test');
const assert = require('node:assert/strict');

const events = [];
let fileWrites = 0;
let controllerCalls = 0;

function createController() {
  return new Proxy(
    {
      postAddCompanyContact(_req, res) {
        events.push('controller');
        controllerCalls += 1;
        return res.status(200).json({ created: true });
      },
    },
    {
      get(target, name) {
        if (Object.prototype.hasOwnProperty.call(target, name)) {
          return target[name];
        }
        return () => {};
      },
    }
  );
}

function passThrough(_req, _res, next) {
  next();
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

const permissionAccess = (req, res, next) => {
  events.push('authorization');
  if (req.authorized === false) {
    return res.status(403).json({ msg: 'Authorization denied' });
  }
  return next();
};

const uploadUserDocument = (req, _res, next) => {
  events.push('upload');
  if (req.files) {
    fileWrites += 1;
  }
  return next();
};

const restoreModules = [
  replaceModule('../controllers/companyContact.controller', createController()),
  replaceModule('../middleware/upload', {
    uploadfile: passThrough,
    uploaduserphoto: passThrough,
    faceUpload: passThrough,
    uploadUserDocument,
  }),
  replaceModule('../middleware/permissionAccess', { permissionAccess }),
  replaceModule('../middleware/temporarilyUnavailable', passThrough),
];

const companyContactRouter = require('../routes/companycontact.router');
restoreModules.forEach((restoreModule) => restoreModule());

const addRoute = companyContactRouter.stack.find(
  (layer) => layer.route && layer.route.path === '/v1/add'
);
const addHandlers = addRoute.route.stack.map((layer) => layer.handle);

function resetCalls() {
  events.length = 0;
  fileWrites = 0;
  controllerCalls = 0;
}

async function dispatchAddRoute(req) {
  const res = {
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

  for (const handler of addHandlers) {
    let continued = false;
    await handler(req, res, () => {
      continued = true;
    });
    if (!continued || res.finished) {
      break;
    }
  }

  return res;
}

test('rejects numeric and string-equivalent admin=2 before upload middleware', async () => {
  for (const admin of [2, '2', '02', '2.0', ' 2 ', ['2']]) {
    resetCalls();
    const res = await dispatchAddRoute({
      authorized: true,
      body: { admin },
      files: [{ path: 'fixture-upload.tmp' }],
    });

    assert.equal(res.statusCode, 403);
    assert.match(res.body.msg, /cannot be created through this endpoint/i);
    assert.deepEqual(events, ['authorization']);
    assert.equal(fileWrites, 0);
    assert.equal(controllerCalls, 0);
  }
});

test('keeps authorization ahead of upload middleware', async () => {
  resetCalls();
  const res = await dispatchAddRoute({
    authorized: false,
    body: { admin: 3 },
    files: [{ path: 'fixture-upload.tmp' }],
  });

  assert.equal(res.statusCode, 403);
  assert.deepEqual(events, ['authorization']);
  assert.equal(fileWrites, 0);
  assert.equal(controllerCalls, 0);
});

test('preserves upload and creation flow for a permitted company role', async () => {
  resetCalls();
  const res = await dispatchAddRoute({
    authorized: true,
    body: { admin: 3 },
    files: [{ path: 'fixture-upload.tmp' }],
  });

  assert.equal(res.statusCode, 200);
  assert.deepEqual(events, ['authorization', 'upload', 'controller']);
  assert.equal(fileWrites, 1);
  assert.equal(controllerCalls, 1);
});
