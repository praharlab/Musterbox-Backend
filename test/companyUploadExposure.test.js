const test = require('node:test');
const assert = require('node:assert/strict');
const express = require('express');
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const { createCompanyUploadHandlers } = require('../middleware/companyUploads');
const {
  createPublicCompanyLogoMiddleware,
} = require('../middleware/publicCompanyLogo');
const {
  isPlatformProvisioningRequest,
} = require('../middleware/platformProvisioningAllowlist');

const uploadRoot = fs.mkdtempSync(
  path.join(os.tmpdir(), 'musterbox-company-uploads-')
);
const { uploadCompanyMedia, persistCompanyMedia } =
  createCompanyUploadHandlers(uploadRoot);
let updateCalls = 0;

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

function verifyTestIdentity(req, res, next) {
  const users = {
    'company-100': {
      admin: 0,
      companyMasterId: 100,
      accessibleCompanies: [100],
      role: { companyAccessType: 'ownCompany' },
    },
    'company-100-child-access': {
      admin: 0,
      companyMasterId: 100,
      accessibleCompanies: [100, 200],
      role: { companyAccessType: 'ownPlusChildCompany' },
    },
    'company-100-platform': {
      admin: 2,
      companyMasterId: 100,
      accessibleCompanies: [100],
    },
    'company-100-subadmin': {
      admin: 3,
      companyMasterId: 100,
      accessibleCompanies: [100],
      role: { companyAccessType: 'ownCompany' },
    },
    'company-200': {
      admin: 0,
      companyMasterId: 200,
      accessibleCompanies: [200],
    },
  };
  const token = String(req.headers.authorization || '').replace('Bearer ', '');
  const userDetails = users[token];
  if (!userDetails) {
    return res.status(403).json({ message: 'Authorization Denied!' });
  }
  if (
    Number(userDetails.admin) === 2 &&
    !isPlatformProvisioningRequest(req)
  ) {
    return res.status(403).json({ message: 'Authorization Denied!' });
  }
  if (Number(userDetails.admin) !== 2) {
    userDetails.accessibleCompanies = [userDetails.companyMasterId];
  }
  req.userDetails = userDetails;
  return next();
}

function testPermissionAccess(req, res, next) {
  return next();
}

const restoreAuthorizationDependencies = [
  replaceModule('../models/companyMaster', {}),
  replaceModule('../middleware/permissionAccess', {
    permissionAccess: testPermissionAccess,
  }),
];
const companyMasterAuthorizationModule = require('../middleware/companyMasterAuthorization');
restoreAuthorizationDependencies.forEach((restoreModule) => restoreModule());
const companyMasterAuthorization = {
  ...companyMasterAuthorizationModule,
  ...companyMasterAuthorizationModule.createCompanyMasterAuthorization({
    companyMasterModel: {
      async findOne({ where }) {
        return [100, 200].includes(where.companyMasterID)
          ? { companyMasterID: where.companyMasterID, status: 1 }
          : null;
      },
      async findAll({ where }) {
        return where.parentCompanyMasterID === 100
          ? [{ companyMasterID: 200 }]
          : [];
      },
    },
    checkPermissionAccess: testPermissionAccess,
  }),
};

const companyMasterController = new Proxy(
  {
    postUpdatecompanyMaster(req, res) {
      updateCalls += 1;
      return res.status(200).json({
        companyLogo:
          req.files && req.files.companyLogo
            ? req.files.companyLogo[0].filename
            : null,
      });
    },
  },
  {
    get(target, property) {
      return (
        target[property] ||
        ((_req, res) => res.status(200).json({ status: 200 }))
      );
    },
  }
);

const restoreModules = [
  replaceModule(
    '../controllers/companymaster.controller',
    companyMasterController
  ),
  replaceModule('../middleware/upload', {
    uploadcompanylogo: uploadCompanyMedia,
    persistCompanyUploads: persistCompanyMedia,
  }),
  replaceModule(
    '../middleware/companyMasterAuthorization',
    companyMasterAuthorization
  ),
];
const companyMasterRouter = require('../routes/companymaster.router');
restoreModules.forEach((restoreModule) => restoreModule());

const app = express();
app.use(express.json());
app.use(
  '/uploads/company/logo',
  createPublicCompanyLogoMiddleware(path.join(uploadRoot, 'company', 'logo'))
);
app.use('/companymaster', verifyTestIdentity, companyMasterRouter);
app.use((error, _req, res, _next) => {
  return res
    .status(error.statusCode || error.status || 500)
    .json({ message: error.message });
});

let server;
let baseUrl;

test.before(async () => {
  const privateDirectory = path.join(uploadRoot, 'user', 'document');
  fs.mkdirSync(privateDirectory, { recursive: true });
  fs.writeFileSync(path.join(privateDirectory, 'private.pdf'), 'private file');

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
  fs.rmSync(uploadRoot, { recursive: true, force: true });
});

function validPng() {
  return new Blob([Buffer.from([137, 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 0])]);
}

