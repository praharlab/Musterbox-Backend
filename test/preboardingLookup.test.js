const test = require('node:test');
const assert = require('node:assert/strict');

const calls = {};

function resetCalls() {
  for (const key of Object.keys(calls)) delete calls[key];
  calls.preboardingMaster = {
    preboardingMasterID: 50,
    companyMasterID: 10,
    secretKey: 'test-secret',
    status: 1,
  };
  calls.application = {
    jobApplicationID: 100,
    jobApplicationStatus: 2,
    status: 1,
    preboardingMasterID: 50,
    jobPostingID: 200,
    companyMasterID: 10,
    branchMasterID: 20,
    designationId: 30,
    firstName: 'Private',
    email: 'private@example.test',
  };
  calls.posting = {
    jobPostingID: 200,
    status: 1,
    companyMasterID: 10,
    branchMasterID: 20,
    designationId: 30,
    jobTitle: 'Private posting title',
  };
  calls.branch = {
    branchMasterID: 20,
    branchName: 'Posting branch',
    companyMasterID: 10,
    status: 1,
    branchAddress: 'Private address',
    gstNumber: 'private tax value',
    createByIp: 'private audit value',
  };
  calls.designation = {
    designationId: 30,
    designationName: 'Posting designation',
    companyMasterID: 10,
    status: 1,
    jobdescription: 'Private description',
    createByIp: 'private audit value',
  };
  calls.company = {
    companyLogo: 'logo.png',
    companyName: 'Example company',
    companyMasterID: 10,
    status: 1,
    companyEmail: 'private@example.test',
  };
  calls.fields = [
    {
      preboardingFormCustomizeID: 70,
      fieldLabel: 'Custom question',
      inputType: 'text',
      value: null,
      mousehovermessage: 'Enter an answer',
      isRequired: true,
      companyMasterID: 10,
      preboardingMasterID: 50,
      createBy: 7,
      createByIp: 'private audit value',
    },
  ];
  calls.masterQuery = null;
  calls.applicationQuery = null;
  calls.postingQuery = null;
  calls.branchQuery = null;
  calls.designationQuery = null;
  calls.companyQuery = null;
  calls.fieldsQuery = null;
  calls.branchFindAll = 0;
  calls.designationFindAll = 0;
}

function matches(record, where) {
  return (
    record &&
    Object.entries(where).every(([key, expected]) => {
      const actual = record[key];
      if (Array.isArray(expected)) {
        return expected.some((value) => String(value) === String(actual));
      }
      return String(actual) === String(expected);
    })
  );
}

