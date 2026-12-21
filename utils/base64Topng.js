const fs = require('fs');
const path = require('path');
const crypto = require('crypto');

const projectRoot = path.resolve(__dirname, '../');
const uploadsRoot = path.join(projectRoot, 'uploads');
const TP_MIRROR_MAX_DECODED_BYTES = 10 * 1024 * 1024;

function badRequest(message) {
  const error = new Error(message);
  error.statusCode = 400;
  return error;
}

function safeUploadPath(filePath, fileNameWithExtension) {
  if (
    typeof filePath !== 'string' ||
    typeof fileNameWithExtension !== 'string' ||
    !fileNameWithExtension ||
    fileNameWithExtension === '.' ||
    fileNameWithExtension === '..' ||
    path.basename(fileNameWithExtension) !== fileNameWithExtension ||
    fileNameWithExtension.includes('\0')
  ) {
    throw badRequest('Invalid upload filename or directory');
  }

  const directoryPath = path.resolve(projectRoot, filePath);
  const directoryRelativeToUploads = path.relative(uploadsRoot, directoryPath);
  if (
    path.isAbsolute(directoryRelativeToUploads) ||
    directoryRelativeToUploads === '..' ||
    directoryRelativeToUploads.startsWith(`..${path.sep}`)
  ) {
    throw badRequest('Upload directory must be within uploads');
  }

  return path.join(directoryPath, fileNameWithExtension);
}

function ensureInsideUploads(directoryPath) {
  const realUploadsRoot = fs.realpathSync(uploadsRoot);
  const realDirectory = fs.realpathSync(directoryPath);
  const relativePath = path.relative(realUploadsRoot, realDirectory);
  if (
    path.isAbsolute(relativePath) ||
    relativePath === '..' ||
    relativePath.startsWith(`..${path.sep}`)
  ) {
    throw new Error('Upload directory must resolve within uploads');
  }
  return realDirectory;
}

function parseBase64DataUrl(dataUrl) {
  if (typeof dataUrl !== 'string') {
    throw badRequest('Invalid base64 image data');
  }
  const match = dataUrl.match(/^data:([^;,]+);base64,([A-Za-z0-9+/]+={0,2})$/);
  if (!match) {
    throw badRequest('Invalid base64 image data');
  }
  const encoded = match[2];
  const paddingLength = (encoded.match(/=+$/) || [''])[0].length;
  const unpaddedLength = encoded.length - paddingLength;
  if (
    paddingLength > 2 ||
    (paddingLength > 0 && (unpaddedLength + paddingLength) % 4 !== 0)
  ) {
    throw badRequest('Invalid base64 image data');
  }
  const maximumDecodedSize = Math.floor(unpaddedLength * 3 / 4);
  if (maximumDecodedSize > TP_MIRROR_MAX_DECODED_BYTES) {
    throw badRequest('Only PNG or JPEG images up to 10 MB are accepted');
  }
  return {
    mimeType: match[1].toLowerCase(),
    data: Buffer.from(encoded, 'base64'),
  };
}

function base64Topng(dataUrl, fileNameWithExtension, filePath) {
  const { data: base64Data } = parseBase64DataUrl(dataUrl);
  const saveFile = safeUploadPath(filePath, fileNameWithExtension);

  fs.mkdirSync(path.dirname(saveFile), { recursive: true });
  const realDirectory = ensureInsideUploads(path.dirname(saveFile));
  const safeSaveFile = path.join(realDirectory, fileNameWithExtension);
  if (
    fs.existsSync(safeSaveFile) &&
    fs.lstatSync(safeSaveFile).isSymbolicLink()
  ) {
    throw new Error('Symbolic link uploads are not allowed');
  }
  fs.writeFile(safeSaveFile, base64Data, (err) => {
    if (err) {
      console.error('Error writing file:', err);
    }
  });
}

function attendancePhotobase64Topng(dataUrl, fileNameWithExtension, filePath) {
  const { data: base64Data } = parseBase64DataUrl(dataUrl);
  const saveFile = safeUploadPath(filePath, fileNameWithExtension);
  const directoryPath = path.dirname(saveFile);

  if (!fs.existsSync(directoryPath)) {
    fs.mkdirSync(directoryPath, { recursive: true });
  }
  const realDirectory = ensureInsideUploads(directoryPath);
  const safeSaveFile = path.join(realDirectory, fileNameWithExtension);
  if (
    fs.existsSync(safeSaveFile) &&
    fs.lstatSync(safeSaveFile).isSymbolicLink()
  ) {
    throw new Error('Symbolic link uploads are not allowed');
  }

  fs.writeFile(safeSaveFile, base64Data, (err) => {
    if (err) {
      console.error('Error writing file:', err);
    }
  });
}

