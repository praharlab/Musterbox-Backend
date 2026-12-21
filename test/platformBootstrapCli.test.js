const test = require('node:test');
const assert = require('node:assert/strict');
const { EventEmitter } = require('node:events');
const {
  BOOTSTRAP_KEY,
  TARGET_DATABASE,
  bootstrapPlatformSuperAdmin,
  parseArguments,
  promptPassword,
  runCli,
} = require('../scripts/bootstrap-platform-super-admin');

function validInput(overrides = {}) {
  return {
    database: TARGET_DATABASE,
    'company-name': 'Musterbox Platform',
    'company-address': 'Platform administration',
    'first-name': 'Platform Admin',
    'user-number': '1000000000',
    'expected-host': 'localhost',
    'expected-port': 5432,
    email: 'admin@example.test',
    ...overrides,
  };
}

function validArguments() {
  return [
    '--database',
    TARGET_DATABASE,
    '--company-name',
    'Musterbox Platform',
    '--company-address',
    'Platform administration',
    '--first-name',
    'Platform Admin',
    '--user-number',
    '1000000000',
    '--expected-host',
    'localhost',
    '--expected-port',
    '5432',
  ];
}

function createHarness({
  marker = null,
  existingAdmin = null,
  existingUserNumber = null,
  failUserCreate = false,
  commitFailureMode = null,
  actualDatabase = TARGET_DATABASE,
  actualServerAddress = '127.0.0.1',
  actualServerPort = 5432,
} = {}) {
  const events = [];
  const state = {
    marker,
    company: null,
    user: null,
    passwordHash: null,
  };
  const transaction = {
    finished: null,
    async commit() {
      events.push('transaction.commit');
      if (commitFailureMode === 'after-finished') {
        this.finished = 'commit';
      }
      if (commitFailureMode) {
        throw new Error('simulated transaction commit failure');
      }
      this.finished = 'commit';
    },
    async rollback() {
      events.push('transaction.rollback');
      state.company = null;
      state.user = null;
      state.marker = marker;
      state.passwordHash = null;
      this.finished = 'rollback';
    },
  };

  const dependencies = {
    QueryTypes: { SELECT: Symbol('SELECT') },
    sequelize: {
      config: {
        database: TARGET_DATABASE,
        host: 'localhost',
        port: 5432,
      },
      options: { logging: console.log },
      async authenticate() {
        events.push('authenticate');
      },
      async close() {
        events.push('close');
      },
      async transaction() {
        events.push('transaction.begin');
        return transaction;
      },
      async query(sql, options = {}) {
        const query = sql.trim();
        if (query.startsWith('LOCK TABLE')) {
          events.push('table.lock');
          return [];
        }
        if (query.includes('current_database()')) {
          events.push('server.verify');
          return [
            {
              databaseName: actualDatabase,
              serverAddress: actualServerAddress,
              serverPort: actualServerPort,
            },
          ];
        }
        if (query.startsWith('SELECT "bootstrapKey"')) {
          events.push('marker.read');
          return state.marker ? [state.marker] : [];
        }
        if (
          query.startsWith(
            'INSERT INTO public."platformBootstrapCompletions"'
          )
        ) {
          events.push('marker.insert');
          assert.ok(state.company, 'Company must exist before marker insertion');
          assert.ok(state.user, 'User must exist before marker insertion');
          assert.equal(
            String(state.company.createBy),
            String(state.user.userMasterID)
          );
          assert.equal(
            String(state.user.companyMasterId),
            String(state.company.companyMasterID)
          );
          state.marker = { ...options.replacements };
          return [];
        }
        if (query.startsWith('SELECT "bootstrapKey", "companyMasterID"')) {
          events.push('marker.verify');
          return state.marker ? [state.marker] : [];
        }
        throw new Error(`Unexpected query in test: ${query}`);
      },
    },
    CompanyMaster: {
      async create(values) {
        events.push('company.create');
        state.company = {
          ...values,
          companyMasterID: 41,
        };
        return {
          companyMasterID: 41,
          async update(valuesToUpdate) {
            events.push('company.update');
            Object.assign(state.company, valuesToUpdate);
          },
        };
      },
      async findOne({ where }) {
        events.push('company.verify');
        return state.company &&
          String(state.company.companyMasterID) ===
            String(where.companyMasterID)
          ? { ...state.company }
          : null;
      },
    },
    UserMaster: {
      async findOne({ where }) {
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
      async create(values) {
        events.push('user.create');
        if (failUserCreate) {
          throw new Error('simulated user insert failure');
        }
        state.passwordHash = values.password;
        state.user = {
          ...values,
          userMasterID: 77,
        };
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
    lookupHost: async () => [{ address: '127.0.0.1', family: 4 }],
  };

  return { dependencies, events, state, transaction };
}

function bootstrap(harness, overrides = {}) {
  return bootstrapPlatformSuperAdmin({
    input: validInput(),
    password: 'Never-log-this-password-123',
    dependencies: harness.dependencies,
    nodeEnvironment: 'test',
    ...overrides,
  });
}

test('requires the exact explicit disposable database and rejects password arguments', () => {
  assert.throws(
    () => parseArguments(['--database', 'postgres']),
    /must be exactly musterbox_phase4_disposable/
  );
  assert.throws(
    () =>
      parseArguments([
        '--database',
        TARGET_DATABASE,
        '--password',
        'not-allowed',
      ]),
    /hidden interactive prompt/
  );
  assert.throws(
    () =>
      parseArguments([
        '--database',
        TARGET_DATABASE,
        'positional-password-should-not-be-echoed',
      ]),
    (error) =>
      !error.message.includes('positional-password-should-not-be-echoed')
  );
  assert.throws(
    () =>
      parseArguments([
        '--database',
        TARGET_DATABASE,
        '--password=must-not-be-echoed',
      ]),
    (error) => !error.message.includes('must-not-be-echoed')
  );
});

test('refuses a mismatched configured database before connecting', async () => {
  const harness = createHarness();
  harness.dependencies.sequelize.config.database = 'postgres';

  await assert.rejects(
    runCli(validArguments(), {
      dependencies: harness.dependencies,
      nodeEnvironment: 'test',
    }),
    /not configured for musterbox_phase4_disposable/
  );
  assert.equal(harness.events.includes('authenticate'), false);
});

test('refuses a mismatched configured PostgreSQL host before connecting', async () => {
  const harness = createHarness();
  harness.dependencies.sequelize.config.host = 'other-db.example.test';

  await assert.rejects(
    runCli(validArguments(), {
      dependencies: harness.dependencies,
      nodeEnvironment: 'test',
    }),
    /host and port do not match Sequelize configuration/
  );
  assert.equal(harness.events.includes('authenticate'), false);
});

test('refuses a mismatched configured PostgreSQL port before connecting', async () => {
  const harness = createHarness();
  harness.dependencies.sequelize.config.port = 5433;

  await assert.rejects(
    runCli(validArguments(), {
      dependencies: harness.dependencies,
      nodeEnvironment: 'test',
    }),
    /host and port do not match Sequelize configuration/
  );
  assert.equal(harness.events.includes('authenticate'), false);
});

test('refuses production execution before connecting', async () => {
  const harness = createHarness();

  await assert.rejects(
    runCli(validArguments(), {
      dependencies: harness.dependencies,
      nodeEnvironment: 'production',
    }),
    /production environment/
  );
  assert.equal(harness.events.includes('authenticate'), false);
});

test('refuses a connection whose database identity is not the approved target', async () => {
  const harness = createHarness({ actualDatabase: 'postgres' });

  await assert.rejects(
    runCli(validArguments(), {
      dependencies: harness.dependencies,
      nodeEnvironment: 'test',
    }),
    /server identity did not match the expected disposable target/
  );
  assert.equal(harness.events.includes('transaction.begin'), false);
  assert.ok(harness.events.includes('close'));
});

test('refuses a connected PostgreSQL server with a mismatched host address', async () => {
  const harness = createHarness({ actualServerAddress: '192.0.2.10' });

  await assert.rejects(
    runCli(validArguments(), {
      dependencies: harness.dependencies,
      nodeEnvironment: 'test',
    }),
    /server identity did not match the expected disposable target/
  );
  assert.equal(harness.events.includes('transaction.begin'), false);
  assert.ok(harness.events.includes('close'));
});

test('accepts a connected PostgreSQL server address with a valid CIDR prefix', async () => {
  const harness = createHarness({ actualServerAddress: '127.0.0.1/32' });
  harness.dependencies.promptPassword = async () => 'matched-test-password';

  const result = await runCli(validArguments(), {
    dependencies: harness.dependencies,
    nodeEnvironment: 'test',
  });

  assert.deepEqual(result, { companyMasterID: 41, userMasterID: 77 });
  assert.equal(harness.transaction.finished, 'commit');
});

test('rejects a connected PostgreSQL server address with an invalid CIDR prefix', async () => {
  const harness = createHarness({ actualServerAddress: '127.0.0.1/33' });

  await assert.rejects(
    runCli(validArguments(), {
      dependencies: harness.dependencies,
      nodeEnvironment: 'test',
    }),
    /server identity did not match the expected disposable target/
  );
  assert.equal(harness.events.includes('transaction.begin'), false);
  assert.ok(harness.events.includes('close'));
});

test('refuses a connected PostgreSQL server with a mismatched port', async () => {
  const harness = createHarness({ actualServerPort: 5433 });

  await assert.rejects(
    runCli(validArguments(), {
      dependencies: harness.dependencies,
      nodeEnvironment: 'test',
    }),
    /server identity did not match the expected disposable target/
  );
  assert.equal(harness.events.includes('transaction.begin'), false);
  assert.ok(harness.events.includes('close'));
});

test('refuses to proceed when PostgreSQL server identity is unavailable', async () => {
  const harness = createHarness({
    actualServerAddress: null,
    actualServerPort: null,
  });

  await assert.rejects(
    runCli(validArguments(), {
      dependencies: harness.dependencies,
      nodeEnvironment: 'test',
    }),
    /server identity did not match the expected disposable target/
  );
  assert.equal(harness.events.includes('transaction.begin'), false);
  assert.ok(harness.events.includes('close'));
});

test('refuses to connect when the expected PostgreSQL host cannot be resolved', async () => {
  const harness = createHarness();
  harness.dependencies.lookupHost = async () => [];

  await assert.rejects(
    runCli(validArguments(), {
      dependencies: harness.dependencies,
      nodeEnvironment: 'test',
    }),
    /host identity could not be verified/
  );
  assert.equal(harness.events.includes('authenticate'), false);
  assert.equal(harness.events.includes('transaction.begin'), false);
  assert.ok(harness.events.includes('close'));
});

test('proceeds only when the connected PostgreSQL host and port match expectations', async () => {
  const harness = createHarness();
  harness.dependencies.promptPassword = async () => 'matched-test-password';

  const result = await runCli(validArguments(), {
    dependencies: harness.dependencies,
    nodeEnvironment: 'test',
  });

  assert.deepEqual(result, { companyMasterID: 41, userMasterID: 77 });
  assert.ok(
    harness.events.filter((event) => event === 'server.verify').length >= 2
  );
  assert.equal(harness.transaction.finished, 'commit');
});

test('successful bootstrap hashes the password and inserts marker after verified rows', async () => {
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
  assert.ok(
    harness.events.indexOf('marker.insert') >
      harness.events.indexOf('company.verify')
  );
  assert.ok(
    harness.events.indexOf('marker.insert') >
      harness.events.indexOf('user.verify')
  );
  assert.equal(harness.transaction.finished, 'commit');
});

test('refuses a second bootstrap when a marker already exists', async () => {
  const harness = createHarness({
    marker: {
      bootstrapKey: BOOTSTRAP_KEY,
      companyMasterID: 1,
      userMasterID: 2,
    },
  });

  await assert.rejects(bootstrap(harness), /already been completed/);
  assert.equal(harness.events.includes('company.create'), false);
  assert.equal(harness.transaction.finished, 'rollback');
});

test('refuses to create another admin=2 user', async () => {
  const harness = createHarness({
    existingAdmin: { userMasterID: 9, admin: 2 },
  });

  await assert.rejects(bootstrap(harness), /existing admin=2 user/);
  assert.equal(harness.events.includes('company.create'), false);
  assert.equal(harness.transaction.finished, 'rollback');
});

test('refuses a duplicate userNumber', async () => {
  const harness = createHarness({
    existingUserNumber: { userMasterID: 9, userNumber: '1000000000' },
  });

  await assert.rejects(bootstrap(harness), /userNumber already exists/);
  assert.equal(harness.events.includes('company.create'), false);
  assert.equal(harness.transaction.finished, 'rollback');
});

test('rolls back company creation when user creation fails', async () => {
  const harness = createHarness({ failUserCreate: true });

  await assert.rejects(bootstrap(harness), /simulated user insert failure/);
  assert.equal(harness.state.company, null);
  assert.equal(harness.state.marker, null);
  assert.equal(harness.transaction.finished, 'rollback');
});

test('reports uncertain commit outcome and attempts rollback when commit is unfinished', async () => {
  const harness = createHarness({ commitFailureMode: 'before-finished' });

  await assert.rejects(
    bootstrap(harness),
    /commit outcome is uncertain.*verify the bootstrap marker and its company\/user records before retrying/i
  );
  assert.ok(harness.events.includes('transaction.rollback'));
  assert.equal(harness.transaction.finished, 'rollback');
  assert.equal(harness.state.company, null);
  assert.equal(harness.state.user, null);
  assert.equal(harness.state.marker, null);
});

test('does not attempt rollback when a failed commit has already finished the transaction', async () => {
  const harness = createHarness({ commitFailureMode: 'after-finished' });

  await assert.rejects(
    bootstrap(harness),
    /commit outcome is uncertain.*verify the bootstrap marker and its company\/user records before retrying/i
  );
  assert.ok(harness.events.includes('transaction.commit'));
  assert.equal(harness.events.includes('transaction.rollback'), false);
  assert.equal(harness.transaction.finished, 'commit');
  assert.ok(harness.state.company);
  assert.ok(harness.state.user);
  assert.ok(harness.state.marker);
});

test('CLI output contains IDs but never the password or its hash', async () => {
  const harness = createHarness();
  const password = 'Never-log-this-password-456';
  harness.dependencies.promptPassword = async (prompt, stdin, stdout) => {
    stdout.write(prompt);
    return password;
  };
  let output = '';

  await runCli(validArguments(), {
    dependencies: harness.dependencies,
    io: {
      stdin: {},
      stdout: {
        write(value) {
          output += value;
        },
      },
    },
    nodeEnvironment: 'test',
  });

  assert.equal(harness.state.passwordHash, `hash:test-salt:${password}`);
  assert.doesNotMatch(output, new RegExp(password));
  assert.doesNotMatch(output, /hash:test-salt/);
  assert.match(output, /companyMasterID=41, userMasterID=77/);
  assert.equal(harness.dependencies.sequelize.options.logging, false);
  assert.ok(harness.events.includes('close'));
});

test('hidden password prompt does not echo typed characters', async () => {
  const input = new EventEmitter();
  input.isTTY = true;
  input.isRaw = false;
  input.setRawMode = (mode) => {
    input.isRaw = mode;
  };
  input.setEncoding = () => {};
  input.resume = () => {};
  input.pause = () => {};
  let output = '';
  const passwordPrompt = promptPassword('Password: ', input, {
    write(value) {
      output += value;
    },
  });

  input.emit('data', 'secret-value');
  input.emit('data', '\r');

  assert.equal(await passwordPrompt, 'secret-value');
  assert.equal(output, 'Password: \n');
  assert.equal(input.isRaw, false);
});
