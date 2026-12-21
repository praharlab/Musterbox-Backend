const express = require('express');
const biometricController = require('../controllers/biometric.controller');
const router = express.Router();
const { uploadfile, uploaduserphoto } = require('../middleware/upload');
const { verifyToken } = require('../middleware/tokenverify');
const { permissionAccess } = require('../middleware/permissionAccess');
const requireAdmin = require('../middleware/requireAdmin');
const { isBiometricTestingEnabled } = require('../utils/biometricSecurity');

router.get(
  '/v1/fulldayhalfdaycalculation/:id',
  verifyToken,
  biometricController.fulldayhalfdaycalculation
); // save data
router.post(
  '/v1/excelattendance',
  verifyToken,
  uploadfile,
  biometricController.excelattendance
); // save data
router.post(
  '/v1/biometricsync',
  verifyToken,
  requireAdmin,
  biometricController.biometricsync
); // save data

router.post(
  '/v1/biometricvalidator',
  verifyToken,
  permissionAccess,
  biometricController.biometricvalidator
); // Validate Biometric Attendance
router.get(
  '/v1/DynamicData',
  verifyToken,
  requireAdmin,
  biometricController.DynamicData
);
router.get(
  '/v1/AaryavartData',
  verifyToken,
  requireAdmin,
  biometricController.AaryavartData
);
router.post(
  '/v1/pendingbiometricsync',
  verifyToken,
  requireAdmin,
  biometricController.pendingbiometricsync
);

router.get(
  '/v1/biometricTestingAPI',
  (req, res, next) => {
    if (!isBiometricTestingEnabled()) {
      return res.status(404).json({ message: 'Not found' });
    }
    return next();
  },
  verifyToken,
  requireAdmin,
  biometricController.biometricTestingAPI
);
router.get(
  '/v1/heeraGroupBiometric',
  verifyToken,
  permissionAccess,
  biometricController.heeraGroupBiometric
);

router.post(
  '/v1/addManualLog',
  verifyToken,
  permissionAccess,
  biometricController.addManualLog
);

router.get(
  '/v1/asopalavCommissionAPI',
  verifyToken,
  requireAdmin,
  biometricController.asopalavCommissionAPI
);

router.post(
  '/v1/generateDemoExcel',
  verifyToken,
  permissionAccess,
  biometricController.generateDemoExcel
);
router.post(
  '/v1/validateExcel',
  verifyToken,
  uploadfile,
  permissionAccess,
  biometricController.validateUploadExcel
);

module.exports = router;
