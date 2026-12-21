const {
  getPlatformProvisioningNavigation,
} = require('../middleware/platformProvisioningAllowlist');

function platformPostLogin(req, res) {
  if (
    !req.platformPostLoginAuthorized ||
    Number(req.userDetails && req.userDetails.admin) !== 2
  ) {
    return res.status(403).json({ msg: 'Authorization Denied!' });
  }

  return res.json({
    status: 200,
    data: {
      identity: {
        userMasterID: req.userDetails.userMasterId,
        admin: 2,
        role: 'PlatformSuperAdmin',
      },
      navigation: getPlatformProvisioningNavigation(),
    },
  });
}

module.exports = { platformPostLogin };
