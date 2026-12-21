const path = require('path');
require('dotenv').config({
  path: path.resolve(__dirname, '../.env'),
});
const { Sequelize } = require('sequelize');
const logger = require('./logger');

const dbHost = process.env.DB_HOST;
const dbDatabase = process.env.DB_DATABASE;
const dbUser = process.env.DB_USER;
const dbPassword = process.env.DB_PASSWORD;
const dbDialect = process.env.DB_DIALECT;
const dbSSL = process.env.DB_SSL === 'true';

console.log('Connecting to DB...');
const msHrms = new Sequelize(dbDatabase, dbUser, dbPassword, {
  host: dbHost,
  port: process.env.DB_PORT ? Number(process.env.DB_PORT) : undefined,
  dialect: dbDialect,
  dialectOptions: {
    useUTC: false, // for reading from database
    ...(dbSSL && dbDialect === 'postgres'
      ? { ssl: { require: true, rejectUnauthorized: true } }
      : {}),
  },
  timezone: '+05:30',
  logging: false,
  pool: {
    max: 10,
    min: 0,
    acquire: 30000,
    idle: 10000,
  },
});

logger.info(`${dbDatabase} connected.`);

module.exports = msHrms;
