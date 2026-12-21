function requireCompanyAdminRole(req, res, next) {
  const userDetails = req.userDetails;
  const roleName =
    userDetails && userDetails.role && userDetails.role.roleName;

  if (Number(userDetails && userDetails.admin) !== 0 || roleName !== 'Admin') {
    return res.status(403).json({ msg: 'Authorization Denied!' });
  }

  return next();
}

module.exports = requireCompanyAdminRole;
