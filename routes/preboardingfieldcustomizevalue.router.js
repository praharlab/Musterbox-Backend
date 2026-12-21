const express = require('express');
const preboardingFormCustomizeValueController = require('../controllers/preboardingfieldcustomizevalue.controller');
const { verifyToken } = require('../middleware/tokenverify');
const { permissionAccess } = require('../middleware/permissionAccess');
const router = express.Router();

router.get(
  '/v1/getbyid/:id',
  verifyToken,
  permissionAccess,
  preboardingFormCustomizeValueController.getPreboardingIDCustomizeFieldValueById
); //get by id

module.exports = router;
