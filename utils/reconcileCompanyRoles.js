const FormMaster = require('../models/formMaster');
const ProductPermission = require('../models/productPermission');
const RoleMaster = require('../models/roleMaster');
const RolePermission = require('../models/rolePermission');
const { roleType, companyAccessType } = require('./dbUtils');
const { buildRolePermissionEntries } = require('./registrationPermissions');

async function reconcileCompanyRoles({
  companyMasterID,
  productMasterID,
  actor,
  transaction,
  formMasterIDs: requestedFormMasterIDs,
}) {
  const productPermissions = await ProductPermission.findAll({
    raw: true,
    where: { productMasterID, status: 1 },
    attributes: ['formMasterID', 'operationID', 'status'],
    transaction,
  });
  const formMasterIDs = [
    ...new Set(productPermissions.map((permission) => permission.formMasterID)),
  ];
  const forms = formMasterIDs.length
    ? await FormMaster.findAll({
        raw: true,
        where: { formMasterID: formMasterIDs, status: 1 },
        attributes: ['formMasterID', 'defaultRight'],
        transaction,
      })
    : [];
  const activeFormIDs = new Set(forms.map((form) => String(form.formMasterID)));
  if (
    requestedFormMasterIDs !== undefined &&
    requestedFormMasterIDs.some((formID) => !activeFormIDs.has(String(formID)))
  ) {
    const error = new Error(
      'One or more selected modules are not entitled by the selected product.'
    );
    error.statusCode = 400;
    throw error;
  }
  const requestedFormIDs =
    requestedFormMasterIDs === undefined
      ? activeFormIDs
      : new Set(requestedFormMasterIDs.map(String));
  const activeForms = new Set(
    [...requestedFormIDs].filter((formID) => activeFormIDs.has(formID))
  );
  const entitledPermissions = new Set(
    productPermissions
      .filter((permission) => activeForms.has(String(permission.formMasterID)))
      .map(
        (permission) => `${permission.formMasterID}:${permission.operationID}`
      )
  );
  const selectedProductPermissions = productPermissions.filter((permission) =>
    activeForms.has(String(permission.formMasterID))
  );
  const roles = await RoleMaster.findAll({
    where: {
      companyMasterID,
      roleType: roleType.COMPANY_WISE,
      status: 1,
    },
    transaction,
  });
  const rolesByName = { Admin: [], Employee: [] };
  roles.forEach((role) => {
    if (role.roleName === 'Admin' || role.roleName === 'Employee') {
      rolesByName[role.roleName].push(role);
    }
  });

  await Promise.all(
    Object.keys(rolesByName).map(async (roleName) => {
      if (!rolesByName[roleName].length) {
        const role = await RoleMaster.create(
          {
            roleName,
            roleType: roleType.COMPANY_WISE,
            companyAccessType: companyAccessType.OWN_COMPANY,
            companyMasterID,
            createBy: actor.userMasterId,
            createByIp: actor.userIpAddress,
          },
          { user: actor, transaction }
        );
        rolesByName[roleName].push(role);
      }
      await Promise.all(
        rolesByName[roleName]
          .filter(
            (role) =>
              role.roleType !== roleType.COMPANY_WISE ||
              role.companyAccessType !== companyAccessType.OWN_COMPANY
          )
          .map((role) =>
            role.update(
              {
                roleType: roleType.COMPANY_WISE,
                companyAccessType: companyAccessType.OWN_COMPANY,
              },
              { user: actor, transaction }
            )
          )
      );
    })
  );

  const roleIDs = roles.map((role) => role.roleMasterID);
  const rolePermissions = roleIDs.length
    ? await RolePermission.findAll({
        raw: true,
        where: { roleMasterID: roleIDs },
        attributes: [
          'rolePermissionID',
          'roleMasterID',
          'formMasterID',
          'operationID',
        ],
        transaction,
      })
    : [];
  const standardRoleIDs = new Set(
    rolesByName.Admin.concat(rolesByName.Employee).map(
      (role) => role.roleMasterID
    )
  );
  const removePermissionIDs = rolePermissions
    .filter((permission) => {
      const key = `${permission.formMasterID}:${permission.operationID}`;
      return (
        standardRoleIDs.has(permission.roleMasterID) ||
        !entitledPermissions.has(key)
      );
    })
    .map((permission) => permission.rolePermissionID);

  if (removePermissionIDs.length) {
    await RolePermission.destroy({
      where: { rolePermissionID: removePermissionIDs },
      hooks: true,
      individualHooks: true,
      user: actor,
      transaction,
    });
  }

  const selectedForms = forms.filter((form) =>
    activeForms.has(String(form.formMasterID))
  );
  const formsByName = {
    Admin: selectedForms,
    Employee: selectedForms.filter((form) => form.defaultRight === true),
  };
  const entries = Object.entries(rolesByName).flatMap(
    ([roleName, companyRoles]) =>
      companyRoles.flatMap((role) =>
        buildRolePermissionEntries(
          selectedProductPermissions,
          formsByName[roleName],
          role.roleMasterID,
          actor.userMasterId,
          actor.userIpAddress,
          roleName === 'Employee'
        )
      )
  );

  if (entries.length) {
    await RolePermission.bulkCreate(entries, { transaction });
  }

  return rolesByName;
}

module.exports = { reconcileCompanyRoles };
