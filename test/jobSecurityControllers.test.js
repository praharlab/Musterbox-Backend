const test = require('node:test');
const assert = require('node:assert/strict');

const calls = {};
const transactionCalls = [];

const models = {
  jobApplication: {
    findOne: async (options) => {
      calls.applicationQueries.push(options);
      if (options.attributes) return calls.applicationScope || null;
      if (calls.acceptMode) return calls.applicationForAccept || null;
      return filterAssociations(
        calls.applicationDetail,
        options.include,
        applicationAssociationKey
      );
    },
    update: async (values, options) => {
      calls.applicationUpdate = { values, options };
      return [1];
    },
    getTableName: () => 'jobApplication',
  },
  jobPosting: {
    findOne: async (options) => {
      calls.postingQueries.push(options);
      if (options.where && options.where.secretKey) {
        calls.publicPostingQuery = options;
        return calls.publicPosting || null;
      }
      if (options.attributes) return calls.postingScope || null;
      return filterAssociations(
        calls.postingDetail,
        options.include,
        postingAssociationKey
      );
    },
    create: async (values, options) => {
      calls.postingCreate = { values, options };
      return {};
    },
  },
  companyMaster: {
    findOne: async (options) => {
      calls.companyQuery = options;
      return calls.companyRecord || null;
    },
  },
  branchMaster: {
    findOne: async (options) => {
      calls.branchQuery = options;
      return matchesWhere(calls.branchRecord, options.where)
        ? calls.branchRecord
        : null;
    },
  },
  department: {},
  designation: {},
  preboardingMaster: {
    findOne: async (options) => {
      calls.preboardingQuery = options;
      return matchesWhere(calls.preboardingRecord, options.where)
        ? calls.preboardingRecord
        : null;
    },
  },
  jobRoleClassification: {},
  countryMaster: {},
  userInbox: {
    destroy: async () => {},
  },
};

function applicationAssociationKey(include) {
  if (include.as === 'interviewBranch') return 'interviewBranch';
  if (include.model === models.companyMaster) return 'companyMaster';
  if (include.model === models.branchMaster) return 'branchMaster';
  if (include.model === models.department) return 'department';
  if (include.model === models.designation) return 'designation';
  if (include.model === models.jobPosting) return 'jobPosting';
  if (include.model === models.preboardingMaster) return 'preboardingMaster';
  if (include.model === models.countryMaster) return 'countryMaster';
  return null;
}

function postingAssociationKey(include) {
  if (include.model === models.companyMaster) return 'companyMaster';
  if (include.model === models.branchMaster) return 'branchMaster';
  if (include.model === models.department) return 'department';
  if (include.model === models.designation) return 'designation';
  if (include.model === models.jobRoleClassification) {
    return 'jobRoleClassification';
  }
  return null;
}

function matchesWhere(record, where) {
  return (
    record &&
    Object.entries(where).every(
      ([key, value]) => String(record[key]) === String(value)
    )
  );
}

function filterAssociations(record, includes, getAssociationKey) {
  if (!record) return null;
  const result = { ...record };
  for (const include of includes) {
    const key = getAssociationKey(include);
    if (
      key &&
      include.where &&
      !matchesWhere(result[key], include.where)
    ) {
      result[key] = null;
    }
  }
  return result;
}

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
    '../models/jobApplication': models.jobApplication,
    '../models/jobPosting': models.jobPosting,
    '../models/companyMaster': models.companyMaster,
    '../models/branchMaster': models.branchMaster,
    '../models/department': models.department,
    '../models/designation': models.designation,
    '../models/preboardingMaster': models.preboardingMaster,
    '../models/jobRoleClassification': models.jobRoleClassification,
    '../models/countrymaster': models.countryMaster,
    '../models/UserInbox': models.userInbox,
    '../models/userMaster': {},
    '../models/preboarding': {},
    '../models/preboardingformcustomizevalue': {},
    '../models/offerLetter': {},
    '../models/preboardingrequest': {},
    '../models/mailTemplateEditor': {},
    '../models/prebordingDocument': {},
    '../models/designationWiseDocument': {},
    '../response_message/message': { usermessage: {} },
    '../utils/exportData': { generateExcel: async () => {} },
    '../middleware/sendemail': {
      sendEmailForJobApplication: () => {},
      sendOfferLetter: () => {},
      sendEmailForPrebordDocs: () => {},
    },
    '../utils/commonUtilFunctions': {
      generateSecretKey: async () => 'unused',
      findCompanyNotificationPolicy: async () => null,
      signData: () => {},
      verifyData: () => {},
      encodeSecureBreak: () => {},
      readHTMLFile: () => {},
    },
    '../utils/sendNotification': {
      sendApplicationNotification: async () => {},
    },
    '../utils/mailTemplate': {
      getJobMailtemplate: async () => null,
      getPreboardingMailTemplate: async () => null,
    },
    '../utils/labelUtils': { preboardingAppURL: '' },
    '../utils/base64Topng': { base64Topng: () => {} },
    '../utils/commonVars': { userAttributes: [], companyAttributes: [] },
    '../utils/letterTemplate': { getLetterHeadHTML: () => '' },
    '../utils/pdfGenerate': {
      generateLetterPDF: async () => {},
      generateOfferLetterPdf: async () => {},
    },
  }).map(([modulePath, exports]) => replaceModule(modulePath, exports)),
];

