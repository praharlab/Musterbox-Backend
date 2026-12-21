const test = require('node:test');
const assert = require('node:assert/strict');
const Sequelize = require('sequelize');

const transactionCalls = [];
const calls = {};

function resetCalls() {
  for (const key of Object.keys(calls)) delete calls[key];
  transactionCalls.length = 0;
  calls.preboardingFindOne = null;
  calls.preboardingFindAndCountAll = null;
  calls.preboardingUpdate = null;
  calls.preboardingCreate = null;
  calls.userInboxDestroy = null;
  calls.customizeFindAll = null;
  calls.applicationFindOne = null;
  calls.jobPostingFindOne = null;
  calls.branchFindOne = null;
  calls.designationFindOne = null;
  calls.companyQuery = null;
  calls.companyRecord = null;
}

const models = {
  preboarding: {
    findOne: async (options) => {
      calls.preboardingFindOne = options;
      return calls.preboardingRecord || null;
    },
    findAndCountAll: async (options) => {
      calls.preboardingFindAndCountAll = options;
      return { rows: [], count: 0 };
    },
    update: async (values, options) => {
      calls.preboardingUpdate = { values, options };
      return calls.preboardingUpdateResult || [1];
    },
    create: async (values) => {
      calls.preboardingCreate = values;
      return {
        preboardingID: 901,
        toJSON: () => ({ preboardingID: 901 }),
      };
    },
    getTableName: () => 'preboarding',
  },
  preboardingformcustomizevalue: {
    create: async () => ({ preboardingFormCustomizeValueID: 1 }),
  },
  preboardingformcustomize: {
    findAll: async (options) => {
      calls.customizeFindAll = options;
      return calls.customizeFields || [];
    },
  },
  preboardingMaster: {
    findOne: async () => calls.preboardingMaster || null,
  },
  companyMaster: {
    findOne: async (options) => {
      calls.companyQuery = options;
      return calls.companyRecord || null;
    },
  },
  jobApplication: {
    findOne: async () => calls.jobApplication || null,
  },
  jobPosting: {
    findOne: async () => calls.jobPosting || null,
  },
  branchMaster: {
    findOne: async () => calls.branch || null,
  },
  designation: {
    findOne: async (options) => {
      calls.designationFindOne = options;
      const designation = calls.designation || null;
      return designation &&
        Object.entries(options.where).every(
          ([key, value]) => Number(designation[key]) === Number(value)
        )
        ? designation
        : null;
    },
  },
  userInbox: {
    create: async () => ({}),
    destroy: async (options) => {
      calls.userInboxDestroy = options;
      return 1;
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
    transaction: async () => {
      const current = {
        commit: async () => transactionCalls.push('commit'),
        rollback: async () => transactionCalls.push('rollback'),
      };
      return current;
    },
  }),
  ...Object.entries({
    '../models/preboarding': models.preboarding,
    '../models/userMaster': {},
    '../models/preboardingformcustomizevalue':
      models.preboardingformcustomizevalue,
    '../models/designation': models.designation,
    '../models/preboardingformcustomize': models.preboardingformcustomize,
    '../models/preboardingMaster': models.preboardingMaster,
    '../models/companyMaster': models.companyMaster,
    '../models/branchMaster': models.branchMaster,
    '../models/offerLetter': {},
    '../models/preboardingrequest': {},
    '../models/countrymaster': {},
    '../models/jobApplication': models.jobApplication,
    '../models/jobPosting': models.jobPosting,
    '../models/UserInbox': models.userInbox,
    '../models/prebordingDocument': {},
    '../models/designationWiseDocument': {},
    '../response_message/message': {
      usermessage: {
        addMessage: () => 'created',
        updateMessage: () => 'updated',
      },
    },
    '../utils/exportData': { generateExcelForPreboarding: async () => {} },
    '../utils/base64Topng': { base64Topng: () => {} },
    '../utils/commonVars': { userAttributes: [], companyAttributes: [] },
    '../utils/letterTemplate': { getLetterHeadHTML: async () => '' },
    '../utils/pdfGenerate': {
      generateLetterPDF: async () => Buffer.alloc(0),
      generateOfferLetterPdf: async () => Buffer.alloc(0),
    },
    '../utils/commonUtilFunctions': {
      generateSecretKey: async () => 'unused',
      findCompanyNotificationPolicy: async () => null,
      signData: () => 'unused',
      verifyData: () => ({}),
      encodeSecureBreak: () => 'unused',
      readHTMLFile: async () => '',
    },
    '../utils/sendNotification': {
      sendApplicationNotification: async () => {},
    },
    '../utils/mailTemplate': {
      getPreboardingMailTemplate: async () => null,
    },
    '../utils/dbUtils': {
      mailTemplateTypes: {
        preBoardingApplicationAcknowledgementMailTemplate: 'ack',
        preBoardingAcceptMailTemplate: 'accept',
        preBoardingRejectMailTemplate: 'reject',
      },
      preboardingStatusTypes: {
        SCREENING: 'Screening',
        ACCEPT: 'Accept',
        REJECT: 'Reject',
      },
      roleType: { BRANCH_WISE: 'branchWise' },
    },
    '../middleware/sendemail': {
      sendEmailForJobApplication: () => {},
      sendOfferLetter: () => {},
      sendEmailForPrebordDocs: () => {},
    },
    '../utils/labelUtils': { mainApiUrl: '', appURL: '' },
    puppeteer: {},
    handlebars: {},
  }).map(([modulePath, exports]) => replaceModule(modulePath, exports)),
];

