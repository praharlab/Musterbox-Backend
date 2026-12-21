const test = require('node:test');
const assert = require('node:assert/strict');
const Module = require('node:module');

let queryOptions;
const companyServiceStatusModel = {
  async findAndCountAll(options) {
    queryOptions = options;
    return { rows: [], count: 0 };
  },
};

const originalLoad = Module._load;
Module._load = function (request, parent, isMain) {
  if (request === '../models/companyServiceStatus') {
    return companyServiceStatusModel;
  }
  if (request === '../config/database') return {};
  if (request === '../response_message/message') return {};
  if (request === '../config/logger') return {};
  if (request === '../utils/exportData') return {};
  return originalLoad.call(this, request, parent, isMain);
};

const controller = require('../controllers/companyServiceStatus.controller');
Module._load = originalLoad;

function response() {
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

test('Platform Super Admin lookup returns active status fields without audit data', async () => {
  const res = response();
  await controller.listdata(
    {
      userDetails: { admin: 2 },
      body: { page: 1, limit: 10, searchQuery: '' },
    },
    res,
    (error) => {
      throw error;
    }
  );

  assert.deepEqual(queryOptions.where, { status: 1 });
  assert.deepEqual(queryOptions.attributes, [
    'CompanyServiceStatusID',
    'CompanyServiceStatusName',
    'status',
    'colorCode',
  ]);
  assert.equal(res.body.status, 200);
});

test('Company-user lookup keeps its existing query and response fields', async () => {
  const res = response();
  await controller.listdata(
    {
      userDetails: { admin: 3 },
      body: { page: 1, limit: 10, searchQuery: '' },
    },
    res,
    (error) => {
      throw error;
    }
  );

  assert.deepEqual(queryOptions.where, {});
  assert.equal(Object.prototype.hasOwnProperty.call(queryOptions, 'attributes'), false);
  assert.equal(res.body.status, 200);
});
