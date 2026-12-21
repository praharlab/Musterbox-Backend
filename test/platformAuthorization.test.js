const test = require('node:test');
const assert = require('node:assert/strict');
const express = require('express');
const requirePlatformSuperAdmin = require('../middleware/requirePlatformSuperAdmin');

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

const masterAdmins = {
  7: { adminid: 7, status: 1 },
  8: { adminid: 8, status: 0 },
};
let masterAdminControllerCalls = 0;

const restoreAuthDependencies = [
  replaceModule('jsonwebtoken', {
    verify(token) {
      if (!/^[0-9]+$/.test(token)) {
        throw new Error('Invalid test token');
      }
      return { token: { adminid: Number(token) } };
    },
  }),
  replaceModule('../models/master_admin', {
    async findOne({ where }) {
      const admin = masterAdmins[where.adminid];
      return admin && admin.status === where.status ? admin : null;
    },
  }),
];
const masterAdminToken = require('../middleware/masterAdminToken');
restoreAuthDependencies.forEach((restoreModule) => restoreModule());

const masterAdminController = new Proxy(
  {},
  {
    get() {
      return (_req, res) => {
        masterAdminControllerCalls += 1;
        return res.status(200).json({ status: 200 });
      };
    },
  }
);
const restoreController = replaceModule(
  '../controllers/masteradmin.controller',
  masterAdminController
);
const restoreTokenMiddleware = replaceModule(
  '../middleware/masterAdminToken',
  masterAdminToken
);
const masterAdminRouter = require('../routes/masteradmin.router');
restoreController();
restoreTokenMiddleware();

const app = express();
app.use(express.json());
app.use('/masterAdmin', masterAdminRouter);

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
});

test('MasterAdmin create and password routes require an active MasterAdmin token', async () => {
  const unauthenticated = await fetch(`${baseUrl}/masterAdmin/v1/add`, {
    method: 'POST',
  });
  assert.equal(unauthenticated.status, 403);

  const unauthenticatedPasswordChange = await fetch(
    `${baseUrl}/masterAdmin/v1/changepassword`,
    { method: 'POST' }
  );
  assert.equal(unauthenticatedPasswordChange.status, 403);

  const inactive = await fetch(`${baseUrl}/masterAdmin/v1/add`, {
    method: 'POST',
    headers: { authorization: 'Bearer 8' },
  });
  assert.equal(inactive.status, 403);

  const inactivePasswordChange = await fetch(
    `${baseUrl}/masterAdmin/v1/changepassword`,
    {
      method: 'POST',
      headers: { authorization: 'Bearer 8' },
    }
  );
  assert.equal(inactivePasswordChange.status, 403);
  assert.equal(masterAdminControllerCalls, 0);

  const activeAdd = await fetch(`${baseUrl}/masterAdmin/v1/add`, {
    method: 'POST',
    headers: { authorization: 'Bearer 7' },
  });
  assert.equal(activeAdd.status, 200);

  const activeChangePassword = await fetch(
    `${baseUrl}/masterAdmin/v1/changepassword`,
    {
      method: 'POST',
      headers: { authorization: 'Bearer 7' },
    }
  );
  assert.equal(activeChangePassword.status, 200);
  assert.equal(masterAdminControllerCalls, 2);
});

