const test = require('node:test');
const assert = require('node:assert/strict');
const Module = require('node:module');

const employeeBranchModel = {};
const calls = {};
const userMaster = {
  async findAndCountAll(options) {
    calls.userCountQueries.push(options);
    return { rows: [], count: 0 };
  },
  async findAll(options) {
    calls.userFindQueries.push(options);
    return [];
  },
  async count() {
    return 0;
  },
  async findOne() {
    return null;
  },
  async create(values, options) {
    calls.userCreates.push({ values, options });
    return {
      userMasterID: 901,
      email: values.email,
      userNumber: values.userNumber,
    };
  },
};
const roleMaster = {
  async findOne(options) {
    calls.roleFindQueries.push(options);
    return calls.employeeRoleResult;
  },
};
const userRole = {
  async create(values, options) {
    calls.userRoleCreates.push({ values, options });
  },
};
const employeeJoiningDetails = {
  async findAndCountAll(options) {
    calls.joiningCountQuery = options;
    return { rows: [], count: 0 };
  },
  async findAll(options) {
    calls.joiningListQuery = options;
    return [];
  },
};
const companyMaster = {
  async findAll() {
    return (
      calls.companyFindAllResult || [{ companyMasterID: 100 }]
    );
  },
  async findOne() {
    return {
      parentCompanyMasterID: null,
      fileUploadType: null,
    };
  },
};
const authorizationModel = { async findAll() { return []; } };
const emptyModel = {
  async findAll() {
    return [];
  },
  async findAndCountAll() {
    return { rows: [], count: 0 };
  },
  async findOne() {
    return null;
  },
};

const originalLoad = Module._load;
Module._load = function (request, parent, isMain) {
  if (request === '../models/userMaster') return userMaster;
  if (request === '../models/roleMaster') return roleMaster;
  if (request === '../models/userRole') return userRole;
  if (request === '../models/companyMaster') return companyMaster;
  if (request === '../models/employeeJoiningDetails') {
    return employeeJoiningDetails;
  }
  if (request === '../models/employeeBranch') return employeeBranchModel;
  if (
    request === '../models/AuthorizationDetails' ||
    request === '../models/authorizationCriteriaMaster'
  ) {
    return authorizationModel;
  }
  if (request.startsWith('../models/')) return emptyModel;
  if (request === '../response_message/message') {
    return {
      usermessage: {
        usernotfound: 'User not found',
        companycontact: 'User created',
      },
    };
  }
  if (request === 'sequelize') {
    return {
      Sequelize: {
        literal: (value) => ({ literal: value }),
        col: (value) => ({ col: value }),
        Op: {
          and: Symbol('and'),
          eq: Symbol('eq'),
          gte: Symbol('gte'),
          in: Symbol('in'),
          iLike: Symbol('iLike'),
          lte: Symbol('lte'),
          ne: Symbol('ne'),
          or: Symbol('or'),
        },
      },
    };
  }
  if (request === '../config/productConfiguration') {
    return { hasSalaryFeatures: () => false };
  }
  if (request === '../config/database') {
    return {
      async transaction() {
        calls.transactionStarts++;
        return {
          async commit() {
            calls.transactionCommits++;
          },
          async rollback() {
            calls.transactionRollbacks++;
          },
        };
      },
    };
  }
  if (request === '../utils/subscriptionLimits') {
    return { isLimitExceeded: () => false };
  }
  if (request === './common.controller') return { executeQuery: async () => [] };
  if (request === '../utils/dbUtils') {
    return {
      authorizationMasterTypes: {},
      FileUploadType: { EMPLOYEE_CODE: 'employeeCode' },
      roleType: { BRANCH_WISE: 'branchWise' },
      companyAccessType: { OWN_COMPANY: 'ownCompany' },
    };
  }
  if (request === '../utils/commonUtilFunctions') {
    return {
      accessibleUsers(userDetails) {
        if (userDetails.role.roleType === 'branchWise') {
          return {
            include: {
              model: employeeBranchModel,
              where: {
                status: 1,
                branchID: userDetails.accessibleBranches,
              },
              required: true,
            },
          };
        }
        return {
          where: {
            companyMasterId:
              userDetails.accessibleCompanies || [userDetails.companyMasterId],
          },
        };
      },
      asiaKolkataDateTime: (date) => date.toISOString(),
      employeeBranch: async () => null,
      employeeDepartment: async () => null,
      employeeDesignation: async () => null,
    };
  }
  if (request === '../utils/exportData') {
    return {
      generateExcel: async () => {},
      generateAuthorozationExcel: async () => {},
      generateAuthorozationExcelWithUserData: async () => {},
      createZipFileForProfilePics: async (rows) => {
        calls.zipRows = rows;
      },
    };
  }
  if (request === '../utils/commonVars') {
    return { userAttributes: [], companyAttributes: [] };
  }
  if (request === 'bcrypt') {
    return {
      async genSalt() {
        return 'test-salt';
      },
      hashSync(password) {
        return `hashed:${password}`;
      },
    };
  }
  if (
    request === 'read-excel-file/node' ||
    request === 'jsonwebtoken' ||
    request === 'moment'
  ) {
    return {};
  }
  return originalLoad.call(this, request, parent, isMain);
};

