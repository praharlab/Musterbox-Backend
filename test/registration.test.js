const test = require('node:test');
const assert = require('node:assert/strict');
const { Sequelize } = require('sequelize');
const bcrypt = require('bcrypt');
const logger = require('../config/logger');
const message = require('../response_message/message');
const { companyAccessType } = require('../utils/dbUtils');

process.env.MUSTERBOX_DEFAULT_PRODUCT_MASTER_ID = '1';
process.env.MUSTERBOX_PRODUCTS_WITHOUT_SALARY = '9';

const fakeSequelize = new Sequelize('musterbox_test', 'test', 'test', {
  dialect: 'postgres',
  logging: false,
});
const databaseConfigPath = require.resolve('../config/database');
const originalDatabaseModule = require.cache[databaseConfigPath];
require.cache[databaseConfigPath] = {
  id: databaseConfigPath,
  filename: databaseConfigPath,
  loaded: true,
  exports: fakeSequelize,
};
const registrationController = require('../controllers/registration.controller');

if (originalDatabaseModule) {
  require.cache[databaseConfigPath] = originalDatabaseModule;
} else {
  delete require.cache[databaseConfigPath];
}

const ProductMaster = require('../models/productMaster');
const ProductPermission = require('../models/productPermission');
const FormMaster = require('../models/formMaster');
const RoleMaster = require('../models/roleMaster');
const RolePermission = require('../models/rolePermission');
const CompanyMaster = require('../models/companyMaster');
const CompanySubscription = require('../models/subscriptionPlan');
const UserMaster = require('../models/userMaster');
const UserRole = require('../models/userRole');
const LeadMaster = require('../models/leadMaster');
const BiometricIntegration = require('../models/biometricIntegration');
const BranchMaster = require('../models/branchMaster');
const EmployeeBranch = require('../models/employeeBranch');
const Department = require('../models/department');
const EmployeeDepartment = require('../models/employeeDepartment');
const Designation = require('../models/designation');
const EmployeeDesignation = require('../models/employeeDesignation');
const EmployeeJoiningDetails = require('../models/employeeJoiningDetails');
const Shift = require('../models/shift');
const ShiftTime = require('../models/shiftTime');
const EmployeeShift = require('../models/employeeShift');
const HRSalaryFields = require('../models/hrSalaryFields');
const HRLeaveTypes = require('../models/hrLeaveTypes');
const IncentiveType = require('../models/incentivetype');
const TaskStages = require('../models/tasks_stages');

function stub(t, target, method, implementation) {
  const original = Object.getOwnPropertyDescriptor(target, method);
  Object.defineProperty(target, method, {
    configurable: true,
    writable: true,
    value: implementation,
  });
  t.after(() => {
    if (original) {
      Object.defineProperty(target, method, original);
    } else {
      Reflect.deleteProperty(target, method);
    }
  });
}

function createTransaction(
  t,
  { commitError = null, rollbackError = null } = {}
) {
  const transaction = {
    commitCalls: 0,
    rollbackCalls: 0,
    finished: undefined,
    async commit() {
      this.commitCalls += 1;
      try {
        if (commitError) {
          throw commitError;
        }
      } finally {
        this.finished = 'commit';
      }
    },
    async rollback() {
      if (this.finished) {
        throw new Error(
          `Transaction cannot be rolled back because it has been finished with state: ${this.finished}`
        );
      }
      this.rollbackCalls += 1;
      if (rollbackError) {
        throw rollbackError;
      }
      this.finished = 'rollback';
    },
  };
  stub(t, fakeSequelize, 'transaction', async () => transaction);
  return transaction;
}

function recordWrite(writes, name, values, options) {
  writes.push({ name, values, options });
}

function stubCreate(t, model, name, writes, resultFactory = () => ({})) {
  let callCount = 0;
  stub(t, model, 'create', async (values, options) => {
    recordWrite(writes, name, values, options);
    const result = resultFactory(callCount, values);
    callCount += 1;
    return result;
  });
}

function stubBulkCreate(t, model, name, writes, onCall) {
  stub(t, model, 'bulkCreate', async (values, options) => {
    recordWrite(writes, name, values, options);
    if (onCall) {
      await onCall(values, options);
    }
    return values;
  });
}

