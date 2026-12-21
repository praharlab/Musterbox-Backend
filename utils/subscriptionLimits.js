function isNonNegativeInteger(value) {
  const isNumericString =
    typeof value === 'string' && /^\d+$/.test(value.trim());
  const numericValue = Number(value);
  return (
    (typeof value === 'number' || isNumericString) &&
    Number.isSafeInteger(numericValue) &&
    numericValue >= 0
  );
}

function isLimitExceeded(currentCount, limit) {
  if (!isNonNegativeInteger(currentCount) || !isNonNegativeInteger(limit)) {
    throw new Error(
      'Current count and subscription limit must be non-negative integers.'
    );
  }

  return Number(currentCount) >= Number(limit);
}

module.exports = { isLimitExceeded };
