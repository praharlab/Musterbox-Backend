const { Op } = require('sequelize');
const FormMaster = require('../models/formMaster');
const RoleMaster = require('../models/roleMaster');
const RolePermission = require('../models/rolePermission');
const UserRole = require('../models/userRole');
const operation = require('../models/operation');
const ProductPermission = require('../models/productPermission');
const SubscriptionPlan = require('../models/subscriptionPlan');
const { roleType, companyAccessType } = require('./dbUtils');

async function getTenantMenuPermissions(userMasterID, companyMasterID) {
  const today = new Date().toISOString().slice(0, 10);
  const activeSubscription = await SubscriptionPlan.findOne({
    raw: true,
    attributes: ['productMasterID'],
    where: {
      companyMasterID,
      status: 1,
      startDate: { [Op.lte]: today },
      endDate: { [Op.gte]: today },
    },
  });
  if (!activeSubscription) return [];

  const productPermissions = await ProductPermission.findAll({
    raw: true,
    attributes: ['formMasterID', 'operationID'],
    where: { productMasterID: activeSubscription.productMasterID, status: 1 },
  });
  const entitledPermissions = new Set(
    productPermissions.map(
      (permission) => `${permission.formMasterID}:${permission.operationID}`
    )
  );
  if (!entitledPermissions.size) return [];

  const roles = await RoleMaster.findAll({
    raw: true,
    attributes: ['roleMasterID'],
    where: {
      companyMasterID,
      roleType: roleType.COMPANY_WISE,
      companyAccessType: companyAccessType.OWN_COMPANY,
      status: 1,
    },
  });
  if (!roles.length) return [];

  const roleIDs = roles.map((role) => role.roleMasterID);
  const assignments = await UserRole.findAll({
    raw: true,
    attributes: ['roleMasterID'],
    where: { userMasterID, roleMasterID: roleIDs, status: 1 },
  });
  const assignedRoleIDs = [
    ...new Set(assignments.map((assignment) => assignment.roleMasterID)),
  ];
  if (!assignedRoleIDs.length) return [];

  const forms = await FormMaster.findAll({
    raw: true,
    attributes: ['formMasterID', 'formName'],
    where: { status: 1 },
  });
  if (!forms.length) return [];

  const rights = await RolePermission.findAll({
    where: {
      roleMasterID: assignedRoleIDs,
      formMasterID: forms.map((form) => form.formMasterID),
      status: 1,
    },
    include: [
      { model: FormMaster, attributes: ['formName'], required: true },
      {
        model: operation,
        attributes: ['operationName'],
        required: true,
      },
    ],
  });
  const formNames = new Map(
    forms.map((form) => [String(form.formMasterID), form.formName])
  );
  const result = new Map();
  rights.forEach((right) => {
    if (
      !entitledPermissions.has(`${right.formMasterID}:${right.operationID}`)
    ) {
      return;
    }
    const formName = formNames.get(String(right.formMasterID));
    const operationName = right.operation && right.operation.operationName;
    if (!formName || !operationName) return;

    const key = String(right.formMasterID);
    if (!result.has(key)) {
      result.set(key, {
        formName,
        formMasterID: right.formMasterID,
        operationName: [],
      });
    }
    const formRights = result.get(key);
    if (!formRights.operationName.includes(operationName)) {
      formRights.operationName.push(operationName);
    }
  });

  return [...result.values()];
}

module.exports = { getTenantMenuPermissions };