async function writeTpMirrorImage(dataUrl) {
  const { mimeType, data } = parseBase64DataUrl(dataUrl);
  const formats = {
    'image/png': {
      extension: 'png',
      signature: Buffer.from([0x89, 0x50, 0x4e, 0x47, 0x0d, 0x0a, 0x1a, 0x0a]),
    },
    'image/jpeg': {
      extension: 'jpg',
      signature: Buffer.from([0xff, 0xd8, 0xff]),
    },
  };
  const format = formats[mimeType];
  if (
    !format ||
    data.length === 0 ||
    data.length > 10 * 1024 * 1024 ||
    !data.subarray(0, format.signature.length).equals(format.signature)
  ) {
    throw badRequest('Only PNG or JPEG images up to 10 MB are accepted');
  }

  // Temp and final names are in the same directory, so deployment storage must
  // support hard links between files in that directory. This is preserved for
  // Windows NTFS and Linux local disks; network or object-backed mounts are
  // not assumed to support the required link semantics.
  const directoryPath = path.resolve(
    projectRoot,
    'private_uploads',
    'tpMirror'
  );
  await fs.promises.mkdir(directoryPath, { recursive: true });
  const realDirectoryPath = await fs.promises.realpath(directoryPath);
  const expectedDirectoryPath = path.join(
    projectRoot,
    'private_uploads',
    'tpMirror'
  );
  if (realDirectoryPath !== expectedDirectoryPath) {
    throw new Error('Invalid image storage directory');
  }

  const fileName = `${crypto.randomBytes(16).toString('hex')}.${format.extension}`;
  const finalPath = path.join(realDirectoryPath, fileName);
  let tempPath;
  for (let attempt = 0; attempt < 10; attempt += 1) {
    const candidateName =
      attempt === 0
        ? fileName
        : `${crypto.randomBytes(16).toString('hex')}.${format.extension}`;
    const candidateFinalPath = path.join(realDirectoryPath, candidateName);
    tempPath = path.join(
      realDirectoryPath,
      `.${candidateName}.${crypto.randomBytes(8).toString('hex')}.tmp`
    );
    let linked = false;
    try {
      await fs.promises.writeFile(tempPath, data, {
        flag: 'wx',
        mode: 0o600,
      });
      try {
        await fs.promises.link(tempPath, candidateFinalPath);
        linked = true;
        await fs.promises.chmod(candidateFinalPath, 0o600);
      } catch (linkError) {
        await fs.promises.unlink(tempPath);
        tempPath = null;
        if (linkError.code === 'EEXIST') {
          continue;
        }
        if (linked) {
          await fs.promises.unlink(candidateFinalPath).catch(() => {});
        }
        throw linkError;
      }
      await fs.promises.unlink(tempPath);
      tempPath = null;
      return candidateName;
    } catch (error) {
      if (tempPath) {
        try {
          await fs.promises.unlink(tempPath);
        } catch (cleanupError) {
          if (cleanupError.code !== 'ENOENT') {
            error.cleanupError = cleanupError;
          }
        }
      }
      throw error;
    }
  }
  throw new Error('Unable to allocate unique image filename');
}

async function writeTempAndFinalize(directoryPath, data, finalName) {
  if (
    typeof finalName !== 'string' ||
    !finalName ||
    finalName === '.' ||
    finalName === '..' ||
    path.basename(finalName) !== finalName ||
    finalName.includes('\0')
  ) {
    throw badRequest('Invalid upload filename');
  }
  await fs.promises.mkdir(directoryPath, { recursive: true });
  const realDirectory = await fs.promises.realpath(directoryPath);
  let tempPath = path.join(
    realDirectory,
    `.${finalName}.${crypto.randomBytes(8).toString('hex')}.tmp`
  );
  const finalPath = path.join(realDirectory, finalName);
  let linked = false;
  try {
    await fs.promises.writeFile(tempPath, data, {
      flag: 'wx',
      mode: 0o600,
    });
    await fs.promises.link(tempPath, finalPath);
    linked = true;
    await fs.promises.chmod(finalPath, 0o600);
    await fs.promises.unlink(tempPath);
    tempPath = null;
  } catch (error) {
    if (linked) {
      try {
        await fs.promises.unlink(finalPath);
      } catch (cleanupError) {
        if (cleanupError.code !== 'ENOENT') {
          error.cleanupError = cleanupError;
        }
      }
    }
    if (tempPath) {
      try {
        await fs.promises.unlink(tempPath);
      } catch (cleanupError) {
        if (cleanupError.code !== 'ENOENT') {
          error.cleanupError = cleanupError;
        }
      }
    }
    throw error;
  }
  return finalPath;
}

function fileToBase64(filePathWithFileName) {
  if (typeof filePathWithFileName !== 'string') {
    throw badRequest('Invalid upload file path');
  }
  const saveFile = path.resolve(projectRoot, filePathWithFileName);
  const relativePath = path.relative(uploadsRoot, saveFile);
  if (
    path.isAbsolute(relativePath) ||
    relativePath === '..' ||
    relativePath.startsWith(`..${path.sep}`)
  ) {
    throw badRequest('Upload file must be within uploads');
  }

  if (fs.existsSync(saveFile)) {
    try {
      if (fs.lstatSync(saveFile).isSymbolicLink()) {
        throw new Error('Symbolic link uploads are not allowed');
      }
      const realDirectory = ensureInsideUploads(path.dirname(saveFile));
      // Read the image file synchronously
      const image = fs.readFileSync(
        path.join(realDirectory, path.basename(saveFile))
      );
      // Convert image buffer to base64
      return `${image.toString('base64')}`;
    } catch (err) {
      console.error('Error reading image file:', err);
      return null;
    }
  } else {
    console.error(`File not found: ${saveFile}`);
    return null;
  }
}

module.exports = {
  base64Topng,
  attendancePhotobase64Topng,
  fileToBase64,
  writeTpMirrorImage,
  writeTempAndFinalize,
};
