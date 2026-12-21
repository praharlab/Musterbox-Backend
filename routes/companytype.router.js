const express = require('express');
const companytypeController = require('../controllers/companytype.controller');
const { verifyToken } = require('../middleware/tokenverify');
const requirePlatformSuperAdmin = require('../middleware/requirePlatformSuperAdmin');
const router = express.Router();

router.post(
  '/v1/add',
  verifyToken,
  requirePlatformSuperAdmin,
  companytypeController.postAddCompanyType
); // save data
router.post(
  '/v1/getalldata',
  verifyToken,
  requirePlatformSuperAdmin,
  companytypeController.getAllCompanyType
); //get all companytype
router.post(
  '/v1/getActiveCompanyType',
  companytypeController.getActiveCompanyType
); //get all Active companytype
router.get(
  '/v1/getbyid/:id',
  verifyToken,
  requirePlatformSuperAdmin,
  companytypeController.getCompanyTypeId
); //get by id
router.post(
  '/v1/updatebyid',
  verifyToken,
  requirePlatformSuperAdmin,
  companytypeController.postUpdateCompanyType
); //update companytype
router.post(
  '/v1/deletebyid',
  verifyToken,
  requirePlatformSuperAdmin,
  companytypeController.postDeleteCompanyTypeById
); //delete by id
router.post(
  '/v1/statuschanges',
  verifyToken,
  requirePlatformSuperAdmin,
  companytypeController.poststatuschange
); //status by id
module.exports = router;
