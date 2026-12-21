const test = require('node:test');
const assert = require('node:assert/strict');

const calls = {};
const countryMaster = {
  findAll: async (options) => {
    calls.countryFindAll = options;
    return [];
  },
  findOne: async (options) => {
    calls.countryFindOne = options;
    return null;
  },
  count: async (options) => {
    calls.countryCount = options;
    return 0;
  },
};
const stateMaster = {
  findAll: async (options) => {
    calls.stateFindAll = options;
    return [];
  },
  findOne: async (options) => {
    calls.stateFindOne = options;
    return null;
  },
  count: async (options) => {
    calls.stateCount = options;
    return 0;
  },
};
const cityMaster = {
  findAll: async (options) => {
    calls.cityFindAll = options;
    return [];
  },
  findOne: async (options) => {
    calls.cityFindOne = options;
    return null;
  },
  count: async (options) => {
    calls.cityCount = options;
    return 0;
  },
};
const companyType = {
  findAndCountAll: async (options) => {
    calls.companyTypeQuery = options;
    return { rows: [], count: 0 };
  },
};

function replaceModule(modulePath, exports) {
  const resolvedPath = require.resolve(modulePath);
  const originalModule = require.cache[resolvedPath];
  require.cache[resolvedPath] = {
    id: resolvedPath,
    filename: resolvedPath,
    loaded: true,
    exports,
  };
  return () => {
    if (originalModule) require.cache[resolvedPath] = originalModule;
    else delete require.cache[resolvedPath];
  };
}

const restoreModules = [
  replaceModule('../config/database', {}),
  replaceModule('../config/logger', {}),
  replaceModule('../response_message/message', {
    usermessage: {
      fetchMessage: () => 'fetched',
      deletedrecord: 'not found',
    },
  }),
  replaceModule('../models/countrymaster', countryMaster),
  replaceModule('../models/statemaster', stateMaster),
  replaceModule('../models/citymaster', cityMaster),
  replaceModule('../models/companytypeMaster', companyType),
  replaceModule('../models/companyMaster', {}),
];

const countryController = require('../controllers/countrymaster.controller');
const stateController = require('../controllers/statemaster.controller');
const cityController = require('../controllers/citymaster.controller');
const companyTypeController = require('../controllers/companytype.controller');
restoreModules.forEach((restoreModule) => restoreModule());

function reset() {
  Object.keys(calls).forEach((key) => delete calls[key]);
}

function responseRecorder() {
  return {
    statusCode: null,
    body: null,
    status(code) {
      this.statusCode = code;
      return this;
    },
    json(body) {
      this.body = body;
      return this;
    },
  };
}

test.beforeEach(reset);

test('public country lookup returns only active reference fields', async () => {
  const res = responseRecorder();
  await countryController.getAllCountryData(
    { body: { limit: '', page: '' } },
    res,
    assert.fail
  );

  assert.equal(calls.countryFindAll.where.status, 1);
  assert.deepEqual(calls.countryFindAll.attributes, [
    'countryMasterID',
    'countryName',
    'countryCode',
  ]);
  assert.deepEqual(calls.countryCount.where, { status: 1 });
});

test('state and city child lookups exclude inactive hierarchy and audit fields', async () => {
  const stateResponse = responseRecorder();
  await stateController.getStateBycountryid(
    { params: { id: '1' } },
    stateResponse,
    assert.fail
  );
  assert.deepEqual(calls.stateFindAll.where, {
    countryMasterID: '1',
    status: 1,
  });
  assert.deepEqual(calls.stateFindAll.attributes, [
    'stateMasterID',
    'stateName',
    'stateCode',
    'countryMasterID',
  ]);
  assert.equal(calls.stateFindAll.include[0].where.status, 1);

  const cityResponse = responseRecorder();
  await cityController.getCityBystateId(
    { params: { id: '2' } },
    cityResponse,
    assert.fail
  );
  assert.deepEqual(calls.cityFindAll.where, {
    stateMasterID: '2',
    status: 1,
  });
  assert.deepEqual(calls.cityFindAll.attributes, [
    'cityMasterID',
    'cityName',
    'stateMasterID',
  ]);
  assert.equal(calls.cityFindAll.include[0].where.status, 1);
  assert.equal(
    calls.cityFindAll.include[0].include[0].where.status,
    1
  );
});

test('public company type lookup returns only active name and ID fields', async () => {
  const res = responseRecorder();
  await companyTypeController.getActiveCompanyType(
    { body: {} },
    res,
    assert.fail
  );

  assert.equal(calls.companyTypeQuery.where.status, 1);
  assert.deepEqual(calls.companyTypeQuery.attributes, [
    'companyTypeID',
    'companyTypename',
  ]);
});
