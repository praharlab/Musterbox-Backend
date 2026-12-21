const logger = require('../config/logger');
const sequelize = require('../config/database');

const executeQuery = (query) => {
  return new Promise(async (resolve, reject) => {
    try {
      let result = await sequelize.query(query, { nest: true });
      resolve(result);
    } catch (err) {
      reject(err);
    }
  });
};
exports.executeQuery = executeQuery;

exports.returnStoredProcedure = async (req, res, next) => {
  try {
    let result = await sequelize
      .query(
        'SET @outputData = null; CALL stored_procedure (:someInputData, @outputData); SELECT @outputData;',
        {
          replacements: {
            someInputData: 'Send Your Data Here',
          },
          type: sequelize.QueryTypes.RAW,
        }
      )
      .spread((response) => console.log(response, 'response'))
      .error((error) => {
        console.log(error, 'errored');
      });
    console.log(result);
  } catch (err) {
    next(err);
  }
};
