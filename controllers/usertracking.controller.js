const Sequelize = require('sequelize');
const UserTracking = require('../models/userTracking');
const logger = require('../config/logger');
const message = require('../response_message/message');
const companyMasters = require('../models/companyMaster');
const CompanySubscriptionMaster = require('../models/subscriptionPlan');
const UserMaster = require('../models/userMaster');
const e = require('express');
const sequelize = require('../config/database');
const { accessibleUsers } = require('../utils/commonUtilFunctions');
const { isLimitExceeded } = require('../utils/subscriptionLimits');
const { roleType } = require('../utils/dbUtils');

const { asiaKolkataDateTime } = require('../utils/commonUtilFunctions');
const { generateExcel } = require('../utils/exportData');

async function getTrackingLimitData(companyMasterID, transaction, excludeID) {
  const company = await companyMasters.findOne({
    where: { companyMasterID, status: 1 },
    attributes: ['companyMasterID', 'parentCompanyMasterID'],
    transaction,
  });

  if (!company) {
    return null;
  }

  const rootCompanyMasterID = Number(company.parentCompanyMasterID)
    ? Number(company.parentCompanyMasterID)
    : Number(company.companyMasterID);
  const companies = await companyMasters.findAll({
    where: {
      [Sequelize.Op.or]: [
        { companyMasterID: rootCompanyMasterID },
        { parentCompanyMasterID: rootCompanyMasterID },
      ],
      status: 1,
    },
    attributes: ['companyMasterID'],
    transaction,
  });
  const companyIDs = companies.map((item) => item.companyMasterID);
  const subscriptions = await CompanySubscriptionMaster.findAll({
    where: { companyMasterID: companyIDs, status: 1 },
    order: [['companyMasterID', 'ASC']],
    transaction,
    lock: transaction ? transaction.LOCK.UPDATE : undefined,
  });
  const subscription =
    subscriptions.find(
      (item) => Number(item.companyMasterID) === rootCompanyMasterID
    ) || subscriptions[0];

  if (!subscription) {
    return { companyIDs, subscription: null };
  }

  const trackingWhere = {
    companyMasterID: companyIDs,
    trackStatus: 1,
  };
  if (excludeID) {
    trackingWhere.userTrackingID = { [Sequelize.Op.ne]: excludeID };
  }

  const totalCount = await UserTracking.count({
    where: trackingWhere,
    transaction,
  });
  const exceeded = isLimitExceeded(totalCount, subscription.totalTracking);
  subscription.setDataValue('totalCount', totalCount);
  subscription.setDataValue('exceed', exceeded);

  return { companyIDs, subscription, totalCount, exceeded };
}

function missingTrackingPlanResponse(res) {
  return res.status(200).json({
    status: 401,
    message: message.usermessage.usersubscribeplan,
  });
}

function getTrackingAccess(req) {
  const isPlatformSuperAdmin = Number(req.userDetails.admin) === 2;
  const isBranchScoped =
    req.userDetails.role.roleType == roleType.BRANCH_WISE;
  return {
    companyMasterIDs: isPlatformSuperAdmin
      ? null
      : req.userDetails.accessibleCompanies || [req.userDetails.companyMasterId],
    userScope: isPlatformSuperAdmin
      ? {}
      : isBranchScoped && !req.userDetails.accessibleBranches.length
        ? { where: { userMasterID: [] } }
        : accessibleUsers(req.userDetails),
  };
}
/**
 * save userTracking data.
 *
 * @body {createBy} createBy user id of user who added the userTracking.
 * @body {number} createBy if any user change data then updateBy id change.
 
 */
exports.postAddUserTracking = async (req, res, next) => {
  try {
    let {
      userMasterID,
      companyMasterID,
      trackStatus,
      trackingTime,
      createBy,
      createByIp,
      statusMonitoring,
      notifyReportTo,
    } = await req.body;
    const result = await sequelize.transaction(async (transaction) => {
      const activeTracking = await UserTracking.findOne({
        where: { userMasterID, trackStatus: 1 },
        transaction,
      });

      if (activeTracking) {
        return { reason: 'duplicate' };
      }

      if (Number(trackStatus) === 1) {
        const trackingLimitData = await getTrackingLimitData(
          companyMasterID,
          transaction
        );
        if (!trackingLimitData) {
          return { reason: 'companyNotFound' };
        }
        if (!trackingLimitData.subscription) {
          return { reason: 'subscriptionNotFound' };
        }
        if (trackingLimitData.exceeded) {
          return {
            reason: 'limitExceeded',
            subscription: trackingLimitData.subscription,
          };
        }
      }

      await UserTracking.create(
        {
          userMasterID,
          companyMasterID,
          trackStatus,
          trackingTime,
          createBy,
          createByIp,
          statusMonitoring,
          notifyReportTo,
        },
        { transaction }
      );
      return { reason: 'created' };
    });

    if (result.reason === 'duplicate') {
      return res
        .status(200)
        .json({ status: 401, message: 'User for Tracking already exists.' });
    }
    if (result.reason === 'companyNotFound') {
      return res.status(200).json({
        status: 404,
        message: message.usermessage.notFoundMessage('Company'),
      });
    }
    if (result.reason === 'subscriptionNotFound') {
      return missingTrackingPlanResponse(res);
    }
    if (result.reason === 'limitExceeded') {
      return res.status(200).json({
        status: 401,
        message: message.usermessage.usertrackingexceed,
        data: result.subscription,
      });
    }

    return res.status(200).json({
      status: 200,
      message: message.usermessage.usertrackingadd,
    });
  } catch (err) {
    next(err);
  }
};