async function postCompanyLogo(
  companyId,
  token,
  blob = validPng(),
  type = 'image/png'
) {
  const form = new FormData();
  form.append('companyMasterID', String(companyId));
  form.append('companyLogo', new Blob([blob], { type }), 'logo');
  const headers = {};
  if (token) {
    headers.authorization = `Bearer ${token}`;
  }
  return fetch(`${baseUrl}/companymaster/v1/updatebyid`, {
    method: 'POST',
    headers,
    body: form,
  });
}

test('company logo update rejects unauthenticated uploads before persistence', async () => {
  const response = await postCompanyLogo(100);
  assert.equal(response.status, 403);
  assert.equal(fs.existsSync(path.join(uploadRoot, 'company', 'logo')), false);
  assert.equal(updateCalls, 0);
});

test('company administration list requires an authenticated platform super admin', async () => {
  const unauthenticatedResponse = await fetch(
    `${baseUrl}/companymaster/v1/getalldata`,
    { method: 'POST' }
  );
  assert.equal(unauthenticatedResponse.status, 403);

  const companyAdminResponse = await fetch(
    `${baseUrl}/companymaster/v1/getalldata`,
    {
      method: 'POST',
      headers: {
        authorization: 'Bearer company-100',
        'content-type': 'application/json',
      },
      body: JSON.stringify({}),
    }
  );
  assert.equal(companyAdminResponse.status, 403);

  const subAdminResponse = await fetch(
    `${baseUrl}/companymaster/v1/getalldata`,
    {
      method: 'POST',
      headers: {
        authorization: 'Bearer company-100-subadmin',
        'content-type': 'application/json',
      },
      body: JSON.stringify({}),
    }
  );
  assert.equal(subAdminResponse.status, 403);

  const platformResponse = await fetch(
    `${baseUrl}/companymaster/v1/getalldata`,
    {
      method: 'POST',
      headers: {
        authorization: 'Bearer company-100-platform',
        'content-type': 'application/json',
      },
      body: JSON.stringify({}),
    }
  );
  assert.equal(platformResponse.status, 200);
});

test('company provisioning routes follow the platform allowlist', async () => {
  const platformOnlyEndpoints = [
    '/v1/add',
    '/v1/getalldata',
    '/v1/deletebyid',
    '/v1/statuschange',
    '/v1/search',
    '/v2/getalldata',
  ];
  const allowedEndpoints = new Set([
    '/v1/add',
    '/v1/getalldata',
    '/v1/statuschange',
    '/v1/search',
    '/v2/getalldata',
  ]);

  for (const endpoint of platformOnlyEndpoints) {
    let companyAdminOptions = {
      method: 'POST',
      headers: {
        authorization: 'Bearer company-100',
        'content-type': 'application/json',
      },
      body: JSON.stringify({ companyMasterID: 100 }),
    };
    if (endpoint === '/v1/add') {
      const invalidLogo = new FormData();
      invalidLogo.append(
        'companyLogo',
        new Blob(['not an image'], { type: 'image/svg+xml' }),
        'logo.svg'
      );
      companyAdminOptions = {
        method: 'POST',
        headers: { authorization: 'Bearer company-100' },
        body: invalidLogo,
      };
    }

    const companyAdminResponse = await fetch(
      `${baseUrl}/companymaster${endpoint}`,
      companyAdminOptions
    );
    assert.equal(companyAdminResponse.status, 403, endpoint);

    const platformResponse = await fetch(
      `${baseUrl}/companymaster${endpoint}`,
      {
        method: 'POST',
        headers: {
          authorization: 'Bearer company-100-platform',
          'content-type': 'application/json',
        },
        body: JSON.stringify({ companyMasterID: 100 }),
      }
    );
    assert.equal(
      platformResponse.status,
      allowedEndpoints.has(endpoint) ? 200 : 403,
      endpoint
    );
  }
});

test('company status change rejects unauthenticated requests', async () => {
  const response = await fetch(`${baseUrl}/companymaster/v1/statuschange`, {
    method: 'POST',
    headers: { 'content-type': 'application/json' },
    body: JSON.stringify({ companyMasterID: 100, status: '0' }),
  });
  assert.equal(response.status, 403);
});

test('Platform Super Admin cannot update existing company records', async () => {
  const companyAdminResponse = await postCompanyLogo(200, 'company-100');
  assert.equal(companyAdminResponse.status, 403);
  assert.equal(fs.existsSync(path.join(uploadRoot, 'company', 'logo')), false);
  assert.equal(updateCalls, 0);

  const platformResponse = await postCompanyLogo(
    200,
    'company-100-platform'
  );
  assert.equal(platformResponse.status, 403);
  assert.equal(updateCalls, 0);
  assert.equal(fs.existsSync(path.join(uploadRoot, 'company', 'logo')), false);

  const missingCompanyResponse = await postCompanyLogo(
    999,
    'company-100-platform'
  );
  assert.equal(missingCompanyResponse.status, 403);
  assert.equal(updateCalls, 0);
});

