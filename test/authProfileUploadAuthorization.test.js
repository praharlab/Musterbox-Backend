const test = require('node:test');
const assert = require('node:assert/strict');
const Module = require('node:module');

let uploadCalls;
let controllerCalls;

const originalLoad = Module._load;
Module._load = function (request, parent, isMain) {
  if (request === '../controllers/auth.controller') {
    return new Proxy(
      {
        editprofile(_req, res) {
          controllerCalls += 1;
          return res.status(200).json({ status: 200 });
        },
      },
      {
        get(target, property) {
          return target[property] || ((_req, _res, next) => next && next());
        },
      }
    );
  }
  if (request === '../middleware/tokenverify') {
    return {
      verifyToken(req, _res, next) {
        req.userDetails = { userMasterId: 10, admin: 0, companyMasterId: 100 };
        return next();
      },
    };
  }
  if (request === '../middleware/upload') {
    return {
      uploadUserPhotoToMemory(req, _res, next) {
        req.file = { buffer: Buffer.from('test image'), mimetype: 'image/png' };
        return next();
      },
      persistUserPhoto(req, _res, next) {
        uploadCalls += 1;
        req.file.filename = 'persisted-profile-photo.png';
        return next();
      },
    };
  }
  if (request === '../middleware/permissionAccess') {
    return {
      permissionAccess(req, res, next) {
        if (Number(req.body.userMasterID) !== req.userDetails.userMasterId) {
          return res.status(403).json({ msg: 'Authorization Denied!' });
        }
        return next();
      },
    };
  }
  if (request === '../middleware/temporarilyUnavailable') {
    return (_req, _res, next) => next();
  }
  return originalLoad.call(this, request, parent, isMain);
};

const authRouter = require('../routes/auth.router');
Module._load = originalLoad;

const editProfileRoute = authRouter.stack.find(
  (layer) => layer.route && layer.route.path === '/v1/editprofile'
);
const editProfileHandlers = editProfileRoute.route.stack.map(
  (layer) => layer.handle
);

function resetCalls() {
  uploadCalls = 0;
  controllerCalls = 0;
}

async function dispatchEditProfile(req) {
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

  for (const handler of editProfileHandlers) {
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

test('unauthorized profile IDs are denied before profile-photo persistence', async () => {
  resetCalls();
  const res = await dispatchEditProfile({
    body: { userMasterID: 20 },
    headers: {},
    params: {},
    query: {},
  });

  assert.equal(res.statusCode, 403);
  assert.equal(uploadCalls, 0);
  assert.equal(controllerCalls, 0);
});

test('authorized profile edits persist the photo before controller execution', async () => {
  resetCalls();
  const res = await dispatchEditProfile({
    body: { userMasterID: 10 },
    headers: {},
    params: {},
    query: {},
  });

  assert.equal(res.statusCode, 200);
  assert.equal(uploadCalls, 1);
  assert.equal(controllerCalls, 1);
});