const controller = require('../controllers/companyContact.controller');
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

function companyUser(overrides = {}) {
  return {
    admin: 3,
    companyMasterId: 100,
    accessibleCompanies: [100],
    accessibleBranches: [],
    role: { roleType: 'companyWise' },
    ...overrides,
  };
}

test.beforeEach(() => {
  Object.keys(calls).forEach((key) => delete calls[key]);
  calls.userCountQueries = [];
  calls.userFindQueries = [];
  calls.userCreates = [];
  calls.roleFindQueries = [];
  calls.userRoleCreates = [];
  calls.employeeRoleResult = null;
  calls.transactionStarts = 0;
  calls.transactionCommits = 0;
  calls.transactionRollbacks = 0;
});

test('company user creation rejects numeric Platform Super Admin assignment', async () => {
  const res = response();
  await controller.postAddCompanyContact(
    { body: { admin: 2 } },
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 403);
  assert.match(res.body.msg, /cannot be created through this endpoint/i);
  assert.equal(calls.transactionStarts, 0);
  assert.equal(calls.userCreates.length, 0);
});

test('company user creation rejects string and equivalent Platform Super Admin values', async () => {
  for (const admin of ['2', '02', '2.0', ' 2 ', ['2']]) {
    const res = response();
    await controller.postAddCompanyContact({ body: { admin } }, res, assert.fail);

    assert.equal(res.statusCode, 403, `Expected admin=${JSON.stringify(admin)} to be rejected`);
    assert.equal(calls.transactionStarts, 0);
  }

  assert.equal(calls.userCreates.length, 0);
});

test('company user creation ignores forged admin and role IDs', async () => {
  calls.employeeRoleResult = { roleMasterID: 55 };
  calls.companyFindAllResult = [
    {
      companyMasterID: 100,
      parentCompanyMasterID: 0,
      companySubscriptions: [{ totalUser: 10 }],
    },
  ];
  const res = response();
  await controller.postAddCompanyContact(
    {
      body: {
        admin: 3,
        companyMasterID: 100,
        roleMasterID: 999,
        firstName: 'Test',
        userNumber: '1000000000',
        password: 'test-password',
      },
      userDetails: { userMasterId: 7, userIpAddress: '127.0.0.1' },
      files: {},
    },
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 200);
  assert.equal(calls.transactionStarts, 1);
  assert.equal(calls.transactionCommits, 1);
  assert.equal(calls.userCreates.length, 1);
  assert.equal(calls.userCreates[0].values.admin, 0);
  assert.equal(calls.userCreates[0].values.password, 'hashed:test-password');
  assert.deepEqual(calls.roleFindQueries[0].where, {
    companyMasterID: 100,
    roleName: 'Employee',
    companyAccessType: 'ownCompany',
    status: 1,
  });
  assert.equal(calls.userRoleCreates.length, 1);
  assert.equal(calls.userRoleCreates[0].values.roleMasterID, 55);
});

test('company user creation rolls back when no active own-company Employee role exists', async () => {
  calls.companyFindAllResult = [
    {
      companyMasterID: 100,
      parentCompanyMasterID: 0,
      companySubscriptions: [{ totalUser: 10 }],
    },
  ];
  const res = response();
  await controller.postAddCompanyContact(
    {
      body: {
        admin: 0,
        companyMasterID: 100,
        roleMasterID: 999,
        firstName: 'Test',
        userNumber: '1000000000',
        password: 'test-password',
      },
      userDetails: { userMasterId: 7, userIpAddress: '127.0.0.1' },
      files: {},
    },
    res,
    assert.fail
  );

  assert.equal(res.statusCode, 409);
  assert.match(res.body.message, /active own-company Employee role/i);
  assert.equal(calls.transactionStarts, 1);
  assert.equal(calls.transactionRollbacks, 1);
  assert.equal(calls.transactionCommits, 0);
  assert.equal(calls.userCreates.length, 0);
  assert.equal(calls.userRoleCreates.length, 0);
});

test('employee exports default to the caller company when company IDs are omitted', async () => {
  const firstResponse = response();
  await controller.exportuserExcel(
    { body: { exportData: true }, userDetails: companyUser() },
    firstResponse,
    assert.fail
  );
  assert.deepEqual(calls.userFindQueries[0].where.companyMasterId, [100]);

  calls.userFindQueries = [];
  const secondResponse = response();
  await controller.exportUsersAllData(
    { body: { exportData: true }, userDetails: companyUser() },
    secondResponse,
    assert.fail
  );
  assert.deepEqual(calls.userFindQueries[0].where.companyMasterId, [100]);
});

