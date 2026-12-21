const test = require('node:test');
const assert = require('node:assert/strict');
const express = require('express');
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');

const uploadsRoot = path.join(
  fs.mkdtempSync(path.join(os.tmpdir(), 'musterbox-joining-docs-')),
  'uploads'
);
const users = {
  1001: { userMasterID: 1001, companyMasterId: 100 },
  2001: { userMasterID: 2001, companyMasterId: 200 },
};
const documents = {
  11: { joiningDocumentID: 11, userMasterID: 1001 },
  21: { joiningDocumentID: 21, userMasterID: 2001 },
};
let controllerCalls = 0;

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

function testPermissionAccess(req, res, next) {
  const companyMasterID = Number(req.body && req.body.companyMasterID);
  if (
    Number.isSafeInteger(companyMasterID) &&
    !req.userDetails.accessibleCompanies.some(
      (companyID) => Number(companyID) === companyMasterID
    )
  ) {
    return res.status(403).json({ msg: 'Authorization Denied!' });
  }
  const requestedUserIDs = req.body && req.body.userMasterID;
  const userIDs = Array.isArray(requestedUserIDs)
    ? requestedUserIDs
    : requestedUserIDs === undefined
      ? []
      : [requestedUserIDs];
  if (
    userIDs.some(
      (userID) =>
        !req.userDetails.accessibleUserIDs.includes(Number(userID))
    )
  ) {
    return res.status(403).json({ msg: 'Authorization Denied!' });
  }
  return next();
}

const restoreDatabaseModules = [
  replaceModule('../models/joiningDocument', {}),
  replaceModule('../models/userMaster', {}),
  replaceModule('../middleware/permissionAccess', {
    permissionAccess: testPermissionAccess,
  }),
];
const {
  createJoiningDocumentSecurity,
} = require('../middleware/joiningDocumentSecurity');
restoreDatabaseModules.forEach((restoreModule) => restoreModule());

const security = createJoiningDocumentSecurity({
  joiningDocumentModel: {
    async findByPk(id) {
      return documents[id] || null;
    },
  },
  userMasterModel: {
    async findOne({ where }) {
      return users[where.userMasterID] || null;
    },
  },
  checkPermissionAccess: testPermissionAccess,
  uploadsRoot,
});

function verifyTestIdentity(req, res, next) {
  const token = String(req.headers.authorization || '').replace('Bearer ', '');
  const identities = {
    'company-100': {
      admin: 0,
      companyMasterId: 100,
      accessibleCompanies: [100],
      accessibleUserIDs: [1001],
      accessibleBranches: [],
      role: { roleType: 'companyWise' },
    },
    'company-200': {
      admin: 0,
      companyMasterId: 200,
      accessibleCompanies: [200],
      accessibleUserIDs: [2001],
      accessibleBranches: [],
      role: { roleType: 'companyWise' },
    },
    'branch-100': {
      admin: 0,
      companyMasterId: 100,
      accessibleCompanies: [100],
      accessibleUserIDs: [1001],
      accessibleBranches: [501],
      role: { roleType: 'branchWise' },
    },
    'platform-admin': {
      admin: 2,
      companyMasterId: 100,
      accessibleCompanies: [],
      accessibleUserIDs: [],
      accessibleBranches: [],
      role: { roleType: 'companyWise' },
    },
  };
  const userDetails = identities[token];
  if (!userDetails) {
    return res.status(403).json({ msg: 'Authorization Denied!' });
  }
  if (Number(userDetails.admin) === 2) {
    return res.status(403).json({ msg: 'Authorization Denied!' });
  }
  req.userDetails = userDetails;
  return next();
}

const controller = new Proxy(
  {},
  {
    get(_target, property) {
      return (req, res) => {
        controllerCalls += 1;
        return res.status(200).json({
          action: property,
          filename: req.files && req.files[0] && req.files[0].filename,
        });
      };
    },
  }
);

const restoreModules = [
  replaceModule('../controllers/joiningDocument.controller', controller),
  replaceModule('../middleware/joiningDocumentSecurity', security),
];
const joiningDocumentRouter = require('../routes/joiningDocument.router');
restoreModules.forEach((restoreModule) => restoreModule());

const app = express();
app.use('/joiningDocument', express.json(), verifyTestIdentity, joiningDocumentRouter);
app.use((error, _req, res, _next) => {
  return res
    .status(error.statusCode || error.status || 500)
    .json({ message: error.message });
});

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
  fs.rmSync(path.dirname(uploadsRoot), { recursive: true, force: true });
});

function authHeaders(token) {
  return { authorization: `Bearer ${token}` };
}

test('Platform Super Admin cannot access a customer expiry report', async () => {
  const req = {
    body: { companyMasterID: 200 },
    query: {},
    userDetails: {
      admin: 2,
      accessibleCompanies: [],
      role: { roleType: 'companyWise' },
    },
  };
  const res = {
    statusCode: null,
    status(code) {
      this.statusCode = code;
      return this;
    },
    json(body) {
      this.body = body;
      return this;
    },
  };
  let continued = false;
  await security.authorizeExpiryJoiningDocument(req, res, () => {
    continued = true;
  });
  assert.equal(continued, false);
  assert.equal(res.statusCode, 403);
});

