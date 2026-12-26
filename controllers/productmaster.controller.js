const Sequelize = require('sequelize');
const ProductMaster = require('../models/productMaster');
const ProductPermission = require('../models/productPermission');

const logger = require('../config/logger');
const message = require('../response_message/message');
const sequelize = require('../config/database');
const FormMaster = require('../models/formMaster');
const OperationMaster = require('../models/operation');
const CompanySubscription = require('../models/subscriptionPlan');
const CompanyMaster = require('../models/companyMaster');
const RoleMaster = require('../models/roleMaster');
const RolePermission = require('../models/rolePermission');
const AuditLogs = require('../models/auditLogs');
const { roleType } = require('../utils/dbUtils');
const { reconcileCompanyRoles } = require('../utils/reconcileCompanyRoles');

function requestError(messageText, statusCode = 400) {
  const error = new Error(messageText);
  error.statusCode = statusCode;
  return error;
}

function normalizePermissionRows(permissionRows, forms) {
  if (!Array.isArray(permissionRows)) {
    throw requestError('Product permissions must be an array.');
  }

  const formsByID = new Map(
    forms.map((form) => [
      Number(form.formMasterID),
      new Set((form.operation || []).map(Number)),
    ])
  );
  const seen = new Set();
  return permissionRows.map((permission) => {
    const formMasterID = Number(permission && permission.formMasterID);
    const operationID = Number(permission && permission.operationID);
    const key = `${formMasterID}:${operationID}`;
    if (
      !Number.isSafeInteger(formMasterID) ||
      formMasterID <= 0 ||
      !Number.isSafeInteger(operationID) ||
      operationID <= 0 ||
      !formsByID.has(formMasterID) ||
      !formsByID.get(formMasterID).has(operationID)
    ) {
      throw requestError(
        'A selected module or action is inactive or is not supported by that module.'
      );
    }
    if (seen.has(key)) {
      throw requestError(
        'Product permissions cannot contain duplicate actions.'
      );
    }
    seen.add(key);
    return { formMasterID, operationID };
  });
}

async function getSubscribedCompanyIDs(productMasterID, transaction) {
  const subscriptions = await CompanySubscription.findAll({
    raw: true,
    attributes: ['companyMasterID'],
    where: { productMasterID, status: 1 },
    transaction,
  });
  const subscriberIDs = [
    ...new Set(subscriptions.map((item) => Number(item.companyMasterID))),
  ];
  if (!subscriberIDs.length) return [];

  const companies = await CompanyMaster.findAll({
    raw: true,
    attributes: ['companyMasterID'],
    where: {
      [Sequelize.Op.or]: [
        { companyMasterID: subscriberIDs },
        { parentCompanyMasterID: subscriberIDs },
      ],
      status: [0, 1],
    },
    transaction,
  });
  return [
    ...new Set([
      ...subscriberIDs,
      ...companies.map((company) => Number(company.companyMasterID)),
    ]),
  ];
}

async function revokeRemovedTenantPermissions({
  companyMasterIDs,
  allowedPermissions,
  actor,
  transaction,
}) {
  if (!companyMasterIDs.length) return;

  const roles = await RoleMaster.findAll({
    raw: true,
    attributes: ['roleMasterID'],
    where: {
      companyMasterID: companyMasterIDs,
      roleType: roleType.COMPANY_WISE,
      status: 1,
    },
    transaction,
  });
  const roleIDs = roles.map((role) => role.roleMasterID);
  if (!roleIDs.length) return;

  const permissions = await RolePermission.findAll({
    raw: true,
    attributes: [
      'rolePermissionID',
      'formMasterID',
      'operationID',
      'roleMasterID',
    ],
    where: { roleMasterID: roleIDs, status: 1 },
    transaction,
  });
  const invalidPermissionIDs = permissions
    .filter(
      (permission) =>
        !allowedPermissions.has(
          `${permission.formMasterID}:${permission.operationID}`
        )
    )
    .map((permission) => permission.rolePermissionID);
  if (invalidPermissionIDs.length) {
    await RolePermission.destroy({
      where: { rolePermissionID: invalidPermissionIDs },
      hooks: true,
      individualHooks: true,
      user: actor,
      transaction,
    });
  }
}
/**
 * save product data.
 *
 * @body {createBy} createBy user id of user who added the product.
 * @body {number} createBy if any user change data then updateBy id change.
 
 */