test('company reads are limited to assigned companies and child-company access', async () => {
  const crossCompanyRead = await fetch(
    `${baseUrl}/companymaster/v1/getbyid/200`,
    {
      headers: { authorization: 'Bearer company-100' },
    }
  );
  assert.equal(crossCompanyRead.status, 403);

  const subAdminCrossCompanyRead = await fetch(
    `${baseUrl}/companymaster/v1/getbyid/200`,
    {
      headers: { authorization: 'Bearer company-100-subadmin' },
    }
  );
  assert.equal(subAdminCrossCompanyRead.status, 403);

  const companyRead = await fetch(
    `${baseUrl}/companymaster/v1/getbyid/100`,
    {
      headers: { authorization: 'Bearer company-100' },
    }
  );
  assert.equal(companyRead.status, 200);

  const unauthorizedCompanyTree = await fetch(
    `${baseUrl}/companymaster/v1/getCompanyByParentCompany`,
    {
      method: 'POST',
      headers: {
        authorization: 'Bearer company-100',
        'content-type': 'application/json',
      },
      body: JSON.stringify({ companyMasterID: 100 }),
    }
  );
  assert.equal(unauthorizedCompanyTree.status, 403);

  const authorizedCompanyTree = await fetch(
    `${baseUrl}/companymaster/v1/getCompanyByParentCompany`,
    {
      method: 'POST',
      headers: {
        authorization: 'Bearer company-100-child-access',
        'content-type': 'application/json',
      },
      body: JSON.stringify({ companyMasterID: 100 }),
    }
  );
  assert.equal(authorizedCompanyTree.status, 403);

  const platformCrossCompanyRead = await fetch(
    `${baseUrl}/companymaster/v1/getbyid/200`,
    {
      headers: { authorization: 'Bearer company-100-platform' },
    }
  );
  assert.equal(platformCrossCompanyRead.status, 200);
});

test('authorized company logo upload is persisted and remains publicly accessible', async () => {
  const response = await postCompanyLogo(100, 'company-100');
  assert.equal(response.status, 200);
  const { companyLogo } = await response.json();
  assert.match(companyLogo, /^companyLogo_[0-9]+_[a-f0-9]+\.png$/);
  assert.equal(
    fs
      .readFileSync(path.join(uploadRoot, 'company', 'logo', companyLogo))
      .subarray(0, 8)
      .toString('hex'),
    '89504e470d0a1a0a'
  );

  const publicResponse = await fetch(
    `${baseUrl}/uploads/company/logo/${companyLogo}`
  );
  assert.equal(publicResponse.status, 200);
  assert.equal(publicResponse.headers.get('x-content-type-options'), 'nosniff');
  assert.match(
    publicResponse.headers.get('content-security-policy'),
    /sandbox/
  );
  assert.equal(updateCalls, 1);
});

test('company admins cannot change company status through the update route', async () => {
  const previousUpdateCalls = updateCalls;
  const deactivateResponse = await fetch(
    `${baseUrl}/companymaster/v1/updatebyid`,
    {
      method: 'POST',
      headers: {
        authorization: 'Bearer company-100',
        'content-type': 'application/json',
      },
      body: JSON.stringify({ companyMasterID: 100, status: 0 }),
    }
  );
  assert.equal(deactivateResponse.status, 403);
  assert.equal(updateCalls, previousUpdateCalls);

  const unchangedStatusResponse = await fetch(
    `${baseUrl}/companymaster/v1/updatebyid`,
    {
      method: 'POST',
      headers: {
        authorization: 'Bearer company-100',
        'content-type': 'application/json',
      },
      body: JSON.stringify({ companyMasterID: 100, status: 1 }),
    }
  );
  assert.equal(unchangedStatusResponse.status, 200);
  assert.equal(updateCalls, previousUpdateCalls + 1);
});

test('SVG and content-mismatched logos are rejected', async () => {
  const previousUpdateCalls = updateCalls;
  const svgResponse = await postCompanyLogo(
    100,
    'company-100',
    '<svg></svg>',
    'image/svg+xml'
  );
  assert.equal(svgResponse.status, 400);

  const invalidPngResponse = await postCompanyLogo(
    100,
    'company-100',
    'not a png',
    'image/png'
  );
  assert.equal(invalidPngResponse.status, 400);
  assert.equal(updateCalls, previousUpdateCalls);
});

test('private uploads, directory listings, and traversal are not served', async () => {
  for (const token of [null, 'company-100', 'company-200']) {
    const headers = token ? { authorization: `Bearer ${token}` } : {};
    const privateResponse = await fetch(
      `${baseUrl}/uploads/user/document/private.pdf`,
      { headers }
    );
    assert.equal(privateResponse.status, 404);
    assert.doesNotMatch(await privateResponse.text(), /private file/);
  }

  const directoryResponse = await fetch(`${baseUrl}/uploads/company/logo/`);
  assert.notEqual(directoryResponse.status, 200);

  const traversalResponse = await fetch(
    `${baseUrl}/uploads/company/logo/%2e%2e%2f..%2fuser%2fdocument%2fprivate.pdf`
  );
  assert.notEqual(traversalResponse.status, 200);
  assert.doesNotMatch(await traversalResponse.text(), /private file/);
});
