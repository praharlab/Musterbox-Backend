const { writeTpMirrorImage } = require('../utils/base64Topng');

exports.tpMirrorConvertImage = async (req, res, next) => {
  try {
    const { dataUrl } = req.body;
    const fileName = await writeTpMirrorImage(dataUrl);
    return res.status(200).json({
      status: 200,
      data: { fileName },
    });
  } catch (err) {
    return next(err);
  }
};