exports.postAddProduct = async (req, res, next) => {
  try {
    const {
      formarray,
      productName,
      productCode,
      productPrice,
      description,
      totalUser,
      totalTracking,
      createBy,
      createByIp,
    } = await req.body;
    console.log(req.body);

    const transaction = await sequelize.transaction();

    try {
      const insert_db_status = await ProductMaster.create(
        {
          productName,
          productCode,
          productPrice,
          description,
          productPrice,
          totalUser,
          totalTracking,
          createBy,
          createByIp,
        },
        { transaction }
      );

      for (let item of formarray) {
        item.productMasterID = insert_db_status.productMasterID;
        item.productPermissionID = null;
      }

      await ProductPermission.bulkCreate(formarray, { transaction });

      await transaction.commit();

      res.status(200).json({
        status: 200,
        message: message.usermessage.productadd,
        data: {},
      });
    } catch (error) {
      if (transaction) {
        await transaction.rollback();
      }
      res.status(200).send({
        status: 401,
        message: 'Fail to import data!',
        error: error.message,
        data: formarray,
      });
    }
  } catch (err) {
    if (!err.statusCode) {
      res.status(200).json({ status: 401, message: err.message, data: {} });
    }
    next(err);
  }
};

/**
 return all product data
 */

exports.getAllProductData = async (req, res, next) => {
  try {
    let { limit, page, searchQuery } = await req.body;
    let offset = (page - 1) * limit;
    let product_master = [],
      totalcount;
    if (searchQuery) {
      product_master = await ProductMaster.findAll({
        where: {
          [Sequelize.Op.or]: [
            { productName: { [Sequelize.Op.iLike]: '%' + searchQuery + '%' } },
            { productCode: { [Sequelize.Op.iLike]: '%' + searchQuery + '%' } },
            {
              [Sequelize.Op.or]: [
                sequelize.where(
                  sequelize.cast(
                    sequelize.col('productMaster.totalUser'),
                    'varchar'
                  ),
                  { [Sequelize.Op.iLike]: `%${searchQuery}%` }
                ),
                sequelize.where(
                  sequelize.cast(
                    sequelize.col('productMaster.totalTracking'),
                    'varchar'
                  ),
                  { [Sequelize.Op.iLike]: `%${searchQuery}%` }
                ),
                sequelize.where(
                  sequelize.cast(
                    sequelize.col('productMaster.productPrice'),
                    'varchar'
                  ),
                  { [Sequelize.Op.iLike]: `%${searchQuery}%` }
                ),
              ],
            },
          ],
          status: ['0', '1'],
        },
        limit: limit,
        offset: offset,
      });
      totalcount = await ProductMaster.count({
        where: {
          [Sequelize.Op.or]: [
            { productName: { [Sequelize.Op.iLike]: '%' + searchQuery + '%' } },
            { productCode: { [Sequelize.Op.iLike]: '%' + searchQuery + '%' } },
            {
              [Sequelize.Op.or]: [
                sequelize.where(
                  sequelize.cast(
                    sequelize.col('productMaster.totalUser'),
                    'varchar'
                  ),
                  { [Sequelize.Op.iLike]: `%${searchQuery}%` }
                ),
                sequelize.where(
                  sequelize.cast(
                    sequelize.col('productMaster.totalTracking'),
                    'varchar'
                  ),
                  { [Sequelize.Op.iLike]: `%${searchQuery}%` }
                ),
                sequelize.where(
                  sequelize.cast(
                    sequelize.col('productMaster.productPrice'),
                    'varchar'
                  ),
                  { [Sequelize.Op.iLike]: `%${searchQuery}%` }
                ),
              ],
            },
          ],
          status: ['0', '1'],
        },
      });
    } else if (limit == '' && page == '') {
      product_master = await ProductMaster.findAll({
        raw: true,
        where: {
          status: 1,
        },
        order: [['productName', 'ASC']],
      });
      totalcount = await ProductMaster.count({
        raw: true,
        where: { status: ['0', '1'] },
      });
    } else {
      product_master = await ProductMaster.findAll({
        raw: true,
        where: {
          status: {
            [Sequelize.Op.in]: [0, 1],
          },
        },
        order: [['productName', 'ASC']],
        limit: limit,
        offset: offset,
      });
      totalcount = await ProductMaster.count({
        raw: true,
        where: { status: ['0', '1'] },
      });
    }

    res
      .status(200)
      .json({ status: 200, data: product_master, totalcount: totalcount });
  } catch (err) {
    if (!err.statusCode) {
      res.status(200).json({ status: 401, message: err.message, data: {} });
    }
    next(err);
  }
};

