const test = require('node:test');
const assert = require('node:assert/strict');
const requireAdmin = require('../middleware/requireAdmin');

test('allows an active non-platform privileged role', () => {
  let nextCalled = false;
  const res = {
    status() {
      return this;
    },
    json() {
      assert.fail('an admin should not be rejected');
    },
  };

  requireAdmin({ userDetails: { admin: 3 } }, res, () => {
    nextCalled = true;
  });
  assert.equal(nextCalled, true);
});

test('rejects a Platform Super Admin from operational admin routes', () => {
  let responseStatus;
  const res = {
    status(status) {
      responseStatus = status;
      return this;
    },
    json(body) {
      assert.deepEqual(body, { msg: 'Authorization Denied!' });
    },
  };

  requireAdmin({ userDetails: { admin: 2 } }, res, () => {
    assert.fail('a Platform Super Admin must not pass');
  });
  assert.equal(responseStatus, 403);
});

test('rejects a regular user', () => {
  let responseStatus;
  const res = {
    status(status) {
      responseStatus = status;
      return this;
    },
    json() {},
  };

  requireAdmin({ userDetails: { admin: 1 } }, res, () => {
    assert.fail('a regular user must not pass');
  });
  assert.equal(responseStatus, 403);
});
