const express = require('express');
const path = require('path');

const app = express();

require('dotenv').config();
const cors = require('cors');
const morgan = require('morgan');
const http = require('http');
const { Server } = require('socket.io');
const cron = require('node-cron');
const setupCron = require('./cron');
const sequelize = require('./config/database');
const { errorMessage } = require('./response_message/message');
const { statusCodes } = require('./utils/commonVars');
const UserMaster = require('./models/userMaster');
const UserChats = require('./models/userChats');
const { sendNotification } = require('./utils/commonUtilFunctions');
const { initialiseChatbotSocket } = require('./socket/chatbot');
const { verifyAuthForSocket } = require('./middleware/socketAuth');
const {
  changeOnlineStatus,
  sendNotificationToInactiveUser,
} = require('./socket/tracking.utils');

const {
  scheduleNotifications,
} = require('./controllers/punchInOutNotificationSchedule.controller');
const { scheduleMail } = require('./controllers/autoMailSchedule.controller');
const { getPort, getHost, getCorsOrigin } = require('./config/runtime');
const { ProjectName } = require('./utils/labelUtils');
const { requireJsonContentType } = require('./middleware/tpMirrorRequest');
const {
  createPublicCompanyLogoMiddleware,
} = require('./middleware/publicCompanyLogo');

const port = getPort(process.env.PORT);
const host = getHost(process.env.HOST);
const corsOrigin = getCorsOrigin(process.env);
const isProduction = process.env.NODE_ENV === 'production';

app.use(cors({ origin: corsOrigin }));
app.use(
  '/tpMirror',
  requireJsonContentType,
  express.json({
    limit: '16mb',
  })
);
app.use(express.json({ limit: '16mb' }));
app.use(
  express.urlencoded({
    limit: '16mb',
    extended: true,
    parameterLimit: 1000,
  })
);
app.use(express.static('public'));
morgan.token('path', (req) => req.path);
app.use(
  morgan(
    ':remote-addr :method :path :status :res[content-length] :response-time ms'
  )
);
app.use(
  '/bootstrap',
  express.static(`${__dirname}/node_modules/bootstrap/dist`)
);
app.use(
  '/uploads/company/logo',
  createPublicCompanyLogoMiddleware(
    path.join(__dirname, 'uploads/company/logo')
  )
);
app.use('/css', express.static(path.join(__dirname, 'css')));

app.use(
  '/.well-known/acme-challenge',
  express.static('.well-known/acme-challenge')
);

require('./router')(app);

app.get('/health/ready', async (_req, res) => {
  try {
    await sequelize.authenticate();
    return res.status(200).json({ status: 'ready' });
  } catch (_error) {
    return res.status(503).json({ status: 'not_ready' });
  }
});

app.use((error, req, res, next) => {
  if (res.headersSent) {
    return next(error);
  }
  const status =
    error.statusCode || error.status || statusCodes.INTERNAL_SERVER;
  const message =
    isProduction && status >= 500
      ? errorMessage.INTERNAL_SERVER_ERROR
      : error.message || errorMessage.INTERNAL_SERVER_ERROR;
  console.error(
    `Request failed with status ${status} for ${req.method} ${req.path}:`,
    error.stack || error.message
  );
  return res.status(status).json({ status, message });
});

app.get('/', (req, res) => {
  res.json({ message: `'Welcome to ${ProjectName}` });
});

const clients = {};
const userListClients = {};
const trackingUserList = {};
const server = http.createServer(app);
const io = new Server(server, { cors: { origin: corsOrigin } });

