const test = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const {
  getAuthorizedBiometricIntegration,
  validateSerialAgainstIntegration,
  trustedAuditIdentity,
  controlledUpstreamError,
  runMssqlTransaction,
  getUpstreamTimeoutMs,
  UPSTREAM_TIMEOUT_MAX_MS,
  isBiometricTestingEnabled,
  insertMssqlPunchOnce,
} = require('../utils/biometricSecurity');
const {
  writeTempAndFinalize,
  writeTpMirrorImage,
} = require('../utils/base64Topng');

function req(overrides = {}) {
  return {
    body: {},
    headers: {},
    ip: '127.0.0.1',
    userDetails: {
      admin: 3,
      companyMasterId: 100,
      userMasterId: 55,
    },
    ...overrides,
  };
}

test('normal user cannot invoke biometric admin synchronization', async () => {
  await assert.rejects(
    getAuthorizedBiometricIntegration(
      req({ userDetails: { admin: 1, companyMasterId: 100, userMasterId: 55 } }),
      { findOne: async () => null },
      {}
    ),
    (error) => error.statusCode === 403
  );
});

test('Platform Super Admin cannot invoke customer biometric synchronization', async () => {
  await assert.rejects(
    getAuthorizedBiometricIntegration(
      req({ userDetails: { admin: 2, companyMasterId: 100, userMasterId: 55 } }),
      { findOne: async () => null },
      {}
    ),
    (error) => error.statusCode === 403
  );
});

test('admin cannot synchronize another company integration', async () => {
  const integration = {
    findOne: async ({ where }) =>
      where.companyMasterID === 100 && where.biometricIntegrationID === 9
        ? null
        : null,
  };
  await assert.rejects(
    getAuthorizedBiometricIntegration(
      req(),
      integration,
      { biometricIntegrationID: 9, companyMasterID: 200 }
    ),
    (error) => error.statusCode === 404
  );
});

test('body company ID cannot override authenticated company identity', async () => {
  let receivedWhere;
  await getAuthorizedBiometricIntegration(
    req(),
    {
      findOne: async ({ where }) => {
        receivedWhere = where;
        return { biometricIntegrationID: 1, companyMasterID: 100, status: 1 };
      },
    },
    { companyMasterID: 200 }
  );
  assert.equal(receivedWhere.companyMasterID, 100);
  assert.equal(receivedWhere.status, 1);
});

test('device serial must belong to active authorized integration', () => {
  const integration = {
    status: 1,
    biometricSerialNo: ['SERIAL-A'],
  };
  assert.doesNotThrow(() =>
    validateSerialAgainstIntegration(integration, 'SERIAL-A')
  );
  assert.throws(
    () => validateSerialAgainstIntegration(integration, 'SERIAL-B'),
    (error) => error.statusCode === 403
  );
});

test('audit identity cannot be spoofed through request fields', () => {
  const request = req({
    body: {
      createBy: 999,
      createByIp: '203.0.113.9',
      companyMasterID: 999,
    },
  });
  const audit = trustedAuditIdentity(request);
  assert.deepEqual(audit, { userMasterId: 55, createByIp: '127.0.0.1' });
});

test('pending synchronization enforces identical tenant restrictions', async () => {
  let receivedWhere;
  await getAuthorizedBiometricIntegration(
    req(),
    {
      findOne: async ({ where }) => {
        receivedWhere = where;
        return { biometricIntegrationID: 4, companyMasterID: 100, status: 1 };
      },
    },
    { companyMasterID: 500, biometricIntegrationID: 4 }
  );
  assert.equal(receivedWhere.companyMasterID, 100);
  assert.equal(receivedWhere.biometricIntegrationID, 4);
});

test('biometric testing endpoint is restricted to development and test', () => {
  assert.equal(isBiometricTestingEnabled('development'), true);
  assert.equal(isBiometricTestingEnabled('test'), true);
  assert.equal(isBiometricTestingEnabled('production'), false);
  assert.equal(isBiometricTestingEnabled(undefined), false);
  assert.equal(isBiometricTestingEnabled(''), false);
  assert.equal(isBiometricTestingEnabled('staging'), false);
  assert.equal(isBiometricTestingEnabled('Production'), false);
});

