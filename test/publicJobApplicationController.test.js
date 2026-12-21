const test = require('node:test');
const assert = require('node:assert/strict');

const calls = {};
const transactionCalls = [];

function matchesWhere(record, where) {
  return (
    record &&
    Object.entries(where).every(
      ([key, value]) => String(record[key]) === String(value)
    )
  );
}

const models = {
  jobApplication: {
    findOne: async (options) => {
      calls.duplicateQuery = options;
      return calls.alreadyApplied || null;
    },
    create: async (values, options) => {
      calls.application = { values, options };
      return {
        jobApplicationID: 77,
        toJSON: () => ({ jobApplicationID: 77 }),
      };
    },
    getTableName: () => 'jobApplication',
  },
  jobPosting: {
    findOne: async (options) => {
      calls.jobPostingQuery = options;
      return calls.jobPosting || null;
    },
  },
  branchMaster: {
    findOne: async (options) => {
      calls.branchQuery = options;
      return matchesWhere(calls.branch, options.where) ? calls.branch : null;
    },
  },
  department: {
    findOne: async (options) => {
      calls.departmentQuery = options;
      return matchesWhere(calls.department, options.where)
        ? calls.department
        : null;
    },
  },
  designation: {
    findOne: async (options) => {
      calls.designationQuery = options;
      return matchesWhere(calls.designation, options.where)
        ? calls.designation
        : null;
    },
  },
  userInbox: {
    create: async (values, options) => {
      calls.inbox = { values, options };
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

const moduleMocks = [
  replaceModule('../config/database', {
    transaction: async () => ({
      commit: async () => transactionCalls.push('commit'),
      rollback: async () => transactionCalls.push('rollback'),
    }),
  }),
  ...Object.entries({
    '../response_message/message': { usermessage: {} },
    '../models/jobApplication': models.jobApplication,
    '../models/companyMaster': {},
    '../models/branchMaster': models.branchMaster,
    '../models/department': models.department,
    '../models/designation': models.designation,
    '../models/jobPosting': models.jobPosting,
    '../utils/exportData': { generateExcel: async () => {} },
    '../middleware/sendemail': { sendEmailForJobApplication: () => {} },
    '../models/preboardingMaster': {},
    '../models/mailTemplateEditor': {},
    '../models/jobRoleClassification': {},
    '../models/countrymaster': {},
    '../utils/labelUtils': { preboardingAppURL: '' },
    '../utils/sendNotification': {
      sendApplicationNotification: async (...args) => {
        calls.notification = args;
      },
    },
    '../utils/commonUtilFunctions': {
      findCompanyNotificationPolicy: async () => null,
    },
    '../utils/mailTemplate': { getJobMailtemplate: async () => null },
    '../models/UserInbox': models.userInbox,
  }).map(([modulePath, exports]) => replaceModule(modulePath, exports)),
];

const jobApplicationController = require('../controllers/jobApplication.controller');

moduleMocks.forEach((restoreModule) => restoreModule());

function resetCalls() {
  Object.keys(calls).forEach((key) => delete calls[key]);
  transactionCalls.length = 0;
  calls.jobPosting = {
    jobPostingID: 200,
    status: 1,
    lastApplicableDate: '2099-12-31',
    companyMasterID: 10,
    branchMasterID: 20,
    departmentId: 30,
    designationId: 40,
  };
  calls.branch = { branchMasterID: 20, companyMasterID: 10, status: 1 };
  calls.department = { departmentId: 30, companyMasterID: 10, status: 1 };
  calls.designation = { designationId: 40, companyMasterID: 10, status: 1 };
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

test.beforeEach(resetCalls);

test('public creation derives tenant IDs and side effects from the posting', async () => {
  const res = responseRecorder();
  await jobApplicationController.addJobApplication(
    {
      body: {
        firstName: 'Candidate',
        email: 'candidate@example.test',
        userNumber: '15551234567',
        jobPostingID: 200,
        companyMasterID: 901,
        branchMasterID: 902,
        departmentId: 903,
        designationId: 904,
        resumeAttachment: 'caller-supplied-path',
      },
    },
    res,
    assert.fail
  );

  assert.deepEqual(calls.jobPostingQuery.where, {
    jobPostingID: 200,
    status: 1,
  });
  assert.equal(calls.application.values.jobPostingID, 200);
  assert.equal(calls.application.values.companyMasterID, 10);
  assert.equal(calls.application.values.branchMasterID, 20);
  assert.equal(calls.application.values.departmentId, 30);
  assert.equal(calls.application.values.designationId, 40);
  assert.equal(calls.application.values.resumeAttachment, null);
  assert.equal(calls.branchQuery.where.status, 1);
  assert.equal(calls.departmentQuery.where.status, 1);
  assert.equal(calls.designationQuery.where.status, 1);
  assert.equal(calls.inbox.values.companyMasterID, 10);
  assert.equal(calls.notification[0], 10);
  assert.deepEqual(transactionCalls, ['commit']);
  assert.equal(res.statusCode, 200);
});

test('public creation rejects inactive posting relationships', async (t) => {
  const cases = [
    ['branch', () => { calls.branch.status = 0; }],
    ['department', () => { calls.department.status = 0; }],
    ['designation', () => { calls.designation.status = 0; }],
  ];

  for (const [label, deactivate] of cases) {
    await t.test(label, async () => {
      deactivate();
      const res = responseRecorder();
      await jobApplicationController.addJobApplication(
        {
          body: {
            email: 'candidate@example.test',
            jobPostingID: 200,
          },
        },
        res,
        assert.fail
      );

      assert.equal(res.statusCode, 404);
      assert.equal(calls.application, undefined);
      assert.deepEqual(transactionCalls, ['rollback']);
    });
  }
});

test('public creation rejects mismatched posting relationships', async () => {
  calls.branch = null;
  const res = responseRecorder();
  await jobApplicationController.addJobApplication(
    {
      body: {
        email: 'candidate@example.test',
        jobPostingID: 200,
      },
    },
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 404);
  assert.equal(calls.application, undefined);
  assert.deepEqual(transactionCalls, ['rollback']);
});

test('public creation rejects an expired posting', async () => {
  calls.jobPosting.lastApplicableDate = '2000-01-01';
  const res = responseRecorder();
  await jobApplicationController.addJobApplication(
    {
      body: {
        email: 'candidate@example.test',
        jobPostingID: 200,
      },
    },
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 404);
  assert.equal(calls.application, undefined);
  assert.deepEqual(transactionCalls, ['rollback']);
});
