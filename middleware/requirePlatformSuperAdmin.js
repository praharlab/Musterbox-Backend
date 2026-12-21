function requirePlatformSuperAdmin(req, res, next) {
  if (Number(req.userDetails && req.userDetails.admin) !== 2) {
    return res.status(403).json({ msg: 'Authorization Denied!' });
  }
  return next();
}

module.exports = requirePlatformSuperAdmin;