test('company authorization accepts only active UserMaster tokens', async () => {
  const identityUsers = {
    21: {
      userMasterID: 21,
      status: 1,
      admin: 2,
      tokenVersion: 0,
      companyMaster: {
        status: 1,
        companyMasterID: 100,
        parentCompanyMasterID: 0,
      },
      userRoles: [],
    },
    22: {
      userMasterID: 22,
      status: 0,
      admin: 2,
      tokenVersion: 0,
      companyMaster: {
        status: 1,
        companyMasterID: 100,
        parentCompanyMasterID: 0,
      },
      userRoles: [],
    },
    23: {
      userMasterID: 23,
      status: 1,
      admin: 0,
      tokenVersion: 0,
      companyMaster: {
        status: 1,
        companyMasterID: 100,
        parentCompanyMasterID: 0,
      },
      userRoles: [
        {
          roleMaster: {
            roleName: 'Admin',
            roleType: 'companyWise',
            companyAccessType: 'ownCompany',
          },
        },
      ],
    },
    24: {
      userMasterID: 24,
      status: 1,
      admin: 1,
      tokenVersion: 0,
      companyMaster: {
        status: 1,
        companyMasterID: 100,
        parentCompanyMasterID: 0,
      },
      userRoles: [],
    },
  };
  const restoreIdentityDependencies = [
    replaceModule('jsonwebtoken', {
      verify(token) {
        if (token === 'platform-active') {
          return { token: { usermasterid: 21 } };
        }
        if (token === 'platform-inactive') {
          return { token: { usermasterid: 22 } };
        }
        if (token === 'company-admin') {
          return { token: { usermasterid: 23 } };
        }
        if (token === 'employee') {
          return { token: { usermasterid: 24 } };
        }
        if (token === 'master-admin') {
          return { token: { adminid: 7 } };
        }
        throw new Error('Invalid test token');
      },
    }),
    replaceModule('../models/companyMaster', {}),
    replaceModule('../models/userMaster', {
      async findOne({ where }) {
        const user = identityUsers[where.userMasterID];
        if (!user || user.status !== where.status) {
          return null;
        }
        return { ...user, toJSON: () => user };
      },
    }),
    replaceModule('../middleware/permissionAccess', {
      permissionAccess(_req, _res, next) {
        return next();
      },
    }),
    replaceModule('../models/roleMaster', {}),
    replaceModule('../models/userRole', {}),
  ];
  const { verifyToken } = require('../middleware/tokenverify');
  restoreIdentityDependencies.forEach((restoreModule) => restoreModule());

  async function authorize(
    token,
    path = '/companymaster/v1/add',
    method = 'POST'
  ) {
    const outcome = {};
    const req = {
      headers: { authorization: `Bearer ${token}` },
      body: {},
      query: {},
      params: {},
      method,
      originalUrl: path,
    };
    const res = {
      status(statusCode) {
        outcome.status = statusCode;
        return this;
      },
      json(body) {
        outcome.body = body;
        return this;
      },
    };
    await verifyToken(req, res, () => {
      outcome.next = true;
    });
    return { outcome, req, res };
  }

  const activePlatform = await authorize('platform-active');
  assert.equal(activePlatform.outcome.next, true);
  assert.equal(activePlatform.req.userDetails.admin, 2);

  const companyAdmin = await authorize('company-admin');
  assert.equal(companyAdmin.outcome.next, true);
  assert.equal(companyAdmin.req.userDetails.role.roleName, 'Admin');

  const analyticsPath =
    '/companymaster/v1/getCompanySubscriptionPlanAnalyticsData';
  const platformAnalytics = await authorize(
    'platform-active',
    analyticsPath,
    'GET'
  );
  assert.equal(platformAnalytics.outcome.next, true);
  let platformRouteNextCalled = false;
  requirePlatformSuperAdmin(
    platformAnalytics.req,
    platformAnalytics.res,
    () => {
      platformRouteNextCalled = true;
    }
  );
  assert.equal(platformRouteNextCalled, true);

  const companyRoleAnalyticsRequests = await Promise.all(
    ['company-admin', 'employee'].map((token) =>
      authorize(token, analyticsPath, 'GET')
    )
  );
  companyRoleAnalyticsRequests.forEach((authorizedByCompanyPermissions) => {
    assert.equal(authorizedByCompanyPermissions.outcome.next, true);
    let routeNextCalled = false;
    requirePlatformSuperAdmin(
      authorizedByCompanyPermissions.req,
      authorizedByCompanyPermissions.res,
      () => {
        routeNextCalled = true;
      }
    );
    assert.equal(routeNextCalled, false);
    assert.equal(authorizedByCompanyPermissions.outcome.status, 403);
  });

  const unrelatedCompanyRoute = await authorize(
    'platform-active',
    '/companymaster/v1/getUser',
    'GET'
  );
  assert.equal(unrelatedCompanyRoute.outcome.status, 403);
  assert.equal(unrelatedCompanyRoute.outcome.next, undefined);

  const operationalPlatform = await authorize(
    'platform-active',
    '/salaryTrans/v1/add'
  );
  assert.equal(operationalPlatform.outcome.status, 403);
  assert.equal(operationalPlatform.outcome.next, undefined);

  const inactivePlatform = await authorize('platform-inactive');
  assert.equal(inactivePlatform.outcome.status, 403);
  assert.equal(inactivePlatform.outcome.next, undefined);

  const masterAdminToken = await authorize('master-admin');
  assert.equal(masterAdminToken.outcome.status, 403);
  assert.equal(masterAdminToken.outcome.next, undefined);
});
