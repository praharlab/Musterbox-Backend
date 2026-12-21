const express = require('express');

const { verifyChildParent } = require('../middleware/verifyChildParent');
const requirePlatformSuperAdmin = require('../middleware/requirePlatformSuperAdmin');
const {
  requireSubscriptionReadAccess,
} = require('../middleware/subscriptionReadAccess');
const { permissionAccess } = require('../middleware/permissionAccess');
const subscriptionMasterController = require('../controllers/subscription.controller');
const router = express.Router();

router.post(
  '/v1/add',
  requirePlatformSuperAdmin,
  subscriptionMasterController.postAddSubscription
); // save data
router.post(
  '/v1/getalldata',
  requireSubscriptionReadAccess,
  subscriptionMasterController.getAllSubscriptionData
); //get all product data
router.get(
  '/v1/getbyid/:id',
  requireSubscriptionReadAccess,
  subscriptionMasterController.getSubscriptionById
); //get by id
router.post(
  '/v1/updatebyid',
  requirePlatformSuperAdmin,
  subscriptionMasterController.postUpdateSubscription
); //update product data
router.post('/v1/deletebyid', (_req, res) =>
  res.status(403).json({ msg: 'Subscription history cannot be deleted.' })
);
router.post(
  '/v1/statuschanges',
  requirePlatformSuperAdmin,
  subscriptionMasterController.poststatuschange
); //status by id

router.get(
  '/v1/getSubscriptionPlanExpiration',
  verifyChildParent,
  requireSubscriptionReadAccess,
  subscriptionMasterController.getSubscriptionPlanExpiration
); // check SubscriptionPlan Expiration

router.post(
  '/v1/AssignWeekOffHoliday',
  permissionAccess,
  subscriptionMasterController.AssignWeekOffHoliday
); //status by id

router.post(
  '/v1/getActiveSubscription',
  requireSubscriptionReadAccess,
  subscriptionMasterController.getActiveSubscription
);

module.exports = router;
