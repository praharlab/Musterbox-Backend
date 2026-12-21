'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const {
  BOOTSTRAP_KEY,
  PlatformBootstrapError,
  bootstrapPlatformSuperAdmin,
} = require('../services/platformBootstrap.service');

const validInput = {
  'company-name': 'Musterbox Platform',
  'company-address': 'Platform administration',
  'first-name': 'Platform Admin',
  'user-number': '1000000000',
  email: 'admin@example.test',
};

function createHarness({
  marker = null,
  existingAdmin = null,
  existingUserNumber = null,
  failUserCreate = false,
  commitFailureMode = null,
  markerSchemaUnavailable = false,
} = {}) {
  const events = [];
  const state = {
    marker,
    company: null,
    user: null,
    passwordHash: null,
  };
  let lockTail = Promise.resolve();
  const releaseByTransaction = new Map();
  const snapshotByTransaction = new WeakMap();

  function releaseLock(transaction) {
    const release = releaseByTransaction.get(transaction);
    if (release) {
      releaseByTransaction.delete(transaction);
      release();
    }
  }

  const dependencies = {
    QueryTypes: { SELECT: Symbol('SELECT') },
    sequelize: {
      options: { logging: console.log },
      async transaction(options) {
        events.push('transaction.begin');
        assert.equal(options.logging, false);
        return {
          finished: null,
          async commit() {
            events.push('transaction.commit');
            if (commitFailureMode === 'after-finished') {
              this.finished = 'commit';
            }
            if (commitFailureMode) {
              releaseLock(this);
              throw new Error('simulated commit failure');
            }
            this.finished = 'commit';
            releaseLock(this);
          },
          async rollback() {
            events.push('transaction.rollback');
            const snapshot = snapshotByTransaction.get(this);
            if (snapshot) {
              Object.assign(state, snapshot);
            }
            this.finished = 'rollback';
            releaseLock(this);
          },
        };
      },
      async query(sql, options = {}) {
        assert.equal(options.logging, false);
        const query = sql.trim();
        if (query.startsWith('LOCK TABLE')) {
          events.push('table.lock');
          if (markerSchemaUnavailable) {
            const error = new Error('relation unavailable');
            error.parent = { code: '42P01' };
            throw error;
          }
          const previousLock = lockTail;
          let release;
          lockTail = new Promise((resolve) => {
            release = resolve;
          });
          await previousLock;
          snapshotByTransaction.set(options.transaction, { ...state });
          releaseByTransaction.set(options.transaction, release);
          return [];
        }
        if (query.startsWith('SELECT "bootstrapKey"')) {
          events.push('marker.read');
          if (markerSchemaUnavailable) {
            const error = new Error('relation unavailable');
            error.code = '42P01';
            throw error;
          }
          return state.marker ? [state.marker] : [];
        }
        if (
          query.startsWith(
            'INSERT INTO public."platformBootstrapCompletions"'
          )
        ) {
          events.push('marker.insert');
          state.marker = { ...options.replacements };
          return [];
        }
        if (
          query.startsWith(
            'SELECT "bootstrapKey", "companyMasterID", "userMasterID"'
          )
        ) {
          events.push('marker.verify');
          return state.marker ? [state.marker] : [];
        }
        throw new Error('Unexpected mocked bootstrap query');
      },
    },
    CompanyMaster: {
      async create(values, options) {
        events.push('company.create');
        assert.ok(options.transaction);
        assert.equal(options.logging, false);
        state.company = {
          ...values,
          companyMasterID: 41,
        };
        return {
          companyMasterID: 41,
          async update(updateValues, updateOptions) {
            events.push('company.update');
            assert.ok(updateOptions.transaction);
            assert.equal(updateOptions.logging, false);
            Object.assign(state.company, updateValues);
          },
        };
      },
      async findOne({ where, transaction, logging }) {
        events.push('company.verify');
        assert.ok(transaction);
        assert.equal(logging, false);
        return state.company &&
          String(state.company.companyMasterID) ===
            String(where.companyMasterID)
          ? { ...state.company }
          : null;
      },
    },
    UserMaster: {
      async findOne({ where, transaction, logging }) {
        assert.ok(transaction);
        assert.equal(logging, false);
        if (Object.prototype.hasOwnProperty.call(where, 'admin')) {
          events.push('admin.preflight');
          return existingAdmin;
        }
        if (Object.prototype.hasOwnProperty.call(where, 'userNumber')) {
          events.push('user-number.preflight');
          return existingUserNumber;
        }
        events.push('user.verify');
        return state.user &&
          String(state.user.userMasterID) === String(where.userMasterID)
          ? { ...state.user }
          : null;
      },
      async create(values, options) {
        events.push('user.create');
        assert.ok(options.transaction);
        assert.equal(options.logging, false);
        if (failUserCreate) {
          throw new Error('simulated user insert failure');
        }
        state.passwordHash = values.password;
        state.user = { ...values, userMasterID: 77 };
        return { ...state.user };
      },
    },
    bcrypt: {
      async genSalt(rounds) {
        events.push(`bcrypt.salt:${rounds}`);
        return 'test-salt';
      },
      hashSync(password, salt) {
        events.push('bcrypt.hash');
        return `hash:${salt}:${password}`;
      },
    },
  };

  return { dependencies, events, state };
}

