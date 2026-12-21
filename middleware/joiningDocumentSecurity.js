const crypto = require('crypto');
const fs = require('fs');
const path = require('path');
const multer = require('multer');
const mime = require('mime-types');
const JoiningDocument = require('../models/joiningDocument');
const UserMaster = require('../models/userMaster');
const { permissionAccess } = require('./permissionAccess');
const { roleType } = require('../utils/dbUtils');

const allowedMimeTypes = [
  'image/jpeg',
  'image/png',
  'image/jpg',
  'application/pdf',
];

function createJoiningDocumentSecurity({
  joiningDocumentModel = JoiningDocument,
  userMasterModel = UserMaster,
  checkPermissionAccess = permissionAccess,
  uploadsRoot = path.resolve(__dirname, '../uploads/user/document'),
} = {}) {
  const resolvedRoot = path.resolve(uploadsRoot);
  const parseJoiningDocuments = multer({
    storage: multer.memoryStorage(),
    limits: { fileSize: 10 * 1024 * 1024, files: 10 },
    fileFilter(_req, file, callback) {
      if (!allowedMimeTypes.includes(String(file.mimetype).toLowerCase())) {
        const error = new Error(
          `Only ${allowedMimeTypes.join(', ')} filetypes are allowed`
        );
        error.statusCode = 400;
        return callback(error);
      }
      return callback(null, true);
    },
  }).array('attachment', 10);

  const uploadJoiningDocuments = (req, res, next) => {
    parseJoiningDocuments(req, res, (error) => {
      if (error) {
        if (error.code === 'LIMIT_FILE_SIZE') {
          error.statusCode = 413;
        } else if (error.code === 'LIMIT_UNEXPECTED_FILE') {
          error.statusCode = 400;
        }
        return next(error);
      }
      return next();
    });
  };

  const persistJoiningDocuments = async (req, res, next) => {
    const writtenFiles = [];
    try {
      const files = req.files || [];
      if (files.length === 0) {
        return next();
      }

      await fs.promises.mkdir(resolvedRoot, { recursive: true });
      const realRoot = await fs.promises.realpath(resolvedRoot);
      for (const file of files) {
        const extension = mime.extension(file.mimetype);
        if (!extension) {
          const error = new Error('Unsupported joining document file type');
          error.statusCode = 400;
          throw error;
        }
        const fileName = `attachment_${Date.now()}_${crypto
          .randomBytes(12)
          .toString('hex')}.${extension}`;
        const filePath = path.join(realRoot, fileName);
        await fs.promises.writeFile(filePath, file.buffer, {
          flag: 'wx',
          mode: 0o600,
        });
        writtenFiles.push(filePath);
        file.filename = fileName;
        file.path = filePath;
        delete file.buffer;
      }
      return next();
    } catch (error) {
      for (const filePath of writtenFiles) {
        try {
          await fs.promises.unlink(filePath);
        } catch (cleanupError) {
          error.cleanupError = cleanupError;
        }
      }
      return next(error);
    }
  };

  const deny = (res) => res.status(403).json({ msg: 'Authorization Denied!' });

  const authorizeUserMaster = (req, res, next, userMasterID) => {
    if (Number(req.userDetails && req.userDetails.admin) === 2) {
      return deny(res);
    }

    const targetUserID = Number(userMasterID);
    if (!Number.isSafeInteger(targetUserID) || targetUserID <= 0) {
      return deny(res);
    }

    const body = req.body || (req.body = {});
    const query = req.query || (req.query = {});
    const requestedUserID = body.userMasterID || query.userMasterID;
    if (requestedUserID && Number(requestedUserID) !== targetUserID) {
      return deny(res);
    }

    return userMasterModel
      .findOne({
        where: { userMasterID: targetUserID, status: [1, 0] },
        attributes: ['userMasterID', 'companyMasterId'],
      })
      .then((user) => {
        if (!user) {
          return res.status(404).json({ msg: 'User not found' });
        }

        const targetCompanyID = Number(user.companyMasterId);
        const requestedCompanyID =
          body.companyMasterID || query.companyMasterID;
        if (
          !Number.isSafeInteger(targetCompanyID) ||
          targetCompanyID <= 0 ||
          (requestedCompanyID && Number(requestedCompanyID) !== targetCompanyID)
        ) {
          return deny(res);
        }

        body.userMasterID = targetUserID;
        body.companyMasterID = targetCompanyID;
        return checkPermissionAccess(req, res, () => {
          const accessibleCompanies =
            req.userDetails && req.userDetails.accessibleCompanies;
          if (
            !Array.isArray(accessibleCompanies) ||
            !accessibleCompanies.some(
              (companyID) => Number(companyID) === targetCompanyID
            )
          ) {
            return deny(res);
          }
          return next();
        });
      })
      .catch(next);
  };

  const authorizeJoiningUser = (req, res, next) => {
    const userMasterID =
      (req.body && req.body.userMasterID) ||
      (req.query && req.query.userMasterID);
    return authorizeUserMaster(req, res, next, userMasterID);
  };

  const authorizeJoiningDocument = (req, res, next) => {
    const joiningDocumentID =
      (req.body && req.body.joiningDocumentID) ||
      (req.query && req.query.joiningDocumentID);
    const parsedID = Number(joiningDocumentID);
    if (!Number.isSafeInteger(parsedID) || parsedID <= 0) {
      return deny(res);
    }

    return joiningDocumentModel
      .findByPk(parsedID, {
        attributes: ['joiningDocumentID', 'userMasterID'],
      })
      .then((document) => {
        if (!document) {
          return res.status(404).json({ msg: 'Joining document not found' });
        }
        return authorizeUserMaster(req, res, next, document.userMasterID);
      })
      .catch(next);
  };

  const authorizeExpiryJoiningDocument = (req, res, next) => {
    if (Number(req.userDetails && req.userDetails.admin) === 2) {
      return deny(res);
    }

    const body = req.body || (req.body = {});
    const companyMasterID = Number(body.companyMasterID);
    if (!Number.isSafeInteger(companyMasterID) || companyMasterID <= 0) {
      return deny(res);
    }
    if (body.users !== undefined && !Array.isArray(body.users)) {
      return deny(res);
    }
    body.companyMasterID = companyMasterID;
    if (Array.isArray(body.users) && body.users.length > 0) {
      body.userMasterID = body.users;
    }
    const userDetails = req.userDetails || {};
    const isBranchScoped =
      userDetails.role && userDetails.role.roleType === roleType.BRANCH_WISE;
    if (isBranchScoped && (!Array.isArray(body.users) || !body.users.length)) {
      return deny(res);
    }

    return checkPermissionAccess(req, res, () => {
      const accessibleCompanies =
        req.userDetails && req.userDetails.accessibleCompanies;
      if (
        (!Array.isArray(accessibleCompanies) ||
          !accessibleCompanies.some(
            (accessibleCompanyID) =>
              Number(accessibleCompanyID) === companyMasterID
          ))
      ) {
        return deny(res);
      }
      return next();
    });
  };

  const authorizeJoiningDocumentCron = (req, res, next) =>
    checkPermissionAccess(req, res, () => {
      const accessibleCompanies =
        req.userDetails && req.userDetails.accessibleCompanies;
      if (!Array.isArray(accessibleCompanies) || !accessibleCompanies.length) {
        return deny(res);
      }
      return next();
    });

  return {
    uploadJoiningDocuments,
    persistJoiningDocuments,
    authorizeJoiningUser,
    authorizeJoiningDocument,
    authorizeExpiryJoiningDocument,
    authorizeJoiningDocumentCron,
  };
}

module.exports = {
  ...createJoiningDocumentSecurity(),
  createJoiningDocumentSecurity,
};
