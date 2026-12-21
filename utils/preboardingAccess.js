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

function getPreboardingCompanyScope(userDetails) {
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
    companyMasterID: { [Sequelize.Op.in]: companyIds },
  };
}

function getPreboardingTenantScope(userDetails) {
  const scope = getPreboardingCompanyScope(userDetails);
  if (!scope) return null;

  if (userDetails.role && userDetails.role.roleType === roleType.BRANCH_WISE) {
    const branchIds = normalizeIds(userDetails.accessibleBranches || []);
    if (!branchIds.length) return null;
    scope.branchMasterID = { [Sequelize.Op.in]: branchIds };
  }

  return scope;
}

function getPreboardingTenantWhere(userDetails, preboardingID) {
  const scope = getPreboardingTenantScope(userDetails);
  return scope && { preboardingID, ...scope };
}

module.exports = {
  getPreboardingCompanyScope,
  getPreboardingTenantScope,
  getPreboardingTenantWhere,
};