const preboardingController = require('../controllers/preboarding.controller');
moduleMocks.forEach((restoreModule) => restoreModule());

const restoreTokenMiddleware = replaceModule('../middleware/tokenverify', {
  verifyToken: function verifyToken() {},
});
const restorePermissionMiddleware = replaceModule(
  '../middleware/permissionAccess',
  {
    permissionAccess: function permissionAccess() {},
  }
);
const preboardingRouter = require('../routes/preboarding.router');
restoreTokenMiddleware();
restorePermissionMiddleware();

test('employee routes run authentication and permission middleware', () => {
  for (const path of [
    '/v1/getbyid/:id',
    '/v1/updatebyid',
    '/v1/onboardStatusChange',
  ]) {
    const route = preboardingRouter.stack.find(
      (layer) => layer.route && layer.route.path === path
    );
    assert.ok(route, path);
    assert.deepEqual(
      route.route.stack.slice(0, 2).map((layer) => layer.handle.name),
      ['verifyToken', 'permissionAccess']
    );
  }

  for (const path of [
    '/v1/getbycompanyid',
    '/v1/addPreboardingMaster',
    '/v1/updatePreboardingMaster',
    '/v1/deletePreboardingMaster',
    '/v1/getPreboardingMaster',
    '/v1/updateOfferLetter',
    '/v1/mailSendForAcceptance',
    '/v1/mailSendForPreBoardingDocs',
  ]) {
    const route = preboardingRouter.stack.find(
      (layer) => layer.route && layer.route.path === path
    );
    assert.ok(route, path);
    assert.deepEqual(
      route.route.stack.slice(0, 2).map((layer) => layer.handle.name),
      ['verifyToken', 'permissionAccess']
    );
  }
});

test('company admins above platform level remain tenant-scoped', async () => {
  for (const admin of [3, 4]) {
    calls.preboardingRecord = null;
    const res = responseRecorder();
    await preboardingController.getPreboardingById(
      {
        params: { id: 501 },
        userDetails: tenantUser({ admin }),
      },
      res,
      assert.fail
    );

    assert.deepEqual(
      calls.preboardingFindOne.where.companyMasterID[Sequelize.Op.in],
      [10]
    );
    assert.equal(res.statusCode, 200);
  }
});

test('preboarding form creation rejects a foreign company ID', async () => {
  const res = responseRecorder();
  await preboardingController.addPreboardingMaster(
    {
      body: {
        companyMasterID: 99,
        preboardingMasterName: 'Form',
        preBoardingCustomize: [],
      },
      userDetails: tenantUser(),
    },
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 403);
  assert.equal(calls.preboardingMaster, undefined);
  assert.equal(transactionCalls.pop(), 'rollback');
  assert.deepEqual(
    calls.companyQuery.where[Sequelize.Op.and][1].companyMasterID[
      Sequelize.Op.in
    ],
    [10]
  );
});