function configureSuccessfulRegistration(
  t,
  {
    failOnWrite = null,
    commitError = null,
    rollbackError = null,
    failureError = null,
  } = {}
) {
  const transaction = createTransaction(t, { commitError, rollbackError });
  const writes = [];
  const generatedUserMasterID = 77;
  const failBulkWrite = async (name) => {
    if (failOnWrite === name) {
      throw failureError || new Error(`${name} failed`);
    }
  };

  stub(t, ProductMaster, 'findOne', async () => ({
    productMasterID: 1,
    status: 1,
    totalUser: 2500,
    totalTracking: 2500,
  }));
  stub(t, UserMaster, 'findAll', async () => []);
  stub(t, bcrypt, 'genSalt', async () => 'test-salt');
  stub(t, bcrypt, 'hashSync', (password) => `hashed:${password}`);
  stub(t, CompanyMaster, 'create', async (values, options) => {
    recordWrite(writes, 'company.create', values, options);
    return {
      companyMasterID: 42,
      async update(updateValues, updateOptions) {
        recordWrite(writes, 'company.update', updateValues, updateOptions);
      },
    };
  });
  stubCreate(t, UserMaster, 'user.create', writes, () => ({
    userMasterID: generatedUserMasterID,
  }));
  stubCreate(t, CompanySubscription, 'subscription.create', writes);
  stub(t, BiometricIntegration, 'findOne', async () => null);
  stubCreate(t, BiometricIntegration, 'biometric.create', writes);
  stub(t, ProductPermission, 'findAll', async () => [
    { formMasterID: 10, operationID: 1, status: 1 },
  ]);
  stub(t, FormMaster, 'findAll', async () => [
    { formMasterID: 10, defaultRight: true },
  ]);
  stubCreate(t, RoleMaster, 'role.create', writes, (callCount) => ({
    roleMasterID: 90 + callCount,
  }));
  stubBulkCreate(t, RolePermission, 'permission.bulkCreate', writes, async () => {
    if (failOnWrite === 'permission.bulkCreate') {
      throw failureError || new Error('permission creation failed');
    }
  });
  stubCreate(t, UserRole, 'userRole.create', writes);
  stub(t, LeadMaster, 'update', async (values, options) => {
    recordWrite(writes, 'lead.update', values, options);
  });
  stubCreate(t, BranchMaster, 'branch.create', writes, () => ({
    branchMasterID: 51,
  }));
  stubCreate(t, EmployeeBranch, 'employeeBranch.create', writes);
  stubCreate(t, Department, 'department.create', writes, () => ({
    departmentId: 52,
  }));
  stubCreate(t, EmployeeDepartment, 'employeeDepartment.create', writes);
  stubCreate(t, Designation, 'designation.create', writes, () => ({
    designationId: 53,
  }));
  stubCreate(t, EmployeeDesignation, 'employeeDesignation.create', writes);
  stubCreate(t, EmployeeJoiningDetails, 'employeeJoining.create', writes);
  stubCreate(t, Shift, 'shift.create', writes, () => ({ shiftID: 54 }));
  stubBulkCreate(t, ShiftTime, 'shiftTime.bulkCreate', writes);
  stubCreate(t, EmployeeShift, 'employeeShift.create', writes);
  stubBulkCreate(t, HRSalaryFields, 'salaryFields.bulkCreate', writes, () =>
    failBulkWrite('salaryFields.bulkCreate')
  );
  stubBulkCreate(t, HRLeaveTypes, 'leaveTypes.bulkCreate', writes, () =>
    failBulkWrite('leaveTypes.bulkCreate')
  );
  stubBulkCreate(t, IncentiveType, 'incentive.bulkCreate', writes, () =>
    failBulkWrite('incentive.bulkCreate')
  );
  stubBulkCreate(t, TaskStages, 'taskStages.bulkCreate', writes, () =>
    failBulkWrite('taskStages.bulkCreate')
  );

  return { transaction, writes, generatedUserMasterID };
}

