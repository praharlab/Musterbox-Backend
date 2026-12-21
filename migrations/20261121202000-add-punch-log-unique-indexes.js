'use strict';

/** @type {import('sequelize-cli').Migration} */
module.exports = {
  async up(queryInterface) {
    await queryInterface.sequelize.query(`
      IF EXISTS (
        SELECT EmployeeCode, logdatetime
        FROM [dbo].[DynamicAutoloomsPunchLog]
        WHERE EmployeeCode IS NOT NULL AND logdatetime IS NOT NULL
        GROUP BY EmployeeCode, logdatetime
        HAVING COUNT(*) > 1
      )
        THROW 51000, 'Cannot create Dynamic punch uniqueness index because duplicate EmployeeCode/logdatetime rows already exist', 1;

      IF NOT EXISTS (
        SELECT 1 FROM sys.indexes
        WHERE name = 'UX_DynamicAutoloomsPunchLog_EmployeeCode_logdatetime'
          AND object_id = OBJECT_ID('[dbo].[DynamicAutoloomsPunchLog]')
      )
        CREATE UNIQUE INDEX [UX_DynamicAutoloomsPunchLog_EmployeeCode_logdatetime]
        ON [dbo].[DynamicAutoloomsPunchLog] ([EmployeeCode], [logdatetime])
        WHERE [EmployeeCode] IS NOT NULL AND [logdatetime] IS NOT NULL;
    `);

    await queryInterface.sequelize.query(`
      IF EXISTS (
        SELECT EmployeeCode, logdatetime
        FROM [dbo].[AaryavartPunchLog]
        WHERE EmployeeCode IS NOT NULL AND logdatetime IS NOT NULL
        GROUP BY EmployeeCode, logdatetime
        HAVING COUNT(*) > 1
      )
        THROW 51000, 'Cannot create Aaryavart punch uniqueness index because duplicate EmployeeCode/logdatetime rows already exist', 1;

      IF NOT EXISTS (
        SELECT 1 FROM sys.indexes
        WHERE name = 'UX_AaryavartPunchLog_EmployeeCode_logdatetime'
          AND object_id = OBJECT_ID('[dbo].[AaryavartPunchLog]')
      )
        CREATE UNIQUE INDEX [UX_AaryavartPunchLog_EmployeeCode_logdatetime]
        ON [dbo].[AaryavartPunchLog] ([EmployeeCode], [logdatetime])
        WHERE [EmployeeCode] IS NOT NULL AND [logdatetime] IS NOT NULL;
    `);
  },

  async down(queryInterface) {
    await queryInterface.sequelize.query(`
      IF EXISTS (
        SELECT 1 FROM sys.indexes
        WHERE name = 'UX_DynamicAutoloomsPunchLog_EmployeeCode_logdatetime'
          AND object_id = OBJECT_ID('[dbo].[DynamicAutoloomsPunchLog]')
      )
        DROP INDEX [UX_DynamicAutoloomsPunchLog_EmployeeCode_logdatetime]
        ON [dbo].[DynamicAutoloomsPunchLog];
    `);

    await queryInterface.sequelize.query(`
      IF EXISTS (
        SELECT 1 FROM sys.indexes
        WHERE name = 'UX_AaryavartPunchLog_EmployeeCode_logdatetime'
          AND object_id = OBJECT_ID('[dbo].[AaryavartPunchLog]')
      )
        DROP INDEX [UX_AaryavartPunchLog_EmployeeCode_logdatetime]
        ON [dbo].[AaryavartPunchLog];
    `);
  },
};
