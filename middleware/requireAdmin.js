function requireAdmin(req, res, next) {
  if (![3, 4].includes(Number(req.userDetails && req.userDetails.admin))) {
    return res.status(403).json({ msg: 'Authorization Denied!' });
  }

  return next();
}

module.exports = requireAdmin;
