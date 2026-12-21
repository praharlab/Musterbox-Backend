const subscriptionPlan = require('../models/subscriptionPlan');
const requirePlatformSuperAdmin = require('./requirePlatformSuperAdmin');

function deny(res) {
  return res.status(403).json({ msg: 'Authorization Denied!' });
}

function requireSubscriptionReadAccess(req, res, next) {
  if (Number(req.userDetails && req.userDetails.admin) === 2) {
    return requirePlatformSuperAdmin(req, res, next);
  }

  const companyMasterID = Number(
    req.userDetails && req.userDetails.companyMasterId
  );
  if (!Number.isSafeInteger(companyMasterID) || companyMasterID <= 0) {
    return deny(res);
  }

  const requestedCompanyMasterID =
    (req.body && req.body.companyMasterID) ||
    (req.query && req.query.companyMasterID);
  if (
    requestedCompanyMasterID !== undefined &&
    requestedCompanyMasterID !== null &&
    Number(requestedCompanyMasterID) !== companyMasterID
  ) {
    return deny(res);
  }

  if (req.params && req.params.id) {
    const companyPlanMasterID = Number(req.params.id);
    if (
      !Number.isSafeInteger(companyPlanMasterID) ||
      companyPlanMasterID <= 0
    ) {
      return deny(res);
    }

    return subscriptionPlan
      .findOne({
        where: { companyPlanMasterID },
        attributes: ['companyMasterID'],
      })
      .then((subscription) => {
        if (
          !subscription ||
          Number(subscription.companyMasterID) !== companyMasterID
        ) {
          return deny(res);
        }
        return next();
      })
      .catch(next);
  }

  req.body = req.body || {};
  req.body.companyMasterID = companyMasterID;
  return next();
}

module.exports = { requireSubscriptionReadAccess };