/**
 *
 * @body {companyMasterID, productMasterID} req to check user tracking for company
 */
exports.postCheckTracking = async (req, res, next) => {
  try {
    const { companyMasterID } = req.body;
    const trackingLimitData = await getTrackingLimitData(companyMasterID);

    if (!trackingLimitData) {
      return res.status(200).json({
        status: 404,
        message: message.usermessage.notFoundMessage('Company'),
      });
    }
    if (!trackingLimitData.subscription) {
      return missingTrackingPlanResponse(res);
    }

    return res.status(200).json({
      status: 200,
      message: trackingLimitData.exceeded
        ? message.usermessage.usertrackingexceed
        : message.usermessage.usertrackingallow,
      data: trackingLimitData.subscription,
    });
  } catch (err) {
    next(err);
  }
};

/**
 * find data with userTracking id
 *
 * @param {id} userTrackingID  to fetch userTracking name
 */

exports.getUserTrackingById = async (req, res, next) => {
  try {
    const access = getTrackingAccess(req);
    let get_one_data = await UserTracking.findOne({
      where: {
        userTrackingID: req.params.id,
        trackStatus: 1,
        ...(access.companyMasterIDs
          ? { companyMasterID: access.companyMasterIDs }
          : {}),
      },
      include: [
        {
          model: UserMaster,
          as: 'user',
          required: true,
          ...access.userScope,
        },
        { model: companyMasters, as: 'company' },
      ],
    });

    if (!get_one_data) {
      return res
        .status(200)
        .json({ status: 200, message: message.usermessage.deletedrecord });
    } else {
      return res.status(200).json({ status: 200, data: get_one_data });
    }
  } catch (err) {
    next(err);
  }
};

/**
 * find data with userTracking id
 *
 * @param {id} userTrackingID  to fetch userTracking name
 */

exports.getUserTrackingByCompanyId = async (req, res, next) => {
  try {
    const access = getTrackingAccess(req);
    const { companyMasterID, limit, page, searchQuery, exportData } =
      req.body;

    const condition = {};

    condition.trackStatus = 1;

    if (companyMasterID) {
      if (
        access.companyMasterIDs &&
        !access.companyMasterIDs.map(Number).includes(Number(companyMasterID))
      ) {
        return res.status(403).json({ msg: 'Authorization Denied!' });
      }
      condition.companyMasterID = companyMasterID;
    } else if (access.companyMasterIDs) {
      condition.companyMasterID = access.companyMasterIDs;
    }

    if (searchQuery)
      condition[Sequelize.Op.or] = [
        {
          '$user.displayName$': {
            [Sequelize.Op.iLike]: '%' + searchQuery + '%',
          },
        },
        {
          '$user.userNumber$': {
            [Sequelize.Op.iLike]: '%' + searchQuery + '%',
          },
        },
        {
          '$company.companyName$': {
            [Sequelize.Op.iLike]: '%' + searchQuery + '%',
          },
        },
      ];

    const paginationQuery = {};
    if (page && limit) {
      paginationQuery.offset = (page - 1) * limit;
      paginationQuery.limit = limit;
    }

    const order = [['createdAt', 'DESC']];

    const userTracking = await UserTracking.findAndCountAll({
      where: condition,
      ...paginationQuery,
      order,
      include: [
        {
          model: UserMaster,
          as: 'user',
          required: true,
          ...access.userScope,
        },
        {
          model: companyMasters,
          as: 'company',
        },
      ],
    });

    if (exportData) {
      const finalData = [];

      for (let i = 0; i < userTracking.rows.length; i++) {
        const data1 = {
          CompanyName: userTracking.rows[i].company.companyName,
          UserName: userTracking.rows[i].user.displayName,
          UserNumber: userTracking.rows[i].user.userNumber,
          TrackingTime: userTracking.rows[i].trackingTime,
          TrackStatus: userTracking.rows[i].trackStatus,
          StatusMonitoring:
            userTracking.rows[i].statusMonitoring == 0 ? 'No' : 'Yes',
          notifyReportTo:
            userTracking.rows[i].notifyReportTo == 0 ? 'No' : 'Yes',
          CreatedAt: asiaKolkataDateTime(userTracking.rows[i].createdAt) || '',
          UpdatedAt: asiaKolkataDateTime(userTracking.rows[i].updatedAt) || '',
        };
        data1.TrackStatus == 1
          ? (data1.TrackStatus = 'Active')
          : (data1.TrackStatus = 'Deactive');

        finalData.push(data1);
      }

      await generateExcel(finalData, 'TrackingEmployee', 'xlsx', res);
      return;
    }

    return res.status(200).json({
      status: 200,
      data: userTracking.rows,
      totalcount: userTracking.count,
    });
  } catch (err) {
    next(err);
  }
};
/**
 * update data
 *
 * @param {id} userTrackingID  to update id
 */
