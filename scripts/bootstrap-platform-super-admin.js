const dns = require('node:dns/promises');
const net = require('node:net');
const { domainToASCII } = require('node:url');
const {
  BOOTSTRAP_KEY,
  bootstrapPlatformSuperAdmin: createPlatformSuperAdmin,
  validatePassword,
} = require('../services/platformBootstrap.service');

const TARGET_DATABASE = 'musterbox_phase4_disposable';

const REQUIRED_ARGUMENTS = [
  'database',
  'company-name',
  'company-address',
  'first-name',
  'user-number',
  'expected-host',
  'expected-port',
];

function normalizeHost(host) {
  if (typeof host !== 'string' || !host.trim()) {
    throw new Error('Expected PostgreSQL host must be a hostname or IP address');
  }

  const trimmedHost = host.trim();
  if (net.isIP(trimmedHost)) {
    return trimmedHost.toLowerCase();
  }

  const asciiHost = domainToASCII(trimmedHost.replace(/\.$/, ''));
  if (
    !asciiHost ||
    asciiHost.length > 253 ||
    asciiHost.split('.').some(
      (label) =>
        !label ||
        label.length > 63 ||
        !/^[a-z0-9](?:[a-z0-9-]*[a-z0-9])?$/i.test(label)
    )
  ) {
    throw new Error('Expected PostgreSQL host must be a hostname or IP address');
  }

  return asciiHost.toLowerCase();
}

function validateInput(input) {
  const validated = { ...input };
  for (const field of [
    'company-name',
    'company-address',
    'first-name',
    'user-number',
  ]) {
    if (typeof validated[field] !== 'string' || !validated[field].trim()) {
      throw new Error(`Missing required input: --${field}`);
    }
    validated[field] = validated[field].trim();
    if (validated[field].length > 255) {
      throw new Error(`Input --${field} exceeds 255 characters`);
    }
  }

  if (
    validated.email !== undefined &&
    validated.email !== null &&
    validated.email !== '' &&
    (typeof validated.email !== 'string' || validated.email.length > 255)
  ) {
    throw new Error('Input --email must be at most 255 characters');
  }
  validated.email = validated.email ? validated.email.trim() : null;

  validated['expected-host'] = normalizeHost(validated['expected-host']);

  const portValue = String(validated['expected-port']).trim();
  if (!/^\d+$/.test(portValue)) {
    throw new Error(
      'Expected PostgreSQL port must be an integer from 1 to 65535'
    );
  }
  const expectedPort = Number(portValue);
  if (
    !Number.isInteger(expectedPort) ||
    expectedPort < 1 ||
    expectedPort > 65535
  ) {
    throw new Error(
      'Expected PostgreSQL port must be an integer from 1 to 65535'
    );
  }
  validated['expected-port'] = expectedPort;

  return validated;
}

function parseArguments(argv) {
  const parsed = {};
  const allowed = new Set([
    'database',
    'company-name',
    'company-address',
    'first-name',
    'user-number',
    'email',
    'expected-host',
    'expected-port',
  ]);

  for (let index = 0; index < argv.length; index += 1) {
    const argument = argv[index];
    if (!argument.startsWith('--')) {
      throw new Error(
        'Unexpected positional argument; sensitive values are not accepted as arguments'
      );
    }

    const name = argument.slice(2);
    if (!allowed.has(name)) {
      if (name === 'password') {
        throw new Error(
          'Passwords must be entered at the hidden interactive prompt, not as arguments'
        );
      }
      throw new Error(
        'Unknown option; sensitive values are accepted only at the hidden prompt'
      );
    }
    if (Object.prototype.hasOwnProperty.call(parsed, name)) {
      throw new Error(`Duplicate option: ${argument}`);
    }

    const value = argv[index + 1];
    if (value === undefined || value.startsWith('--')) {
      throw new Error(`Missing value for ${argument}`);
    }
    parsed[name] = value;
    index += 1;
  }

  if (
    Object.prototype.hasOwnProperty.call(parsed, 'database') &&
    parsed.database !== TARGET_DATABASE
  ) {
    throw new Error(
      `Refusing to run: --database must be exactly ${TARGET_DATABASE}`
    );
  }
  for (const name of REQUIRED_ARGUMENTS) {
    if (!Object.prototype.hasOwnProperty.call(parsed, name)) {
      throw new Error(`Missing required option: --${name}`);
    }
  }

  return validateInput(parsed);
}

