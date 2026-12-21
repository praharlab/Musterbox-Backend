const test = require('node:test');
const assert = require('node:assert/strict');
const {
  normalizeDynamicPunch,
  normalizeAaryavartPunch,
  normalizeCommissionItem,
} = require('../utils/biometricSyncValidation');

test('normalizes valid biometric punch records', () => {
  assert.deepEqual(
    normalizeDynamicPunch({
      Empcode: 'EMP-12',
      DateString: '5/9/2026',
      INTime: '08:30',
      OUTTime: '--:--',
    }),
    {
      employeeCode: 'EMP-12',
      date: '2026-09-05',
      inTime: '08:30:00',
      outTime: null,
    }
  );
  assert.deepEqual(
    normalizeAaryavartPunch({
      Empcode: 'EMP-12',
      PunchDate: '05/09/2026 08:30:15',
    }),
    {
      employeeCode: 'EMP-12',
      date: '2026-09-05',
      time: '08:30:15',
      dateTime: '2026-09-05T08:30:15',
    }
  );
});

test('rejects malformed or injection-shaped biometric records', () => {
  assert.throws(
    () =>
      normalizeDynamicPunch({
        Empcode: "E'; DROP TABLE PunchLog;--",
        DateString: '05/09/2026',
        INTime: '08:30',
        OUTTime: '--:--',
      }),
    { statusCode: 502 }
  );
  assert.throws(
    () =>
      normalizeAaryavartPunch({
        Empcode: 'EMP-12',
        PunchDate: '31/02/2026 08:30:15',
      }),
    { statusCode: 502 }
  );
});

test('validates commission employee codes and numeric fields', () => {
  assert.deepEqual(
    normalizeCommissionItem({
      SR_CODE: ' SR-12 ',
      HS_PERC1: '12.5',
      HS_AMOUNT: '30',
      GL_PERC1: '0',
      GL_AMOUNT: null,
      QTY: '2',
    }),
    {
      SR_CODE: 'SR-12',
      HS_PERC1: 12.5,
      HS_AMOUNT: 30,
      GL_PERC1: 0,
      GL_AMOUNT: null,
      QTY: 2,
    }
  );
  assert.throws(
    () =>
      normalizeCommissionItem({
        SR_CODE: 'SR-12',
        HS_PERC1: 'NaN',
      }),
    { statusCode: 502 }
  );
});
