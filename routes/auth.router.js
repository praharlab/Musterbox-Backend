const express = require('express');
const authcontroller = require('../controllers/auth.controller');
const { platformPostLogin } = require('../controllers/platformPostLogin.controller');
const { verifyToken } = require('../middleware/tokenverify');
const router = express.Router();
const {
  uploadUserPhotoToMemory,
  persistUserPhoto,
} = require('../middleware/upload');
const temporarilyUnavailable = require('../middleware/temporarilyUnavailable');
const { permissionAccess } = require('../middleware/permissionAccess');

router.post('/v1/login', authcontroller.login); //  Login
router.post('/v1/mobilelogin', authcontroller.mobilelogin); //  Mobile Login
router.post('/v1/platform-postlogin', verifyToken, platformPostLogin);
router.post('/v1/changepassword', verifyToken, authcontroller.changepassword); //  Change Password
router.get(
  '/v1/profile/:userMasterID',
  verifyToken,
  permissionAccess,
  authcontroller.getprofile
); //  Profile
router.get(
  '/v1/getprofileWithCutomizeFields/:userMasterID',
  verifyToken,
  permissionAccess,
  authcontroller.getprofileWithCutomizeFields
); //  Profile
router.post(
  '/v1/editprofile',
  verifyToken,
  uploadUserPhotoToMemory,
  permissionAccess,
  persistUserPhoto,
  authcontroller.editprofile
); //update by id
router.post('/v1/forgot', temporarilyUnavailable);
router.post('/v1/reset', temporarilyUnavailable);

router.post('/v1/dashboardcheck', verifyToken, authcontroller.dashboardcheck); //  Dashboard

router.post('/v1/dashboard1', verifyToken, authcontroller.dashborad1); //  childmenupermission
router.get('/v1/checkfcm', verifyToken, authcontroller.checkfcm); //  childmenupermission
router.get('/v1/birthday/:id', verifyToken, authcontroller.birthday1); //  birthday date
router.post('/v1/Facelogin', authcontroller.Facelogin); // Face Login

router.post(
  '/v1/finalcheckpermission',
  verifyToken,
  authcontroller.finalcheckpermission
);

router.post('/v1/resetpassword', verifyToken, authcontroller.resetpassword);
router.get('/v1/birthday', verifyToken, authcontroller.birthday);
router.get('/v1/anniversary', verifyToken, authcontroller.anniversary);
router.get('/v1/user-pages', verifyToken, authcontroller.pageSearch);
router.post('/v1/userLogout', verifyToken, authcontroller.userLogout);

router.post('/v1/changepasswordMultipleEmp', temporarilyUnavailable);

router.post('/v1/forgotpasswordOtpMARS', temporarilyUnavailable);
router.post('/v1/checkPasswordTokenMARS', temporarilyUnavailable);

module.exports = router;
