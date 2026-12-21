const Sequelize = require('sequelize');
const EmployeeJoiningRequest = require('../models/employeeJoiningRequest');
const { roleType } = require('../utils/dbUtils');

function deny(res) {
  return res.status(403).json({ msg: 'Authorization Denied!' });
}

function requireEmployeeJoiningRequestEditAccess(req, res, next) {
  const userDetails = req.userDetails || {};
  const employeeJoiningRequestID = Number(
    req.body && req.body.employeeJoiningRequestID
  );
  const companyMasterID = Number(req.body && req.body.companyMasterID);
  const accessibleCompanies = Array.isArray(userDetails.accessibleCompanies)
    ? userDetails.accessibleCompanies.map(Number)
    : [Number(userDetails.companyMasterId)];

  if (
    !Number.isSafeInteger(employeeJoiningRequestID) ||
    employeeJoiningRequestID <= 0 ||
    !Number.isSafeInteger(companyMasterID) ||
    !accessibleCompanies.includes(companyMasterID)
  ) {
    return deny(res);
  }

  const where = { employeeJoiningRequestID, companyMasterID };
  if (
    userDetails.role &&
    userDetails.role.roleType === roleType.BRANCH_WISE
  ) {
    const accessibleBranches = Array.isArray(userDetails.accessibleBranches)
      ? userDetails.accessibleBranches.map(Number)
      : [];
    const branchMasterID = Number(req.body && req.body.branchMasterID);
    if (
      !Number.isSafeInteger(branchMasterID) ||
      !accessibleBranches.includes(branchMasterID)
    ) {
      return deny(res);
    }
    where.branchMasterID = { [Sequelize.Op.in]: accessibleBranches };
  }

  return EmployeeJoiningRequest.findOne({
    where,
    attributes: ['employeeJoiningRequestID'],
  })
    .then((request) => (request ? next() : deny(res)))
    .catch(next);
}

module.exports = { requireEmployeeJoiningRequestEditAccess };
