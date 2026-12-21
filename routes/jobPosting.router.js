const express = require('express');
const router = express.Router();
const JobPostingController = require('../controllers/jobPosting.controller');
const { verifyToken } = require('../middleware/tokenverify');
const { permissionAccess } = require('../middleware/permissionAccess');

router.post(
  '/v1/addJobPosting',
  verifyToken,
  permissionAccess,
  JobPostingController.addJobPosting
);

router.post(
  '/v1/listJobPostingData',
  verifyToken,
  permissionAccess,
  JobPostingController.listJobPostingData
);

router.get(
  '/v1/getJobPostingByID',
  verifyToken,
  permissionAccess,
  JobPostingController.getJobPostingByID
);

router.put(
  '/v1/editJobPosting',
  verifyToken,
  permissionAccess,
  JobPostingController.editJobPosting
);

router.post(
  '/v1/deleteJobPosting',
  verifyToken,
  permissionAccess,
  JobPostingController.deleteJobPosting
);

router.get(
  '/v1/getJobPostingBySecrectKey',
  JobPostingController.getJobPostingBySecrectKey
);

module.exports = router;
