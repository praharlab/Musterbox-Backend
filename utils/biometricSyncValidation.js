function invalidUpstreamData() {
  const error = new Error('Invalid biometric service response');
  error.statusCode = 502;
  return error;
}

function validateEmployeeCode(value) {
  const employeeCode = String(value == null ? '' : value).trim();
  if (!/^[A-Za-z0-9._-]{1,50}$/.test(employeeCode)) {
    throw invalidUpstreamData();
  }
  return employeeCode;
}

function normalizeDate(day, month, year) {
  const date = new Date(Date.UTC(Number(year), Number(month) - 1, Number(day)));
  if (
    date.getUTCFullYear() !== Number(year) ||
    date.getUTCMonth() !== Number(month) - 1 ||
    date.getUTCDate() !== Number(day)
  ) {
    throw invalidUpstreamData();
  }

  return `${String(year).padStart(4, '0')}-${String(month).padStart(
    2,
    '0'
  )}-${String(day).padStart(2, '0')}`;
}

function normalizeDynamicPunch(record) {
  if (!record || typeof record !== 'object') {
    throw invalidUpstreamData();
  }
  const dateParts =
    typeof record.DateString === 'string' &&
    record.DateString.match(/^(\d{1,2})\/(\d{1,2})\/(\d{4})$/);
  if (!dateParts) {
    throw invalidUpstreamData();
  }

  const date = normalizeDate(dateParts[1], dateParts[2], dateParts[3]);
  function normalizeTime(value) {
    if (value === '--:--') return null;
    if (typeof value !== 'string' || !/^([01]\d|2[0-3]):[0-5]\d$/.test(value)) {
      throw invalidUpstreamData();
    }
    return `${value}:00`;
  }

  return {
    employeeCode: validateEmployeeCode(record.Empcode),
    date,
    inTime: normalizeTime(record.INTime),
    outTime: normalizeTime(record.OUTTime),
  };
}

function normalizeAaryavartPunch(record) {
  if (
    !record ||
    typeof record !== 'object' ||
    typeof record.PunchDate !== 'string'
  ) {
    throw invalidUpstreamData();
  }
  const parts = record.PunchDate.match(
    /^(\d{1,2})\/(\d{1,2})\/(\d{4}) ([01]\d|2[0-3]):([0-5]\d):([0-5]\d)$/
  );
  if (!parts) {
    throw invalidUpstreamData();
  }

  const date = normalizeDate(parts[1], parts[2], parts[3]);
  const time = `${parts[4]}:${parts[5]}:${parts[6]}`;
  return {
    employeeCode: validateEmployeeCode(record.Empcode),
    date,
    time,
    dateTime: `${date}T${time}`,
  };
}

function normalizeCommissionItem(item) {
  if (!item || typeof item !== 'object') {
    throw invalidUpstreamData();
  }
  const numberFields = [
    'HS_PERC1',
    'HS_AMOUNT',
    'GL_PERC1',
    'GL_AMOUNT',
    'QTY',
  ];
  const normalized = {
    ...item,
    SR_CODE: validateEmployeeCode(item.SR_CODE),
  };
  numberFields.forEach((field) => {
    const value = item[field];
    if (value === undefined || value === null || value === '') {
      normalized[field] = null;
      return;
    }
    const number = Number(value);
    if (!Number.isFinite(number) || number < 0) {
      throw invalidUpstreamData();
    }
    normalized[field] = number;
  });
  return normalized;
}

module.exports = {
  normalizeDynamicPunch,
  normalizeAaryavartPunch,
  normalizeCommissionItem,
};
