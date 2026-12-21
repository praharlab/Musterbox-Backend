module.exports = (req, res) =>
  res.status(503).json({
    status: 503,
    message: 'This operation is temporarily unavailable.',
  });
