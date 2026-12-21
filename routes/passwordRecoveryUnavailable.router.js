const express = require('express');
const temporarilyUnavailable = require('../middleware/temporarilyUnavailable');

const router = express.Router();

router.post('/masterAdmin/v1/forgot', temporarilyUnavailable);
router.post('/masterAdmin/v1/reset', temporarilyUnavailable);
router.post('/companycontact/v1/changeallpassword', temporarilyUnavailable);

module.exports = router;
