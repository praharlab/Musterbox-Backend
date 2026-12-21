const express = require("express");
const router = express.Router();
const jobRoleClassificationController = require("../controllers/jobRoleClassification.controller");
const { verifyToken } = require("../middleware/tokenverify");
const { permissionAccess } = require("../middleware/permissionAccess");

// const JobRoleClassification = require('../models/jobRoleClassification');

router.post(
  "/v1/addJobRoleClassification",
  verifyToken,
  permissionAccess,
  jobRoleClassificationController.addJobRoleClassification
);
router.post(
  "/v1/listJobRoleClassification",
  verifyToken,
  permissionAccess,
  jobRoleClassificationController.listJobRoleClassification
);
router.get(
  "/v1/getJobRoleClassificationByID",
  verifyToken,
  permissionAccess,
  jobRoleClassificationController.getJobRoleClassificationByID
);
router.post(
  "/v1/editJobRoleClassificationByID",
  verifyToken,
  permissionAccess,
  jobRoleClassificationController.editJobRoleClassificationByID
);
router.post(
  "/v1/deleteJobRoleClassificationByID",
  verifyToken,
  permissionAccess,
  jobRoleClassificationController.deleteJobRoleClassificationByID
);

module.exports = router;
