const RoleMaster = require('../models/roleMaster');
const UserMaster = require('../models/userMaster');
const BranchMaster = require('../models/branchMaster');

function deny(res) {
  return res.status(403).json({ msg: 'Authorization Denied!' });
}

function parseID(value) {
  if (Array.isArray(value)) return null;
  const id = Number(value);
  return Number.isSafeInteger(id) && id > 0 ? id : null;
}

async function requireRoleManagementScope(req, res, next) {
  const companyMasterID = parseID(
    req.userDetails && req.userDetails.companyMasterId
  );
  if (!companyMasterID) return deny(res);

  const body = req.body || (req.body = {});
  const validateBranches = async (branchIDs) => {
    if (branchIDs === undefined || branchIDs === null) return true;
    if (!Array.isArray(branchIDs)) return false;
    if (branchIDs.length === 0) return true;

    const validBranches = await BranchMaster.findAll({
      where: { branchMasterID: branchIDs, companyMasterID },
      attributes: ['branchMasterID'],
    });
    return validBranches.length === new Set(branchIDs.map(Number)).size;
  };

  try {
    if (
      req.path === '/v1/postAddRoleMaster' ||
      req.path === '/v1/listRoleMaster'
    ) {
      body.companyMasterID = companyMasterID;
      if (
        req.path === '/v1/postAddRoleMaster' &&
        !(await validateBranches(body.branchMasterID))
      ) {
        return deny(res);
      }
      return next();
    }

    if (req.path.indexOf('/v1/getRoleMasterById/') === 0) {
      const roleMasterID = parseID(req.params && req.params.id);
      if (!roleMasterID) return deny(res);
      const role = await RoleMaster.findOne({
        where: { roleMasterID, companyMasterID },
        attributes: ['roleMasterID'],
      });
      return role ? next() : deny(res);
    }

    if (req.path === '/v1/postUpdateRoleMaster') {
      const roleMasterID = parseID(body.roleMasterID);
      if (!roleMasterID) return deny(res);
      const role = await RoleMaster.findOne({
        where: { roleMasterID, companyMasterID },
        attributes: ['roleMasterID'],
      });
      if (!role || !(await validateBranches(body.branchMasterIDs))) {
        return deny(res);
      }
      body.companyMasterID = companyMasterID;
      if (!Array.isArray(body.formarray)) return deny(res);
      for (const permission of body.formarray) {
        permission.roleMasterID = roleMasterID;
      }
      return next();
    }

    if (req.path === '/v1/AssignRoleMaster') {
      const roleMasterID = parseID(body.roleMasterID);
      if (!roleMasterID || !Array.isArray(body.userMasterID)) {
        return deny(res);
      }
      const role = await RoleMaster.findOne({
        where: { roleMasterID, companyMasterID },
        attributes: ['roleMasterID'],
      });
      if (!role) return deny(res);

      const userMasterIDs = body.userMasterID.map(parseID);
      if (!userMasterIDs.length || userMasterIDs.some((id) => !id)) {
        return deny(res);
      }
      const users = await UserMaster.findAll({
        where: { userMasterID: userMasterIDs, companyMasterId: companyMasterID },
        attributes: ['userMasterID'],
      });
      return users.length === new Set(userMasterIDs).size
        ? next()
        : deny(res);
    }

    if (req.path === '/v1/listUserPermission') {
      body.companyMasterID = companyMasterID;
      if (body.userMasterID === undefined || body.userMasterID === null) {
        body.userMasterID = [];
      }
      if (!Array.isArray(body.userMasterID)) return deny(res);
      const userMasterIDs = body.userMasterID.map(parseID);
      if (userMasterIDs.some((id) => !id)) return deny(res);
      if (!userMasterIDs.length) return next();

      const users = await UserMaster.findAll({
        where: { userMasterID: userMasterIDs, companyMasterId: companyMasterID },
        attributes: ['userMasterID'],
      });
      return users.length === new Set(userMasterIDs).size
        ? next()
        : deny(res);
    }

    return deny(res);
  } catch (error) {
    return next(error);
  }
}

module.exports = requireRoleManagementScope;