test('candidate list filters foreign caller-supplied company IDs', async () => {
  const res = responseRecorder();
  await preboardingController.getPreboardingByCompanyId(
    { body: { companyMasterID: 99 }, userDetails: tenantUser() },
    res,
    assert.fail
  );

  const scope =
    calls.preboardingFindAndCountAll.where[Sequelize.Op.and][1];
  assert.deepEqual(scope.companyMasterID[Sequelize.Op.in], [10]);
  assert.equal(
    calls.preboardingFindAndCountAll.where[Sequelize.Op.and][0]
      .companyMasterID,
    99
  );
  assert.equal(res.statusCode, 200);
});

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

function tenantUser(overrides = {}) {
  return {
    userMasterId: 7,
    userIpAddress: '127.0.0.1',
    companyMasterId: 10,
    accessibleCompanies: [10],
    accessibleBranches: [],
    role: { roleType: 'companyWise' },
    ...overrides,
  };
}

function baseCandidateBody(overrides = {}) {
  return {
    firstName: 'Candidate',
    lastName: 'One',
    email: 'candidate@example.test',
    userNumber: '+15551234567',
    secretKey: 'form-key',
    jobApplicationID: 100,
    ...overrides,
  };
}

function setupValidPublicApplication() {
  calls.preboardingMaster = {
    preboardingMasterID: 50,
    companyMasterID: 10,
  };
  calls.jobApplication = {
    jobApplicationID: 100,
    jobApplicationStatus: 2,
    status: 1,
    preboardingMasterID: 50,
    jobPostingID: 200,
    companyMasterID: 10,
    branchMasterID: 20,
    designationId: 30,
  };
  calls.jobPosting = {
    jobPostingID: 200,
    companyMasterID: 10,
    branchMasterID: 20,
    designationId: 30,
  };
  calls.branch = {
    branchMasterID: 20,
    companyMasterID: 10,
    status: 1,
  };
  calls.designation = {
    designationId: 30,
    companyMasterID: 10,
    status: 1,
  };
  calls.customizeFields = [];
}

test.beforeEach(resetCalls);

test('getbyid scopes the lookup to the verified company', async () => {
  calls.preboardingRecord = null;
  const res = responseRecorder();
  await preboardingController.getPreboardingById(
    {
      params: { id: '501' },
      userDetails: tenantUser({ accessibleCompanies: [10, 11] }),
    },
    res,
    assert.fail
  );

  assert.deepEqual(
    calls.preboardingFindOne.where.companyMasterID[Sequelize.Op.in],
    [10]
  );
  assert.equal(res.body.data, null);
});

test('Platform Super Admin cannot read preboarding customer data', async () => {
  calls.preboardingRecord = null;
  const res = responseRecorder();
  await preboardingController.getPreboardingById(
    {
      params: { id: 501 },
      userDetails: tenantUser({ admin: 2 }),
    },
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 403);
  assert.equal(calls.preboardingFindOne, null);
});

test('branch-scoped access fails closed when no branches are assigned', async () => {
  const res = responseRecorder();
  await preboardingController.getPreboardingById(
    {
      params: { id: 501 },
      userDetails: tenantUser({
        role: { roleType: 'branchWise' },
        accessibleBranches: [],
      }),
    },
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 403);
  assert.equal(calls.preboardingFindOne, null);
});

test('update and onboard reject records outside the company scope', async () => {
  calls.preboardingRecord = null;
  const updateResponse = responseRecorder();
  await preboardingController.postUpdatePreboarding(
    {
      body: { preboardingID: 501, firstName: 'Changed' },
      userDetails: tenantUser(),
    },
    updateResponse,
    assert.fail
  );
  assert.equal(updateResponse.statusCode, 403);
  assert.equal(calls.preboardingUpdate, null);
  assert.equal(transactionCalls.pop(), 'rollback');

  const onboardResponse = responseRecorder();
  await preboardingController.onboardStatusChange(
    {
      body: { preboardingID: 501 },
      userDetails: tenantUser(),
    },
    onboardResponse,
    assert.fail
  );
  assert.equal(onboardResponse.statusCode, 403);
  assert.equal(calls.preboardingUpdate, null);
  assert.equal(transactionCalls.pop(), 'rollback');
});

test('authorized onboard changes only a record in the employee tenant', async () => {
  calls.preboardingRecord = { companyMasterID: 10, branchMasterID: 20 };
  const res = responseRecorder();
  await preboardingController.onboardStatusChange(
    {
      body: { preboardingID: 501 },
      userDetails: tenantUser(),
    },
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 200);
  assert.equal(calls.preboardingUpdate.values.preboardingstatus, 'OnBoarded');
  assert.deepEqual(
    calls.preboardingUpdate.options.where.companyMasterID[Sequelize.Op.in],
    [10]
  );
  assert.equal(transactionCalls.pop(), 'commit');
});