const jobApplicationController = require('../controllers/jobApplication.controller');
const jobPostingController = require('../controllers/jobPosting.controller');

moduleMocks.forEach((restoreModule) => restoreModule());

function resetCalls() {
  Object.keys(calls).forEach((key) => delete calls[key]);
  transactionCalls.length = 0;
  calls.applicationQueries = [];
  calls.postingQueries = [];
  calls.publicPosting = null;
  calls.publicPostingQuery = null;
  calls.postingCreate = null;
  calls.companyQuery = null;
  calls.companyRecord = null;
  calls.applicationScope = { jobApplicationID: 1, companyMasterID: 10 };
  calls.postingScope = { jobPostingID: 2, companyMasterID: 10 };
  calls.applicationDetail = {
    jobApplicationID: 1,
    companyMasterID: 10,
    companyMaster: { companyMasterID: 10, companyName: 'Tenant' },
    branchMaster: { companyMasterID: 99, branchName: 'Foreign branch' },
    department: { companyMasterID: 99, departmentName: 'Foreign department' },
    designation: { companyMasterID: 99, designationName: 'Foreign role' },
    jobPosting: { companyMasterID: 99, secretKey: 'foreign-secret' },
    interviewBranch: { companyMasterID: 99, branchName: 'Foreign interview' },
    preboardingMaster: { companyMasterID: 99, jobDescription: 'Foreign data' },
    countryMaster: { countryName: 'Country', countryCode: '+1' },
  };
  calls.postingDetail = {
    jobPostingID: 2,
    companyMasterID: 10,
    companyMaster: { companyMasterID: 10, companyName: 'Tenant' },
    branchMaster: { companyMasterID: 99, branchName: 'Foreign branch' },
    department: { companyMasterID: 99, departmentName: 'Foreign department' },
    designation: { companyMasterID: 99, designationName: 'Foreign role' },
    jobRoleClassification: {
      jobRoleClassificationID: 8,
      jobRoleClassificationName: 'Role',
    },
  };
  calls.acceptMode = false;
  calls.applicationForAccept = {
    jobApplicationID: 1,
    jobApplicationStatus: 1,
    companyMasterID: 10,
    email: null,
  };
  calls.branchRecord = {
    branchMasterID: 20,
    companyMasterID: 10,
    status: 1,
  };
  calls.preboardingRecord = {
    preboardingMasterID: 30,
    companyMasterID: 10,
    status: 1,
  };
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

function scopedUser() {
  return {
    companyMasterId: 10,
    accessibleCompanies: [10],
    accessibleBranches: [20],
    role: { roleType: 'companyWise' },
    userMasterId: 5,
    userIpAddress: '127.0.0.1',
  };
}

function tenantIncludes(include, expectedModels) {
  return expectedModels.map((model) =>
    include.find((entry) => entry.model === model)
  );
}

function assertAttributeAllowlists(includes) {
  for (const include of includes) {
    assert.ok(Array.isArray(include.attributes));
    if (include.include) assertAttributeAllowlists(include.include);
  }
}

test.beforeEach(resetCalls);

test('application detail filters foreign associations and limits posting fields', async () => {
  const res = responseRecorder();
  await jobApplicationController.getApplicationByID(
    { query: { jobApplicationID: 1 }, userDetails: scopedUser() },
    res,
    assert.fail
  );

  const detailQuery = calls.applicationQueries[1];
  assertAttributeAllowlists(detailQuery.include);
  const postingInclude = detailQuery.include.find(
    (entry) => entry.model === models.jobPosting
  );
  assert.deepEqual(postingInclude.attributes, [
    'jobPostingID',
    'jobTitle',
    'employmentType',
    'jobLocation',
    'requirements',
    'lastApplicableDate',
    'jobRoleClassificationID',
  ]);
  assert.equal(postingInclude.where.companyMasterID, 10);
  assert.equal(postingInclude.required, false);

  const tenantAssociationIncludes = tenantIncludes(detailQuery.include, [
    models.branchMaster,
    models.department,
    models.designation,
  ]);
  for (const include of tenantAssociationIncludes) {
    assert.equal(include.where.companyMasterID, 10);
    assert.equal(include.required, false);
  }
  assert.equal(res.body.data.branchMaster, null);
  assert.equal(res.body.data.department, null);
  assert.equal(res.body.data.designation, null);
  assert.equal(res.body.data.jobPosting, null);
  assert.equal(res.body.data.companyMaster.companyName, 'Tenant');
});

test('posting detail filters foreign associations and keeps explicit attributes', async () => {
  const res = responseRecorder();
  await jobPostingController.getJobPostingByID(
    { query: { jobPostingID: 2 }, userDetails: scopedUser() },
    res,
    assert.fail
  );

  const detailQuery = calls.postingQueries[1];
  assertAttributeAllowlists(detailQuery.include);
  const tenantAssociationIncludes = tenantIncludes(detailQuery.include, [
    models.companyMaster,
    models.branchMaster,
    models.department,
    models.designation,
  ]);
  for (const include of tenantAssociationIncludes) {
    assert.ok(Array.isArray(include.attributes));
    assert.equal(include.where.companyMasterID, 10);
    assert.equal(include.required, false);
  }
  assert.equal(res.body.data.companyMaster.companyName, 'Tenant');
  assert.equal(res.body.data.branchMaster, null);
  assert.equal(res.body.data.department, null);
  assert.equal(res.body.data.designation, null);
});

test('job creation rejects a company outside the caller tenant', async () => {
  const res = responseRecorder();
  await jobPostingController.addJobPosting(
    {
      body: {
        companyMasterID: 99,
        jobTitle: 'Role',
        minSalary: 1,
        maxSalary: 2,
        noOfPosition: 1,
      },
      userDetails: scopedUser(),
    },
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 403);
  assert.equal(calls.postingCreate, null);
  assert.deepEqual(transactionCalls, ['rollback']);
});

test('public job lookup returns only the public posting DTO', async () => {
  calls.publicPosting = {
    get: () => ({
      jobPostingID: 2,
      jobTitle: 'Role',
      secretKey: 'secret',
      companyMaster: { companyName: 'Tenant', companyLogo: 'logo.png' },
      branchMaster: { branchName: 'Branch', branchCode: 'PRIVATE' },
      department: { departmentName: 'Department' },
      designation: { designationName: 'Designer' },
      jobRoleClassification: {
        jobRoleClassificationName: 'Classification',
        jobRoleClassificationDescription: 'PRIVATE',
      },
    }),
  };
  const res = responseRecorder();
  await jobPostingController.getJobPostingBySecrectKey(
    { query: { secretKey: 'valid-secret' } },
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 200);
  assert.equal(calls.publicPostingQuery.where.status, 1);
  assert.equal(calls.publicPostingQuery.attributes.includes('secretKey'), false);
  assert.equal(res.body.data.jobTitle, 'Role');
  assert.equal(res.body.data.companyMaster.companyName, 'Tenant');
  assert.equal(res.body.data.branchMaster.branchCode, undefined);
  assert.equal(
    res.body.data.jobRoleClassification.jobRoleClassificationDescription,
    undefined
  );
  assert.equal(res.body.data.secretKey, undefined);
});

test('accept/reject treats omitted optional IDs as absent', async () => {
  calls.acceptMode = true;
  const res = responseRecorder();
  await jobApplicationController.jobApplicationAcceptreject(
    {
      body: { jobApplicationID: 1, jobApplicationStatus: 2 },
      userDetails: scopedUser(),
    },
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 200);
  assert.equal(
    Object.hasOwn(calls.applicationUpdate.values, 'interViewBranchMasterID'),
    false
  );
  assert.equal(
    Object.hasOwn(calls.applicationUpdate.values, 'preboardingMasterID'),
    false
  );
  assert.deepEqual(transactionCalls, ['commit']);
});

for (const [field, value] of [
  ['interViewBranchMasterID', 0],
  ['interViewBranchMasterID', -1],
  ['interViewBranchMasterID', '1e2'],
  ['preboardingMasterID', 0],
  ['preboardingMasterID', -1],
  ['preboardingMasterID', 'malformed'],
]) {
  test(`accept/reject rejects invalid ${field} ${value}`, async () => {
    calls.acceptMode = true;
    const res = responseRecorder();
    await jobApplicationController.jobApplicationAcceptreject(
      {
        body: {
          jobApplicationID: 1,
          jobApplicationStatus: 2,
          [field]: value,
        },
        userDetails: scopedUser(),
      },
      res,
      assert.fail
    );

    assert.equal(res.statusCode, 400);
    assert.equal(calls.applicationUpdate, undefined);
    assert.equal(calls.applicationQueries.length, 0);
    assert.deepEqual(transactionCalls, ['rollback']);
  });
}

test('accept/reject validates and persists owned positive optional IDs', async () => {
  calls.acceptMode = true;
  const res = responseRecorder();
  await jobApplicationController.jobApplicationAcceptreject(
    {
      body: {
        jobApplicationID: 1,
        jobApplicationStatus: 2,
        interViewBranchMasterID: 20,
        preboardingMasterID: 30,
      },
      userDetails: scopedUser(),
    },
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 200);
  assert.equal(calls.branchQuery.where.status, 1);
  assert.equal(calls.preboardingQuery.where.status, 1);
  assert.equal(calls.applicationUpdate.values.interViewBranchMasterID, 20);
  assert.equal(calls.applicationUpdate.values.preboardingMasterID, 30);
});
