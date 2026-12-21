const fs = require('fs');
const path = require('path');
const crypto = require('crypto');
const Sequelize = require('sequelize');
const UserLeave = require('../models/userleave');
const UserMaster = require('../models/userMaster');
const EmployeeBranch = require('../models/employeeBranch');
const BranchMaster = require('../models/branchMaster');
const HrLeaveTypes = require('../models/hrLeaveTypes');

const leaveAttachmentPath = path.join(
  __dirname,
  '../uploads/employee-leave-attachment'
);

function isCompanyAdmin(req) {
  return (
    Number(req.userDetails.admin) === 0 &&
    req.userDetails.role &&
    req.userDetails.role.roleName === 'Admin'
  );
}

function isEmployee(req) {
  return (
    Number(req.userDetails.admin) === 0 &&
    req.userDetails.role &&
    req.userDetails.role.roleName === 'Employee'
  );
}

function isPositiveId(value) {
  return /^\d+$/.test(String(value || '')) && Number(value) > 0;
}

async function getAccessibleBranchIds(userDetails) {
  const requestedBranchIds = userDetails.accessibleBranches || [];
  if (requestedBranchIds.length === 0) {
    return [];
  }

  const branches = await BranchMaster.findAll({
    where: {
      branchMasterID: requestedBranchIds,
      companyMasterID: userDetails.companyMasterId,
      status: [0, 1],
    },
    attributes: ['branchMasterID'],
  });
  return branches.map((branch) => Number(branch.branchMasterID));
}

async function canAccessLeaveRecord(
  req,
  leave,
  { allowAssignedApprover = false } = {}
) {
  const userDetails = req.userDetails;
  if (
    !leave ||
    Number(userDetails.admin) !== 0 ||
    Number(leave.companyMasterID) !== Number(userDetails.companyMasterId) ||
    (!isCompanyAdmin(req) && !isEmployee(req))
  ) {
    return false;
  }

  const applicant = await UserMaster.findOne({
    where: {
      userMasterID: leave.userMasterID,
      companyMasterId: userDetails.companyMasterId,
      status: 1,
    },
    attributes: ['userMasterID'],
  });
  if (
    !applicant ||
    (isEmployee(req) &&
      !allowAssignedApprover &&
      Number(leave.userMasterID) !== Number(userDetails.userMasterId))
  ) {
    return false;
  }

  if (userDetails.role.roleType !== 'branchWise') {
    return true;
  }

  const accessibleBranches = await getAccessibleBranchIds(userDetails);
  if (accessibleBranches.length === 0) {
    return false;
  }

  const branchAssignment = await EmployeeBranch.findOne({
    where: {
      userMasterID: leave.userMasterID,
      branchID: accessibleBranches,
      status: 1,
      applicableDate: { [Sequelize.Op.lte]: leave.ToDate },
      [Sequelize.Op.or]: [
        { endDate: { [Sequelize.Op.gte]: leave.FromDate } },
        { endDate: { [Sequelize.Op.eq]: null } },
      ],
    },
    attributes: ['employeeBranchID'],
  });

  return Boolean(branchAssignment);
}

function deny(req, res) {
  return res.status(403).json({ msg: 'Authorization Denied!' });
}

async function authorizeLeaveRecord(req, res, next) {
  try {
    const leaveId =
      (req.body || {}).UserLeaveApplicationID || (req.params || {}).id;
    if (!isPositiveId(leaveId)) {
      return deny(req, res);
    }

    const leave = await UserLeave.findOne({
      where: {
        UserLeaveApplicationID: leaveId,
        companyMasterID: req.userDetails.companyMasterId,
        status: [0, 1],
      },
    });

    if (!(await canAccessLeaveRecord(req, leave))) {
      return deny(req, res);
    }

    req.authorizedLeaveRecord = leave;
    return next();
  } catch (error) {
    return next(error);
  }
}

