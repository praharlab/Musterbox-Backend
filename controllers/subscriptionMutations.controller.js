const { Op } = require('sequelize');
const sequelize = require('../config/database');
const CompanyMaster = require('../models/companyMaster');
const ProductMaster = require('../models/productMaster');
const SubscriptionPlan = require('../models/subscriptionPlan');
const RoleMaster = require('../models/roleMaster');
const RolePermission = require('../models/rolePermission');
const ProductPermission = require('../models/productPermission');
const FormMaster = require('../models/formMaster');
const { roleType, companyAccessType } = require('../utils/dbUtils');
const { reconcileCompanyRoles } = require('../utils/reconcileCompanyRoles');
const commonUtilFunctions = require('../utils/commonUtilFunctions');
const message = require('../response_message/message');

const addWeekOffHolidayWithTransaction =
  commonUtilFunctions.add_WeekOffHoliday_With_Transaction;

function invalidRequest(messageText, statusCode = 400) {
  const error = new Error(messageText);
  error.statusCode = statusCode;
  return error;
}

function validDate(value) {
  if (typeof value !== 'string' || !/^\d{4}-\d{2}-\d{2}$/.test(value)) {
    return false;
  }
  const date = new Date(`${value}T00:00:00.000Z`);
  return (
    !Number.isNaN(date.getTime()) && date.toISOString().slice(0, 10) === value
  );
}

function limitValue(value, label, maximum) {
  const parsed = Number(value);
  if (
    (typeof value !== 'number' &&
      !(typeof value === 'string' && /^\d+$/.test(value))) ||
    !Number.isSafeInteger(parsed) ||
    parsed < 0 ||
    parsed > Number(maximum)
  ) {
    throw invalidRequest(
      `${label} must be a non-negative value within the selected plan limit.`
    );
  }
  return parsed;
}

async function getSubscriptionCompanyIDs(companyMasterID, transaction) {
  const companies = await CompanyMaster.findAll({
    raw: true,
    attributes: ['companyMasterID'],
    where: {
      [Op.or]: [
        { companyMasterID: Number(companyMasterID) },
        { parentCompanyMasterID: Number(companyMasterID) },
      ],
      status: [0, 1],
    },
    transaction,
  });
  return [
    ...new Set(companies.map((company) => Number(company.companyMasterID))),
  ];
}

