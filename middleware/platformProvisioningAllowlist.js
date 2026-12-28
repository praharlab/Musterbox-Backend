const platformProvisioningRoutes = [
  ['GET', '/companymaster/v1/onboarding/options'],
  ['POST', '/companymaster/v1/onboard'],
  ['POST', '/companymaster/v1/add'],
  ['POST', '/companymaster/v1/getalldata'],
  ['POST', '/companymaster/v1/getCompanyTree'],
  ['POST', '/companymaster/v1/statuschange'],
  ['POST', '/companymaster/v1/search'],
  ['POST', '/companymaster/v2/getalldata'],
  ['GET', '/companymaster/v1/getCompanySubscriptionPlanAnalyticsData'],
  ['POST', '/productmaster/v1/add'],
  ['POST', '/productmaster/v1/getalldata'],
  ['GET', '/productmaster/v1/modules'],
  ['POST', '/productmaster/v1/updatebyid'],
  ['POST', '/productmaster/v1/statuschanges'],
  ['POST', '/subscription/v1/add'],
  ['POST', '/subscription/v1/getalldata'],
  ['POST', '/subscription/v1/updatebyid'],
  ['POST', '/subscription/v1/statuschanges'],
  ['POST', '/subscription/v1/getActiveSubscription'],
  ['GET', '/subscription/v1/getSubscriptionPlanExpiration'],
  ['GET', '/formmaster/v1/getforms'],
  ['POST', '/companyServiceStatus/v1/listdata'],
];

const platformProvisioningNavigation = [
  {
    key: 'company-management',
    label: 'Companies',
    resourcePath: '/companymaster/',
    recordPath: '/companymaster/v1/getbyid/:id',
  },
  {
    key: 'company-onboarding',
    label: 'Company onboarding',
    resourcePath: '/companymaster/',
    recordPath: '/companymaster/v1/getbyid/:id',
    additionalPaths: ['/companyServiceStatus/v1/listdata'],
  },
  {
    key: 'product-plans',
    label: 'Product plans',
    resourcePath: '/productmaster/',
    recordPath: '/productmaster/v1/getbyid/:id',
  },
  {
    key: 'company-subscriptions',
    label: 'Company subscriptions',
    resourcePath: '/subscription/',
    recordPath: '/subscription/v1/getbyid/:id',
  },
];

function getRequestPath(req) {
  const requestUrl = req.originalUrl || req.url || '';
  const path = requestUrl.split('?')[0].replace(/\/+$/, '') || '/';
  return path.startsWith('/api/') ? path.slice(4) : path;
}

function getPlatformProvisioningNavigation() {
  return platformProvisioningNavigation.map((item) => ({
    key: item.key,
    label: item.label,
    permissions: [
      ...platformProvisioningRoutes
        .filter(
          ([, path]) =>
            path.startsWith(item.resourcePath) ||
            item.additionalPaths?.includes(path)
        )
        .map(([method, path]) => `${method} ${path}`),
      `GET ${item.recordPath}`,
    ],
  }));
}

function isPlatformProvisioningRequest(req) {
  const method = String(req.method || '').toUpperCase();
  const path = getRequestPath(req);

  if (
    method === 'GET' &&
    (/^\/companymaster\/v1\/getbyid\/[1-9]\d*$/.test(path) ||
      /^\/productmaster\/v1\/getbyid\/[1-9]\d*$/.test(path) ||
      /^\/subscription\/v1\/getbyid\/[1-9]\d*$/.test(path))
  ) {
    return true;
  }

  return platformProvisioningRoutes.some(
    ([allowedMethod, allowedPath]) =>
      method === allowedMethod && path === allowedPath
  );
}

module.exports = {
  getPlatformProvisioningNavigation,
  isPlatformProvisioningRequest,
};
