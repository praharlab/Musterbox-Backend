const express = require('express');
const productMasterController = require('../controllers/productmaster.controller');
const requirePlatformSuperAdmin = require('../middleware/requirePlatformSuperAdmin');
const router = express.Router();

router.use(requirePlatformSuperAdmin);

router.post('/v1/add', productMasterController.postAddProduct); // save data
router.post('/v1/getalldata', productMasterController.getAllProductData); //get all product data
router.get('/v1/modules', productMasterController.getProductModuleOptions);
router.get('/v1/getbyid/:id', productMasterController.getProductById); //get by id
router.post('/v1/updatebyid', productMasterController.postUpdateProduct); //update product data
router.post('/v1/deletebyid', (_req, res) =>
  res
    .status(403)
    .json({ msg: 'Plans cannot be deleted; deactivate them instead.' })
);
router.post('/v1/statuschanges', productMasterController.poststatuschange); //status change
module.exports = router;
