const express = require('express');
const tpMirrorControler = require('../controllers/tpMirrior.controller');
const { verifyToken } = require('../middleware/tokenverify');
const requireAdmin = require('../middleware/requireAdmin');

const router = express.Router();

router.post(
  '/v1/tpMirrorConvertImage',
  verifyToken,
  requireAdmin,
  tpMirrorControler.tpMirrorConvertImage
);

module.exports = router;
