const express = require('express');
const preboardingController = require('../controllers/prebordingDocument.controller');
const { verifyToken } = require('../middleware/tokenverify');
const { permissionAccess } = require('../middleware/permissionAccess');
const {
  uploadUserDocument,
} = require('../middleware/upload');
const router = express.Router();

router.post(
  '/v1/addDocs',
  verifyToken,
  permissionAccess,
  uploadUserDocument,
  preboardingController.addDocs
)

router.get(
  '/v1/getByPreBordingId/:id',
  verifyToken,
  permissionAccess,
  preboardingController.getByPreBordingId
)

module.exports = router;