exports.getProductModuleOptions = async (_req, res, next) => {
  try {
    const forms = await FormMaster.findAll({
      raw: true,
      attributes: [
        'formMasterID',
        'formName',
        'description',
        'parentFormMasterID',
        'operation',
        'defaultRight',
      ],
      where: { status: 1 },
      order: [['formMasterID', 'ASC']],
    });
    const supportedOperationIDs = [
      ...new Set(
        forms.flatMap((form) =>
          Array.isArray(form.operation)
            ? form.operation.map(Number).filter(Number.isSafeInteger)
            : []
        )
      ),
    ];
    const operations = supportedOperationIDs.length
      ? await OperationMaster.findAll({
          raw: true,
          attributes: ['operationID', 'operationName'],
          where: {
            operationID: supportedOperationIDs,
            status: 1,
          },
        })
      : [];
    const operationNames = new Map(
      operations.map((operation) => [
        Number(operation.operationID),
        operation.operationName,
      ])
    );
    const formsByID = new Map(
      forms.map((form) => [Number(form.formMasterID), form])
    );
    const modules = forms
      .map((form) => ({
        formMasterID: Number(form.formMasterID),
        formName: form.formName,
        description: form.description,
        parentFormMasterID: form.parentFormMasterID,
        parentFormName: form.parentFormMasterID
          ? formsByID.get(Number(form.parentFormMasterID))?.formName || null
          : null,
        defaultRight: form.defaultRight,
        operations: [
          ...new Set(
            (Array.isArray(form.operation) ? form.operation : [])
              .map(Number)
              .filter((operationID) => operationNames.has(operationID))
          ),
        ].map((operationID) => ({
          operationID,
          operationName: operationNames.get(operationID),
        })),
      }))
      .filter((form) => form.formName && form.operations.length > 0);

    return res.status(200).json({ status: 200, data: modules });
  } catch (err) {
    return next(err);
  }
};

/**
 * find data with productMaster id
 *
 * @param {id} productMasterID  to fetch product name
 */

exports.getProductById = async (req, res, next) => {
  try {
    let get_one_data = await ProductMaster.findOne({
      where: {
        productMasterID: req.params.id,
        status: {
          [Sequelize.Op.in]: [0, 1],
        },
      },
      raw: true,
    });

    if (!get_one_data) {
      return res
        .status(404)
        .json({ status: 404, message: message.usermessage.deletedrecord });
    }

    const getPermission = await ProductPermission.findAll({
      raw: true,
      attributes: ['formMasterID', 'operationID'],
      where: {
        productMasterID: req.params.id,
        status: 1,
      },
      order: [
        ['formMasterID', 'ASC'],
        ['operationID', 'ASC'],
      ],
    });
    return res.status(200).json({
      status: 200,
      data: get_one_data,
      productPermission: getPermission,
    });
  } catch (err) {
    return next(err);
  }
};

/**
 * update data
 *
 * @param {id} productMasterID  to update id
 */
