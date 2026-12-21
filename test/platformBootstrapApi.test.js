'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const crypto = require('node:crypto');
const {
  ACTIVATION_SECRET_ENV,
  ACTIVATION_SECRET_HEADER,
  activationSecretMatches,
  createPlatformBootstrapController,
  isStrongActivationSecret,
} = require('../controllers/platformBootstrap.controller');
const {
  createPlatformBootstrapRateLimit,
} = require('../middleware/platformBootstrapRateLimit');

const configuredSecret = crypto
  .createHash('sha256')
  .update('configured bootstrap test secret')
  .digest('base64url');
const wrongSecret = crypto
  .createHash('sha256')
  .update('different bootstrap test secret')
  .digest('base64url');
const weakSecret = Buffer.alloc(32, 7).toString('base64url');
const password = 'Do-not-log-this-bootstrap-password';

function request({ secret, body = {}, query = {} } = {}) {
  const headers = {};
  if (secret !== undefined) {
    headers[ACTIVATION_SECRET_HEADER] = secret;
  }
  return {
    body,
    headers,
    query,
    get(name) {
      return headers[name.toLowerCase()];
    },
    is(contentType) {
      return contentType === 'application/json';
    },
  };
}

function response() {
  return {
    statusCode: null,
    body: null,
    status(statusCode) {
      this.statusCode = statusCode;
      return this;
    },
    json(body) {
      this.body = body;
      return this;
    },
  };
}

function validBody(overrides = {}) {
  return {
    companyName: 'Musterbox Platform',
    companyAddress: 'Platform administration',
    firstName: 'Platform Admin',
    userNumber: '1000000000',
    email: 'admin@example.test',
    password,
    confirmPassword: password,
    ...overrides,
  };
}

async function call(controller, req) {
  const res = response();
  await controller.complete(req, res);
  return res;
}

test('requires a canonical 32-byte base64url activation secret', () => {
  assert.equal(isStrongActivationSecret(configuredSecret), true);
  assert.equal(isStrongActivationSecret('weak-secret'), false);
  assert.equal(isStrongActivationSecret(`${configuredSecret}x`), false);
  assert.equal(isStrongActivationSecret(weakSecret), false);
  assert.equal(
    activationSecretMatches(configuredSecret, configuredSecret),
    true
  );
  assert.equal(activationSecretMatches(wrongSecret, configuredSecret), false);
});

test('fails closed without a configured backend activation secret', async () => {
  let bootstrapCalls = 0;
  const controller = createPlatformBootstrapController({
    env: {},
    bootstrap: async () => {
      bootstrapCalls += 1;
    },
    auditLogger: { error: assert.fail },
  });
  const req = request({ body: validBody() });

  const res = await call(controller, req);

  assert.equal(res.statusCode, 503);
  assert.equal(bootstrapCalls, 0);
  assert.doesNotMatch(JSON.stringify(res.body), /activation|password/i);
});

test('fails closed when the configured activation secret is weak', async () => {
  let bootstrapCalls = 0;
  const controller = createPlatformBootstrapController({
    env: { [ACTIVATION_SECRET_ENV]: 'short' },
    bootstrap: async () => {
      bootstrapCalls += 1;
    },
    auditLogger: { error: assert.fail },
  });

  const res = await call(
    controller,
    request({ secret: configuredSecret, body: validBody() })
  );

  assert.equal(res.statusCode, 503);
  assert.equal(bootstrapCalls, 0);
});

test('rejects a missing or invalid activation header before bootstrap work', async () => {
  let bootstrapCalls = 0;
  const controller = createPlatformBootstrapController({
    env: { [ACTIVATION_SECRET_ENV]: configuredSecret },
    bootstrap: async () => {
      bootstrapCalls += 1;
    },
    auditLogger: { error: assert.fail },
  });

  const missingRequest = request({ body: validBody() });
  const invalidRequest = request({
    secret: wrongSecret,
    body: validBody(),
  });
  const missing = await call(controller, missingRequest);
  const invalid = await call(controller, invalidRequest);

  assert.equal(missing.statusCode, 403);
  assert.equal(invalid.statusCode, 403);
  assert.equal(bootstrapCalls, 0);
  assert.equal(
    missingRequest.headers[ACTIVATION_SECRET_HEADER],
    ''
  );
  assert.equal(
    invalidRequest.headers[ACTIVATION_SECRET_HEADER],
    ''
  );
});

