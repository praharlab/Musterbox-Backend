const express = require('express');
const path = require('path');

function createPublicCompanyLogoMiddleware(
  directory = path.resolve(__dirname, '../uploads/company/logo')
) {
  return express.static(path.resolve(directory), {
    dotfiles: 'deny',
    fallthrough: false,
    index: false,
    setHeaders(res) {
      res.setHeader('X-Content-Type-Options', 'nosniff');
      res.setHeader('Content-Security-Policy', "default-src 'none'; sandbox");
    },
  });
}

module.exports = { createPublicCompanyLogoMiddleware };