function bootstrap(harness, overrides = {}) {
  return bootstrapPlatformSuperAdmin({
    input: validInput,
    password: 'Never-log-this-password-123',
    dependencies: harness.dependencies,
    ...overrides,
  });
}

test('creates the company, admin and marker atomically with verified ownership', async () => {
  const harness = createHarness();

  const result = await bootstrap(harness);

  assert.deepEqual(result, { companyMasterID: 41, userMasterID: 77 });
  assert.equal(harness.state.company.createBy, 77);
  assert.equal(harness.state.user.companyMasterId, 41);
  assert.equal(harness.state.user.admin, 2);
  assert.equal(
    harness.state.passwordHash,
    'hash:test-salt:Never-log-this-password-123'
  );
  assert.deepEqual(harness.state.marker, {
    bootstrapKey: BOOTSTRAP_KEY,
    companyMasterID: 41,
    userMasterID: 77,
  });
  assert.equal(harness.events.includes('table.lock'), true);
  assert.ok(
    harness.events.indexOf('marker.insert') >
      harness.events.indexOf('company.verify')
  );
  assert.ok(
    harness.events.indexOf('marker.insert') >
      harness.events.indexOf('user.verify')
  );
  assert.equal(harness.events[harness.events.length - 1], 'transaction.commit');
  assert.equal(harness.dependencies.sequelize.options.logging, console.log);
});

test('refuses a second bootstrap when a completion marker exists', async () => {
  const harness = createHarness({
    marker: {
      bootstrapKey: BOOTSTRAP_KEY,
      companyMasterID: 1,
      userMasterID: 2,
    },
  });

  await assert.rejects(bootstrap(harness), {
    code: 'ALREADY_COMPLETED',
  });
  assert.equal(harness.events.includes('company.create'), false);
  assert.ok(harness.events.includes('transaction.rollback'));
});

test('refuses to create another admin=2 user', async () => {
  const harness = createHarness({
    existingAdmin: { userMasterID: 9, admin: 2 },
  });

  await assert.rejects(bootstrap(harness), {
    code: 'PLATFORM_ADMIN_EXISTS',
  });
  assert.equal(harness.events.includes('company.create'), false);
  assert.ok(harness.events.includes('transaction.rollback'));
});

test('fails closed and rolls back when the marker schema is unavailable', async () => {
  const harness = createHarness({ markerSchemaUnavailable: true });

  await assert.rejects(bootstrap(harness), {
    code: 'BOOTSTRAP_SCHEMA_UNAVAILABLE',
  });
  assert.equal(harness.events.includes('company.create'), false);
  assert.ok(harness.events.includes('transaction.rollback'));
});

test('rolls back all created rows when user creation fails', async () => {
  const harness = createHarness({ failUserCreate: true });

  await assert.rejects(bootstrap(harness), /simulated user insert failure/);
  assert.equal(harness.state.company, null);
  assert.equal(harness.state.user, null);
  assert.equal(harness.state.marker, null);
  assert.equal(harness.state.passwordHash, null);
  assert.ok(harness.events.includes('transaction.rollback'));
});

test('reports uncertain commit and rolls back only an unfinished transaction', async () => {
  const harness = createHarness({ commitFailureMode: 'before-finished' });

  await assert.rejects(
    bootstrap(harness),
    (error) =>
      error.code === 'COMMIT_UNCERTAIN' &&
      /verify the bootstrap marker and its company\/user records before retrying/i.test(
        error.message
      )
  );
  assert.ok(harness.events.includes('transaction.rollback'));
  assert.equal(harness.state.company, null);
  assert.equal(harness.state.user, null);
  assert.equal(harness.state.marker, null);
});

test('does not attempt rollback after a failed commit finishes the transaction', async () => {
  const harness = createHarness({ commitFailureMode: 'after-finished' });

  await assert.rejects(bootstrap(harness), {
    code: 'COMMIT_UNCERTAIN',
  });
  assert.equal(harness.events.includes('transaction.rollback'), false);
  assert.ok(harness.state.company);
  assert.ok(harness.state.user);
  assert.ok(harness.state.marker);
});

test('serializes concurrent requests so only one bootstrap can succeed', async () => {
  const harness = createHarness();
  const results = await Promise.allSettled([
    bootstrap(harness),
    bootstrap(harness),
  ]);

  assert.equal(results.filter((result) => result.status === 'fulfilled').length, 1);
  assert.equal(results.filter((result) => result.status === 'rejected').length, 1);
  const rejected = results.find((result) => result.status === 'rejected');
  assert.ok(
    rejected.reason instanceof PlatformBootstrapError ||
      rejected.reason.code === 'ALREADY_COMPLETED'
  );
  assert.equal(harness.events.filter((event) => event === 'company.create').length, 1);
  assert.equal(harness.events.filter((event) => event === 'marker.insert').length, 1);
});
