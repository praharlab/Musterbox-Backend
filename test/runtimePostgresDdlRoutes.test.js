const test = require('node:test');
const assert = require('node:assert/strict');
const express = require('express');
const http = require('node:http');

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

const restoreCommonController = replaceModule(
  '../controllers/common.controller',
  {
    executeQuery: async (query) => [
      [{ query }],
      { command: 'SELECT', rowCount: 1 },
    ],
  }
);

const functionQueries = [];
const restoreDatabase = replaceModule('../config/database', {
  async query(query, options) {
    functionQueries.push({ query, options });
    return [[{ query }], { command: 'SELECT', rowCount: 1 }];
  },
});

const functionController = require('../controllers/functions.controller');
const viewController = require('../controllers/views.controller');
const storedProcedureController = require('../controllers/storedprocedure.controller');
const functionRouter = require('../routes/function.router');
const viewsRouter = require('../routes/views.router');
const storedProcedureRouter = require('../routes/storedprocedure.router');
const commonRouter = require('../routes/common.router');
const restoreCompanywiseReportModel = replaceModule(
  '../models/companywiseReport',
  {}
);
const restoreCompanyMasterModel = replaceModule('../models/companyMaster', {});
const companywiseReportController = require('../controllers/companywisereport.controller');
const companywiseReportRouter = require('../routes/companywisereport.router');
restoreCompanyMasterModel();
restoreCompanywiseReportModel();
restoreDatabase();
restoreCommonController();

const app = express();
app.use(express.json());
app.use('/function', functionRouter);
app.use('/view', viewsRouter);
app.use('/storedprocedure', storedProcedureRouter);
app.use('/common', commonRouter);
app.use('/companywiseReport', companywiseReportRouter);
app.use((_req, res) => res.status(404).json({ status: 404 }));
app.use((error, _req, res, _next) =>
  res
    .status(error.statusCode || 500)
    .json({ status: error.statusCode || 500, message: error.message })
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
});

function request(method, path, body) {
  return new Promise((resolve, reject) => {
    const serializedBody =
      body === undefined ? null : Buffer.from(JSON.stringify(body));
    const req = http.request(
      `${baseUrl}${path}`,
      {
        method,
        headers: serializedBody
          ? {
              'Content-Type': 'application/json',
              'Content-Length': serializedBody.length,
            }
          : {},
      },
      (res) => {
        let body = '';
        res.setEncoding('utf8');
        res.on('data', (chunk) => {
          body += chunk;
        });
        res.on('end', () => {
          resolve({ status: res.statusCode, body: JSON.parse(body) });
        });
      }
    );
    req.on('error', reject);
    if (serializedBody) {
      req.write(serializedBody);
    }
    req.end();
  });
}

function getRegisteredRoutes(router) {
  return router.stack
    .filter((layer) => layer.route)
    .flatMap((layer) =>
      Object.keys(layer.route.methods).map((method) => ({
        method: method.toUpperCase(),
        path: layer.route.path,
      }))
    );
}

test('does not register PostgreSQL DDL endpoints or retain their handlers', () => {
  const functionRoutes = getRegisteredRoutes(functionRouter);
  const viewRoutes = getRegisteredRoutes(viewsRouter);

  assert.equal(
    functionRoutes.some(
      (route) => route.method === 'GET' && route.path === '/v1/create'
    ),
    false
  );
  assert.equal(
    viewRoutes.some(
      (route) => route.method === 'POST' && route.path === '/v1/create'
    ),
    false
  );
  assert.deepEqual(getRegisteredRoutes(storedProcedureRouter), []);

  assert.equal(functionController.createFunctions, undefined);
  assert.equal(viewController.createViews, undefined);
  assert.equal(storedProcedureController.createProcedures, undefined);
});

test('returns 404 for the removed DDL endpoints', async () => {
  const removedEndpoints = [
    ['GET', '/function/v1/create'],
    ['POST', '/view/v1/create'],
    ['POST', '/storedprocedure/v1/create'],
  ];

  for (const [method, path] of removedEndpoints) {
    const response = await request(method, path);
    assert.equal(response.status, 404, `${method} ${path} should be unavailable`);
  }
});

test('keeps function-query endpoints registered', () => {
  const functionRoutes = getRegisteredRoutes(functionRouter);

  for (const { title } of functionController.functions) {
    assert.ok(
      functionRoutes.some(
        (route) => route.method === 'POST' && route.path === `/v1/${title}`
      ),
      `Missing function-query route /v1/${title}`
    );
  }
});