exports.postUpdateUserTracking = async (req, res, next) => {
  try {
    const access = getTrackingAccess(req);
    let {
      userTrackingID,
      trackingTime,
      trackStatus,
      statusMonitoring,
      notifyReportTo,
    } = req.body;

    const result = await sequelize.transaction(async (transaction) => {
      const currentTracking = await UserTracking.findOne({
        where: {
          userTrackingID,
          ...(access.companyMasterIDs
            ? { companyMasterID: access.companyMasterIDs }
            : {}),
        },
        include: [
          {
            model: UserMaster,
            as: 'user',
            required: true,
            ...access.userScope,
          },
        ],
        transaction,
        lock: transaction.LOCK.UPDATE,
      });

      if (!currentTracking) {
        return { reason: 'notFound' };
      }

      if (
        Number(trackStatus) === 1 &&
        Number(currentTracking.trackStatus) !== 1
      ) {
        const trackingLimitData = await getTrackingLimitData(
          currentTracking.companyMasterID,
          transaction,
          userTrackingID
        );
        if (!trackingLimitData || !trackingLimitData.subscription) {
          return { reason: 'subscriptionNotFound' };
        }
        if (trackingLimitData.exceeded) {
          return {
            reason: 'limitExceeded',
            subscription: trackingLimitData.subscription,
          };
        }
      }

      await UserTracking.update(
        {
          trackingTime,
          trackStatus,
          updateBy: req.userDetails.userMasterId,
          updateByIp: req.userDetails.userIpAddress,
          statusMonitoring,
          notifyReportTo,
        },
        {
          where: {
            userTrackingID,
            companyMasterID: currentTracking.companyMasterID,
            userMasterID: currentTracking.userMasterID,
          },
          transaction,
        }
      );
      return { reason: 'updated' };
    });

    if (result.reason === 'notFound') {
      return res.status(404).json({ msg: 'User tracking record not found.' });
    }
    if (result.reason === 'subscriptionNotFound') {
      return missingTrackingPlanResponse(res);
    }
    if (result.reason === 'limitExceeded') {
      return res.status(200).json({
        status: 401,
        message: message.usermessage.usertrackingexceed,
        data: result.subscription,
      });
    }
    return res
      .status(200)
      .json({ status: 200, message: message.usermessage.usertrackingupdate });
  } catch (err) {
    if (!err.statusCode) {
      res.status(200).json({ status: 401, message: err.message, data: {} });
    }
    next(err);
  }
};

/**
 * update data
 *
 * @param {id} userTrackingID  to update id
 */
exports.postDisableUserTracking = async (req, res, next) => {
  try {
    let { userTrackingID, trackStatus } = req.body;
    const result = await sequelize.transaction(async (transaction) => {
      const access = getTrackingAccess(req);
      const currentTracking = await UserTracking.findOne({
        where: {
          userTrackingID,
          ...(access.companyMasterIDs
            ? { companyMasterID: access.companyMasterIDs }
            : {}),
        },
        include: [
          {
            model: UserMaster,
            as: 'user',
            required: true,
            ...access.userScope,
          },
        ],
        transaction,
        lock: transaction.LOCK.UPDATE,
      });

      if (
        !currentTracking
      ) {
        return { reason: 'notFound' };
      }

      if (
        Number(trackStatus) === 1 &&
        Number(currentTracking.trackStatus) !== 1
      ) {
        const trackingLimitData = await getTrackingLimitData(
          currentTracking.companyMasterID,
          transaction,
          userTrackingID
        );
        if (!trackingLimitData || !trackingLimitData.subscription) {
          return { reason: 'subscriptionNotFound' };
        }
        if (trackingLimitData.exceeded) {
          return {
            reason: 'limitExceeded',
            subscription: trackingLimitData.subscription,
          };
        }
      }

      await UserTracking.update(
        {
          trackStatus,
        },
        {
          where: {
            userTrackingID,
            companyMasterID: currentTracking.companyMasterID,
            userMasterID: currentTracking.userMasterID,
          },
          transaction,
        }
      );
      return { reason: 'updated' };
    });

    if (result.reason === 'notFound') {
      return res.status(404).json({ msg: 'User tracking record not found.' });
    }
    if (result.reason === 'subscriptionNotFound') {
      return missingTrackingPlanResponse(res);
    }
    if (result.reason === 'limitExceeded') {
      return res.status(200).json({
        status: 401,
        message: message.usermessage.usertrackingexceed,
        data: result.subscription,
      });
    }
    return res.status(200).json({
      status: 200,
      message: message.usermessage.usertrackingdisabled,
    });
  } catch (err) {
    if (!err.statusCode) {
      res.status(200).json({ status: 401, message: err.message, data: {} });
    }
    next(err);
  }
};
