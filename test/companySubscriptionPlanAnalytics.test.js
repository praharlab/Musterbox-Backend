const test = require('node:test');
const assert = require('node:assert/strict');
const CompanySubscriptionMaster = require('../models/subscriptionPlan');

const originalFindAll = CompanySubscriptionMaster.findAll;
const companyMasterController = require('../controllers/companymaster.controller');

test.after(() => {
  CompanySubscriptionMaster.findAll = originalFindAll;
});

test('subscription plan analytics returns only aggregate product data', async () => {
  const aggregateRows = [
    {
      productMasterID: 8,
      count: '3',
      productMaster: {
        productMasterID: 8,
        productName: 'Standard',
      },
    },
  ];
  let query;
  CompanySubscriptionMaster.findAll = async (options) => {
    query = options;
    return aggregateRows;
  };

  let responseBody;
  const response = {
    status(statusCode) {
      this.statusCode = statusCode;
      return this;
    },
    json(body) {
      responseBody = body;
      return this;
    },
  };

  await companyMasterController.getCompanySubscriptionPlanAnalyticsData(
    {},
    response,
    (error) => {
      throw error;
    }
  );

  assert.equal(response.statusCode, 200);
  assert.deepEqual(responseBody, { status: 200, data: aggregateRows });
  assert.deepEqual(Object.keys(responseBody), ['status', 'data']);
  assert.deepEqual(Object.keys(responseBody.data[0]), [
    'productMasterID',
    'count',
    'productMaster',
  ]);
  assert.deepEqual(Object.keys(responseBody.data[0].productMaster), [
    'productMasterID',
    'productName',
  ]);

  assert.deepEqual(query.where, { status: 1 });
  assert.deepEqual(
    query.attributes.map((attribute) =>
      typeof attribute === 'string' ? attribute : attribute[1]
    ),
    [
      'companySubscription.productMasterID',
      'count',
      'productMaster.productMasterID',
      'productMaster.productName',
    ]
  );
  assert.deepEqual(query.group, [
    'companySubscription.productMasterID',
    'productMaster.productMasterID',
    'productMaster.productName',
  ]);

  const productInclude = query.include.find((include) =>
    include.attributes.includes('productName')
  );
  assert.deepEqual(productInclude.attributes, [
    'productMasterID',
    'productName',
  ]);

  const companyInclude = query.include.find(
    (include) => include.attributes.length === 0
  );
  assert.ok(companyInclude);
  assert.deepEqual(companyInclude.where, {
    parentCompanyMasterID: 0,
    status: [0, 1],
  });
});