async function callRegistration(body = {}) {
  const errors = [];
  const responses = [];
  let nextCalls = 0;
  let responseStatus;
  const response = {
    status(status) {
      responseStatus = status;
      return this;
    },
    json(payload) {
      responses.push({ status: responseStatus, payload });
      return this;
    },
  };

  await registrationController.postRegisterCompany(
    { body },
    response,
    (error) => {
      nextCalls += 1;
      errors.push(error);
    }
  );
  return { errors, responses, nextCalls };
}

const validRegistrationBody = {
  companyName: 'Fresh Musterbox Company',
  companyAddress: 'Test Address',
  cityMasterID: 1,
  firstName: 'Test',
  lastName: 'Administrator',
  userNumber: '1000000000',
  email: 'admin@example.invalid',
  password: 'test-password',
  biometricSerialNo: 'TEST-BIOMETRIC',
  leadMasterID: 15,
};

test('registration rejects a missing configured product before writes and rolls back', async (t) => {
  const transaction = createTransaction(t);
  stub(t, ProductMaster, 'findOne', async () => null);
  stub(t, CompanyMaster, 'create', async () => {
    assert.fail('Company creation must not start before product validation.');
  });

  const { errors, responses } = await callRegistration(validRegistrationBody);

  assert.equal(transaction.rollbackCalls, 1);
  assert.equal(transaction.commitCalls, 0);
  assert.equal(errors.length, 1);
  assert.match(errors[0].message, /product master ID 1 does not exist/i);
  assert.deepEqual(responses, []);
});

test('bootstrap models allow null creators and retain required user fields', async () => {
  const company = CompanyMaster.build({
    companyName: 'Fresh Musterbox Company',
    companyAddress: 'Test Address',
    createBy: null,
  });
  const firstUser = UserMaster.build({
    firstName: 'Test',
    userNumber: '1000000000',
    companyMasterId: 42,
    admin: 0,
    createBy: null,
  });
  const userWithoutName = UserMaster.build({
    userNumber: '1000000000',
    companyMasterId: 42,
    admin: 0,
    createBy: null,
  });

  await assert.doesNotReject(() => company.validate());
  await assert.doesNotReject(() => firstUser.validate());
  await assert.rejects(() => userWithoutName.validate(), {
    name: 'SequelizeValidationError',
  });
});

test('registration bootstraps the first company and propagates the generated admin ID', async (t) => {
  const { transaction, writes, generatedUserMasterID } =
    configureSuccessfulRegistration(t);
  const { errors, responses, nextCalls } = await callRegistration(
    { ...validRegistrationBody, admin: 2 }
  );

  assert.deepEqual(errors, []);
  assert.deepEqual(
    writes.slice(0, 3).map((write) => write.name),
    ['company.create', 'user.create', 'company.update']
  );
  assert.equal(writes[0].values.createBy, null);
  assert.equal(writes[1].values.companyMasterId, 42);
  assert.equal(writes[1].values.admin, 0);
  assert.equal(writes[1].values.createBy, null);
  assert.equal(writes[1].values.password, 'hashed:test-password');
  assert.equal(writes[2].values.createBy, generatedUserMasterID);
  assert.equal(writes[2].options.transaction, transaction);

  for (const write of writes) {
    assert.equal(write.options.transaction, transaction, write.name);
  }

  const postBootstrapWrites = writes.slice(3);
  const creatorDependentWriteNames = new Set([
    'subscription.create',
    'biometric.create',
    'role.create',
    'permission.bulkCreate',
    'userRole.create',
    'branch.create',
    'employeeBranch.create',
    'department.create',
    'employeeDepartment.create',
    'designation.create',
    'employeeDesignation.create',
    'employeeJoining.create',
    'shift.create',
    'employeeShift.create',
    'salaryFields.bulkCreate',
    'leaveTypes.bulkCreate',
    'incentive.bulkCreate',
    'taskStages.bulkCreate',
  ]);
  for (const write of postBootstrapWrites) {
    if (!creatorDependentWriteNames.has(write.name)) continue;
    const rows = Array.isArray(write.values) ? write.values : [write.values];
    assert.ok(rows.length > 0, write.name);
    for (const row of rows) {
      assert.equal(row.createBy, generatedUserMasterID, write.name);
    }
  }

  const subscription = writes.find((write) => write.name === 'subscription.create');
  assert.equal(subscription.values.productMasterID, 1);
  assert.equal(subscription.values.totalUser, 2500);
  assert.equal(subscription.values.totalTracking, 2500);

  const generatedRoles = writes
    .filter((write) => write.name === 'role.create')
    .map((write) => write.values);
  assert.deepEqual(
    generatedRoles.map(({ roleName, companyAccessType: accessType }) => ({
      roleName,
      companyAccessType: accessType,
    })),
    [
      { roleName: 'Admin', companyAccessType: companyAccessType.OWN_COMPANY },
      {
        roleName: 'Employee',
        companyAccessType: companyAccessType.OWN_COMPANY,
      },
    ]
  );

  assert.deepEqual(
    responses,
    [
      {
        status: 200,
        payload: {
          status: 200,
          message: message.usermessage.completeRegistration,
        },
      },
    ]
  );
  assert.equal(transaction.commitCalls, 1);
  assert.equal(transaction.rollbackCalls, 0);
  assert.equal(nextCalls, 0);
});

