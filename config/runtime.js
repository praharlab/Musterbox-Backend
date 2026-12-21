const getPort = (value) => {
  if (value === undefined || value === '') {
    return 3000;
  }

  const port = Number(value);
  if (!Number.isInteger(port) || port < 1 || port > 65535) {
    throw new Error('PORT must be an integer between 1 and 65535');
  }
  return port;
};

const getHost = (value) => value || '0.0.0.0';

const getCorsOrigin = (env) => {
  const configuredOrigins = env.CORS_ORIGINS || env.CORS_ORIGIN || '';
  const origins = configuredOrigins
    .split(',')
    .map((origin) => origin.trim())
    .filter(Boolean);

  if (origins.length > 0) {
    if (
      env.NODE_ENV === 'production' &&
      origins.some((origin) => origin.includes('*'))
    ) {
      throw new Error(
        'CORS_ORIGINS must not contain wildcard origins in production'
      );
    }
    return origins;
  }
  return env.NODE_ENV === 'production' ? false : '*';
};

module.exports = { getPort, getHost, getCorsOrigin };
