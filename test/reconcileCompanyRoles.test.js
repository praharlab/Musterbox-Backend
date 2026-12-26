const test = require('node:test');
const assert = require('node:assert/strict');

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
    if (originalModule) {
      require.cache[resolvedPath] = originalModule;
    } else {
      delete require.cache[resolvedPath];
    }
  };
}

test('reconciles permissions in place without deleting tenant roles or assignments', async () => {
  const removedPermissionIDs = [];
  const insertedPermissions = [];
  const createdRoles = [];
  const originalRoleIDs = [71, 72, 73];
  const restorers = [
    replaceModule('../models/formMaster', {
      async findAll() {
        return [
          { formMasterID: 10, defaultRight: true },
          { formMasterID: 11, defaultRight: false },
        ];
      },
    }),
    replaceModule('../models/productPermission', {
      async findAll() {
        return [
          { productMasterID: 4, formMasterID: 10, operationID: 1, status: 1 },
          { productMasterID: 4, formMasterID: 11, operationID: 2, status: 1 },
        ];
      },
    }),
    replaceModule('../models/roleMaster', {
      async findAll() {
        return [
          {
            roleMasterID: 71,
            roleName: 'Admin',
            roleType: 'companyWise',
            companyAccessType: 'ownCompany',
            companyMasterID: 12,
          },
          {
            roleMasterID: 72,
            roleName: 'Employee',
            roleType: 'companyWise',
            companyAccessType: 'ownCompany',
            companyMasterID: 12,
          },
          {
            roleMasterID: 73,
            roleName: 'Custom HR',
            roleType: 'companyWise',
            companyMasterID: 12,
          },
        ];
      },
      async create(values) {
        createdRoles.push(values);
        return { ...values, roleMasterID: 99 };
      },
    }),
    replaceModule('../models/rolePermission', {
      async findAll() {
        return [
          {
            rolePermissionID: 1,
            roleMasterID: 71,
            formMasterID: 99,
            operationID: 9,
          },
          {
            rolePermissionID: 2,
            roleMasterID: 72,
            formMasterID: 10,
            operationID: 1,
          },
          {
            rolePermissionID: 3,
            roleMasterID: 73,
            formMasterID: 11,
            operationID: 2,
          },
          {
            rolePermissionID: 4,
            roleMasterID: 73,
            formMasterID: 99,
            operationID: 9,
          },
        ];
      },
      async destroy({ where, transaction }) {
        assert.equal(transaction.id, 'transaction');
        removedPermissionIDs.push(...where.rolePermissionID);
      },
      async bulkCreate(entries, { transaction }) {
        assert.equal(transaction.id, 'transaction');
        insertedPermissions.push(...entries);
      },
    }),
  ];
  delete require.cache[require.resolve('../utils/reconcileCompanyRoles')];
  // eslint-disable-next-line global-require
  const { reconcileCompanyRoles } = require('../utils/reconcileCompanyRoles');
  try {
    const rolesByName = await reconcileCompanyRoles({
      companyMasterID: 12,
      productMasterID: 4,
      formMasterIDs: [10],
      actor: { userMasterId: 5, userIpAddress: '127.0.0.1' },
      transaction: { id: 'transaction' },
    });

    assert.deepEqual(
      Object.values(rolesByName)
        .flat()
        .map((role) => role.roleMasterID),
      originalRoleIDs.slice(0, 2)
    );
    assert.deepEqual(createdRoles, []);
    assert.deepEqual(removedPermissionIDs.sort(), [1, 2, 3, 4]);
    assert.deepEqual(
      insertedPermissions.map(
        ({ roleMasterID, formMasterID, operationID }) => ({
          roleMasterID,
          formMasterID,
          operationID,
        })
      ),
      [
        { roleMasterID: 71, formMasterID: 10, operationID: 1 },
        { roleMasterID: 72, formMasterID: 10, operationID: 1 },
      ]
    );
  } finally {
    delete require.cache[require.resolve('../utils/reconcileCompanyRoles')];
    restorers.reverse().forEach((restore) => restore());
  }
});

test('rejects selected modules outside the active product entitlement', async () => {
  const restorers = [
    replaceModule('../models/formMaster', {
      async findAll() {
        return [{ formMasterID: 10, defaultRight: true }];
      },
    }),
    replaceModule('../models/productPermission', {
      async findAll() {
        return [{ formMasterID: 10, operationID: 1, status: 1 }];
      },
    }),
    replaceModule('../models/roleMaster', {}),
    replaceModule('../models/rolePermission', {}),
  ];
  delete require.cache[require.resolve('../utils/reconcileCompanyRoles')];
  // eslint-disable-next-line global-require
  const { reconcileCompanyRoles } = require('../utils/reconcileCompanyRoles');
  try {
    await assert.rejects(
      reconcileCompanyRoles({
        companyMasterID: 12,
        productMasterID: 4,
        formMasterIDs: [99],
        actor: { userMasterId: 5, userIpAddress: '127.0.0.1' },
        transaction: { id: 'transaction' },
      }),
      {
        message:
          'One or more selected modules are not entitled by the selected product.',
        statusCode: 400,
      }
    );
  } finally {
    delete require.cache[require.resolve('../utils/reconcileCompanyRoles')];
    restorers.reverse().forEach((restore) => restore());
  }
});