test('joining document ID reads and deletes are tenant-scoped', async () => {
  const deniedRead = await fetch(
    `${baseUrl}/joiningDocument/v1/getJoiningDocumnetByID?joiningDocumentID=21`,
    { headers: authHeaders('company-100') }
  );
  assert.equal(deniedRead.status, 403);

  const allowedRead = await fetch(
    `${baseUrl}/joiningDocument/v1/getJoiningDocumnetByID?joiningDocumentID=11`,
    { headers: authHeaders('company-100') }
  );
  assert.equal(allowedRead.status, 200);

  const deniedDelete = await fetch(
    `${baseUrl}/joiningDocument/v1/deleteJoiningDocument`,
    {
      method: 'POST',
      headers: {
        ...authHeaders('company-100'),
        'content-type': 'application/json',
      },
      body: JSON.stringify({ joiningDocumentID: 21 }),
    }
  );
  assert.equal(deniedDelete.status, 403);

  const mismatchedDelete = await fetch(
    `${baseUrl}/joiningDocument/v1/deleteJoiningDocument`,
    {
      method: 'POST',
      headers: {
        ...authHeaders('company-100'),
        'content-type': 'application/json',
      },
      body: JSON.stringify({
        joiningDocumentID: 11,
        userMasterID: 2001,
      }),
    }
  );
  assert.equal(mismatchedDelete.status, 403);
  assert.equal(controllerCalls, 1);
});

test('joining document lists and expiry reports enforce company scope', async () => {
  const userDocumentResponse = await fetch(
    `${baseUrl}/joiningDocument/v1/getJoiningDocumentByUserMasterID?userMasterID=2001`,
    { headers: authHeaders('company-100') }
  );
  assert.equal(userDocumentResponse.status, 403);

  const historyResponse = await fetch(
    `${baseUrl}/joiningDocument/v1/getJoiningDocumnetHistroyByID?userMasterID=2001&joiningDocumentMasterID=1`,
    { headers: authHeaders('company-100') }
  );
  assert.equal(historyResponse.status, 403);

  const expiryResponse = await fetch(
    `${baseUrl}/joiningDocument/v1/expiryJoiningDocument`,
    {
      method: 'POST',
      headers: {
        ...authHeaders('company-100'),
        'content-type': 'application/json',
      },
      body: JSON.stringify({ companyMasterID: 200 }),
    }
  );
  assert.equal(expiryResponse.status, 403);
  assert.equal(controllerCalls, 1);
});

test('branch-scoped expiry reports require authorized users and platform admins are denied', async () => {
  const missingUsers = await fetch(
    `${baseUrl}/joiningDocument/v1/expiryJoiningDocument`,
    {
      method: 'POST',
      headers: {
        ...authHeaders('branch-100'),
        'content-type': 'application/json',
      },
      body: JSON.stringify({ companyMasterID: 100, exportData: true }),
    }
  );
  assert.equal(missingUsers.status, 403);

  const outsideBranch = await fetch(
    `${baseUrl}/joiningDocument/v1/expiryJoiningDocument`,
    {
      method: 'POST',
      headers: {
        ...authHeaders('branch-100'),
        'content-type': 'application/json',
      },
      body: JSON.stringify({
        companyMasterID: 100,
        users: [2001],
        exportData: true,
      }),
    }
  );
  assert.equal(outsideBranch.status, 403);

  const platformCrossCompany = await fetch(
    `${baseUrl}/joiningDocument/v1/expiryJoiningDocument`,
    {
      method: 'POST',
      headers: {
        ...authHeaders('platform-admin'),
        'content-type': 'application/json',
      },
      body: JSON.stringify({ companyMasterID: 200, exportData: true }),
    }
  );
  assert.equal(platformCrossCompany.status, 403);
  assert.equal(controllerCalls, 1);
});

test('unauthorized joining document uploads are not persisted', async () => {
  const form = new FormData();
  form.append('userMasterID', '2001');
  form.append(
    'attachment',
    new Blob(['private document'], { type: 'application/pdf' }),
    'document.pdf'
  );
  const response = await fetch(
    `${baseUrl}/joiningDocument/v1/addJoiningDocument`,
    {
      method: 'POST',
      headers: authHeaders('company-100'),
      body: form,
    }
  );
  assert.equal(response.status, 403);
  assert.equal(fs.existsSync(uploadsRoot), false);
  assert.equal(controllerCalls, 1);
});

test('authorized joining document uploads persist only after access checks', async () => {
  const form = new FormData();
  form.append('userMasterID', '1001');
  form.append(
    'attachment',
    new Blob(['private document'], { type: 'application/pdf' }),
    'document.pdf'
  );
  const response = await fetch(
    `${baseUrl}/joiningDocument/v1/addJoiningDocument`,
    {
      method: 'POST',
      headers: authHeaders('company-100'),
      body: form,
    }
  );
  assert.equal(response.status, 200);
  const { filename } = await response.json();
  assert.match(filename, /^attachment_[0-9]+_[a-f0-9]+\.pdf$/);
  assert.equal(
    fs.readFileSync(path.join(uploadsRoot, filename), 'utf8'),
    'private document'
  );
  if (process.platform !== 'win32') {
    assert.equal(
      fs.statSync(path.join(uploadsRoot, filename)).mode & 0o777,
      0o600
    );
  }
  assert.equal(controllerCalls, 2);
});
