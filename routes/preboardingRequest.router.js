const express = require('express');
const preboardingRequestController = require('../controllers/preboardingrequest.controller');
const { verifyToken } = require('../middleware/tokenverify');
const { permissionAccess } = require('../middleware/permissionAccess');
const router = express.Router();

router.post(
  '/v1/add',
  verifyToken,
  permissionAccess,
  preboardingRequestController.postAddPreboardingRequest
); // save data

router.post(
  '/v1/getalldata',
  verifyToken,
  permissionAccess,
  preboardingRequestController.getAllPreboardingRequestData
); //get all product data

router.post(
  '/v1/updatebyid',
  verifyToken,
  permissionAccess,
  preboardingRequestController.postUpdatePreboardingRequest
); //update product data

router.get(
  '/v1/getPreboardingRequestByPreboardingId/:id',
  verifyToken,
  permissionAccess,
  preboardingRequestController.getPreboardingRequestByPreboardingId
); //update product data
module.exports = router;
