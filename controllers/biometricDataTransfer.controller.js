const WebSocket = require('ws');
const BiometricIntegration = require('../models/biometricIntegration');

exports.addDataToBiometric = async (req, res, next) => {
  if (![2, 3, 4].includes(Number(req.userDetails.admin))) {
    return res.status(403).send({ error: 'Authorization Denied!' });
  }

  const users = req.body;

  if (!Array.isArray(users) || users.length === 0) {
    return res.status(400).send({
      error: 'Request body should be a non-empty array of user objects',
    });
  }

  const deviceUrl = process.env.BIOMETRIC_DEVICE_WS_URL;
  let biometricDeviceUrl;
  try {
    biometricDeviceUrl = new URL(deviceUrl);
  } catch (err) {
    return res
      .status(503)
      .send({ error: 'Biometric device service is not configured' });
  }
  if (
    biometricDeviceUrl.protocol !== 'wss:' ||
    biometricDeviceUrl.username ||
    biometricDeviceUrl.password
  ) {
    return res
      .status(503)
      .send({ error: 'Biometric device service must use WSS' });
  }

  const accessibleCompanies =
    req.userDetails.accessibleCompanies || [req.userDetails.companyMasterId];
  let integrations;
  try {
    integrations = await BiometricIntegration.findAll({
      where: { companyMasterID: accessibleCompanies, status: 1 },
      attributes: ['biometricSerialNo'],
      raw: true,
    });
  } catch (err) {
    return next(err);
  }
  const accessibleSerialNumbers = new Set(
    integrations.flatMap((integration) => integration.biometricSerialNo || [])
  );

  for (const user of users) {
    const serialNumbers = Array.isArray(user && user.sn)
      ? user.sn
      : [user && user.sn];
    if (
      !user ||
      typeof user !== 'object' ||
      !user.UserName ||
      !user.enrollid ||
      serialNumbers.length === 0 ||
      serialNumbers.some(
        (serialNumber) =>
          typeof serialNumber !== 'string' ||
          !accessibleSerialNumbers.has(serialNumber)
      )
    ) {
      return res.status(403).send({ error: 'Authorization Denied!' });
    }
  }

  const results = [];
  let processedCount = 0;
  let responseSent = false;

  users.forEach((user, index) => {
    let { sn, UserName, enrollid } = user;

    if (!UserName || !enrollid || (!sn && !Array.isArray(sn))) {
      results[index] = {
        error:
          'sn (array or string), UserName, and enrollid are required fields',
      };
      processedCount++;
      if (processedCount === users.length) {
        if (!responseSent) {
          responseSent = true;
          res.status(400).send(results);
        }
      }
      return;
    }

    if (!Array.isArray(sn)) {
      sn = [sn]; // Convert single sn to array for uniform processing
    }

    sn.forEach((serialNumber) => {
      const ws = new WebSocket(biometricDeviceUrl);

      ws.on('open', function open() {
        const message = {
          ret: 'setusername',
          sn: serialNumber,
          result: 'True',
          UserName: UserName,
          enrollid: enrollid,
        };
        ws.send(JSON.stringify(message));

        // Send response immediately after message is sent
        if (!responseSent) {
          responseSent = true;
          res
            .status(200)
            .send({ status: 200, message: 'Message sent successfully' });
        }
      });

      ws.on('message', function message(data) {
        console.log(`Received: ${data}`);
        results.push({ sn: serialNumber, received: data });
        ws.close();
        processedCount++;
        if (processedCount === users.length * sn.length) {
          if (!responseSent) {
            responseSent = true;
            res.send(results);
          }
        }
      });

      ws.on('error', function error(error) {
        console.error(`WebSocket Error: ${error.message}`);
        results.push({ sn: serialNumber, error: 'WebSocket error' });
        processedCount++;
        if (processedCount === users.length * sn.length) {
          if (!responseSent) {
            responseSent = true;
            res.status(500).send(results);
          }
        }
      });

      ws.on('close', function close() {
        console.log('WebSocket connection closed');
      });
    });
  });
};

