const test = require('node:test');
const assert = require('node:assert/strict');
const Module = require('node:module');

let integrationLookup;
// eslint-disable-next-line no-underscore-dangle
const originalLoad = Module._load;
// eslint-disable-next-line no-underscore-dangle
Module._load = function loadWithMocks(request, parent, isMain) {
  if (parent && parent.filename.endsWith('erpAccountMaster.controller.js')) {
    if (request === '../models/erpIntegration') {
      return {
        async findOne(options) {
          integrationLookup = options;
          return null;
        },
      };
    }
    if (request.startsWith('../models/')) {
      return new Proxy(
        {},
        {
          get() {
            return async () => [];
          },
        }
      );
    }
    if (request === '../config/database') return {};
    if (request === '../config/logger') return {};
    if (request === '../config/erpdatabase') return {};
    if (request === 'mssql') return {};
    if (request === 'axios') return {};
    if (request === '../response_message/message') return { usermessage: {} };
  }
  return originalLoad.call(this, request, parent, isMain);
};

const erpAccountMasterController = require('../controllers/erpAccountMaster.controller');
// eslint-disable-next-line no-underscore-dangle
Module._load = originalLoad;
delete require.cache[
  require.resolve('../controllers/erpAccountMaster.controller')
];

test('missing optional ERP integration returns an empty account list', async () => {
  const res = {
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
  let forwarded;

  await erpAccountMasterController.geterpaccount(
    { body: { companyMasterID: 42 } },
    res,
    (error) => {
      forwarded = error;
    }
  );

  assert.equal(forwarded, undefined);
  assert.equal(res.statusCode, 200);
  assert.deepEqual(res.body, {
    status: 200,
    message: 'No ERP integration is configured for this company.',
    data: [],
  });
  assert.deepEqual(integrationLookup.where, { companyMasterID: 42 });
});