test('registration rolls back failures after linking the company creator', async (t) => {
  const { transaction, writes, generatedUserMasterID } =
    configureSuccessfulRegistration(t, { failOnWrite: 'permission.bulkCreate' });
  const { errors, responses, nextCalls } = await callRegistration(
    validRegistrationBody
  );

  assert.ok(writes.some((write) => write.name === 'company.update'));
  assert.equal(
    writes.find((write) => write.name === 'company.update').values.createBy,
    generatedUserMasterID
  );
  assert.equal(transaction.rollbackCalls, 1);
  assert.equal(transaction.commitCalls, 0);
  assert.equal(errors.length, 1);
  assert.equal(nextCalls, 1);
  assert.match(errors[0].message, /permission creation failed/);
  assert.deepEqual(responses, []);
});

test('registration forwards a commit failure without rolling back a finished transaction', async (t) => {
  const commitError = Object.assign(
    new Error('deferred company creator constraint failed'),
    { code: '23502' }
  );
  const { transaction } = configureSuccessfulRegistration(t, {
    commitError,
  });
  const { errors, responses, nextCalls } = await callRegistration(
    validRegistrationBody
  );

  assert.equal(transaction.commitCalls, 1);
  assert.equal(transaction.rollbackCalls, 0);
  assert.equal(errors.length, 1);
  assert.equal(errors[0], commitError);
  assert.equal(nextCalls, 1);
  assert.deepEqual(responses, []);
});

test('registration forwards the setup error when rollback also fails', async (t) => {
  const registrationError = new Error('salary field setup failed');
  const rollbackError = new Error('rollback failed');
  const loggedErrors = [];
  stub(t, logger, 'error', (message) => loggedErrors.push(message));
  const { transaction } = configureSuccessfulRegistration(t, {
    failOnWrite: 'salaryFields.bulkCreate',
    failureError: registrationError,
    rollbackError,
  });
  const { errors, responses, nextCalls } = await callRegistration(
    validRegistrationBody
  );

  assert.equal(transaction.rollbackCalls, 1);
  assert.equal(transaction.commitCalls, 0);
  assert.equal(errors.length, 1);
  assert.equal(errors[0], registrationError);
  assert.equal(nextCalls, 1);
  assert.equal(loggedErrors.length, 1);
  assert.match(loggedErrors[0], /rollback failed/);
  assert.deepEqual(responses, []);
});

test('registration rolls back when any required setup bulk write fails', async (t) => {
  for (const writeName of [
    'salaryFields.bulkCreate',
    'leaveTypes.bulkCreate',
    'incentive.bulkCreate',
    'taskStages.bulkCreate',
  ]) {
    await t.test(writeName, async (subtest) => {
      const { transaction, writes } = configureSuccessfulRegistration(subtest, {
        failOnWrite: writeName,
      });
      const { errors, responses } = await callRegistration(
        validRegistrationBody
      );

      assert.ok(writes.some((write) => write.name === writeName));
      assert.equal(transaction.rollbackCalls, 1);
      assert.equal(transaction.commitCalls, 0);
      assert.equal(errors.length, 1);
      assert.match(errors[0].message, /failed/);
      assert.deepEqual(responses, []);
    });
  }
});