async function authorizeOutdoorDutyRecord(req, res, next) {
  try {
    const leaveId = (req.params || {}).id;
    if (!isPositiveId(leaveId)) {
      return deny(req, res);
    }

    const leave = await UserLeave.findOne({
      where: {
        UserLeaveApplicationID: leaveId,
        companyMasterID: req.userDetails.companyMasterId,
        status: [0, 1],
      },
    });
    if (
      !(await canAccessLeaveRecord(req, leave)) ||
      Number(leave.status) !== 1 ||
      (isEmployee(req) &&
        ![0, 1, 2].includes(Number(leave.authorizationStatus))) ||
      (req.body &&
        req.body.userMasterID !== undefined &&
        Number(req.body.userMasterID) !== Number(leave.userMasterID))
    ) {
      return deny(req, res);
    }

    const leaveType = await HrLeaveTypes.findOne({
      where: {
        LeaveTranId: leave.LeaveTranId,
        LeaveID: 25,
        companyMasterID: req.userDetails.companyMasterId,
        status: 1,
      },
      attributes: ['LeaveTranId'],
    });
    if (!leaveType) return deny(req, res);

    req.authorizedLeaveRecord = leave;
    req.body = req.body || {};
    const fromDate = new Date(req.body.FromDate);
    const toDate = new Date(req.body.ToDate);
    if (
      !Number.isFinite(fromDate.getTime()) ||
      !Number.isFinite(toDate.getTime())
    ) {
      return deny(req, res);
    }
    req.body.userMasterID = leave.userMasterID;
    req.body.companyMasterID = req.userDetails.companyMasterId;
    req.body.FromDate = fromDate.toISOString().slice(0, 10);
    req.body.ToDate = toDate.toISOString().slice(0, 10);
    return next();
  } catch (error) {
    return next(error);
  }
}

async function authorizeLeaveUserTarget(req, res, next) {
  try {
    const userId = (req.body || {}).userMasterID;
    if (!isPositiveId(userId)) return deny(req, res);

    if (
      isEmployee(req) &&
      Number(userId) !== Number(req.userDetails.userMasterId)
    ) {
      return deny(req, res);
    }

    const accessibleUserIds = await getAccessibleLeaveUserIds(req, [userId]);
    if (!accessibleUserIds.includes(Number(userId))) return deny(req, res);

    req.body.userMasterID = Number(userId);
    return next();
  } catch (error) {
    return next(error);
  }
}

async function canAccessLeaveTargets(req, targets) {
  const companyId = Number(req.userDetails.companyMasterId);
  if (
    targets.length === 0 ||
    targets.some(
      (target) =>
        !isPositiveId(target.userMasterID) ||
        Number(target.companyMasterID) !== companyId ||
        !Number.isFinite(new Date(target.FromDate).getTime()) ||
        !Number.isFinite(new Date(target.ToDate).getTime())
    )
  ) {
    return false;
  }

  for (const target of targets) {
    target.FromDate = new Date(target.FromDate).toISOString().slice(0, 10);
    target.ToDate = new Date(target.ToDate).toISOString().slice(0, 10);
  }

  const userIds = [
    ...new Set(targets.map((target) => Number(target.userMasterID))),
  ];
  const users = await UserMaster.findAll({
    where: {
      userMasterID: userIds,
      companyMasterId: companyId,
      status: 1,
    },
    attributes: ['userMasterID', 'companyMasterId'],
  });
  if (users.length !== userIds.length) {
    return false;
  }

  for (const target of targets) {
    if (!(await canAccessLeaveRecord(req, target))) {
      return false;
    }
  }
  return true;
}

async function authorizeSingleLeaveTarget(req, res, next) {
  try {
    if (!(await canAccessLeaveTargets(req, [req.body || {}]))) {
      return deny(req, res);
    }
    return next();
  } catch (error) {
    return next(error);
  }
}

async function authorizeBulkLeaveTargets(req, res, next) {
  try {
    const formData = req.body || {};
    const manualLeaveData =
      !Array.isArray(formData) && Array.isArray(formData.manualLeaveData);
    const targetData = manualLeaveData ? formData.manualLeaveData : formData;
    let targets;
    let entryIndexes = [];
    if (Array.isArray(targetData)) {
      targets = targetData;
    } else {
      const dateKeys = Object.keys(targetData).filter((key) =>
        key.startsWith('FromDate')
      );
      entryIndexes = Object.keys(targetData)
        .filter((key) => /^FromDate\d+$/.test(key))
        .map((key) => Number(key.slice('FromDate'.length)))
        .sort((left, right) => left - right);

      if (
        dateKeys.length !== entryIndexes.length ||
        entryIndexes.some((index, position) => index !== position)
      ) {
        return deny(req, res);
      }

      targets = entryIndexes.map((index) => ({
        userMasterID: targetData[`userMasterID${index}`],
        companyMasterID: targetData[`companyMasterID${index}`],
        FromDate: targetData[`FromDate${index}`],
        ToDate: targetData[`ToDate${index}`],
      }));
    }

    if (!(await canAccessLeaveTargets(req, targets))) {
      return deny(req, res);
    }

    if (manualLeaveData) {
      formData.companyMasterID = req.userDetails.companyMasterId;
      targets.forEach((target) => {
        target.companyMasterID = req.userDetails.companyMasterId;
        target.createBy = req.userDetails.userMasterId;
        target.createByIp = req.userDetails.userIpAddress;
      });
    } else if (!Array.isArray(targetData)) {
      entryIndexes.forEach((index, position) => {
        targetData[`FromDate${index}`] = targets[position].FromDate;
        targetData[`ToDate${index}`] = targets[position].ToDate;
      });
    }
    return next();
  } catch (error) {
    return next(error);
  }
}

