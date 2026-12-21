const Sequelize = require('sequelize');
const { roleType } = require('./dbUtils');

function normalizeIds(ids) {
  return [
    ...new Set(
      (Array.isArray(ids) ? ids : [ids])
        .map(Number)
        .filter((id) => Number.isInteger(id) && id > 0)
    ),
  ];
}

function getJobTenantWhere(userDetails, requestedWhere = {}) {
  const companyMasterId = Number(userDetails && userDetails.companyMasterId);
  if (
    !userDetails ||
    !Number.isInteger(companyMasterId) ||
    companyMasterId < 1 ||
    Number(userDetails.admin) === 2
  ) {
    return null;
  }

  const companyIds = normalizeIds([companyMasterId]);
  if (!companyIds.length) return null;

  const tenantScope = {
    companyMasterID: { [Sequelize.Op.in]: companyIds },
  };

  if (userDetails.role && userDetails.role.roleType === roleType.BRANCH_WISE) {
    const branchIds = normalizeIds(userDetails.accessibleBranches || []);
    if (!branchIds.length) return null;
    tenantScope.branchMasterID = { [Sequelize.Op.in]: branchIds };
  }

  return { [Sequelize.Op.and]: [requestedWhere, tenantScope] };
}

function getJobCompanyWhere(userDetails, requestedWhere = {}) {
  const companyMasterId = Number(userDetails && userDetails.companyMasterId);
  if (
    !userDetails ||
    !Number.isInteger(companyMasterId) ||
    companyMasterId < 1 ||
    Number(userDetails.admin) === 2
  ) {
    return null;
  }

  const companyIds = normalizeIds([companyMasterId]);
  if (!companyIds.length) return null;

  return {
    [Sequelize.Op.and]: [
      requestedWhere,
      { companyMasterID: { [Sequelize.Op.in]: companyIds } },
    ],
  };
}

module.exports = { getJobTenantWhere, getJobCompanyWhere };
