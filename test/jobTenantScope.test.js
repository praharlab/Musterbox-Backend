const test = require('node:test');
const assert = require('node:assert/strict');
const Sequelize = require('sequelize');
const { roleType } = require('../utils/dbUtils');
const {
  getJobCompanyWhere,
  getJobTenantWhere,
} = require('../utils/jobTenantScope');

test('company scope is ANDed with caller filters', () => {
  const where = getJobTenantWhere(
    {
      companyMasterId: 10,
      accessibleCompanies: [10, 11],
      role: { roleType: roleType.COMPANY_WISE },
    },
    { companyMasterID: 99 }
  );

  assert.deepEqual(where[Sequelize.Op.and], [
    { companyMasterID: 99 },
    { companyMasterID: { [Sequelize.Op.in]: [10] } },
  ]);
});

test('branch roles are restricted to accessible branches', () => {
  const where = getJobTenantWhere({
    companyMasterId: 10,
    accessibleCompanies: [10],
    accessibleBranches: [20, '21', 0, 'invalid'],
    role: { roleType: roleType.BRANCH_WISE },
  });

  assert.deepEqual(where[Sequelize.Op.and][1], {
    companyMasterID: { [Sequelize.Op.in]: [10] },
    branchMasterID: { [Sequelize.Op.in]: [20, 21] },
  });
});

test('branch roles without authorized branches fail closed', () => {
  assert.equal(
    getJobTenantWhere({
      companyMasterId: 10,
      accessibleCompanies: [10],
      accessibleBranches: [],
      role: { roleType: roleType.BRANCH_WISE },
    }),
    null
  );
});

test('Platform Super Admin has no operational job scope', () => {
  assert.equal(
    getJobTenantWhere(
      { companyMasterId: 10, admin: 2 },
      { jobPostingID: 5 }
    ),
    null
  );
});

test('privileged non-platform roles remain scoped to their own company', () => {
  for (const admin of [3, 4]) {
    const companyWhere = getJobCompanyWhere(
      { companyMasterId: 10, admin },
      { companyMasterID: 99 }
    );
    const postingWhere = getJobTenantWhere(
      { companyMasterId: 10, admin },
      { companyMasterID: 99 }
    );

    assert.deepEqual(companyWhere[Sequelize.Op.and], [
      { companyMasterID: 99 },
      { companyMasterID: { [Sequelize.Op.in]: [10] } },
    ]);
    assert.deepEqual(postingWhere[Sequelize.Op.and], [
      { companyMasterID: 99 },
      { companyMasterID: { [Sequelize.Op.in]: [10] } },
    ]);
  }
});

test('Company Admin cannot receive child-company scope from legacy assignments', () => {
  const where = getJobCompanyWhere(
    {
      companyMasterId: 10,
      accessibleCompanies: [10, 11],
      role: { companyAccessType: 'ownPlusChildCompany' },
    },
    {}
  );

  assert.deepEqual(where[Sequelize.Op.and][1], {
    companyMasterID: { [Sequelize.Op.in]: [10] },
  });
});
