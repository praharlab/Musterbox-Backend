const CompanyMaster = require('../models/companyMaster');
const { permissionAccess } = require('./permissionAccess');
const { companyAccessType } = require('../utils/dbUtils');
const requirePlatformSuperAdmin = require('./requirePlatformSuperAdmin');

function deny(res) {
  return res.status(403).json({ msg: 'Authorization Denied!' });
}

function createCompanyMasterAuthorization({
  companyMasterModel = CompanyMaster,
  checkPermissionAccess = permissionAccess,
} = {}) {
  const getRequestedCompanyMasterID = (req, res) => {
    const rawCompanyMasterID =
      (req.params &&
        (req.params.companyMasterID || req.params.id)) ||
      (req.body && req.body.companyMasterID) ||
      (req.query && req.query.companyMasterID);
    if (Array.isArray(rawCompanyMasterID)) {
      deny(res);
      return null;
    }

    const companyMasterID = Number(rawCompanyMasterID);
    if (!Number.isSafeInteger(companyMasterID) || companyMasterID <= 0) {
      deny(res);
      return null;
    }

    const body = req.body || (req.body = {});
    body.companyMasterID = companyMasterID;
    return companyMasterID;
  };

  const requireCompanyMasterAccess = (req, res, next) => {
    if (Number(req.userDetails && req.userDetails.admin) === 2) {
      return deny(res);
    }

    const companyMasterID = getRequestedCompanyMasterID(req, res);
    if (!companyMasterID) {
      return;
    }

    return checkPermissionAccess(req, res, () => {
      const authenticatedCompanyID = Number(
        req.userDetails && req.userDetails.companyMasterId
      );
      if (
        !Number.isSafeInteger(authenticatedCompanyID) ||
        authenticatedCompanyID !== companyMasterID
      ) {
        return deny(res);
      }
      return next();
    });
  };

  const requireCompanyMasterReadAccess = (req, res, next) => {
    if (Number(req.userDetails && req.userDetails.admin) !== 2) {
      return requireCompanyMasterAccess(req, res, next);
    }

    const companyMasterID = getRequestedCompanyMasterID(req, res);
    if (!companyMasterID) {
      return;
    }

    return companyMasterModel
      .findOne({
        where: { companyMasterID, status: [0, 1] },
        attributes: ['companyMasterID'],
      })
      .then((company) => {
        if (!company) {
          return res.status(404).json({ msg: 'Company not found' });
        }
        return next();
      })
      .catch(next);
  };

  const requireCompanyMasterUpdateAccess = (req, res, next) => {
    return requireCompanyMasterAccess(req, res, () => {
      if (!Object.prototype.hasOwnProperty.call(req.body, 'status')) {
        return next();
      }

      const requestedStatus = String(req.body.status);
      if (!['0', '1'].includes(requestedStatus)) {
        return deny(res);
      }

      return companyMasterModel
        .findOne({
          where: { companyMasterID: req.body.companyMasterID },
          attributes: ['status'],
        })
        .then((company) => {
          if (!company) {
            return res.status(404).json({ msg: 'Company not found' });
          }
          if (String(company.status) !== requestedStatus) {
            return deny(res);
          }
          return next();
        })
        .catch(next);
    });
  };

  const requireAccessibleCompanyChildren = (req, res, next) => {
    const companyMasterID = Number(
      req.body && req.body.companyMasterID
    );
    const accessibleCompanies =
      req.userDetails && req.userDetails.accessibleCompanies;
    if (
      !Number.isSafeInteger(companyMasterID) ||
      !Array.isArray(accessibleCompanies)
    ) {
      return deny(res);
    }

    return companyMasterModel
      .findAll({
        where: { parentCompanyMasterID: companyMasterID, status: [0, 1] },
        attributes: ['companyMasterID'],
      })
      .then((children) => {
        const allChildrenAccessible = children.every((child) =>
          accessibleCompanies.some(
            (accessibleCompanyID) =>
              Number(accessibleCompanyID) ===
              Number(child.companyMasterID)
          )
        );
        if (!allChildrenAccessible) {
          return deny(res);
        }
        return next();
      })
      .catch(next);
  };

  const requireAccessibleCompanyChildrenWhenAssigned = (req, res, next) => {
    if (
      req.userDetails &&
      req.userDetails.role &&
      req.userDetails.role.companyAccessType === companyAccessType.OWN_COMPANY
    ) {
      return next();
    }
    return requireAccessibleCompanyChildren(req, res, next);
  };

  return {
    requireCompanyMasterAccess,
    requireCompanyMasterReadAccess,
    requireCompanyMasterUpdateAccess,
    requireAccessibleCompanyChildren,
    requireAccessibleCompanyChildrenWhenAssigned,
  };
}

module.exports = {
  ...createCompanyMasterAuthorization(),
  createCompanyMasterAuthorization,
  requirePlatformSuperAdmin,
};
