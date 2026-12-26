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

test('menu permissions use only active own-company roles assigned to the authenticated user', async () => {
  const queries = {};
  const restorers = [
    replaceModule('../models/subscriptionPlan', {
      async findOne(options) {
        queries.subscription = options;
        return { productMasterID: 4 };
      },
    }),
    replaceModule('../models/productPermission', {
      async findAll(options) {
        queries.productPermissions = options;
        return [{ formMasterID: 8, operationID: 1 }];
      },
    }),
    replaceModule('../models/roleMaster', {
      async findAll(options) {
        queries.roles = options;
        return [{ roleMasterID: 31 }];
      },
    }),
    replaceModule('../models/userRole', {
      async findAll(options) {
        queries.assignments = options;
        return [{ roleMasterID: 31 }];
      },
    }),
    replaceModule('../models/formMaster', {
      async findAll(options) {
        queries.forms = options;
        return [{ formMasterID: 8, formName: 'Attendance' }];
      },
    }),
    replaceModule('../models/rolePermission', {
      async findAll(options) {
        queries.rights = options;
        return [
          {
            formMasterID: 8,
            operationID: 1,
            operation: { operationName: 'View' },
          },
          {
            formMasterID: 9,
            operationID: 2,
            operation: { operationName: 'View' },
          },
        ];
      },
    }),
  ];
  delete require.cache[require.resolve('../utils/tenantMenuPermissions')];
  const { getTenantMenuPermissions } =
    // eslint-disable-next-line global-require
    require('../utils/tenantMenuPermissions');

  try {
    const permissions = await getTenantMenuPermissions(90, 12);

    assert.equal(queries.subscription.where.companyMasterID, 12);
    assert.equal(queries.subscription.where.status, 1);
    assert.equal(queries.productPermissions.where.productMasterID, 4);
    assert.deepEqual(queries.productPermissions.where.status, 1);
    assert.deepEqual(queries.roles.where, {
      companyMasterID: 12,
      roleType: 'companyWise',
      companyAccessType: 'ownCompany',
      status: 1,
    });
    assert.deepEqual(queries.assignments.where, {
      userMasterID: 90,
      roleMasterID: [31],
      status: 1,
    });
    assert.deepEqual(queries.rights.where, {
      roleMasterID: [31],
      formMasterID: [8],
      status: 1,
    });
    assert.deepEqual(permissions, [
      {
        formName: 'Attendance',
        formMasterID: 8,
        operationName: ['View'],
      },
    ]);
  } finally {
    delete require.cache[require.resolve('../utils/tenantMenuPermissions')];
    restorers.reverse().forEach((restore) => restore());
  }
});

test('no active tenant role assignment returns no menu permissions', async () => {
  const restorers = [
    replaceModule('../models/roleMaster', {
      async findAll() {
        return [{ roleMasterID: 31 }];
      },
    }),
    replaceModule('../models/userRole', {
      async findAll() {
        return [];
      },
    }),
    replaceModule('../models/formMaster', {
      async findAll() {
        throw new Error('Forms must not be loaded without a role assignment.');
      },
    }),
    replaceModule('../models/rolePermission', {}),
    replaceModule('../models/subscriptionPlan', {
      async findOne() {
        return { productMasterID: 4 };
      },
    }),
    replaceModule('../models/productPermission', {
      async findAll() {
        return [{ formMasterID: 8, operationID: 1 }];
      },
    }),
  ];
  delete require.cache[require.resolve('../utils/tenantMenuPermissions')];
  const { getTenantMenuPermissions } =
    // eslint-disable-next-line global-require
    require('../utils/tenantMenuPermissions');

  try {
    assert.deepEqual(await getTenantMenuPermissions(90, 12), []);
  } finally {
    delete require.cache[require.resolve('../utils/tenantMenuPermissions')];
    restorers.reverse().forEach((restore) => restore());
  }
});

test('no active subscription returns no tenant menu permissions', async () => {
  const restorers = [
    replaceModule('../models/subscriptionPlan', {
      async findOne() {
        return null;
      },
    }),
    replaceModule('../models/productPermission', {
      async findAll() {
        throw new Error('Entitlements must not load without a subscription.');
      },
    }),
    replaceModule('../models/roleMaster', {}),
    replaceModule('../models/userRole', {}),
    replaceModule('../models/formMaster', {}),
    replaceModule('../models/rolePermission', {}),
  ];
  delete require.cache[require.resolve('../utils/tenantMenuPermissions')];
  const { getTenantMenuPermissions } =
    // eslint-disable-next-line global-require
    require('../utils/tenantMenuPermissions');

  try {
    assert.deepEqual(await getTenantMenuPermissions(90, 12), []);
  } finally {
    delete require.cache[require.resolve('../utils/tenantMenuPermissions')];
    restorers.reverse().forEach((restore) => restore());
  }
});
