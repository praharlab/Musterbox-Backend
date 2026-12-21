const express = require("express");
const userleaveController = require("../controllers/userleave.controller");
const router = express.Router();
const {
  configureMulterMemory,
  handleMulterErrors,
} = require("../middleware/multer");
const { permissionAccess } = require("../middleware/permissionAccess");
const {
  authorizeBulkLeaveTargets,
  authorizeLeaveRecord,
  authorizeLeaveUserTarget,
  authorizeManualLeaveCompany,
  authorizeOutdoorDutyRecord,
  authorizeSingleLeaveTarget,
  persistManualLeaveExcel,
  persistLeaveAttachments,
} = require("../middleware/leaveRecordAuthorization");
const requireCompanyAdminRole = require("../middleware/requireCompanyAdminRole");

const multerMiddleware = configureMulterMemory(
  1024 * 1024 * 10,
  ["image/jpeg", "image/png", "image/jpg", "application/pdf"]
);
const manualLeaveExcelMiddleware = configureMulterMemory(1024 * 1024 * 10, [
  "application/vnd.ms-excel",
  "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet",
]);

router.post(
  "/v1/add",
  permissionAccess,
  authorizeSingleLeaveTarget,
  userleaveController.postAddLeave
); //save the data Not Used
router.post(
  "/v1/bulk/add",
  permissionAccess,
  authorizeBulkLeaveTargets,
  userleaveController.postBulkAddLeave
); //Bulk Save the data  Not Used

router.post(
  "/v2/bulk/add",
  multerMiddleware.array("attachment", 10),
  handleMulterErrors,
  permissionAccess,
  authorizeBulkLeaveTargets,
  persistLeaveAttachments,
  userleaveController.postBulkAddLeave_Web
); //Bulk Save the data

// router.post(
//   '/v2/bulk/manualAdd',
//   multerMiddleware.array('attachment', 10),
//   handleMulterErrors,
//   permissionAccess,
//   userleaveController.postBulkAddLeave_Manual
// ); //Bulk Save the data

router.post(
  "/v1/getalldata",
  permissionAccess,
  userleaveController.getAllUserLeaveData
); //get the data
router.get(
  "/v1/getbyid/:id",
  permissionAccess,
  authorizeLeaveRecord,
  userleaveController.getLeaveById
); //get data by userleaveappid
router.post(
  "/v1/update",
  multerMiddleware.single("attachment"),
  handleMulterErrors,
  permissionAccess,
  authorizeLeaveRecord,
  persistLeaveAttachments,
  userleaveController.updateUserData
); //update the data by id
router.post(
  "/v1/status",
  permissionAccess,
  authorizeLeaveRecord,
  userleaveController.poststatuschange
); //update the status
router.get(
  "/v1/getbycompanyid",
  permissionAccess,
  userleaveController.getuserleaveCompanyId
); //get by company id
router.get(
  "/v1/delete/:id",
  permissionAccess,
  authorizeLeaveRecord,
  userleaveController.deleteUserData
); //delete data
router.post(
  "/v1/LeaveByUser",
  permissionAccess,
  userleaveController.getLeaveByUserId
);

router.get(
  "/v1/LeavedetailById/:id",
  permissionAccess,
  authorizeLeaveRecord,
  userleaveController.getLeaveByLeaveId
);
router.get(
  "/v1/getLeaveByUserId/:id",
  permissionAccess,
  userleaveController.getapprovedLeaveByUserId
);

router.get(
  "/v1/lapseLeaveBalance",
  permissionAccess,
  userleaveController.lapseLeaveBalance
);

router.get(
  "/v1/getUserLeaveBalance",
  permissionAccess,
  userleaveController.getUserLeaveBalance
);

router.get(
  "/v1/getOptionalLeaveByUserId",
  userleaveController.getOptionalLeaveByUserId
);
router.post(
  "/v1/validateExcel",
  manualLeaveExcelMiddleware.single("file"),
  handleMulterErrors,
  permissionAccess,
  requireCompanyAdminRole,
  authorizeManualLeaveCompany,
  persistManualLeaveExcel,
  userleaveController.validateUploadExcel
);

router.post(
  "/v1/revalidateManualLeave",
  permissionAccess,
  requireCompanyAdminRole,
  authorizeManualLeaveCompany,
  userleaveController.revalidateManualLeave
);

router.post(
  "/v1/addValidateManualLeave",
  permissionAccess,
  requireCompanyAdminRole,
  authorizeManualLeaveCompany,
  authorizeBulkLeaveTargets,
  userleaveController.addValidateManualLeave
);

router.post("/v1/generateDemoExcel", userleaveController.generateDemoExcel);

router.post(
  "/v1/add_Outdoor_Duty",
  permissionAccess,
  authorizeSingleLeaveTarget,
  userleaveController.addOutdoorDuty
);

router.put(
  "/v1/update_Outdoor_Duty/:id",
  permissionAccess,
  authorizeOutdoorDutyRecord,
  userleaveController.updateOutdoorDuty
);

router.post(
  "/v1/listOutdoorDutyUserWise",
  permissionAccess,
  authorizeLeaveUserTarget,
  userleaveController.listOutdoorDutyUserWise
);

// ------------------------------ Lapse leave Balance --------------------- companyId and LeaveId wise-------------
router.post(
  "/v1/lapseLeaveBalanceLeaveId",
  userleaveController.lapseLeaveBalanceLeaveId
);

router.post(
  "/v2/LeaveByUser",
  permissionAccess,
  userleaveController.getLeaveByUserId_V2
);

router.post(
  "/v1/getAllUserLeavesBalanceData",
  userleaveController.getAllUserLeavesBalanceData
);

router.post(
  "/v1/getUserLeavesData",
  userleaveController.getUserLeavesData
);

router.post(
  "/v1/manageLeaveBalance",
  userleaveController.manageLeaveBalance
);
module.exports = router;
