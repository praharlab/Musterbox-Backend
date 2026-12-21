'use strict';

function requireJsonContentType(req, res, next) {
  if (req.method !== 'POST') {
    return next();
  }

  const contentType = String(req.headers['content-type'] || '')
    .split(';')[0]
    .trim()
    .toLowerCase();
  if (contentType !== 'application/json') {
    return res.status(415).json({
      status: 415,
      message: 'Unsupported tpMirror content type',
    });
  }
  return next();
}

module.exports = { requireJsonContentType };
