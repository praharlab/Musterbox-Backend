const test = require('node:test');
const assert = require('node:assert/strict');
const express = require('express');
const bodyParser = require('body-parser');
const { requireJsonContentType } = require('../middleware/tpMirrorRequest');

let controllerCalls = 0;

function replaceModule(modulePath, exports) {
  const resolvedPath = require.resolve(modulePath);
  const originalModule = require.cache[resolvedPath];
  require.cache[resolvedPath] = {
    id: resolvedPath,
    filename: resolvedPath,
    loaded: true,
    exports,
  };
  return () => {
    if (originalModule) {
      require.cache[resolvedPath] = originalModule;
    } else {
      delete require.cache[resolvedPath];
    }
  };
}

function passThrough(_req, _res, next) {
  next();
}

const controller = {
  tpMirrorConvertImage(_req, res) {
    controllerCalls += 1;
    return res.status(200).json({ status: 200, data: { fileName: 'valid.png' } });
  },
};

const restoreModules = [
  replaceModule('../controllers/tpMirrior.controller', controller),
  replaceModule('../middleware/tokenverify', { verifyToken: passThrough }),
  replaceModule('../middleware/requireAdmin', passThrough),
];

const tpMirrorRouter = require('../routes/tpMirror.router');
restoreModules.forEach((restoreModule) => restoreModule());

const app = express();
app.use('/tpMirror', requireJsonContentType, express.json({ limit: '16mb' }));
app.use(bodyParser.json({ limit: '16mb' }));
app.use(
  bodyParser.urlencoded({
    limit: '16mb',
    extended: true,
    parameterLimit: 1000,
  })
);
app.use('/tpMirror', tpMirrorRouter);

app.post('/unrelated-upload', (_req, res) => {
  res.status(200).json({ status: 200, bodySize: true });
});

app.use((error, _req, res, _next) => {
  return res.status(error.statusCode || error.status || 500).json({
    status: error.statusCode || error.status || 500,
  });
});

let server;
let baseUrl;

test.before(async () => {
  server = app.listen(0, '127.0.0.1');
  await new Promise((resolve, reject) => {
    server.once('listening', resolve);
    server.once('error', reject);
  });
  baseUrl = `http://127.0.0.1:${server.address().port}`;
});

test.after(async () => {
  if (server) {
    await new Promise((resolve, reject) => server.close(resolve));
  }
});

test('tpMirror accepts valid JSON within the limit', async () => {
  controllerCalls = 0;
  const response = await fetch(`${baseUrl}/tpMirror/v1/tpMirrorConvertImage`, {
    method: 'POST',
    headers: { 'content-type': 'application/json' },
    body: JSON.stringify({ dataUrl: 'data:image/png;base64,iVBORw0KGgo=' }),
  });
  assert.equal(response.status, 200);
  assert.equal(controllerCalls, 1);
});

test('tpMirror rejects oversized JSON before the controller', async () => {
  controllerCalls = 0;
  const response = await fetch(`${baseUrl}/tpMirror/v1/tpMirrorConvertImage`, {
    method: 'POST',
    headers: { 'content-type': 'application/json' },
    body: JSON.stringify({ padding: 'A'.repeat(17 * 1024 * 1024) }),
  });
  assert.equal(response.status, 413);
  assert.equal(controllerCalls, 0);
});

test('tpMirror rejects URL-encoded requests before the controller', async () => {
  controllerCalls = 0;
  const response = await fetch(`${baseUrl}/tpMirror/v1/tpMirrorConvertImage`, {
    method: 'POST',
    headers: { 'content-type': 'application/x-www-form-urlencoded' },
    body: 'dataUrl=value',
  });
  assert.equal(response.status, 415);
  assert.equal(controllerCalls, 0);
});

test('tpMirror rejects text/plain requests before the controller', async () => {
  controllerCalls = 0;
  const response = await fetch(`${baseUrl}/tpMirror/v1/tpMirrorConvertImage`, {
    method: 'POST',
    headers: { 'content-type': 'text/plain' },
    body: '{}',
  });
  assert.equal(response.status, 415);
  assert.equal(controllerCalls, 0);
});

test('tpMirror rejects unsupported content types before the controller', async () => {
  controllerCalls = 0;
  const response = await fetch(`${baseUrl}/tpMirror/v1/tpMirrorConvertImage`, {
    method: 'POST',
    headers: { 'content-type': 'application/octet-stream' },
    body: 'binary',
  });
  assert.equal(response.status, 415);
  assert.equal(controllerCalls, 0);
});

test('tpMirror rejects malformed JSON before the controller', async () => {
  controllerCalls = 0;
  const response = await fetch(`${baseUrl}/tpMirror/v1/tpMirrorConvertImage`, {
    method: 'POST',
    headers: { 'content-type': 'application/json' },
    body: '{"dataUrl":',
  });
  assert.equal(response.status, 400);
  assert.equal(controllerCalls, 0);
});

test('unrelated routes reject JSON bodies above the configured limit', async () => {
  const response = await fetch(`${baseUrl}/unrelated-upload`, {
    method: 'POST',
    headers: { 'content-type': 'application/json' },
    body: JSON.stringify({ padding: 'A'.repeat(17 * 1024 * 1024) }),
  });
  assert.equal(response.status, 413);
});
