const express = require('express');
const router = express.Router();
const leadMasterController = require('../controllers/leadMaster.controller');
const { verifyToken } = require('../middleware/tokenverify');
const requirePlatformSuperAdmin = require('../middleware/requirePlatformSuperAdmin');

router.post('/v1/addLeadMaster', leadMasterController.addLeadMaster); // add lead
router.get(
  '/v1/getallLead',
  verifyToken,
  requirePlatformSuperAdmin,
  leadMasterController.getallLead
); // Get lead

module.exports = router;