test('branch-scoped employee lookups include only authorized branches', async () => {
  calls.preboardingRecord = null;
  const res = responseRecorder();
  await preboardingController.getPreboardingById(
    {
      params: { id: 501 },
      userDetails: tenantUser({
        role: { roleType: 'branchWise' },
        accessibleBranches: [20, 21],
      }),
    },
    res,
    assert.fail
  );

  assert.deepEqual(
    calls.preboardingFindOne.where.branchMasterID[Sequelize.Op.in],
    [20, 21]
  );
});

test('authorized update scopes mutations and associated inbox deletion', async () => {
  calls.preboardingRecord = { companyMasterID: 10, email: 'a@example.test' };
  const res = responseRecorder();
  await preboardingController.postUpdatePreboarding(
    {
      body: { preboardingID: 501, firstName: 'Updated', companyMasterID: 10 },
      userDetails: tenantUser(),
    },
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 200);
  assert.deepEqual(
    calls.preboardingUpdate.options.where.companyMasterID[Sequelize.Op.in],
    [10]
  );
  assert.equal(
    Object.prototype.hasOwnProperty.call(
      calls.preboardingUpdate.values,
      'companyMasterID'
    ),
    false
  );
  assert.deepEqual(calls.userInboxDestroy.where.companyMasterID, 10);
  assert.equal(transactionCalls.pop(), 'commit');
});

test('update rejects a caller-supplied company change', async () => {
  calls.preboardingRecord = { companyMasterID: 10, email: 'a@example.test' };
  const res = responseRecorder();
  await preboardingController.postUpdatePreboarding(
    {
      body: { preboardingID: 501, companyMasterID: 11 },
      userDetails: tenantUser({ accessibleCompanies: [10, 11] }),
    },
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 403);
  assert.equal(calls.preboardingUpdate, null);
  assert.equal(transactionCalls.pop(), 'rollback');
});

test('branch-scoped employee updates remain limited to assigned branches', async () => {
  calls.preboardingRecord = {
    companyMasterID: 10,
    branchMasterID: 21,
    email: 'a@example.test',
  };
  const res = responseRecorder();
  await preboardingController.postUpdatePreboarding(
    {
      body: { preboardingID: 501, firstName: 'Updated' },
      userDetails: tenantUser({
        role: { roleType: 'branchWise' },
        accessibleBranches: [21],
      }),
    },
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 200);
  assert.deepEqual(
    calls.preboardingUpdate.options.where.branchMasterID[Sequelize.Op.in],
    [21]
  );
});

test('public creation rejects mismatched company, branch, posting, and application', async (t) => {
  const cases = [
    ['company', { companyMasterID: 99 }],
    ['branch', { branchMasterID: 99 }],
    ['designation', { designationID: 99 }],
    ['posting', { jobPostingID: 999 }],
    ['application', { jobApplicationID: 999 }],
    ['preboarding master', { preboardingMasterID: 999 }],
  ];

  for (const [label, bodyOverride] of cases) {
    await t.test(label, async () => {
      setupValidPublicApplication();
      const res = responseRecorder();
      await preboardingController.postAddPreboarding(
        { body: baseCandidateBody(bodyOverride) },
        res,
        assert.fail
      );
      assert.equal(res.statusCode, 403);
      assert.equal(calls.preboardingCreate, null);
      assert.equal(transactionCalls.pop(), 'rollback');
    });
  }
});

test('public creation rejects application/posting tenant inconsistencies', async () => {
  setupValidPublicApplication();
  calls.jobApplication.companyMasterID = 99;
  const res = responseRecorder();
  await preboardingController.postAddPreboarding(
    { body: baseCandidateBody() },
    res,
    assert.fail
  );
  assert.equal(res.statusCode, 403);
  assert.equal(calls.preboardingCreate, null);
});

test('public creation rejects a preboarding master from another company', async () => {
  setupValidPublicApplication();
  calls.preboardingMaster.companyMasterID = 99;
  const res = responseRecorder();
  await preboardingController.postAddPreboarding(
    { body: baseCandidateBody() },
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 403);
  assert.equal(calls.preboardingCreate, null);
});

