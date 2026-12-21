const crypto = require('crypto');
const fs = require('fs');
const path = require('path');
const multer = require('multer');
const mime = require('mime-types');

const companyUploadFields = [
  { name: 'companyLogo', maxCount: 1 },
  { name: 'authorizedSignature', maxCount: 1 },
  { name: 'letterHead', maxCount: 1 },
];

const fieldDirectories = {
  companyLogo: path.join('company', 'logo'),
  authorizedSignature: path.join('company', 'signature'),
  letterHead: path.join('company', 'letterHead'),
};

function badRequest(message) {
  const error = new Error(message);
  error.statusCode = 400;
  return error;
}

function logoExtension(file) {
  const buffer = file.buffer;
  const mimeType = String(file.mimetype).toLowerCase();
  if (
    (mimeType === 'image/png' &&
      buffer
        .subarray(0, 8)
        .equals(Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]))) ||
    (mimeType === 'image/jpeg' &&
      buffer.subarray(0, 3).equals(Buffer.from([255, 216, 255]))) ||
    (mimeType === 'image/webp' &&
      buffer.toString('ascii', 0, 4) === 'RIFF' &&
      buffer.toString('ascii', 8, 12) === 'WEBP')
  ) {
    return mime.extension(mimeType);
  }
  throw badRequest('Company logos must be valid PNG, JPEG, or WebP images');
}

function createCompanyUploadHandlers(
  uploadsRoot = path.resolve(__dirname, '../uploads')
) {
  const resolvedRoot = path.resolve(uploadsRoot);
  const parseCompanyMedia = multer({
    storage: multer.memoryStorage(),
    limits: { fileSize: 10 * 1024 * 1024, files: 3 },
    fileFilter(_req, file, callback) {
      if (
        file.fieldname === 'companyLogo' &&
        !['image/png', 'image/jpeg', 'image/webp'].includes(
          String(file.mimetype).toLowerCase()
        )
      ) {
        return callback(
          badRequest('Company logos must be PNG, JPEG, or WebP images')
        );
      }
      return callback(null, true);
    },
  }).fields(companyUploadFields);
  const uploadCompanyMedia = (req, res, next) => {
    parseCompanyMedia(req, res, (error) => {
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

  const persistCompanyMedia = async (req, res, next) => {
    const writtenFiles = [];
    try {
      for (const [fieldName, relativeDirectory] of Object.entries(
        fieldDirectories
      )) {
        for (const file of (req.files && req.files[fieldName]) || []) {
          const extension =
            fieldName === 'companyLogo'
              ? logoExtension(file)
              : mime.extension(file.mimetype) || 'bin';
          const directory = path.resolve(resolvedRoot, relativeDirectory);
          const relativeDirectoryPath = path.relative(resolvedRoot, directory);
          if (
            path.isAbsolute(relativeDirectoryPath) ||
            relativeDirectoryPath === '..' ||
            relativeDirectoryPath.startsWith(`..${path.sep}`)
          ) {
            throw new Error('Invalid company upload directory');
          }

          await fs.promises.mkdir(directory, { recursive: true });
          const realRoot = await fs.promises.realpath(resolvedRoot);
          const realDirectory = await fs.promises.realpath(directory);
          const relativeRealDirectory = path.relative(realRoot, realDirectory);
          if (
            path.isAbsolute(relativeRealDirectory) ||
            relativeRealDirectory === '..' ||
            relativeRealDirectory.startsWith(`..${path.sep}`)
          ) {
            throw new Error(
              'Company upload directory must stay within uploads'
            );
          }
          const fileName = `${fieldName}_${Date.now()}_${crypto
            .randomBytes(12)
            .toString('hex')}.${extension}`;
          const filePath = path.join(realDirectory, fileName);
          await fs.promises.writeFile(filePath, file.buffer, {
            flag: 'wx',
            mode: fieldName === 'companyLogo' ? 0o644 : 0o600,
          });
          writtenFiles.push(filePath);
          file.filename = fileName;
          file.path = filePath;
          delete file.buffer;
        }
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

  return { uploadCompanyMedia, persistCompanyMedia };
}

const companyUploadHandlers = createCompanyUploadHandlers();

module.exports = {
  ...companyUploadHandlers,
  createCompanyUploadHandlers,
};