function assertSafeTarget(input, sequelize, nodeEnvironment) {
  if (input.database !== TARGET_DATABASE) {
    throw new Error(
      `Refusing to run: database must be exactly ${TARGET_DATABASE}`
    );
  }
  if (/^(prod|production)$/i.test(nodeEnvironment || '')) {
    throw new Error('Refusing to run in a production environment');
  }

  const config = sequelize && sequelize.config;
  if (!config || config.database !== TARGET_DATABASE) {
    throw new Error(
      `Refusing to connect: Sequelize is not configured for ${TARGET_DATABASE}`
    );
  }

  if (
    normalizeHost(config.host) !== input['expected-host'] ||
    Number(config.port) !== input['expected-port'] ||
    !Number.isInteger(Number(config.port))
  ) {
    throw new Error(
      'Refusing to connect: expected PostgreSQL host and port do not match Sequelize configuration'
    );
  }
}

function promptPassword(prompt, input = process.stdin, output = process.stdout) {
  if (!input.isTTY || typeof input.setRawMode !== 'function') {
    throw new Error('A TTY is required for hidden password input');
  }

  return new Promise((resolve, reject) => {
    let password = '';
    const previousRawMode = Boolean(input.isRaw);

    const cleanup = () => {
      input.removeListener('data', onData);
      input.setRawMode(previousRawMode);
      input.pause();
    };

    const onData = (chunk) => {
      for (const character of String(chunk)) {
        if (character === '\u0003' || character === '\u0004') {
          cleanup();
          output.write('\n');
          reject(new Error('Password input cancelled'));
          return;
        }
        if (character === '\r' || character === '\n') {
          cleanup();
          output.write('\n');
          resolve(password);
          return;
        }
        if (character === '\u007f' || character === '\b') {
          password = password.slice(0, -1);
        } else if (character >= ' ') {
          password += character;
        }
      }
    };

    output.write(prompt);
    input.setRawMode(true);
    input.setEncoding('utf8');
    input.resume();
    input.on('data', onData);
  });
}

async function resolveExpectedHostAddresses(
  expectedHost,
  lookupHost = dns.lookup
) {
  try {
    const resolved = await lookupHost(expectedHost, {
      all: true,
      verbatim: true,
    });
    const addresses = Array.isArray(resolved)
      ? resolved.map((entry) => entry && entry.address)
      : [];
    if (
      !addresses.length ||
      addresses.some(
        (address) => typeof address !== 'string' || !net.isIP(address)
      )
    ) {
      throw new Error('No usable server addresses were returned');
    }
    return [...new Set(addresses.map((address) => address.toLowerCase()))];
  } catch (error) {
    throw new Error(
      'Refusing to proceed: expected PostgreSQL host identity could not be verified',
      { cause: error }
    );
  }
}

async function verifyConnectedDatabase(
  sequelize,
  QueryTypes,
  input,
  expectedServerAddresses
) {
  const databases = await sequelize.query(
    `SELECT current_database() AS "databaseName",
            inet_server_addr()::text AS "serverAddress",
            inet_server_port() AS "serverPort"`,
    { type: QueryTypes.SELECT }
  );
  const database = databases.length === 1 ? databases[0] : null;
  const serverAddressValue =
    database && typeof database.serverAddress === 'string'
      ? database.serverAddress.toLowerCase()
      : null;
  const [serverAddress, prefix, ...extraParts] =
    serverAddressValue === null ? [] : serverAddressValue.split('/');
  const addressFamily =
    typeof serverAddress === 'string' ? net.isIP(serverAddress) : 0;
  const validServerAddress =
    addressFamily !== 0 &&
    extraParts.length === 0 &&
    (prefix === undefined ||
      (/^\d+$/.test(prefix) &&
        Number(prefix) <= (addressFamily === 4 ? 32 : 128)));
  const serverPort =
    database && database.serverPort !== null
      ? Number(database.serverPort)
      : null;
  if (
    !database ||
    database.databaseName !== TARGET_DATABASE ||
    !validServerAddress ||
    !Array.isArray(expectedServerAddresses) ||
    !expectedServerAddresses.includes(serverAddress) ||
    !Number.isInteger(serverPort) ||
    serverPort !== input['expected-port']
  ) {
    throw new Error(
      'Connected PostgreSQL server identity did not match the expected disposable target'
    );
  }
}