exports.postUpdateProduct = async (req, res, next) => {
  let transaction;
  try {
    const {
      formarray,
      productMasterID,
      productName,
      productCode,
      productPrice,
      description,
      totalUser,
      totalTracking,
      reconcileExistingCompanies = false,
    } = await req.body;
    const parsedProductID = Number(productMasterID);
    if (!Number.isSafeInteger(parsedProductID) || parsedProductID <= 0) {
      throw requestError('A valid product ID is required.');
    }
    if (
      typeof reconcileExistingCompanies !== 'boolean' ||
      typeof productName !== 'string' ||
      !productName.trim() ||
      typeof productCode !== 'string' ||
      !productCode.trim() ||
      typeof description !== 'string' ||
      !description.trim()
    ) {
      throw requestError('Complete all required product details.');
    }
    const parseLimit = (value, label) => {
      const parsed = Number(value);
      if (
        (typeof value !== 'number' &&
          !(typeof value === 'string' && /^\d+$/.test(value))) ||
        !Number.isSafeInteger(parsed) ||
        parsed < 0
      ) {
        throw requestError(`${label} must be a non-negative whole number.`);
      }
      return parsed;
    };
    const parsedPrice = parseLimit(productPrice, 'Product price');
    const parsedTotalUser = parseLimit(totalUser, 'Total users');
    const parsedTotalTracking = parseLimit(
      totalTracking,
      'Total tracking users'
    );

    transaction = await sequelize.transaction();
    const product = await ProductMaster.findOne({
      where: {
        productMasterID: parsedProductID,
        status: { [Sequelize.Op.in]: [0, 1] },
      },
      transaction,
      lock: transaction.LOCK.UPDATE,
    });
    if (!product)
      throw requestError('The selected product was not found.', 404);

    const forms = await FormMaster.findAll({
      raw: true,
      attributes: ['formMasterID', 'operation'],
      where: { status: 1 },
      transaction,
    });
    if (formarray !== undefined && !Array.isArray(formarray)) {
      throw requestError('Product permissions must be an array.');
    }
    const previousPermissionRows = await ProductPermission.findAll({
      raw: true,
      attributes: ['formMasterID', 'operationID', 'status'],
      where: { productMasterID: parsedProductID },
      transaction,
    });
    const previousPermissions = previousPermissionRows.filter(
      (permission) => Number(permission.status) === 1
    );
    const permissions =
      formarray === undefined
        ? previousPermissions.map(({ formMasterID, operationID }) => ({
            formMasterID: Number(formMasterID),
            operationID: Number(operationID),
          }))
        : normalizePermissionRows(formarray, forms);
    const permissionKey = (permission) =>
      `${permission.formMasterID}:${permission.operationID}`;
    const previousPermissionKeys = new Set(
      previousPermissions.map(permissionKey)
    );
    const nextPermissionKeys = new Set(permissions.map(permissionKey));
    const entitlementsChanged =
      formarray !== undefined &&
      (previousPermissions.length !== nextPermissionKeys.size ||
        [...previousPermissionKeys].some(
          (key) => !nextPermissionKeys.has(key)
        ));

    const [activeOperations, productPermissionRows] = await Promise.all([
      formarray === undefined
        ? []
        : OperationMaster.findAll({
            raw: true,
            attributes: ['operationID'],
            where: {
              status: 1,
              operationID: [
                ...new Set(
                  forms.flatMap((form) =>
                    Array.isArray(form.operation)
                      ? form.operation.map(Number).filter(Number.isSafeInteger)
                      : []
                  )
                ),
              ],
            },
            transaction,
          }),
      formarray === undefined
        ? []
        : ProductPermission.findAll({
            raw: true,
            attributes: ['productPermissionID'],
            where: { productMasterID: parsedProductID },
            transaction,
          }),
    ]);
    const activeOperationIDs = new Set(
      activeOperations.map((operation) => Number(operation.operationID))
    );
    if (formarray !== undefined) {
      const validatedPermissions = normalizePermissionRows(
        permissions.filter((permission) =>
          activeOperationIDs.has(permission.operationID)
        ),
        forms.map((form) => ({
          ...form,
          operation: (form.operation || []).filter((operationID) =>
            activeOperationIDs.has(Number(operationID))
          ),
        }))
      );
      if (validatedPermissions.length !== permissions.length) {
        throw requestError(
          'One or more selected actions are inactive or unsupported.'
        );
      }
    }

    await ProductMaster.update(
      {
        productName: productName.trim(),
        productCode: productCode.trim(),
        productPrice: parsedPrice,
        description: description.trim(),
        totalUser: parsedTotalUser,
        totalTracking: parsedTotalTracking,
        updateBy: req.userDetails.userMasterId,
        updateByIp: req.userDetails.userIpAddress,
      },
      {
        where: { productMasterID: parsedProductID },
        transaction,
      }
    );

    if (
      formarray !== undefined &&
      entitlementsChanged &&
      productPermissionRows.length
    ) {
      await ProductPermission.destroy({
        where: {
          productMasterID: parsedProductID,
        },
        force: true,
        transaction,
      });
    }
    if (formarray !== undefined && entitlementsChanged && permissions.length) {
      await ProductPermission.bulkCreate(
        permissions.map((permission) => ({
          ...permission,
          productMasterID: parsedProductID,
          status: 1,
          createBy: req.userDetails.userMasterId,
          createByIp: req.userDetails.userIpAddress,
        })),
        { transaction }
      );
    }

    const allowedPermissions = new Set(permissions.map(permissionKey));
    const subscribedCompanyIDs = entitlementsChanged
      ? await getSubscribedCompanyIDs(parsedProductID, transaction)
      : [];
    if (subscribedCompanyIDs.length && entitlementsChanged) {
      if (reconcileExistingCompanies) {
        await Promise.all(
          subscribedCompanyIDs.map((companyMasterID) =>
            reconcileCompanyRoles({
              companyMasterID,
              productMasterID: parsedProductID,
              actor: req.userDetails,
              transaction,
            })
          )
        );
      } else {
        await revokeRemovedTenantPermissions({
          companyMasterIDs: subscribedCompanyIDs,
          allowedPermissions,
          actor: req.userDetails,
          transaction,
        });
      }
    }

    await AuditLogs.create(
      {
        operation: 'Update',
        oldValue: {
          product: product.toJSON(),
          permissions: previousPermissionRows,
        },
        newValue: {
          product: {
            productMasterID: parsedProductID,
            productName: productName.trim(),
            productCode: productCode.trim(),
            description: description.trim(),
            productPrice: parsedPrice,
            totalUser: parsedTotalUser,
            totalTracking: parsedTotalTracking,
          },
          permissions,
          reconcileExistingCompanies:
            entitlementsChanged && reconcileExistingCompanies,
          existingCompaniesReconciled:
            entitlementsChanged &&
            reconcileExistingCompanies &&
            subscribedCompanyIDs.length > 0,
        },
        tableName: 'productMaster',
        updateBy: req.userDetails.userMasterId,
        updateByIp: req.userDetails.userIpAddress,
      },
      { transaction }
    );

    await transaction.commit();
    return res.status(200).json({
      status: 200,
      message: 'Product and module permissions updated successfully.',
      data: {
        permissions,
        existingCompaniesReconciled:
          entitlementsChanged &&
          reconcileExistingCompanies &&
          subscribedCompanyIDs.length > 0,
      },
    });
  } catch (err) {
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
};

/**
 * update status
 *
 * @param {id} productMasterID  to update status of product
 */

exports.poststatuschange = async (req, res, next) => {
  try {
    let = { productMasterID, status } = await req.body;
    let delete_status;
    let result = await sequelize.transaction(async (t) => {
      if (status == '1') {
        delete_status = await ProductMaster.update(
          {
            status: '1',
          },
          {
            where: { productMasterID: productMasterID, status: ['1', '0'] },
            transaction: t,
          }
        );
      } else {
        delete_status = await ProductMaster.update(
          {
            status: '0',
          },
          {
            where: { productMasterID: productMasterID, status: ['1', '0'] },
            transaction: t,
          }
        );
      }

      if (delete_status != 0) {
        res.status(200).json({
          status: 200,
          message: message.usermessage.productdelete,
          data: {},
        });
      } else {
        res.status(200).json({
          status: 200,
          message: message.usermessage.deletedrecord,
          data: {},
        });
      }
      return delete_status;
    });
  } catch (err) {
    if (!err.statusCode) {
      err.statusCode = 200;
    }
    next(err);
  }
};

/**
 * delete by i
 *
 * @param {id} productMasterID  to delete id
 */
exports.postDeleteProductById = async (req, res, next) => {
  try {
    let = { productMasterID } = await req.body;
    let result = await sequelize.transaction(async (t) => {
      let delete_status = await ProductMaster.update(
        {
          status: 2,
        },
        {
          where: { productMasterID: productMasterID },
          transaction: t,
        }
      );

      res
        .status(200)
        .json({ status: 200, message: message.usermessage.productdelete });
      return delete_status;
    });
  } catch (err) {
    if (!err.statusCode) {
      res.status(200).json({ status: 401, message: err.message, data: {} });
    }
    next(err);
  }
};
