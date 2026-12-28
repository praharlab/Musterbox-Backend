const express = require('express');
const companyMasterController = require('../controllers/companymaster.controller');
const router = express.Router();
const {
  uploadcompanylogo,
  persistCompanyUploads,
} = require('../middleware/upload');
const {
  requireCompanyMasterAccess,
  requireCompanyMasterReadAccess,
  requireCompanyMasterUpdateAccess,
  requireAccessibleCompanyChildren,
  requireAccessibleCompanyChildrenWhenAssigned,
  requirePlatformSuperAdmin,
} = require('../middleware/companyMasterAuthorization');

router.post(
  '/v1/add',
  requirePlatformSuperAdmin,
  uploadcompanylogo,
  persistCompanyUploads,
  companyMasterController.postAddCompany
); // save data
router.get(
  '/v1/onboarding/options',
  requirePlatformSuperAdmin,
  companyMasterController.getOnboardingOptions
);
router.post(
  '/v1/onboard',
  requirePlatformSuperAdmin,
  companyMasterController.postOnboardCompany
);
router.post(
  '/v1/getalldata',
  requirePlatformSuperAdmin,
  companyMasterController.getAllCompanyData
); //get all company data
router.get(
  '/v1/getbyid/:id',
  requireCompanyMasterReadAccess,
  companyMasterController.getCompanyById
); //get by id
router.post(
  '/v1/updatebyid',
  uploadcompanylogo,
  requireCompanyMasterUpdateAccess,
  persistCompanyUploads,
  companyMasterController.postUpdatecompanyMaster
); //update company data
router.post(
  '/v1/deletebyid',
  requirePlatformSuperAdmin,
  companyMasterController.postDeleteCompanyById
); //delete by id
router.post(
  '/v1/statuschange',
  requirePlatformSuperAdmin,
  companyMasterController.poststatuschange
); //delete by id
router.post(
  '/v1/getCompanyByParentCompany',
  requireCompanyMasterAccess,
  requireAccessibleCompanyChildren,
  companyMasterController.getCompanyByParentCompany
); //delete by id
router.post(
  '/v1/getCompanyById',
  requireCompanyMasterAccess,
  requireAccessibleCompanyChildrenWhenAssigned,
  companyMasterController.getCompanyById1
); //delete by id
router.post(
  '/v1/search',
  requirePlatformSuperAdmin,
  companyMasterController.postSearchCompanyMaster
); //search
router.post(
  '/v1/superadmin_dashboard',
  requirePlatformSuperAdmin,
  companyMasterController.dashboard
); //dashboard

router.post(
  '/v1/getCompanyByParentCompany2',
  requirePlatformSuperAdmin,
  companyMasterController.getCompanyByParentCompany2
);
router.get(
  '/v1/getCompanyAnalyticsData',
  requirePlatformSuperAdmin,
  companyMasterController.getCompanyAnalyticsData
);

router.post(
  '/v1/getCompanyDataSubAdmin',
  requirePlatformSuperAdmin,
  companyMasterController.getCompanyDataSubAdmin
);

router.post(
  '/v1/postUpdateCustomerPreference',
  requireCompanyMasterAccess,
  companyMasterController.postUpdateCustomerPreference
);

router.get(
  '/v1/getCompanySubscriptionPlanAnalyticsData',
  requirePlatformSuperAdmin,
  companyMasterController.getCompanySubscriptionPlanAnalyticsData
);
router.post(
  '/v1/listCompanySubscriptionPlanAnalyticsData',
  requirePlatformSuperAdmin,
  companyMasterController.listCompanySubscriptionPlanAnalyticsData
);

router.get(
  '/v1/getCompanySubscriptionPlanAnalyticsDataProductWise',
  requirePlatformSuperAdmin,
  companyMasterController.getCompanySubscriptionPlanAnalyticsDataProductWise
);
router.post(
  '/v1/getCompanyTree',
  requireCompanyMasterReadAccess,
  companyMasterController.getCompanyTree
);

router.post(
  '/v1/getUser',
  requireCompanyMasterAccess,
  companyMasterController.getUser
);

router.post(
  '/v1/addIncentiveTypes',
  requirePlatformSuperAdmin,
  companyMasterController.addIncentiveTypes
);

router.post(
  '/v1/getCompanyByParentCompany3',
  requirePlatformSuperAdmin,
  companyMasterController.getCompanyByParentCompany3
);
router.post(
  '/v1/removeCompanyLogoAndAuthSign',
  requireCompanyMasterAccess,
  companyMasterController.removeCompanyLogoAndAuthSign
);
// To Add Attendance Bonus
router.post(
  '/v1/addData',
  requirePlatformSuperAdmin,
  companyMasterController.addData
);

// To Add Tea/Coffee Bonus
router.post(
  '/v1/addExtraDaysIncentive',
  requirePlatformSuperAdmin,
  companyMasterController.addExtraDaysIncentive
);
router.post(
  '/v2/getalldata',
  requirePlatformSuperAdmin,
  companyMasterController.getAllCompanyDataV2
); //get all company data

module.exports = router;