test('does not accept the activation secret in the URL or request body', async () => {
  let bootstrapCalls = 0;
  const controller = createPlatformBootstrapController({
    env: { [ACTIVATION_SECRET_ENV]: configuredSecret },
    bootstrap: async () => {
      bootstrapCalls += 1;
    },
    auditLogger: { error: assert.fail },
  });
  const fromQuery = await call(
    controller,
    request({
      body: validBody(),
      query: { activationSecret: configuredSecret },
    })
  );
  const fromBody = await call(
    controller,
    request({
      secret: configuredSecret,
      body: validBody({ activationSecret: configuredSecret }),
    })
  );

  assert.equal(fromQuery.statusCode, 403);
  assert.equal(fromBody.statusCode, 400);
  assert.equal(bootstrapCalls, 0);
});

test('rejects client-supplied role fields', async () => {
  let bootstrapCalls = 0;
  const controller = createPlatformBootstrapController({
    env: { [ACTIVATION_SECRET_ENV]: configuredSecret },
    bootstrap: async () => {
      bootstrapCalls += 1;
    },
    auditLogger: { error: assert.fail },
  });

  const res = await call(
    controller,
    request({
      secret: configuredSecret,
      body: validBody({ admin: 2 }),
    })
  );

  assert.equal(res.statusCode, 400);
  assert.equal(bootstrapCalls, 0);
});

test('maps existing bootstrap state and unavailable marker schema safely', async () => {
  const { PlatformBootstrapError } = require('../services/platformBootstrap.service');
  const completedController = createPlatformBootstrapController({
    env: { [ACTIVATION_SECRET_ENV]: configuredSecret },
    bootstrap: async () => {
      throw new PlatformBootstrapError(
        'ALREADY_COMPLETED',
        'Internal marker details'
      );
    },
    auditLogger: { error: assert.fail },
  });
  const completed = await call(
    completedController,
    request({ secret: configuredSecret, body: validBody() })
  );
  const schemaUnavailableController = createPlatformBootstrapController({
    env: { [ACTIVATION_SECRET_ENV]: configuredSecret },
    bootstrap: async () => {
      throw new PlatformBootstrapError(
        'BOOTSTRAP_SCHEMA_UNAVAILABLE',
        'Internal database schema details'
      );
    },
    auditLogger: { error: assert.fail },
  });
  const schemaUnavailable = await call(
    schemaUnavailableController,
    request({ secret: configuredSecret, body: validBody() })
  );

  assert.equal(completed.statusCode, 409);
  assert.equal(
    completed.body.message.includes('Internal marker details'),
    false
  );
  assert.equal(schemaUnavailable.statusCode, 503);
  assert.equal(
    schemaUnavailable.body.message.includes('Internal database schema details'),
    false
  );
});

test('completes bootstrap without returning or logging credentials', async () => {
  const serviceCalls = [];
  const logged = [];
  const controller = createPlatformBootstrapController({
    env: { [ACTIVATION_SECRET_ENV]: configuredSecret },
    bootstrap: async (input) => {
      serviceCalls.push(input);
      return { companyMasterID: 41, userMasterID: 77 };
    },
    auditLogger: {
      error(message) {
        logged.push(message);
      },
    },
  });
  const body = validBody();
  const req = request({ secret: configuredSecret, body });

  const res = await call(controller, req);

  assert.equal(res.statusCode, 201);
  assert.deepEqual(res.body.data, {
    companyMasterID: 41,
    userMasterID: 77,
  });
  assert.equal(serviceCalls.length, 1);
  assert.equal(serviceCalls[0].input['company-name'], body.companyName);
  assert.equal(serviceCalls[0].input['first-name'], body.firstName);
  assert.equal(serviceCalls[0].input.admin, undefined);
  assert.equal(serviceCalls[0].password, password);
  assert.equal(body.password, '');
  assert.equal(body.confirmPassword, '');
  assert.equal(req.headers[ACTIVATION_SECRET_HEADER], '');
  assert.equal(logged.length, 0);
  assert.doesNotMatch(JSON.stringify(res.body), /activation|password|hash/i);
});

