const jwt = require('jsonwebtoken');
const companyMaster = require('../models/companyMaster');
const UserMaster = require('../models/userMaster');
const { roles } = require('../utils/commonVars');
const { roleType, companyAccessType } = require('../utils/dbUtils');
const RoleMaster = require('../models/roleMaster');
const Sequelize = require('sequelize');
const UserRole = require('../models/userRole');
const { permissionAccess } = require('./permissionAccess');
const { isPlatformProvisioningRequest } = require('./platformProvisioningAllowlist');
const { isPlatformPostLoginRequest } = require('./platformPostLoginAccess');

function authenticationDenied(res) {
  return res.status(403).json({
    msg: 'Authorization Denied!',
    code: 'AUTHENTICATION_REQUIRED',
  });
}

/**
 * Verifies the token received in the header of each request
 * @param {import('express').Request} req
 * @param {import('express').Response} res
 * @param {import('express').NextFunction} next
 * @returns App to proceed with next step in lifecycle of application
 */
async function verifyToken(req, res, next) {
  if (req.companyTokenVerified) {
    return next();
  }

  const bearerHeader = req.headers.authorization;
  if (!bearerHeader) return authenticationDenied(res);

  const token = bearerHeader.replace('Bearer ', '').trim();
  if (!token) return authenticationDenied(res);

  try {
    const tokenData = jwt.verify(token, process.env.SECRETKEY);
    if (!tokenData?.token?.usermasterid) return authenticationDenied(res);

    const userMasterId = tokenData.token.usermasterid;
    const userDetails = await UserMaster.findOne({
      where: { userMasterID: userMasterId, status: 1 },
      include: [
        { model: companyMaster },
        {
          model: UserRole,
          required: false,
          limit: 1,
          attributes: ['roleMasterID'],
          include: {
            model: RoleMaster,
            attributes: ['roleName', 'roleType', 'companyAccessType'],
          },
        },
      ],
      nest: true,
    });

    if (
      !userDetails ||
      !userDetails.companyMaster ||
      +userDetails.companyMaster.status !== 1
    )
      return authenticationDenied(res);

    if (
      Number(tokenData.token.tokenVersion || 0) !==
      Number(userDetails.tokenVersion || 0)
    )
      return authenticationDenied(res);

    const userRoles = userDetails.toJSON().userRoles;
    const primaryRole =
      userRoles.length > 0 ? userRoles[0].roleMaster : null;
    let role = {
      roleType: roleType.COMPANY_WISE,
      companyAccessType: companyAccessType.OWN_COMPANY,
      roleName: primaryRole ? primaryRole.roleName : null,
    };

    if (primaryRole && primaryRole.roleType == roleType.BRANCH_WISE) {
      role.roleType = roleType.BRANCH_WISE;
      role.companyAccessType = companyAccessType.OWN_COMPANY;
    }

    req.userDetails = {
      userMasterId,
      userIpAddress: req.headers['x-forwarded-for'],
      companyMasterId: userDetails.companyMaster.companyMasterID,
      admin: userDetails.admin,
      accessibleCompanies: [+userDetails.companyMaster.companyMasterID],
      accessibleBranches: [],
      parentCompanyMasterId: userDetails.companyMaster.parentCompanyMasterID,
      role,
    };

    if (Number(userDetails.admin) === 2) {
      if (isPlatformPostLoginRequest(req)) {
        req.platformPostLoginAuthorized = true;
        req.companyTokenVerified = true;
        return next();
      }

      if (!isPlatformProvisioningRequest(req)) {
        return res.status(403).json({ msg: 'Authorization Denied!' });
      }
      req.platformProvisioningAuthorized = true;
      req.companyTokenVerified = true;
      return next();
    }

    return permissionAccess(req, res, () => {
      req.companyTokenVerified = true;
      return next();
    });
  } catch (err) {
    if (
      ['JsonWebTokenError', 'NotBeforeError', 'TokenExpiredError'].includes(
        err.name
      )
    ) {
      return authenticationDenied(res);
    }
    return res.status(403).json({ msg: 'Authorization Denied!' });
  }
}
module.exports = { verifyToken };
