const express = require('express');
const masterAdincontroller = require('../controllers/masteradmin.controller');
const temporarilyUnavailable = require('../middleware/temporarilyUnavailable');
const masterAdminToken = require('../middleware/masterAdminToken');

const router = express.Router();

router.post(
  '/v1/add',
  masterAdminToken,
  masterAdincontroller.postAddmasterAdmin
);
router.post('/v1/login', masterAdincontroller.login); //  Login
router.post(
  '/v1/changepassword',
  masterAdminToken,
  masterAdincontroller.changepassword
);
router.post('/v1/forgot', temporarilyUnavailable);
router.post('/v1/reset', temporarilyUnavailable);

module.exports = router;