async function hasCurrentRolePermissions(
  companyMasterIDs,
  productMasterID,
  transaction
) {
  const [roles, productPermissions] = await Promise.all([
    RoleMaster.findAll({
      raw: true,
      attributes: ['companyMasterID', 'roleMasterID', 'roleName'],
      where: {
        companyMasterID: companyMasterIDs,
        roleType: roleType.COMPANY_WISE,
        companyAccessType: companyAccessType.OWN_COMPANY,
        status: 1,
      },
      transaction,
    }),
    ProductPermission.findAll({
      raw: true,
      attributes: ['formMasterID', 'operationID'],
      where: { productMasterID, status: 1 },
      transaction,
    }),
  ]);
  if (
    !companyMasterIDs.every((companyMasterID) =>
      ['Admin', 'Employee'].every((roleName) =>
        roles.some(
          (role) =>
            Number(role.companyMasterID) === companyMasterID &&
            role.roleName === roleName
        )
      )
    )
  ) {
    return false;
  }

  const forms = await FormMaster.findAll({
    raw: true,
    attributes: ['formMasterID', 'defaultRight'],
    where: {
      formMasterID: [...new Set(productPermissions.map((p) => p.formMasterID))],
      status: 1,
    },
    transaction,
  });
  const activeForms = new Map(
    forms.map((form) => [String(form.formMasterID), form])
  );
  const permissionsByRole = new Map();
  const roleIDs = roles.map((role) => role.roleMasterID);
  const assignedPermissions = roleIDs.length
    ? await RolePermission.findAll({
        raw: true,
        attributes: ['roleMasterID', 'formMasterID', 'operationID'],
        where: { roleMasterID: roleIDs, status: 1 },
        transaction,
      })
    : [];
  assignedPermissions.forEach((permission) => {
    const roleID = String(permission.roleMasterID);
    if (!permissionsByRole.has(roleID)) permissionsByRole.set(roleID, []);
    permissionsByRole
      .get(roleID)
      .push(`${permission.formMasterID}:${permission.operationID}`);
  });
  return companyMasterIDs.every((companyMasterID) => {
    const companyRoles = roles.filter(
      (role) => Number(role.companyMasterID) === companyMasterID
    );
    const adminRoles = companyRoles.filter((role) => role.roleName === 'Admin');
    const enabledForms = new Set(
      adminRoles.flatMap((role) =>
        (permissionsByRole.get(String(role.roleMasterID)) || []).map(
          (permission) => permission.split(':')[0]
        )
      )
    );
    if (!enabledForms.size) {
      forms.forEach((form) => enabledForms.add(String(form.formMasterID)));
    }

    const selectedEntitlements = new Set(
      productPermissions
        .filter(
          (permission) =>
            activeForms.has(String(permission.formMasterID)) &&
            enabledForms.has(String(permission.formMasterID))
        )
        .map(
          (permission) => `${permission.formMasterID}:${permission.operationID}`
        )
    );
    return companyRoles.every((role) => {
      const actual = permissionsByRole.get(String(role.roleMasterID)) || [];
      if (new Set(actual).size !== actual.length) return false;
      if (!['Admin', 'Employee'].includes(role.roleName)) {
        return actual.every((permission) =>
          selectedEntitlements.has(permission)
        );
      }

      const expected =
        role.roleName === 'Admin'
          ? selectedEntitlements
          : new Set(
              productPermissions
                .filter((permission) => {
                  const form = activeForms.get(String(permission.formMasterID));
                  return (
                    form &&
                    enabledForms.has(String(permission.formMasterID)) &&
                    form.defaultRight === true
                  );
                })
                .map(
                  (permission) =>
                    `${permission.formMasterID}:${permission.operationID}`
                )
            );
      return (
        actual.length === expected.size &&
        actual.every((permission) => expected.has(permission))
      );
    });
  });
}

async function validatePlanRequest({
  companyMasterID,
  productMasterID,
  startDate,
  endDate,
  totalUser,
  totalTracking,
  transaction,
}) {
  if (
    !Number.isSafeInteger(Number(companyMasterID)) ||
    Number(companyMasterID) <= 0
  ) {
    throw invalidRequest('A valid company ID is required.');
  }
  if (!validDate(startDate) || !validDate(endDate) || endDate <= startDate) {
    throw invalidRequest(
      'Subscription end date must be after its valid start date.'
    );
  }
  const [company, product] = await Promise.all([
    CompanyMaster.findOne({
      where: { companyMasterID, status: 1 },
      transaction,
    }),
    ProductMaster.findOne({
      where: { productMasterID, status: 1 },
      transaction,
    }),
  ]);
  if (!company) {
    throw invalidRequest('The active company was not found.', 404);
  }
  if (!product) {
    throw invalidRequest('The selected product is missing or inactive.');
  }
  return {
    company,
    product,
    totalUser: limitValue(totalUser, 'User limit', product.totalUser),
    totalTracking: limitValue(
      totalTracking,
      'Tracking limit',
      product.totalTracking
    ),
  };
}

async function respondWithError(err, res, next, transaction) {
  if (transaction && !transaction.finished) {
    await transaction.rollback();
  }
  if (err.statusCode && err.statusCode < 500) {
    return res.status(err.statusCode).json({
      status: err.statusCode,
      message: err.message,
    });
  }
  return next(err);
}