async function bootstrapPlatformSuperAdmin({
  input,
  password,
  dependencies,
  nodeEnvironment,
}) {
  const validatedInput = validateInput(input);
  assertSafeTarget(validatedInput, dependencies.sequelize, nodeEnvironment);
  validatePassword(password);

  const { QueryTypes, sequelize } = dependencies;
  sequelize.options.logging = false;
  const resolvedServerAddresses = await resolveExpectedHostAddresses(
    validatedInput['expected-host'],
    dependencies.lookupHost
  );
  await verifyConnectedDatabase(
    sequelize,
    QueryTypes,
    validatedInput,
    resolvedServerAddresses
  );
  return createPlatformSuperAdmin({
    input: validatedInput,
    password,
    dependencies,
  });
}

function loadDependencies() {
  return {
    CompanyMaster: require('../models/companyMaster'),
    UserMaster: require('../models/userMaster'),
    bcrypt: require('bcrypt'),
    QueryTypes: require('sequelize').QueryTypes,
    sequelize: require('../config/database'),
  };
}

async function runCli(
  argv = process.argv.slice(2),
  {
    dependencies = null,
    io = { stdin: process.stdin, stdout: process.stdout },
    nodeEnvironment = process.env.NODE_ENV,
  } = {}
) {
  const input = parseArguments(argv);
  const loadedDependencies = dependencies || loadDependencies();
  assertSafeTarget(input, loadedDependencies.sequelize, nodeEnvironment);

  const { QueryTypes, sequelize } = loadedDependencies;
  sequelize.options.logging = false;
  let shouldClose = false;
  let password = '';
  let confirmation = '';

  try {
    shouldClose = true;
    const expectedServerAddresses = await resolveExpectedHostAddresses(
      input['expected-host'],
      loadedDependencies.lookupHost
    );
    await sequelize.authenticate();
    await verifyConnectedDatabase(
      sequelize,
      QueryTypes,
      input,
      expectedServerAddresses
    );

    const readPassword = loadedDependencies.promptPassword || promptPassword;
    password = await readPassword(
      'Administrator password: ',
      io.stdin,
      io.stdout
    );
    confirmation = await readPassword(
      'Confirm administrator password: ',
      io.stdin,
      io.stdout
    );
    if (password !== confirmation) {
      throw new Error('Password confirmation did not match');
    }

    const result = await bootstrapPlatformSuperAdmin({
      input,
      password,
      dependencies: loadedDependencies,
      nodeEnvironment,
    });
    io.stdout.write(
      `Bootstrap completed: companyMasterID=${result.companyMasterID}, ` +
        `userMasterID=${result.userMasterID}\n`
    );
    return result;
  } catch (error) {
    let message = error instanceof Error ? error.message : String(error);
    for (const secret of [password, confirmation]) {
      if (secret) {
        message = message.split(secret).join('[REDACTED]');
      }
    }
    throw new Error(message, { cause: error });
  } finally {
    password = '';
    confirmation = '';
    if (shouldClose) {
      await sequelize.close();
    }
  }
}

if (require.main === module) {
  runCli().catch((error) => {
    process.stderr.write(
      `Platform Super Admin bootstrap failed: ${error.message}\n`
    );
    process.exitCode = 1;
  });
}

module.exports = {
  BOOTSTRAP_KEY,
  TARGET_DATABASE,
  assertSafeTarget,
  bootstrapPlatformSuperAdmin,
  parseArguments,
  promptPassword,
  runCli,
  validateInput,
};