test('function-query and view-read endpoints still respond', async () => {
  functionQueries.length = 0;
  const functionResponse = await request(
    'POST',
    '/function/v1/getCompanyCount'
  );
  const viewResponse = await request('GET', '/view/v1/getuser');

  assert.equal(functionResponse.status, 200);
  assert.equal(viewResponse.status, 200);
  assert.equal(
    functionQueries[0].query,
    'SELECT * FROM public.getCompanyCount();'
  );
  assert.equal(functionQueries[0].options.bind, undefined);
});

test('binds fixed-function values and preserves the response shape', async () => {
  functionQueries.length = 0;
  const response = await request('POST', '/function/v1/GetLeavesName', {
    parameters: ['42'],
  });

  assert.equal(response.status, 200);
  assert.deepEqual(Object.keys(response.body).sort(), [
    'data',
    'message',
    'status',
  ]);
  assert.equal(response.body.status, 200);
  assert.equal(
    response.body.message,
    'SELECT * FROM public.ms_fun_leaves_name($1::integer);'
  );
  assert.deepEqual(response.body.data, [
    [{ query: 'SELECT * FROM public.ms_fun_leaves_name($1::integer);' }],
    { command: 'SELECT', rowCount: 1 },
  ]);
  assert.equal(functionQueries.length, 1);
  assert.equal(
    functionQueries[0].query,
    'SELECT * FROM public.ms_fun_leaves_name($1::integer);'
  );
  assert.deepEqual(functionQueries[0].options.bind, [42]);
  assert.equal(functionQueries[0].options.nest, true);
  assert.equal(functionQueries[0].query.includes('42'), false);
});

test('accepts each fixed function overload with typed binds', async () => {
  const cases = [
    {
      path: '/function/v1/getSalaryStructure',
      parameters: [1, 2, 3],
      placeholderCount: 3,
    },
    {
      path: '/function/v1/getSalaryStructure',
      parameters: [1, 2, 3, 4],
      placeholderCount: 4,
    },
    {
      path: '/function/v1/getHrLeaveMonthlyTrans',
      parameters: [1, 202612],
      placeholderCount: 2,
    },
    {
      path: '/function/v1/getHrLeaveMonthlyTrans',
      parameters: [1, '202612', 3],
      placeholderCount: 3,
    },
    {
      path: '/function/v1/ShiftTimeMinCalc',
      parameters: [
        '3',
        "Monday'); DROP TABLE public.userMasters; --",
      ],
      placeholderCount: 2,
    },
  ];

  for (const testCase of cases) {
    const previousCallCount = functionQueries.length;
    const response = await request('POST', testCase.path, {
      parameters: testCase.parameters,
    });

    assert.equal(response.status, 200, testCase.path);
    assert.equal(functionQueries.length, previousCallCount + 1);
    const call = functionQueries[functionQueries.length - 1];
    assert.equal((call.query.match(/\$\d+::/g) || []).length, testCase.placeholderCount);
    assert.equal(call.query.includes('DROP TABLE'), false);
    assert.equal(call.options.bind.length, testCase.placeholderCount);
  }

  assert.deepEqual(functionQueries.at(-1).options.bind, [
    3,
    "Monday'); DROP TABLE public.userMasters; --",
  ]);
});

test('binds date, bigint, numeric, and floating-point arguments by signature', async () => {
  functionQueries.length = 0;
  const cases = [
    [
      '/function/v1/GetLeavesAttnSum',
      ['2026-12-01', '2026-12-31', '9007199254740993', 42],
      [
        'SELECT * FROM public.ms_fun_leaves_attnsum($1::date, $2::date, $3::bigint, $4::bigint);',
        ['2026-12-01', '2026-12-31', '9007199254740993', '42'],
      ],
    ],
    [
      '/function/v1/PresendAttSumUserwise',
      [1, '2026-12-01', '2026-12-31', '1.25'],
      [
        'SELECT * FROM public.Ms_fun_PresendAtt_Sum_Userwise($1::integer, $2::date, $3::date, $4::numeric);',
        [1, '2026-12-01', '2026-12-31', '1.25'],
      ],
    ],
    [
      '/function/v1/gradeList',
      [1, '72.5'],
      [
        'SELECT * FROM public.MS_fun_gradeList($1::integer, $2::double precision);',
        [1, 72.5],
      ],
    ],
  ];

  for (const [path, parameters, [query, bind]] of cases) {
    const response = await request('POST', path, { parameters });
    assert.equal(response.status, 200, path);
    const call = functionQueries[functionQueries.length - 1];
    assert.equal(call.query, query);
    assert.deepEqual(call.options.bind, bind);
  }
});

