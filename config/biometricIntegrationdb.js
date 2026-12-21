const path = require('path');
require('dotenv').config({
  path: path.resolve(__dirname, '../.env'),
});

const getbioMetricsConfig = (isThirdParty, database) => {
  const config = {
    server: process.env.BIOMETRICS_SERVER,
    port: process.env.BIOMETRICS_PORT
      ? Number(process.env.BIOMETRICS_PORT)
      : undefined,
    user: process.env.BIOMETRICS_USER,
    password: process.env.BIOMETRICS_PASSWORD,
    pool: {
      max: 10,
      min: 0,
      idleTimeoutMillis: 30000,
    },
    options: {
      trustServerCertificate: true, // change to true for local dev / self-signed certs
      requestTimeout: 120000,
    },
  };
  if (database) config.database = database;
  else
    config.database = isThirdParty
      ? process.env.BIOMETRICS_DATABASE_THIRD_PARTY
      : process.env.BIOMETRICS_DATABASE_SELF;
  return config;
};

module.exports = getbioMetricsConfig;