exports.postAddSubscription = async (req, res, next) => {
  let transaction;
  try {
    transaction = await sequelize.transaction();
    const body = req.body || {};
    const { company, product, totalUser, totalTracking } =
      await validatePlanRequest({ ...body, transaction });
    const activePlan = await SubscriptionPlan.findOne({
      where: { companyMasterID: company.companyMasterID, status: 1 },
      attributes: ['productMasterID'],
      transaction,
    });
    await SubscriptionPlan.update(
      { status: 0 },
      {
        where: { companyMasterID: company.companyMasterID, status: 1 },
        transaction,
      }
    );
    await SubscriptionPlan.create(
      {
        companyMasterID: company.companyMasterID,
        productMasterID: product.productMasterID,
        startDate: body.startDate,
        endDate: body.endDate,
        totalUser,
        totalTracking,
        status: 1,
        createBy: req.userDetails.userMasterId,
        createByIp: req.userDetails.userIpAddress,
      },
      { transaction }
    );

    const companyMasterIDs = await getSubscriptionCompanyIDs(
      company.companyMasterID,
      transaction
    );
    if (
      !activePlan ||
      Number(activePlan.productMasterID) !== product.productMasterID ||
      !(await hasCurrentRolePermissions(
        companyMasterIDs,
        product.productMasterID,
        transaction
      ))
    ) {
      await Promise.all(
        companyMasterIDs.map((companyMasterID) =>
          reconcileCompanyRoles({
            companyMasterID,
            productMasterID: product.productMasterID,
            actor: req.userDetails,
            transaction,
          })
        )
      );
    }
    await addWeekOffHolidayWithTransaction(
      company.companyMasterID,
      [],
      body.startDate,
      null,
      null,
      null,
      null,
      transaction
    );
    await transaction.commit();
    return res.status(200).json({
      status: 200,
      message: message.usermessage.addMessage('Subscription Plan'),
    });
  } catch (err) {
    return respondWithError(err, res, next, transaction);
  }
};

exports.postUpdateSubscription = async (req, res, next) => {
  let transaction;
  try {
    transaction = await sequelize.transaction();
    const body = req.body || {};
    const activePlan = await SubscriptionPlan.findOne({
      where: { companyPlanMasterID: body.companyPlanMasterID, status: [0, 1] },
      transaction,
      lock: transaction.LOCK.UPDATE,
    });
    if (!activePlan) {
      throw invalidRequest('The subscription plan was not found.', 404);
    }
    const previousProductMasterID = Number(activePlan.productMasterID);
    const { company, product, totalUser, totalTracking } =
      await validatePlanRequest({
        ...body,
        companyMasterID: activePlan.companyMasterID,
        transaction,
      });
    if (body.status !== undefined && ![0, 1, '0', '1'].includes(body.status)) {
      throw invalidRequest('Subscription status must be active or inactive.');
    }
    await activePlan.update(
      {
        productMasterID: product.productMasterID,
        startDate: body.startDate,
        endDate: body.endDate,
        totalUser,
        totalTracking,
        status: body.status === undefined ? activePlan.status : body.status,
        updateBy: req.userDetails.userMasterId,
        updateByIp: req.userDetails.userIpAddress,
      },
      { transaction }
    );

    const companyMasterIDs = await getSubscriptionCompanyIDs(
      company.companyMasterID,
      transaction
    );
    if (
      previousProductMasterID !== product.productMasterID ||
      !(await hasCurrentRolePermissions(
        companyMasterIDs,
        product.productMasterID,
        transaction
      ))
    ) {
      await Promise.all(
        companyMasterIDs.map((companyMasterID) =>
          reconcileCompanyRoles({
            companyMasterID,
            productMasterID: product.productMasterID,
            actor: req.userDetails,
            transaction,
          })
        )
      );
    }
    await addWeekOffHolidayWithTransaction(
      company.companyMasterID,
      [],
      body.startDate,
      null,
      null,
      null,
      null,
      transaction
    );
    await transaction.commit();
    return res.status(200).json({
      status: 200,
      message: message.usermessage.updateMessage('Subscription Plan'),
    });
  } catch (err) {
    return respondWithError(err, res, next, transaction);
  }
};
