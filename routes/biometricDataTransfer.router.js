const express = require('express');
const BiometricDataTransferContoller = require('../controllers/biometricDataTransfer.controller');
const router = express.Router();
const { verifyToken } = require('../middleware/tokenverify');
const { permissionAccess } = require('../middleware/permissionAccess');

router.post(
  '/v1/sendDataToBiometric',
  verifyToken,
  permissionAccess,
  BiometricDataTransferContoller.addDataToBiometric
);

module.exports = router;
