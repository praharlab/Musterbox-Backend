const jwt = require('jsonwebtoken');
const MasterAdmin = require('../models/master_admin');

async function masterAdminToken(req, res, next) {
  const { authorization } = req.headers;
  if (!authorization || !authorization.startsWith('Bearer ')) {
    return res.status(403).json({ msg: 'Authorization Denied!' });
  }

  let tokenData;
  try {
    tokenData = jwt.verify(
      authorization.slice('Bearer '.length),
      process.env.SECRETKEY
    );
  } catch (err) {
    return res.status(403).json({ msg: 'Authorization Denied!' });
  }

  const adminId = tokenData && tokenData.token && tokenData.token.adminid;
  if (!Number.isInteger(Number(adminId)) || Number(adminId) <= 0) {
    return res.status(403).json({ msg: 'Authorization Denied!' });
  }

  try {
    const admin = await MasterAdmin.findOne({
      where: { adminid: Number(adminId), status: 1 },
    });
    if (!admin) {
      return res.status(403).json({ msg: 'Authorization Denied!' });
    }

    req.masterAdminDetails = admin;
    return next();
  } catch (err) {
    return next(err);
  }
}

module.exports = masterAdminToken;
