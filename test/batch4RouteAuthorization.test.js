const test = require('node:test');
const assert = require('node:assert/strict');

const requirePlatformSuperAdmin = require('../middleware/requirePlatformSuperAdmin');

function controllerStub() {
  return new Proxy(
    {},
    {
      get: (_target, name) => {
        const handler = function controllerHandler() {};
        Object.defineProperty(handler, 'name', { value: String(name) });
        return handler;
      },
    }
  );
}

function loadRouters() {
  const verifyToken = function verifyToken() {};
  const permissionAccess = function permissionAccess() {};
  const controllerModules = [
    '../controllers/leadMaster.controller',
    '../controllers/countrymaster.controller',
    '../controllers/statemaster.controller',
    '../controllers/citymaster.controller',
    '../controllers/companytype.controller',
    '../controllers/jobRoleClassification.controller',
    '../controllers/jobPosting.controller',
    '../controllers/preboarding.controller',
    '../controllers/preboardingrequest.controller',
    '../controllers/preboardingformcustomize.controller',
    '../controllers/preboardingfieldcustomizevalue.controller',
  ];
  const replacements = [
    ...controllerModules.map((modulePath) => [
      modulePath,
      controllerStub(),
    ]),
    ['../middleware/tokenverify', { verifyToken }],
    ['../middleware/permissionAccess', { permissionAccess }],
  ];
  const previous = [];
  for (const [modulePath, exports] of replacements) {
    const resolved = require.resolve(modulePath);
    previous.push([resolved, require.cache[resolved]]);
    require.cache[resolved] = {
      id: resolved,
      filename: resolved,
      loaded: true,
      exports,
    };
  }

  const routerModules = [
    '../routes/leadMaster.router',
    '../routes/countrymaster.router',
    '../routes/statemaster.router',
    '../routes/citymaster.router',
    '../routes/companytype.router',
    '../routes/jobRoleClassification.router',
    '../routes/jobPosting.router',
    '../routes/preboarding.router',
    '../routes/preboardingRequest.router',
    '../routes/preboardingformcustomize.router',
    '../routes/preboardingfieldcustomizevalue.router',
  ];
  const routerCache = routerModules.map((modulePath) =>
    require.resolve(modulePath)
  );
  const routers = {};
  try {
    for (const modulePath of routerModules) {
      delete require.cache[require.resolve(modulePath)];
      routers[modulePath] = require(modulePath);
    }
  } finally {
    for (const resolved of routerCache) delete require.cache[resolved];
    for (const [resolved, original] of previous.reverse()) {
      if (original) require.cache[resolved] = original;
      else delete require.cache[resolved];
    }
  }
  return routers;
}

function route(routers, modulePath, path, method) {
  return routers[modulePath].stack.find(
    (layer) =>
      layer.route &&
      layer.route.path === path &&
      layer.route.methods[method]
  );
}

function assertProtected(routers, modulePath, path, method, expected = [
  'verifyToken',
  'requirePlatformSuperAdmin',
]) {
  const found = route(routers, modulePath, path, method);
  assert.ok(found, `${method.toUpperCase()} ${path}`);
  assert.deepEqual(
    found.route.stack.slice(0, expected.length).map((layer) => layer.handle.name),
    expected
  );
}

test('only active Platform Super Admin middleware passes', () => {
  const response = {
    statusCode: null,
    status(code) {
      this.statusCode = code;
      return this;
    },
    json() {
      return this;
    },
  };
  let nextCalled = false;

  requirePlatformSuperAdmin(
    { userDetails: { admin: 3 } },
    response,
    () => {
      nextCalled = true;
    }
  );
  assert.equal(response.statusCode, 403);
  assert.equal(nextCalled, false);

  requirePlatformSuperAdmin(
    { userDetails: { admin: 2 } },
    response,
    () => {
      nextCalled = true;
    }
  );
  assert.equal(nextCalled, true);
});

