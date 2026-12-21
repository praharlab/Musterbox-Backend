const AuthorizationDetails = require('../models/AuthorizationDetails');
const UserMaster = require('../models/userMaster');
const BranchMaster = require('../models/branchMaster');

function parseID(value) {
  if (Array.isArray(value)) return null;
  const id = Number(value);
  return Number.isSafeInteger(id) && id > 0 ? id : null;
}

function deny(res) {
  return res.status(403).json({ msg: 'Authorization Denied!' });
}

async function companyUsersExist(userIDs, companyMasterID) {
  if (!Array.isArray(userIDs)) return false;
  const ids = userIDs.map(parseID);
  if (ids.some((id) => !id)) return false;
  if (!ids.length) return true;

  const users = await UserMaster.findAll({
    where: {
      userMasterID: [...new Set(ids)],
      companyMasterId: companyMasterID,
      status: [0, 1],
    },
    attributes: ['userMasterID'],
  });
  return users.length === new Set(ids).size;
}

async function requireOwnCompanyAuthorizationDetail(
  authorizationDetailsID,
  companyMasterID
) {
  const id = parseID(authorizationDetailsID);
  if (!id) return null;

  return AuthorizationDetails.findOne({
    where: { AuthorizationDetailsId: id, companyMasterID },
    attributes: [
      'AuthorizationDetailsId',
      'AuthorizationMasterID',
      'userMasterID',
      'AuthorizedByUserMasterId',
      'companyMasterID',
    ],
  });
}

async function authorizeAuthorizationDetailsScope(req, res, next) {
  const companyMasterID = parseID(
    req.userDetails && req.userDetails.companyMasterId
  );
  const actorID = parseID(req.userDetails && req.userDetails.userMasterId);
  const body = req.body || (req.body = {});
  if (!companyMasterID || !actorID) return deny(res);

  try {
    if (req.path === '/v1/add') {
      if (
        !Array.isArray(body.userMasterID) ||
        !body.userMasterID.length ||
        !(await companyUsersExist(body.userMasterID, companyMasterID)) ||
        !(await companyUsersExist(
          body.AuthorizedByUserMasterId,
          companyMasterID
        ))
      ) {
        return deny(res);
      }
      body.companyMasterID = companyMasterID;
      body.createBy = actorID;
      body.createByIp = req.userDetails.userIpAddress;
    } else if (
      req.path === '/v1/updatebyid' ||
      req.path === '/v1/deletebyid' ||
      req.path === '/v1/statuschanges'
    ) {
      const details = await requireOwnCompanyAuthorizationDetail(
        body.AuthorizationDetailsId,
        companyMasterID
      );
      if (!details) return deny(res);

      body.AuthorizationDetailsId = details.AuthorizationDetailsId;
      if (req.path === '/v1/updatebyid') {
        if (
          !(await companyUsersExist(
            body.AuthorizedByUserMasterId,
            companyMasterID
          ))
        ) {
          return deny(res);
        }
        body.companyMasterID = companyMasterID;
        body.updateBy = actorID;
        body.updateByIp = req.userDetails.userIpAddress;
      } else if (req.path === '/v1/deletebyid') {
        body.AuthMasterID = details.AuthorizationMasterID;
        body.updateBy = actorID;
        body.updateByIp = req.userDetails.userIpAddress;
      }
    } else if (req.path.indexOf('/v1/getbyid/') === 0) {
      const details = await requireOwnCompanyAuthorizationDetail(
        req.params && req.params.id,
        companyMasterID
      );
      if (!details) return deny(res);
    } else if (req.path === '/v1/replaceAuth') {
      const findID = parseID(body.findID);
      const replaceID = parseID(body.replaceID);
      if (
        !findID ||
        !replaceID ||
        !Array.isArray(body.criteria) ||
        !body.criteria.length ||
        body.criteria.some((id) => !parseID(id)) ||
        !(await companyUsersExist([findID, replaceID], companyMasterID))
      ) {
        return deny(res);
      }
      body.findID = findID;
      body.replaceID = replaceID;
    } else if (req.path === '/v1/deleteAuth') {
      const userID = parseID(body.AuthorizedByUserMasterId);
      const authorizationMasterID = parseID(body.AuthorizationMasterID);
      if (
        !userID ||
        !authorizationMasterID ||
        !(await companyUsersExist([userID], companyMasterID))
      ) {
        return deny(res);
      }
      body.AuthorizedByUserMasterId = userID;
      body.AuthorizationMasterID = authorizationMasterID;
    } else if (
      req.path === '/v1/getAuthList' ||
      req.path === '/v1/getAuthorizationDetailsByAuthorizedByUserMasterId'
    ) {
      if (
        body.userMasterID !== undefined &&
        body.userMasterID !== null &&
        !(await companyUsersExist([body.userMasterID], companyMasterID))
      ) {
        return deny(res);
      }
      body.companyMasterID = companyMasterID;
    } else if (req.path === '/v1/nonauthorizeduser') {
      body.companyMasterID = companyMasterID;
      if (body.branchMasterID !== undefined && body.branchMasterID !== null) {
        const branchID = parseID(body.branchMasterID);
        if (!branchID) return deny(res);
        const branch = await BranchMaster.findOne({
          where: { branchMasterID: branchID, companyMasterID },
          attributes: ['branchMasterID'],
        });
        if (!branch) return deny(res);
        body.branchMasterID = branchID;
      }
    } else if (req.path === '/v1/getalldata') {
      body.companyMasterID = companyMasterID;
      if (
        body.userMasterID !== undefined &&
        body.userMasterID !== null &&
        !(await companyUsersExist([body.userMasterID], companyMasterID))
      ) {
        return deny(res);
      }
    }

    return next();
  } catch (error) {
    return next(error);
  }
}

module.exports = authorizeAuthorizationDetailsScope;
