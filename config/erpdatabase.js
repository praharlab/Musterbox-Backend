const path = require('path');
require('dotenv').config({
  path: path.resolve(__dirname, '../.env'),
});

const config = {
  server: process.env.ERP_SERVER,
  port: process.env.ERP_PORT ? Number(process.env.ERP_PORT) : undefined,
  user: process.env.ERP_USER,
  password: process.env.ERP_PASSWORD,
  database: process.env.ERP_DATABASE,
  options: {
    // encrypt: false,
    // enableArithAbort: true,
    encrypt: true, // Use true if you're on Azure or have SSL enabled
    trustServerCertificate: true, // Use this option if the server has a self-signed certificate
  },
};

module.exports = config;
