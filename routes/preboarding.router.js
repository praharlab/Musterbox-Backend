const express = require('express');
const preboardingController = require('../controllers/preboarding.controller');
const { verifyToken } = require('../middleware/tokenverify');
const { permissionAccess } = require('../middleware/permissionAccess');
const router = express.Router();

const temporarilyUnavailableForSecurityMaintenance = (_req, res) =>
  res.status(503).json({
    status: 503,
    message: 'This feature is temporarily unavailable for security maintenance.',
  });

router.post('/v1/add', preboardingController.postAddPreboarding); // save data

router.get(
  '/v1/getbyid/:id',
  verifyToken,
  permissionAccess,
  preboardingController.getPreboardingById
); //get by id
router.post(
  '/v1/updatebyid',
  verifyToken,
  permissionAccess,
  preboardingController.postUpdatePreboarding
); //update visit data
router.post(
  '/v1/onboardStatusChange',
  verifyToken,
  permissionAccess,
  preboardingController.onboardStatusChange
); //delete by id

router.post(
  '/v1/getbycompanyid',
  verifyToken,
  permissionAccess,
  preboardingController.getPreboardingByCompanyId
); //status change

router.get(
  '/v1/preBoardingFormDownload',
  temporarilyUnavailableForSecurityMaintenance
); //downlaod the form

router.post(
  '/v1/addPreboardingMaster',
  verifyToken,
  permissionAccess,
  preboardingController.addPreboardingMaster
);
router.post(
  '/v1/updatePreboardingMaster',
  verifyToken,
  permissionAccess,
  preboardingController.updatePreboardingMaster
);
router.post(
  '/v1/deletePreboardingMaster',
  verifyToken,
  permissionAccess,
  preboardingController.deletePreboardingMaster
);
router.post(
  '/v1/getPreboardingMaster',
  verifyToken,
  permissionAccess,
  preboardingController.getPreboardingMaster
);

router.post(
  '/v1/getPreboardingOfferLetter',
  temporarilyUnavailableForSecurityMaintenance
);

router.post(
  '/v1/updateOfferLetter',
  verifyToken,
  permissionAccess,
  preboardingController.updatePreboardingOfferLetter
);

router.post(
  '/v1/mailSendForAcceptance',
  verifyToken,
  permissionAccess,
  preboardingController.sendMailForAcceptance
);

router.get(
  '/offer-response/:signedData',
  preboardingController.getOfferResponse
);

router.post(
  '/v1/mailSendForPreBoardingDocs',
  verifyToken,
  permissionAccess,
  preboardingController.sendMailForPrebordingDocs
);
module.exports = router;