test('Company Admin cannot export another company or an unassigned branch', async () => {
  const companyResponse = response();
  await controller.exportuserExcel(
    {
      body: { companyMasterID: 200, exportData: true },
      userDetails: companyUser(),
    },
    companyResponse,
    assert.fail
  );
  assert.equal(companyResponse.statusCode, 403);
  assert.equal(calls.userFindQueries.length, 0);

  const branchResponse = response();
  await controller.bulkDownloadProfilePics(
    {
      body: { companyMasterID: 100, branchMasterID: 502 },
      userDetails: companyUser({
        accessibleBranches: [501],
        role: { roleType: 'branchWise' },
      }),
    },
    branchResponse,
    assert.fail
  );
  assert.equal(branchResponse.statusCode, 403);
  assert.equal(calls.userCountQueries.length, 0);
});

test('branch export and profile-picture download are constrained to assigned branches', async () => {
  const branchUser = companyUser({
    accessibleBranches: [501],
    role: { roleType: 'branchWise' },
  });
  const exportResponse = response();
  await controller.exportuserExcel(
    { body: { exportData: true }, userDetails: branchUser },
    exportResponse,
    assert.fail
  );
  const exportBranch = calls.userFindQueries[0].include.find(
    (include) => include.model === employeeBranchModel
  );
  assert.deepEqual(exportBranch.where.branchID, [501]);
  assert.equal(exportBranch.required, true);

  calls.userCountQueries = [];
  const downloadResponse = response();
  await controller.bulkDownloadProfilePics(
    { body: {}, userDetails: branchUser },
    downloadResponse,
    assert.fail
  );
  const downloadBranch = calls.userCountQueries[0].include.find(
    (include) => include.model === employeeBranchModel
  );
  assert.deepEqual(downloadBranch.where.branchID, [501]);
  assert.equal(downloadBranch.required, true);
});

test('Company Admin may filter their own company export by branch', async () => {
  const res = response();
  await controller.bulkDownloadProfilePics(
    {
      body: { branchMasterID: 502 },
      userDetails: companyUser(),
    },
    res,
    assert.fail
  );
  assert.deepEqual(calls.userCountQueries[0].where.companyMasterId, [100]);
  const branch = calls.userCountQueries[0].include.find(
    (include) => include.model === employeeBranchModel
  );
  assert.deepEqual(branch.where.branchID, [502]);
  assert.equal(branch.required, true);
});

test('Platform Super Admin cannot export customer employees', async () => {
  const res = response();
  await controller.exportuserExcel(
    {
      body: { companyMasterID: 200, exportData: true },
      userDetails: companyUser({ admin: 2, accessibleCompanies: [] }),
    },
    res,
    assert.fail
  );
  assert.equal(res.statusCode, 403);
  assert.equal(calls.userFindQueries.length, 0);
});

test('authorization exports constrain company users and branch assignments', async () => {
  const branchUser = companyUser({
    accessibleBranches: [501],
    role: { roleType: 'branchWise' },
  });
  const oldExportResponse = response();
  await controller.ExportAuthorizationDetails(
    { query: { companyMasterID: '100' }, userDetails: branchUser },
    oldExportResponse,
    assert.fail
  );
  assert.equal(oldExportResponse.statusCode, 200);
  assert.ok(calls.userFindQueries[0]);
  const oldExportQuery = calls.userFindQueries[0];
  const oldExportBranch = Array.isArray(oldExportQuery.include)
    ? oldExportQuery.include[0]
    : oldExportQuery.include;
  assert.equal(oldExportBranch.model, employeeBranchModel);
  assert.deepEqual(oldExportBranch.where.branchID, [501]);
  assert.equal(oldExportBranch.required, true);

  calls.userFindQueries = [];
  const newExportResponse = response();
  await controller.ExportAuthorizationDetailsNEW(
    {
      query: {
        companyMasterID: '100',
        branchMasterID: '501',
      },
      userDetails: branchUser,
    },
    newExportResponse,
    assert.fail
  );
  const joiningUser = calls.joiningListQuery.include.find(
    (include) => include.model === userMaster
  );
  const joiningBranch = joiningUser.include.find(
    (include) => include.model === employeeBranchModel
  );
  assert.deepEqual(joiningBranch.where.branchID, [501]);
  assert.equal(joiningBranch.required, true);
  assert.deepEqual(calls.userFindQueries[0].where.companyMasterId, [100]);
  const allUsersBranch = calls.userFindQueries[0].include.find(
    (include) => include.model === employeeBranchModel
  );
  assert.deepEqual(allUsersBranch.where.branchID, [501]);
  assert.equal(allUsersBranch.required, true);
});
