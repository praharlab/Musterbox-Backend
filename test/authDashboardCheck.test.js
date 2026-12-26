const test = require('node:test');
const assert = require('node:assert/strict');
const Module = require('node:module');

const state = {
  appVersion: null,
  userLookup: null,
  appVersionLookupCount: 0,
};

const tenantUser = {
  userMasterID: 47,
  status: 1,
  companyMaster: {
    status: 1,
    companyMasterID: 12,
    parentCompanyMasterID: 0,
    expenseDatePicker: 30,
    customizeProfiles: [],
  },
  employeeAttendancePolicies: [],
  employeeJoiningDetails: [],
};

const modelFallback = new Proxy(
  {},
  {
    get() {
      return async () => [];
    },
  }
);
// eslint-disable-next-line no-underscore-dangle
const originalLoad = Module._load;
// eslint-disable-next-line no-underscore-dangle
Module._load = function loadWithMocks(request, parent, isMain) {
  if (parent && parent.filename.endsWith('controllers\\auth.controller.js')) {
    if (request === '../models/userMaster') {
      return {
        async findOne(options) {
          state.userLookup = options;
          return tenantUser;
        },
        async update() {
          return [1];
        },
      };
    }
    if (request === '../models/subscriptionPlan') {
      return {
        async findOne() {
          return { startDate: '2026-01-01', endDate: '2027-01-01' };
        },
      };
    }
    if (request === '../models/appVersion') {
      return {
        async findOne(options) {
          state.appVersionLookupCount += 1;
          state.appVersionLookup = options;
          return state.appVersion;
        },
      };
    }
    if (request === '../models/userTracking') {
      return {
        async findOne() {
          return null;
        },
      };
    }
    if (request.startsWith('../models/')) return modelFallback;
    if (request === '../config/database') return {};
    if (request === '../config/logger') return {};
    if (request === '../response_message/message') {
      return {
        usermessage: new Proxy({}, { get: (_target, key) => String(key) }),
      };
    }
    if (request === '../utils/commonUtilFunctions') {
      return { asiaKolkataDateTime: () => '2026-12-25T00:00:00' };
    }
    if (request === '../utils/commonVars') return { statusCodes: {} };
    if (request === '../utils/dbUtils') return { customizeProfileFields: [] };
    if (request === './common.controller')
      return { executeQuery: async () => [] };
    if (request === '../middleware/sendemail')
      return { sendEmailForOtp: async () => {} };
    if (request === '../config/firebase') return {};
    if (request === 'axios') return {};
  }
  return originalLoad.call(this, request, parent, isMain);
};

delete require.cache[require.resolve('../controllers/auth.controller')];
const authController = require('../controllers/auth.controller');
// eslint-disable-next-line no-underscore-dangle
Module._load = originalLoad;
delete require.cache[require.resolve('../controllers/auth.controller')];

test.beforeEach(() => {
  state.appVersion = null;
  state.userLookup = null;
  state.appVersionLookupCount = 0;
  delete state.appVersionLookup;
});

function response() {
  return {
    body: null,
    json(body) {
      this.body = body;
      return this;
    },
  };
}

async function submit(deviceType, appVersion) {
  const res = response();
  let forwarded;
  await authController.dashboardcheck(
    {
      body: {
        userMasterID: tenantUser.userMasterID,
        deviceType,
        appVersion,
      },
    },
    res,
    (error) => {
      forwarded = error;
    }
  );
  return { res, forwarded };
}

test('web dashboard works without an AppVersion web entry', async () => {
  const { res, forwarded } = await submit('web', '');

  assert.equal(forwarded, undefined);
  assert.equal(res.body.status, 200);
  assert.equal(res.body.data.tracking, false);
  assert.equal(state.appVersionLookupCount, 0);
});

test('mobile dashboard returns a version error instead of throwing when config is missing', async () => {
  const { res, forwarded } = await submit('android', '1.0.0');

  assert.equal(forwarded, undefined);
  assert.equal(res.body.status, 401);
  assert.equal(res.body.message, 'versionnotmatch');
  assert.equal(state.appVersionLookupCount, 1);
});
