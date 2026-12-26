const test = require('node:test');
const assert = require('node:assert/strict');
const {
  getPlatformProvisioningNavigation,
  isPlatformProvisioningRequest,
} = require('../middleware/platformProvisioningAllowlist');

function request(method, originalUrl) {
  return { method, originalUrl };
}

test('allows only explicitly listed company and plan provisioning routes', () => {
  const allowedRequests = [
    request('GET', '/companymaster/v1/onboarding/options'),
    request('POST', '/companymaster/v1/onboard'),
    request('POST', '/companymaster/v1/add'),
    request('POST', '/companymaster/v1/getalldata'),
    request('POST', '/companymaster/v1/statuschange'),
    request('GET', '/companymaster/v1/getCompanySubscriptionPlanAnalyticsData'),
    request('GET', '/companymaster/v1/getbyid/14'),
    request('POST', '/productmaster/v1/updatebyid'),
    request('GET', '/productmaster/v1/modules'),
    request('GET', '/api/productmaster/v1/modules'),
    request('GET', '/productmaster/v1/getbyid/4'),
    request('POST', '/subscription/v1/add'),
    request('POST', '/subscription/v1/getActiveSubscription'),
    request('GET', '/subscription/v1/getSubscriptionPlanExpiration'),
    request('GET', '/formmaster/v1/getforms'),
    request('POST', '/companyServiceStatus/v1/listdata'),
  ];

  for (const req of allowedRequests) {
    assert.equal(isPlatformProvisioningRequest(req), true, req.originalUrl);
  }
});

test('denies customer operational and unapproved management routes', () => {
  const deniedRequests = [
    request('POST', '/companymaster/v1/getUser'),
    request('PUT', '/companyServiceStatus/v1/listdata'),
    request('POST', '/companyServiceStatus/v1/add'),
    request('GET', '/companymaster/v1/getCompanyAnalyticsData'),
    request('POST', '/companycontact/v1/getalldata'),
    request('POST', '/salaryTrans/v1/add'),
    request('POST', '/attendanceTransaction/v1/attendanceData'),
    request('POST', '/attendanceTransaction/v1/totalPunchIn'),
    request('POST', '/auth/v1/finalcheckpermission'),
    request('POST', '/formmaster/v1/getforms'),
    request('GET', '/formmaster/v1/getalldata'),
    request('POST', '/hrSalaryMaster/v1/getalldata'),
    request('POST', '/productmaster/v1/deletebyid'),
    request('POST', '/subscription/v1/deletebyid'),
    request('POST', '/subscription/v1/AssignWeekOffHoliday'),
    request('POST', '/companymaster/v1/updatebyid'),
    request(
      'POST',
      '/companymaster/v1/getCompanySubscriptionPlanAnalyticsData'
    ),
    request(
      'GET',
      '/companymaster/v1/getCompanySubscriptionPlanAnalyticsDataProductWise'
    ),
    request('POST', '/auth/v1/changepassword'),
    request('GET', '/auth/v1/user-pages'),
    request('POST', '/auth/v1/userLogout'),
    request('POST', '/rolePermission/v1/changePermissionData'),
    request('POST', '/roleMaster/v1/AssignRoleMaster'),
    request('POST', '/roleMaster/v1/postUpdateRoleMaster'),
  ];

  for (const req of deniedRequests) {
    assert.equal(isPlatformProvisioningRequest(req), false, req.originalUrl);
  }
});

test('post-login navigation contains only the approved provisioning groups', () => {
  const navigation = getPlatformProvisioningNavigation();

  assert.deepEqual(
    navigation.map(({ key }) => key),
    [
      'company-management',
      'company-onboarding',
      'product-plans',
      'company-subscriptions',
    ]
  );
  assert.ok(navigation.every((item) => item.permissions.length > 0));
  assert.ok(
    navigation.every((item) =>
      item.permissions.every((permission) =>
        /^(GET|POST) \/(companymaster|productmaster|subscription|companyServiceStatus)\//.test(
          permission
        )
      )
    )
  );
  assert.ok(
    navigation
      .find((item) => item.key === 'company-onboarding')
      .permissions.includes('POST /companyServiceStatus/v1/listdata')
  );
  assert.ok(
    navigation
      .find((item) => item.key === 'company-onboarding')
      .permissions.includes('POST /companymaster/v1/onboard')
  );
  assert.ok(
    navigation
      .find((item) => item.key === 'company-management')
      .permissions.includes('POST /companymaster/v1/statuschange')
  );
});