test('redacts password, hash and activation secret from errors, responses and logs', async () => {
  const logged = [];
  const internalError = new Error(
    `${configuredSecret} ${password} hashed-password-value`
  );
  const controller = createPlatformBootstrapController({
    env: { [ACTIVATION_SECRET_ENV]: configuredSecret },
    bootstrap: async () => {
      throw internalError;
    },
    auditLogger: {
      error(message) {
        logged.push(message);
      },
    },
  });
  const body = validBody();
  const req = request({ secret: configuredSecret, body });

  const res = await call(controller, req);
  const serializedResponse = JSON.stringify(res.body);
  const serializedLog = JSON.stringify(logged);

  assert.equal(res.statusCode, 500);
  for (const sensitiveValue of [
    configuredSecret,
    password,
    'hashed-password-value',
  ]) {
    assert.equal(serializedResponse.includes(sensitiveValue), false);
    assert.equal(serializedLog.includes(sensitiveValue), false);
  }
  assert.deepEqual(logged, ['Platform Super Admin bootstrap failed.']);
  assert.equal(body.password, '');
  assert.equal(body.confirmPassword, '');
  assert.equal(req.headers[ACTIVATION_SECRET_HEADER], '');
});

test('reports commit uncertainty without retrying the service', async () => {
  const {
    PlatformBootstrapError,
  } = require('../services/platformBootstrap.service');
  let bootstrapCalls = 0;
  const controller = createPlatformBootstrapController({
    env: { [ACTIVATION_SECRET_ENV]: configuredSecret },
    bootstrap: async () => {
      bootstrapCalls += 1;
      throw new PlatformBootstrapError(
        'COMMIT_UNCERTAIN',
        'Internal commit failure details'
      );
    },
    auditLogger: { error: assert.fail },
  });

  const res = await call(
    controller,
    request({ secret: configuredSecret, body: validBody() })
  );

  assert.equal(res.statusCode, 503);
  assert.match(res.body.message, /outcome is uncertain/i);
  assert.equal(
    res.body.message.includes('Internal commit failure details'),
    false
  );
  assert.equal(bootstrapCalls, 1);
});

test('registers only the dedicated POST completion endpoint', () => {
  const router = require('../routes/platformBootstrap.router');
  const completionRoute = router.stack.find(
    (layer) => layer.route && layer.route.path === '/v1/complete'
  );

  assert.ok(completionRoute);
  assert.deepEqual(completionRoute.route.methods, { post: true });
  assert.equal(completionRoute.route.stack.length, 2);
  assert.equal(
    completionRoute.route.stack[0].handle.name,
    'platformBootstrapRateLimit'
  );
});

test('throttles repeated platform bootstrap requests per client and expires the window', () => {
  let currentTime = 1000;
  const rateLimit = createPlatformBootstrapRateLimit({
    maxAttempts: 2,
    windowMs: 100,
    maxTrackedClients: 2,
    now: () => currentTime,
  });
  const requestFrom = (ip) => {
    let nextCalls = 0;
    const res = response();
    rateLimit({ ip }, res, () => {
      nextCalls += 1;
    });
    return { nextCalls, res };
  };

  assert.equal(requestFrom('192.0.2.1').nextCalls, 1);
  assert.equal(requestFrom('192.0.2.1').nextCalls, 1);
  assert.equal(requestFrom('192.0.2.1').res.statusCode, 429);
  assert.equal(requestFrom('192.0.2.2').nextCalls, 1);

  currentTime += 101;
  assert.equal(requestFrom('192.0.2.1').nextCalls, 1);
});