async function getAccessibleLeaveUserIds(req, requestedUserIds) {
  const where = {
    companyMasterId: req.userDetails.companyMasterId,
    status: [0, 1],
  };
  const include = [];

  if (req.userDetails.role.roleType === 'branchWise') {
    const accessibleBranches = await getAccessibleBranchIds(req.userDetails);
    if (accessibleBranches.length === 0) {
      return [];
    }

    const currentDate = new Date();
    include.push({
      model: EmployeeBranch,
      where: {
        status: 1,
        branchID: accessibleBranches,
        applicableDate: { [Sequelize.Op.lte]: currentDate },
        [Sequelize.Op.or]: [
          { endDate: { [Sequelize.Op.gte]: currentDate } },
          { endDate: { [Sequelize.Op.eq]: null } },
        ],
      },
      required: true,
      attributes: [],
    });
  }

  const users = await UserMaster.findAll({
    where,
    include,
    attributes: ['userMasterID'],
  });
  const accessibleUserIds = users.map((user) => Number(user.userMasterID));
  if (!Array.isArray(requestedUserIds) || requestedUserIds.length === 0) {
    return accessibleUserIds;
  }

  const requestedIds = new Set(requestedUserIds.map(Number));
  return accessibleUserIds.filter((userId) => requestedIds.has(userId));
}

async function authorizeManualLeaveCompany(req, res, next) {
  const companyId = Number(req.userDetails.companyMasterId);
  const body = req.body || (req.body = {});
  const requestedCompanyId =
    body.companyMasterID === undefined || body.companyMasterID === null
      ? companyId
      : Number(body.companyMasterID);
  if (
    !isPositiveId(req.userDetails.companyMasterId) ||
    (body.companyMasterID !== undefined &&
      body.companyMasterID !== null &&
      !isPositiveId(body.companyMasterID)) ||
    (req.userDetails.role && req.userDetails.role.roleType === 'branchWise') ||
    requestedCompanyId !== companyId
  ) {
    return deny(req, res);
  }

  body.companyMasterID = companyId;
  return next();
}

async function persistManualLeaveExcel(req, res, next) {
  if (!req.file) return next();

  const destination = path.join(__dirname, '../uploads');
  const filename = `${crypto.randomBytes(16).toString('hex')}${path.extname(
    req.file.originalname
  )}`;
  const filePath = path.join(destination, filename);
  try {
    await fs.promises.mkdir(destination, { recursive: true });
    await fs.promises.writeFile(filePath, req.file.buffer, { flag: 'wx' });
    req.file.filename = filename;
    req.file.path = filePath;
    return next();
  } catch (error) {
    await fs.promises.unlink(filePath).catch((cleanupError) => {
      if (cleanupError.code !== 'ENOENT') {
        console.error(
          'Failed to remove a partial manual leave upload',
          cleanupError
        );
      }
    });
    return next(error);
  }
}

async function persistLeaveAttachments(req, res, next) {
  const files = req.files || (req.file ? [req.file] : []);
  const writtenPaths = [];
  try {
    await fs.promises.mkdir(leaveAttachmentPath, { recursive: true });
    for (const file of files) {
      const extension = path.extname(file.originalname);
      file.filename = `${crypto.randomBytes(16).toString('hex')}${extension}`;
      const filePath = path.join(leaveAttachmentPath, file.filename);
      await fs.promises.writeFile(filePath, file.buffer, { flag: 'wx' });
      writtenPaths.push(filePath);
    }
    return next();
  } catch (error) {
    await Promise.all(
      writtenPaths.map((filePath) =>
        fs.promises.unlink(filePath).catch((cleanupError) => {
          console.error(
            'Failed to remove a partial leave upload',
            cleanupError
          );
        })
      )
    );
    return next(error);
  }
}

module.exports = {
  authorizeBulkLeaveTargets,
  authorizeLeaveRecord,
  authorizeLeaveUserTarget,
  authorizeManualLeaveCompany,
  authorizeOutdoorDutyRecord,
  authorizeSingleLeaveTarget,
  canAccessLeaveRecord,
  getAccessibleLeaveUserIds,
  isCompanyAdmin,
  isEmployee,
  isPositiveId,
  persistManualLeaveExcel,
  persistLeaveAttachments,
};
