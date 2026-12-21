'use strict';

const express = require('express');
const controller = require('../controllers/platformBootstrap.controller');
const {
  platformBootstrapRateLimit,
} = require('../middleware/platformBootstrapRateLimit');

const router = express.Router();

router.post(
  '/v1/complete',
  platformBootstrapRateLimit,
  controller.complete
);

module.exports = router;