test('public flows stay narrow and global mutations require platform admin', () => {
  const routers = loadRouters();

  const leadRouter = '../routes/leadMaster.router';
  assert.equal(route(routers, leadRouter, '/v1/addLeadMaster', 'post').route.stack.length, 1);
  assertProtected(routers, leadRouter, '/v1/getallLead', 'get');

  const companyTypeRouter = '../routes/companytype.router';
  assert.equal(
    route(routers, companyTypeRouter, '/v1/getActiveCompanyType', 'post')
      .route.stack.length,
    1
  );
  for (const [path, method] of [
    ['/v1/add', 'post'],
    ['/v1/getalldata', 'post'],
    ['/v1/getbyid/:id', 'get'],
    ['/v1/updatebyid', 'post'],
    ['/v1/deletebyid', 'post'],
    ['/v1/statuschanges', 'post'],
  ]) {
    assertProtected(routers, companyTypeRouter, path, method);
  }

  for (const [modulePath, paths] of [
    [
      '../routes/countrymaster.router',
      ['/v1/add', '/v1/addfile', '/v1/updatebyid', '/v1/deletebyid', '/v1/statuschanges'],
    ],
    [
      '../routes/statemaster.router',
      ['/v1/add', '/v1/addfile', '/v1/updatebyid', '/v1/deletebyid', '/v1/statuschanges'],
    ],
    [
      '../routes/citymaster.router',
      ['/v1/add', '/v1/addfile', '/v1/updatebyid', '/v1/deletebyid', '/v1/statuschanges', '/v1/uploadExcel'],
    ],
  ]) {
    for (const path of paths) {
      assertProtected(routers, modulePath, path, 'post');
    }
  }
  for (const [modulePath, paths] of [
    [
      '../routes/countrymaster.router',
      [['/v1/getalldata', 'post'], ['/v1/getbyid/:id', 'get']],
    ],
    [
      '../routes/statemaster.router',
      [
        ['/v1/getalldata', 'post'],
        ['/v1/getbyid/:id', 'get'],
        ['/v1/getbycountryid/:id', 'get'],
      ],
    ],
    [
      '../routes/citymaster.router',
      [
        ['/v1/getalldata', 'post'],
        ['/v1/getbyid/:id', 'get'],
        ['/v1/getbgetCityBystateIdyid/:id', 'get'],
      ],
    ],
  ]) {
    for (const [path, method] of paths) {
      assert.equal(route(routers, modulePath, path, method).route.stack.length, 1);
    }
  }

  const jobRoleRouter = '../routes/jobRoleClassification.router';
  for (const [path, method] of [
    ['/v1/addJobRoleClassification', 'post'],
    ['/v1/listJobRoleClassification', 'post'],
    ['/v1/getJobRoleClassificationByID', 'get'],
    ['/v1/editJobRoleClassificationByID', 'post'],
    ['/v1/deleteJobRoleClassificationByID', 'post'],
  ]) {
    assertProtected(routers, jobRoleRouter, path, method, [
      'verifyToken',
      'permissionAccess',
    ]);
  }

  const jobPostingRouter = '../routes/jobPosting.router';
  for (const [path, method] of [
    ['/v1/addJobPosting', 'post'],
    ['/v1/listJobPostingData', 'post'],
    ['/v1/getJobPostingByID', 'get'],
    ['/v1/editJobPosting', 'put'],
    ['/v1/deleteJobPosting', 'post'],
  ]) {
    assertProtected(routers, jobPostingRouter, path, method, [
      'verifyToken',
      'permissionAccess',
    ]);
  }
  assert.equal(
    route(routers, jobPostingRouter, '/v1/getJobPostingBySecrectKey', 'get')
      .route.stack.length,
    1
  );

  const preboardingRouter = '../routes/preboarding.router';
  for (const path of ['/v1/add', '/offer-response/:signedData']) {
    const method = path === '/v1/add' ? 'post' : 'get';
    assert.equal(route(routers, preboardingRouter, path, method).route.stack.length, 1);
  }
  assertProtected(
    routers,
    '../routes/preboardingformcustomize.router',
    '/v1/getbycompanyid',
    'post',
    ['verifyToken', 'permissionAccess']
  );
  assert.equal(
    route(
      routers,
      '../routes/preboardingformcustomize.router',
      '/v1/getPreboardingFormCustomizeByCompanyBySecretKey',
      'post'
    ).route.stack.length,
    1
  );
  assertProtected(
    routers,
    '../routes/preboardingfieldcustomizevalue.router',
    '/v1/getbyid/:id',
    'get',
    ['verifyToken', 'permissionAccess']
  );
  for (const [path, method] of [
    ['/v1/add', 'post'],
    ['/v1/getalldata', 'post'],
    ['/v1/updatebyid', 'post'],
    ['/v1/getPreboardingRequestByPreboardingId/:id', 'get'],
  ]) {
    assertProtected(
      routers,
      '../routes/preboardingRequest.router',
      path,
      method,
      ['verifyToken', 'permissionAccess']
    );
  }
});