test('biometric SQL query values remain parameterized', () => {
  const source = fs.readFileSync(
    path.join(__dirname, '..', 'controllers', 'biometric.controller.js'),
    'utf8'
  );
  assert.match(source, /@serialNo/);
  assert.match(source, /@fromDate/);
  assert.match(source, /@toDate/);
  assert.match(source, /@biometricLogId/);
  assert.doesNotMatch(source, /Serialnumber in\('\s*\+/);
});

test('transaction failure triggers rollback and closes pool', async () => {
  let began = false;
  let rolledBack = false;
  let closed = false;
  const pool = { close: async () => { closed = true; } };
  const sqlModule = {
    connect: async () => pool,
    Transaction: function () {
      this.begin = async () => { began = true; };
      this.commit = async () => assert.fail('failed work must not commit');
      this.rollback = async () => { rolledBack = true; };
    },
  };

  await assert.rejects(
    runMssqlTransaction(sqlModule, {}, async () => {
      throw new Error('insert failed');
    }),
    /insert failed/
  );
  assert.equal(began, true);
  assert.equal(rolledBack, true);
  assert.equal(closed, true);
});

test('upstream timeout produces a controlled failure', () => {
  const error = controlledUpstreamError({ code: 'ECONNABORTED' });
  assert.equal(error.statusCode, 504);
  assert.doesNotMatch(error.message, /password|credential|authorization/i);
});

test('failed tpMirror write does not leave a completed partial file', async () => {
  const directory = fs.mkdtempSync(path.join(os.tmpdir(), 'tpmirror-'));
  const finalName = 'missing/completed.png';
  await assert.rejects(
    writeTempAndFinalize(directory, Buffer.alloc(0), finalName)
  );
  assert.equal(fs.existsSync(path.join(directory, finalName)), false);
  const tempFiles = fs
    .readdirSync(directory)
    .filter((name) => name.includes('.tmp'));
  assert.deepEqual(tempFiles, []);
  fs.rmSync(directory, { recursive: true, force: true });
});

test('upstream timeout configuration is bounded', () => {
  const previous = process.env.HTTP_UPSTREAM_TIMEOUT_MS;
  try {
    delete process.env.HTTP_UPSTREAM_TIMEOUT_MS;
    assert.equal(getUpstreamTimeoutMs(), 30000);
    process.env.HTTP_UPSTREAM_TIMEOUT_MS = '45000';
    assert.equal(getUpstreamTimeoutMs(), 45000);
    for (const invalid of ['0', '-1', 'abc', 'NaN', 'Infinity', '120001']) {
      process.env.HTTP_UPSTREAM_TIMEOUT_MS = invalid;
      assert.equal(getUpstreamTimeoutMs(), 30000);
    }
    process.env.HTTP_UPSTREAM_TIMEOUT_MS = String(UPSTREAM_TIMEOUT_MAX_MS);
    assert.equal(getUpstreamTimeoutMs(), UPSTREAM_TIMEOUT_MAX_MS);
  } finally {
    if (previous === undefined) {
      delete process.env.HTTP_UPSTREAM_TIMEOUT_MS;
    } else {
      process.env.HTTP_UPSTREAM_TIMEOUT_MS = previous;
    }
  }
});

test('tpMirror write succeeds and rejects oversized Base64 before allocation', async () => {
  const png = Buffer.from([
    0x89, 0x50, 0x4e, 0x47, 0x0d, 0x0a, 0x1a, 0x0a,
  ]);
  const dataUrl = `data:image/png;base64,${png.toString('base64')}`;
  const fileName = await writeTpMirrorImage(dataUrl);
  const privatePath = path.join(
    __dirname,
    '..',
    'private_uploads',
    'tpMirror',
    fileName
  );
  assert.equal(fs.existsSync(privatePath), true);
  assert.equal(fs.statSync(privatePath).isFile(), true);
  fs.unlinkSync(privatePath);

  const oversizedEncoded = 'A'.repeat((10 * 1024 * 1024 * 4) / 3 + 5);
  await assert.rejects(
    writeTpMirrorImage(`data:image/png;base64,${oversizedEncoded}`),
    (error) => error.statusCode === 400
  );
});

test('tpMirror failed write and failed finalization clean temporary files', async () => {
  const directory = fs.mkdtempSync(path.join(os.tmpdir(), 'tpmirror-finalize-'));
  await assert.rejects(
    writeTempAndFinalize(directory, Buffer.alloc(1), 'missing/completed.png')
  );
  fs.rmSync(directory, { recursive: true, force: true });

  const png = Buffer.from([
    0x89, 0x50, 0x4e, 0x47, 0x0d, 0x0a, 0x1a, 0x0a,
  ]);
  const dataUrl = `data:image/png;base64,${png.toString('base64')}`;
  const originalLink = fs.promises.link;
  fs.promises.link = async () => {
    const error = new Error('simulated finalization failure');
    error.code = 'EIO';
    throw error;
  };
  try {
    await assert.rejects(
      writeTpMirrorImage(dataUrl),
      /simulated finalization failure/
    );
  } finally {
    fs.promises.link = originalLink;
  }
  const tempFiles = fs
    .readdirSync(path.join(__dirname, '..', 'private_uploads', 'tpMirror'))
    .filter((name) => name.endsWith('.tmp'));
  assert.deepEqual(tempFiles, []);
});

test('existing tpMirror destination is not overwritten and concurrent finalization collides safely', async () => {
  const directory = fs.mkdtempSync(path.join(os.tmpdir(), 'tpmirror-collision-'));
  const existingPath = path.join(directory, 'existing.png');
  fs.writeFileSync(existingPath, Buffer.from('original'), { mode: 0o600 });

  await assert.rejects(
    writeTempAndFinalize(directory, Buffer.from('replacement'), 'existing.png'),
    (error) => error.code === 'EEXIST'
  );
  assert.equal(fs.readFileSync(existingPath, 'utf8'), 'original');

  const simultaneous = await Promise.allSettled([
    writeTempAndFinalize(directory, Buffer.from('one'), 'concurrent.png'),
    writeTempAndFinalize(directory, Buffer.from('two'), 'concurrent.png'),
  ]);
  assert.equal(simultaneous.filter((result) => result.status === 'fulfilled').length, 1);
  assert.equal(simultaneous.filter((result) => result.status === 'rejected').length, 1);
  fs.rmSync(directory, { recursive: true, force: true });
});

test('concurrent duplicate punch attempts are deduplicated by the real insert helper', async () => {
  const inserted = new Set();
  const sqlModule = {
    VarChar: () => 'varchar',
  };
  const transaction = {
    request: () => {
      const inputs = {};
      return {
        input(name, type, value) {
          inputs[name] = value;
          return this;
        },
        async query() {
          await new Promise((resolve) => setImmediate(resolve));
          const key = `${inputs.employeeCode}|${inputs.logdatetime}`;
          if (inserted.has(key)) {
            return { duplicate: true };
          }
          inserted.add(key);
          return { duplicate: false };
        },
      };
    },
  };

  const punch = {
    employeeCode: 'EMP-12',
    logdate: '2026-09-05',
    logtime: '08:30:00',
    logdatetime: '2026-09-05T08:30:00',
  };
  const results = await Promise.all([
    insertMssqlPunchOnce(
      transaction,
      sqlModule,
      'DynamicAutoloomsPunchLog',
      punch,
      'dynamic1',
      'IN'
    ),
    insertMssqlPunchOnce(
      transaction,
      sqlModule,
      'DynamicAutoloomsPunchLog',
      punch,
      'dynamic1',
      'IN'
    ),
  ]);
  assert.equal(inserted.size, 1);
  assert.equal(results.length, 2);
});