const models = {
  preboardingMaster: {
    findOne: async (options) => {
      calls.masterQuery = options;
      return matches(calls.preboardingMaster, options.where)
        ? calls.preboardingMaster
        : null;
    },
  },
  jobApplication: {
    findOne: async (options) => {
      calls.applicationQuery = options;
      return matches(calls.application, options.where)
        ? calls.application
        : null;
    },
  },
  jobPosting: {
    findOne: async (options) => {
      calls.postingQuery = options;
      return matches(calls.posting, options.where) ? calls.posting : null;
    },
  },
  branchMaster: {
    findOne: async (options) => {
      calls.branchQuery = options;
      return matches(calls.branch, options.where) ? calls.branch : null;
    },
    findAll: async () => {
      calls.branchFindAll++;
      return [calls.branch];
    },
  },
  designation: {
    findOne: async (options) => {
      calls.designationQuery = options;
      return matches(calls.designation, options.where)
        ? calls.designation
        : null;
    },
    findAll: async () => {
      calls.designationFindAll++;
      return [calls.designation];
    },
  },
  preboardingFormCustomize: {
    findAndCountAll: async (options) => {
      calls.fieldsQuery = options;
      return { rows: calls.fields, count: calls.fields.length };
    },
  },
  companyMaster: {
    findOne: async (options) => {
      calls.companyQuery = options;
      return matches(calls.company, options.where) ? calls.company : null;
    },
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
  replaceModule('../models/preboardingMaster', models.preboardingMaster),
  replaceModule('../models/jobApplication', models.jobApplication),
  replaceModule('../models/jobPosting', models.jobPosting),
  replaceModule('../models/branchMaster', models.branchMaster),
  replaceModule('../models/designation', models.designation),
  replaceModule(
    '../models/preboardingformcustomize',
    models.preboardingFormCustomize
  ),
  replaceModule('../models/companyMaster', models.companyMaster),
];

const lookupController = require('../controllers/preboardingformcustomize.controller');
const {
  isValidPublicPreboardingRequest,
  resolvePublicPreboardingApplication,
} = require('../utils/publicPreboardingApplication');
restoreModules.forEach((restoreModule) => restoreModule());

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

async function lookup(body) {
  const response = responseRecorder();
  await lookupController.getPreboardingFormCustomizeByCompanyBySecretKey(
    { body },
    response,
    assert.fail
  );
  return response;
}

test.beforeEach(resetCalls);

test('valid secret key and accepted application return posting-specific options', async () => {
  const response = await lookup({
    secretKey: 'test-secret',
    jobApplicationID: 100,
  });

  assert.equal(response.statusCode, 200);
  assert.deepEqual(response.body.branch, [
    { branchMasterID: 20, branchName: 'Posting branch' },
  ]);
  assert.deepEqual(response.body.designation, [
    { designationId: 30, designationName: 'Posting designation' },
  ]);
  assert.deepEqual(response.body.companyData, {
    companyLogo: 'logo.png',
    companyName: 'Example company',
    companyMasterID: 10,
  });
  assert.deepEqual(response.body.data, [
    {
      preboardingFormCustomizeID: 70,
      fieldLabel: 'Custom question',
      inputType: 'text',
      value: null,
      mousehovermessage: 'Enter an answer',
      isRequired: true,
    },
  ]);
  assert.equal(response.body.totalcount, 1);
  assert.deepEqual(calls.applicationQuery.where, {
    jobApplicationID: 100,
    status: 1,
    jobApplicationStatus: 2,
  });
  assert.deepEqual(calls.branchQuery.where, {
    branchMasterID: 20,
    companyMasterID: 10,
    status: 1,
  });
  assert.deepEqual(calls.designationQuery.where, {
    designationId: 30,
    companyMasterID: 10,
    status: 1,
  });
  assert.equal(calls.branchFindAll, 0);
  assert.equal(calls.designationFindAll, 0);
  assert.deepEqual(calls.fieldsQuery.attributes, [
    'preboardingFormCustomizeID',
    'fieldLabel',
    'inputType',
    'value',
    'mousehovermessage',
    'isRequired',
  ]);
  assert.deepEqual(calls.companyQuery.attributes, [
    'companyLogo',
    'companyName',
    'companyMasterID',
  ]);
  assert.deepEqual(Object.keys(response.body).sort(), [
    'branch',
    'companyData',
    'data',
    'designation',
    'status',
    'totalcount',
  ]);
});

test('form lookup rejects missing and malformed public link identifiers', async (t) => {
  const invalidBodies = [
    {},
    { secretKey: 'test-secret' },
    { secretKey: 'test-secret', jobApplicationID: 0 },
    { secretKey: 'test-secret', jobApplicationID: '1e2' },
    { secretKey: 'test-secret', jobApplicationID: '001' },
    { secretKey: ' ', jobApplicationID: 100 },
    { secretKey: 'test-secret', jobApplicationID: {} },
  ];

  for (const body of invalidBodies) {
    await t.test(JSON.stringify(body), async () => {
      const response = await lookup(body);
      assert.equal(response.statusCode, 400);
      assert.deepEqual(response.body, {
        status: 400,
        message: 'Invalid preboarding link.',
      });
      assert.equal(calls.masterQuery, null);
      assert.equal(calls.applicationQuery, null);
    });
  }
});

test('invalid application relationships return the same generic response', async (t) => {
  const invalidCases = [
    ['unknown application', () => { calls.application = null; }],
    ['inactive application', () => { calls.application.status = 0; }],
    ['application not accepted', () => { calls.application.jobApplicationStatus = 1; }],
    ['application from another master', () => { calls.application.preboardingMasterID = 51; }],
    ['inactive master', () => { calls.preboardingMaster.status = 0; }],
    ['inactive posting', () => { calls.posting.status = 0; }],
    ['posting company mismatch', () => { calls.posting.companyMasterID = 11; }],
    ['posting branch mismatch', () => { calls.posting.branchMasterID = 21; }],
    ['application branch mismatch', () => { calls.application.branchMasterID = 21; }],
    ['application company mismatch', () => { calls.application.companyMasterID = 11; }],
    ['application designation mismatch', () => { calls.application.designationId = 31; }],
    ['inactive branch', () => { calls.branch.status = 0; }],
    ['branch from another company', () => { calls.branch.companyMasterID = 11; }],
    ['inactive designation', () => { calls.designation.status = 0; }],
    ['designation from another company', () => { calls.designation.companyMasterID = 11; }],
  ];

  for (const [label, change] of invalidCases) {
    await t.test(label, async () => {
      change();
      const response = await lookup({
        secretKey: 'test-secret',
        jobApplicationID: 100,
      });
      assert.equal(response.statusCode, 200);
      assert.deepEqual(response.body, {
        status: 401,
        message: 'Preboarding Form not found or invalid.',
      });
      assert.equal(response.body.branch, undefined);
      assert.equal(response.body.designation, undefined);
    });
  }
});

test('invalid secret key and unrelated application are not distinguished', async () => {
  const invalidSecret = await lookup({
    secretKey: 'other-secret',
    jobApplicationID: 100,
  });
  resetCalls();
  calls.application.preboardingMasterID = 51;
  const mismatchedApplication = await lookup({
    secretKey: 'test-secret',
    jobApplicationID: 100,
  });

  assert.deepEqual(mismatchedApplication.body, invalidSecret.body);
  assert.equal(mismatchedApplication.statusCode, invalidSecret.statusCode);
});

test('shared submission validator preserves optional supplied-ID checks', async () => {
  const valid = await resolvePublicPreboardingApplication({
    secretKey: 'test-secret',
    jobApplicationID: 100,
    suppliedIds: { companyMasterID: 10, branchMasterID: 20, designationID: 30 },
  });
  assert.ok(valid);

  const mismatched = await resolvePublicPreboardingApplication({
    secretKey: 'test-secret',
    jobApplicationID: 100,
    suppliedIds: { branchMasterID: 99 },
  });
  assert.equal(mismatched, null);
});

test('application ID validation accepts positive IDs and rejects malformed values', () => {
  assert.equal(isValidPublicPreboardingRequest('test-secret', 100), true);
  assert.equal(isValidPublicPreboardingRequest('test-secret', '100'), true);
  assert.equal(isValidPublicPreboardingRequest('', 100), false);
  assert.equal(isValidPublicPreboardingRequest('test-secret', '100x'), false);
});
