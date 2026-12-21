const test = require('node:test');
const assert = require('node:assert/strict');
const { getPort, getHost, getCorsOrigin } = require('../config/runtime');

test('uses the default HTTP port and accepts the deployment-assigned port', () => {
  assert.equal(getPort(undefined), 3000);
  assert.equal(getPort('8080'), 8080);
});

test('rejects invalid HTTP ports', () => {
  ['0', '65536', '1.5', 'not-a-port'].forEach((value) => {
    assert.throws(() => getPort(value), /PORT must be an integer/);
  });
});

test('defaults the listener host and supports loopback-only binding', () => {
  assert.equal(getHost(undefined), '0.0.0.0');
  assert.equal(getHost('127.0.0.1'), '127.0.0.1');
});

test('restricts production CORS to configured origins', () => {
  const amplifyOrigin = 'https://main.d3qeuza8fq4kx1.amplifyapp.com';

  assert.deepEqual(
    getCorsOrigin({
      NODE_ENV: 'production',
      CORS_ORIGINS: amplifyOrigin,
    }),
    [amplifyOrigin]
  );
  assert.deepEqual(
    getCorsOrigin({
      NODE_ENV: 'production',
      CORS_ORIGINS: 'https://demo.example.com, https://admin.example.com',
    }),
    ['https://demo.example.com', 'https://admin.example.com']
  );
  assert.equal(getCorsOrigin({ NODE_ENV: 'production' }), false);
  assert.equal(getCorsOrigin({ NODE_ENV: 'development' }), '*');
  assert.throws(
    () => getCorsOrigin({ NODE_ENV: 'production', CORS_ORIGINS: '*' }),
    /must not contain wildcard origins in production/
  );
});