test('public creation rejects caller-supplied privileged workflow statuses', async (t) => {
  for (const preboardingstatus of [
    'Accept',
    'Reject',
    'OnBoarded',
    'Interview',
    'OnHold',
    'HR Round',
  ]) {
    await t.test(preboardingstatus, async () => {
      setupValidPublicApplication();
      const res = responseRecorder();
      await preboardingController.postAddPreboarding(
        { body: baseCandidateBody({ preboardingstatus }) },
        res,
        assert.fail
      );

      assert.equal(res.statusCode, 400);
      assert.equal(calls.preboardingCreate, null);
      assert.equal(transactionCalls.pop(), 'rollback');
    });
  }
});

test('public creation rejects missing, inactive, and cross-company designations', async (t) => {
  const cases = [
    ['missing', null],
    ['inactive', { designationId: 30, companyMasterID: 10, status: 0 }],
    ['cross-company', { designationId: 30, companyMasterID: 99, status: 1 }],
  ];

  for (const [label, designation] of cases) {
    await t.test(label, async () => {
      setupValidPublicApplication();
      calls.designation = designation;
      const res = responseRecorder();
      await preboardingController.postAddPreboarding(
        { body: baseCandidateBody() },
        res,
        assert.fail
      );

      assert.equal(res.statusCode, 403);
      assert.equal(calls.preboardingCreate, null);
      assert.deepEqual(calls.designationFindOne.where, {
        designationId: 30,
        companyMasterID: 10,
        status: 1,
      });
      assert.equal(transactionCalls.pop(), 'rollback');
    });
  }
});

test('public creation rejects invalid candidate field values', async (t) => {
  const cases = [
    ['name', { firstName: '  ' }, 'firstName'],
    ['email', { email: 'invalid-email' }, 'email'],
    ['phone', { userNumber: '12-ABC' }, 'userNumber'],
    ['date of birth', { dob: '2024-02-30' }, 'dob'],
  ];

  for (const [label, bodyOverride, field] of cases) {
    await t.test(label, async () => {
      const res = responseRecorder();
      await preboardingController.postAddPreboarding(
        { body: baseCandidateBody(bodyOverride) },
        res,
        assert.fail
      );

      assert.equal(res.statusCode, 400);
      assert.ok(res.body.errors[field]);
      assert.equal(calls.preboardingCreate, null);
      assert.equal(transactionCalls.pop(), 'rollback');
    });
  }
});

test('public creation rejects form fields from another preboarding master', async () => {
  setupValidPublicApplication();
  calls.customizeFields = [];
  const res = responseRecorder();
  await preboardingController.postAddPreboarding(
    {
      body: baseCandidateBody({
        nestedBody: [{ preboardingFormCustomizeID: 901, value: 'answer' }],
      }),
    },
    res,
    assert.fail
  );
  assert.equal(res.statusCode, 403);
  assert.equal(calls.preboardingCreate, null);
});

test('valid accepted candidate submission uses posting-owned fields and initializes screening', async () => {
  setupValidPublicApplication();
  const res = responseRecorder();
  await preboardingController.postAddPreboarding(
    {
      body: baseCandidateBody({
        companyMasterID: 10,
        branchMasterID: 20,
        designationID: 30,
      }),
    },
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 200);
  assert.equal(calls.preboardingCreate.companyMasterID, 10);
  assert.equal(calls.preboardingCreate.branchMasterID, 20);
  assert.equal(calls.preboardingCreate.designationID, 30);
  assert.equal(calls.preboardingCreate.userNumber, '15551234567');
  assert.equal(calls.preboardingCreate.preboardingstatus, 'Screening');
  assert.equal(calls.preboardingCreate.preboardingMasterID, 50);
  assert.equal(calls.preboardingCreate.jobApplicationID, 100);
  assert.deepEqual(calls.designationFindOne.where, {
    designationId: 30,
    companyMasterID: 10,
    status: 1,
  });
  assert.equal(transactionCalls.pop(), 'commit');
});

test('public creation accepts the explicit initial screening state', async () => {
  setupValidPublicApplication();
  const res = responseRecorder();
  await preboardingController.postAddPreboarding(
    { body: baseCandidateBody({ preboardingstatus: 'Screening' }) },
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 200);
  assert.equal(calls.preboardingCreate.preboardingstatus, 'Screening');
  assert.equal(transactionCalls.pop(), 'commit');
});
