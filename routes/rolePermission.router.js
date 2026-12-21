const express = require('express');
const RolePermissionController = require('../controllers/rolePermission.controller');
const requireCompanyAdminRole = require('../middleware/requireCompanyAdminRole');
const router = express.Router();

router.post(
  '/v1/changePermissionData',
  requireCompanyAdminRole,
  RolePermissionController.changePermissionData
);


module.exports = router;