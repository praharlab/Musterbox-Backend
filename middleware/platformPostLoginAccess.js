function isPlatformPostLoginRequest(req) {
  const method = String(req.method || '').toUpperCase();
  const requestUrl = req.originalUrl || req.url || '';
  const path = requestUrl.split('?')[0].replace(/\/+$/, '') || '/';

  return method === 'POST' && path === '/auth/v1/platform-postlogin';
}

module.exports = { isPlatformPostLoginRequest };
