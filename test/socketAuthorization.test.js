const test = require('node:test');
const assert = require('node:assert/strict');
const Module = require('node:module');

const users = {
  1: {
    userMasterID: 1,
    admin: 0,
    tokenVersion: 0,
    displayName: 'Tenant User',
    companyMaster: {
      status: 1,
      companyMasterID: 100,
      parentCompanyMasterID: 0,
    },
  },
  2: {
    userMasterID: 2,
    admin: 2,
    tokenVersion: 0,
    displayName: 'Platform Admin',
    companyMaster: {
      status: 1,
      companyMasterID: 100,
      parentCompanyMasterID: 0,
    },
  },
};

const originalLoad = Module._load;
Module._load = function (request, parent, isMain) {
  if (request === 'jsonwebtoken') {
    return {
      verify(token) {
        return { token: { usermasterid: Number(token), tokenVersion: 0 } };
      },
    };
  }
  if (request === '../models/companyMaster') return {};
  if (request === '../models/userMaster') {
    return {
      async findOne({ where }) {
        const user = users[where.userMasterID];
        return user && user.status !== 0 ? user : null;
      },
    };
  }
  return originalLoad.call(this, request, parent, isMain);
};

const { verifyAuthForSocket } = require('../middleware/socketAuth');
Module._load = originalLoad;

async function authenticate(token) {
  const socket = { handshake: { query: { Authorization: `Bearer ${token}` } } };
  let authError;
  await verifyAuthForSocket(socket, (error) => {
    authError = error;
  });
  return { socket, authError };
}

test('Platform Super Admin cannot authenticate to operational sockets', async () => {
  const { socket, authError } = await authenticate('2');
  assert.ok(authError);
  assert.equal(socket.userDetails, undefined);
});

test('tenant users retain socket authentication', async () => {
  const { socket, authError } = await authenticate('1');
  assert.equal(authError, undefined);
  assert.equal(socket.userDetails.userMasterId, 1);
  assert.equal(socket.userDetails.companyMasterId, 100);
});
