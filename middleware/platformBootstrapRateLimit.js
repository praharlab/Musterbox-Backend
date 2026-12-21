'use strict';

const MAX_ATTEMPTS = 10;
const WINDOW_MS = 15 * 60 * 1000;
const MAX_TRACKED_CLIENTS = 10000;

function createPlatformBootstrapRateLimit({
  maxAttempts = MAX_ATTEMPTS,
  windowMs = WINDOW_MS,
  maxTrackedClients = MAX_TRACKED_CLIENTS,
  now = Date.now,
} = {}) {
  const clients = new Map();

  return function platformBootstrapRateLimit(req, res, next) {
    const currentTime = now();
    const clientAddress =
      req.ip || (req.socket && req.socket.remoteAddress) || 'unknown';
    let client = clients.get(clientAddress);

    if (client && client.resetAt <= currentTime) {
      clients.delete(clientAddress);
      client = null;
    }

    if (!client) {
      if (clients.size >= maxTrackedClients) {
        for (const [address, entry] of clients) {
          if (entry.resetAt <= currentTime) {
            clients.delete(address);
          }
        }
      }

      if (clients.size >= maxTrackedClients) {
        return res.status(429).json({
          status: 429,
          message: 'Too many platform bootstrap attempts. Try again later.',
        });
      }

      client = {
        count: 0,
        resetAt: currentTime + windowMs,
      };
      clients.set(clientAddress, client);
    }

    if (client.count >= maxAttempts) {
      return res.status(429).json({
        status: 429,
        message: 'Too many platform bootstrap attempts. Try again later.',
      });
    }

    client.count += 1;
    return next();
  };
}

module.exports = {
  createPlatformBootstrapRateLimit,
  platformBootstrapRateLimit: createPlatformBootstrapRateLimit(),
};