io.use(verifyAuthForSocket).on('connection', (socket) => {
  console.log(socket.id, 'has joined');
  const authenticatedUserID = Number(socket.userDetails.userMasterId);
  const authenticatedCompanyID = Number(socket.userDetails.companyMasterId);

  const findSameCompanyUser = (userMasterID) => {
    const targetUserID = Number(userMasterID);
    if (!Number.isSafeInteger(targetUserID) || targetUserID <= 0) {
      return null;
    }

    return UserMaster.findOne({
      where: {
        userMasterID: targetUserID,
        companyMasterId: authenticatedCompanyID,
        status: 1,
      },
      attributes: ['userMasterID'],
      raw: true,
    });
  };

  socket.on('register', async () => {
    console.log('User Added in tracking list :', authenticatedUserID, socket.id);

    const socketIds = Object.keys(trackingUserList).filter(
      (key) => trackingUserList[key] === authenticatedUserID
    );
    socketIds.forEach((key) => delete trackingUserList[key]);

    trackingUserList[socket.id] = authenticatedUserID;
    await changeOnlineStatus(authenticatedUserID, 1); // Update isOnline to 1
  });

  socket.on('punch_out', async () => {
    console.log('User Deleted from tracking list :', authenticatedUserID);
    delete trackingUserList[socket.id];
    await changeOnlineStatus(authenticatedUserID, 0);
  });

  socket.on('chatbot', async (message) =>
    initialiseChatbotSocket(socket, message)
  );

  socket.on('signin', () => {
    console.log(
      `Socket :: App.js :: socket.on('signin') :: In listening event with data (id : ${authenticatedUserID})`
    );
    clients[authenticatedUserID] = socket;
  });

  socket.on('listSignin', () => {
    userListClients[authenticatedUserID] = socket;
  });

  socket.on('deleteMessage', async (msg) => {
    const target = await findSameCompanyUser(msg?.targetId);
    if (!target) {
      return;
    }
    const safeMessage = {
      ...msg,
      senderId: authenticatedUserID,
      targetId: target.userMasterID,
    };
    if (clients[target.userMasterID]) {
      clients[target.userMasterID].emit('deleteMessage', safeMessage);
    }
  });

  socket.on('message', async (msg) => {
    const target = await findSameCompanyUser(msg?.targetId);
    if (!target) {
      return;
    }
    const targetId = target.userMasterID;
    const safeMessage = {
      ...msg,
      senderId: authenticatedUserID,
      targetId,
    };
    if (clients[targetId]) {
      clients[targetId].emit('message', safeMessage);
      console.log('calling func', authenticatedUserID, targetId);
      const updatetoseen = async () => {
        await UserChats.update(
          {
            msgstatus: 2,
          },
          {
            where: {
              senderID: authenticatedUserID,
              receiverID: targetId,
            },
          }
        );
      };
      updatetoseen();
    } else if (userListClients[targetId]) {
      userListClients[(console.log('sending list msg '), targetId)].emit(
        'message',
        safeMessage
      );

      const notification = {
        title: socket.userDetails.userName,
        body: safeMessage.message,
        // // isScheduled:true,
        // scheduledTime: new Date().toISOString(),
      };
      const data = {
        screen: 'chat',
        senderID: authenticatedUserID.toString(),
        isScheduled: String(true),
        scheduledTime: new Date().toISOString(),
      };
      await sendNotification(targetId, notification, data);
    } else {
      const notification = {
        title: socket.userDetails.userName,
        body: safeMessage.message,
        // // isScheduled:true,
        // scheduledTime: new Date().toISOString(),
      };
      const data = {
        screen: 'chat',
        senderID: authenticatedUserID.toString(),
        isScheduled: String(true),
        scheduledTime: new Date().toISOString(),
      };
      await sendNotification(targetId, notification, data);
    }
  });

  socket.on('listDisconnect', () => {
    const clientId = Object.keys(userListClients).find(
      (id) => userListClients[id] === socket
    );

    if (clientId) {
      delete userListClients[clientId];
      console.log('Client disconnected:', clientId);
    }
  });

  socket.on("disconnect", async () => {

    if (trackingUserList[socket.id]) {
      console.log("User Disconnect :", socket.id)
      const userId = trackingUserList[socket.id];
      delete trackingUserList[socket.id];
      const res = await changeOnlineStatus(userId, 0);
      if (res) {
        sendNotificationToInactiveUser(userId);
      }
    }

    const clientId = Object.keys(clients).find((id) => clients[id] === socket);
    if (clientId) {
      delete clients[clientId];
      console.log('Client disconnected:', clientId);
    }
  });
});

server.on('error', (error) => {
  console.error('HTTP server failed to start:', error.message);
  process.exitCode = 1;
});

const startServer = async () => {
  try {
    await sequelize.authenticate();
  } catch (error) {
    console.error(
      'Database authentication failed; the application will not start:',
      error.message
    );
    process.exitCode = 1;
    return;
  }

  setupCron();
  server.listen(port, host, async () => {
    console.log(
      'Database connection is established and app is now running on port:',
      port
    );
    if (isProduction) {
      await scheduleNotifications();
      await scheduleMail();
    }
    console.log(`Number of crons setup ${cron.getTasks().size}`);
    console.log('List of scheduled crons: ');
    cron.getTasks().forEach((task) => {
      console.log(task.options.name);
    });
  });
};

startServer();
