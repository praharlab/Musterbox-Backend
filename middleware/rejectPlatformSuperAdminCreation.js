function isPlatformSuperAdminCreation(req) {
  return Number(req.body && req.body.admin) === 2;
}

function respondIfPlatformSuperAdminCreation(req, res) {
  if (!isPlatformSuperAdminCreation(req)) {
    return false;
  }

  res.status(403).json({
    msg: 'Platform Super Admin accounts cannot be created through this endpoint.',
  });
  return true;
}

function rejectPlatformSuperAdminCreation(req, res, next) {
  if (respondIfPlatformSuperAdminCreation(req, res)) {
    return;
  }
  return next();
}

module.exports = {
  rejectPlatformSuperAdminCreation,
  respondIfPlatformSuperAdminCreation,
};