test('rejects malformed or wrong-count fixed-function parameters before querying', async () => {
  functionQueries.length = 0;
  const invalidCalls = [
    ['/function/v1/GetLeavesName', { parameters: [] }],
    ['/function/v1/GetLeavesName', { parameters: ['1); SELECT 1; --'] }],
    ['/function/v1/GetLeavesName', { parameters: '1' }],
    [
      '/function/v1/GetAttendanceCalc',
      { parameters: [1, '2026-02-30', '2026-03-01'] },
    ],
  ];

  for (const [path, body] of invalidCalls) {
    const response = await request('POST', path, body);
    assert.equal(response.status, 400, path);
    assert.equal(response.body.status, 400);
  }

  assert.equal(functionQueries.length, 0);
  const unknownRoute = await request('POST', '/function/v1/notApproved', {
    parameters: [],
  });
  assert.equal(unknownRoute.status, 404);
  assert.equal(functionQueries.length, 0);
});

test('keeps view-read endpoints registered', () => {
  const viewRoutes = getRegisteredRoutes(viewsRouter);

  for (const { title } of viewController.views) {
    assert.ok(
      viewRoutes.some(
        (route) => route.method === 'GET' && route.path === `/v1/get${title}`
      ),
      `Missing view-read route /v1/get${title}`
    );
  }

  assert.ok(
    viewRoutes.some(
      (route) =>
        route.method === 'GET' && route.path === '/v1/getMonthNameList'
    )
  );
});

test('removes generic common SQL endpoints and preserves the fixed month view', async () => {
  assert.deepEqual(getRegisteredRoutes(commonRouter), []);

  for (const path of ['/common/v1/query', '/common/v1/getview']) {
    const response = await request('POST', path);
    assert.equal(response.status, 404, `${path} should be unavailable`);
  }

  const response = await request('GET', '/view/v1/getMonthNameList');
  assert.equal(response.status, 200);
  assert.deepEqual(response.body.data, [
    [{ query: 'SELECT * from public.ms_view_monthnamelist' }],
    { command: 'SELECT', rowCount: 1 },
  ]);
});

test('retires dynamic company-wise report execution and preserves administration routes', async () => {
  const routes = getRegisteredRoutes(companywiseReportRouter);
  const administrationRoutes = [
    ['POST', '/v1/add', 'postAddCompanywiseReport'],
    ['POST', '/v1/getalldata', 'getAllCompanywiseReportData'],
    ['GET', '/v1/getbyid/:id', 'getCompanywiseReportById'],
    ['POST', '/v1/updatebyid', 'postUpdateCompanywiseReport'],
    ['POST', '/v1/deletebyid', 'postDeleteCompanywiseReportById'],
    ['POST', '/v1/statuschange', 'poststatuschange'],
    [
      'GET',
      '/v1/getCompanywiseReportByCompanyId/:id',
      'getCompanywiseReportByCompanyId',
    ],
  ];

  assert.equal(
    routes.some(
      (route) =>
        route.method === 'POST' && route.path === '/v1/getdataofreport'
    ),
    false
  );
  assert.equal(
    companywiseReportController.getdataofreport,
    undefined
  );

  for (const [method, path, handlerName] of administrationRoutes) {
    assert.ok(
      routes.some((route) => route.method === method && route.path === path),
      `Missing report administration route ${method} ${path}`
    );
    assert.equal(typeof companywiseReportController[handlerName], 'function');
    const routeLayer = companywiseReportRouter.stack.find(
      (layer) => layer.route && layer.route.path === path
    );
    assert.equal(
      routeLayer.route.stack[0].handle,
      companywiseReportController[handlerName]
    );
  }

  const response = await request(
    'POST',
    '/companywiseReport/v1/getdataofreport',
    { functionName: 'untrusted_function', params: [] }
  );
  assert.equal(response.status, 404);
  assert.deepEqual(response.body, { status: 404 });
});
