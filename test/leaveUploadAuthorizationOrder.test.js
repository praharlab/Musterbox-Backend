const test = require('node:test');
const assert = require('node:assert/strict');
const Module = require('node:module');

function middleware(name) {
  const handler = function () {};
  Object.defineProperty(handler, 'name', { value: name });
  return handler;
}

const fakeController = {
  postAddLeave: middleware('postAddLeave'),
  postBulkAddLeave: middleware('postBulkAddLeave'),
  postBulkAddLeave_Web: middleware('postBulkAddLeave_Web'),
  getAllUserLeaveData: middleware('getAllUserLeaveData'),
  getLeaveById: middleware('getLeaveById'),
  updateUserData: middleware('updateUserData'),
  poststatuschange: middleware('poststatuschange'),
  getuserleaveCompanyId: middleware('getuserleaveCompanyId'),
  deleteUserData: middleware('deleteUserData'),
  getLeaveByUserId: middleware('getLeaveByUserId'),
  getLeaveByLeaveId: middleware('getLeaveByLeaveId'),
  getapprovedLeaveByUserId: middleware('getapprovedLeaveByUserId'),
  lapseLeaveBalance: middleware('lapseLeaveBalance'),
  getUserLeaveBalance: middleware('getUserLeaveBalance'),
  getOptionalLeaveByUserId: middleware('getOptionalLeaveByUserId'),
  validateUploadExcel: middleware('validateUploadExcel'),
  revalidateManualLeave: middleware('revalidateManualLeave'),
  addValidateManualLeave: middleware('addValidateManualLeave'),
  generateDemoExcel: middleware('generateDemoExcel'),
  addOutdoorDuty: middleware('addOutdoorDuty'),
  updateOutdoorDuty: middleware('updateOutdoorDuty'),
  listOutdoorDutyUserWise: middleware('listOutdoorDutyUserWise'),
  lapseLeaveBalanceLeaveId: middleware('lapseLeaveBalanceLeaveId'),
  getLeaveByUserId_V2: middleware('getLeaveByUserId_V2'),
  getAllUserLeavesBalanceData: middleware('getAllUserLeavesBalanceData'),
  getUserLeavesData: middleware('getUserLeavesData'),
  manageLeaveBalance: middleware('manageLeaveBalance'),
};

const originalLoad = Module._load;
Module._load = function (request, parent, isMain) {
  if (request === '../controllers/userleave.controller') return fakeController;
  if (request === '../middleware/multer') {
    return {
      configureMulterMemory: () => ({
        array: () => middleware('memoryArrayParser'),
        single: () => middleware('memorySingleParser'),
      }),
      handleMulterErrors: middleware('handleMulterErrors'),
    };
  }
  if (request === '../middleware/permissionAccess') {
    return { permissionAccess: middleware('permissionAccess') };
  }
  if (request === '../middleware/upload') {
    return { uploadfile: middleware('uploadfile') };
  }
  if (request === '../middleware/leaveRecordAuthorization') {
    return {
      authorizeBulkLeaveTargets: middleware('authorizeBulkLeaveTargets'),
      authorizeLeaveRecord: middleware('authorizeLeaveRecord'),
      authorizeLeaveUserTarget: middleware('authorizeLeaveUserTarget'),
      authorizeManualLeaveCompany: middleware('authorizeManualLeaveCompany'),
      authorizeOutdoorDutyRecord: middleware('authorizeOutdoorDutyRecord'),
      authorizeSingleLeaveTarget: middleware('authorizeSingleLeaveTarget'),
      persistManualLeaveExcel: middleware('persistManualLeaveExcel'),
      persistLeaveAttachments: middleware('persistLeaveAttachments'),
    };
  }
  if (request === '../middleware/requireCompanyAdminRole') {
    return middleware('requireCompanyAdminRole');
  }
  return originalLoad.call(this, request, parent, isMain);
};

const router = require('../routes/userleave.router');
Module._load = originalLoad;

function routeHandlers(routePath) {
  const layer = router.stack.find(
    (item) => item.route && item.route.path === routePath
  );
  return layer.route.stack.map((item) => item.handle.name);
}

test('bulk leave files are parsed in memory and authorized before persistence', () => {
  assert.deepEqual(routeHandlers('/v2/bulk/add'), [
    'memoryArrayParser',
    'handleMulterErrors',
    'permissionAccess',
    'authorizeBulkLeaveTargets',
    'persistLeaveAttachments',
    'postBulkAddLeave_Web',
  ]);
});

test('leave update files are parsed in memory and record-checked before persistence', () => {
  assert.deepEqual(routeHandlers('/v1/update'), [
    'memorySingleParser',
    'handleMulterErrors',
    'permissionAccess',
    'authorizeLeaveRecord',
    'persistLeaveAttachments',
    'updateUserData',
  ]);
});

test('leave status and delete mutations pass through record authorization', () => {
  assert.deepEqual(routeHandlers('/v1/status'), [
    'permissionAccess',
    'authorizeLeaveRecord',
    'poststatuschange',
  ]);
  assert.deepEqual(routeHandlers('/v1/getbyid/:id'), [
    'permissionAccess',
    'authorizeLeaveRecord',
    'getLeaveById',
  ]);
  assert.deepEqual(routeHandlers('/v1/LeavedetailById/:id'), [
    'permissionAccess',
    'authorizeLeaveRecord',
    'getLeaveByLeaveId',
  ]);
  assert.deepEqual(routeHandlers('/v1/delete/:id'), [
    'permissionAccess',
    'authorizeLeaveRecord',
    'deleteUserData',
  ]);
});

test('single and JSON bulk leave creation pass through target authorization', () => {
  assert.deepEqual(routeHandlers('/v1/add'), [
    'permissionAccess',
    'authorizeSingleLeaveTarget',
    'postAddLeave',
  ]);
  assert.deepEqual(routeHandlers('/v1/bulk/add'), [
    'permissionAccess',
    'authorizeBulkLeaveTargets',
    'postBulkAddLeave',
  ]);
});

test('manual Excel uploads remain in memory until tenant and Admin checks pass', () => {
  assert.deepEqual(routeHandlers('/v1/validateExcel'), [
    'memorySingleParser',
    'handleMulterErrors',
    'permissionAccess',
    'requireCompanyAdminRole',
    'authorizeManualLeaveCompany',
    'persistManualLeaveExcel',
    'validateUploadExcel',
  ]);
});

test('outdoor-duty mutations and listing are tenant and record scoped', () => {
  assert.deepEqual(routeHandlers('/v1/add_Outdoor_Duty'), [
    'permissionAccess',
    'authorizeSingleLeaveTarget',
    'addOutdoorDuty',
  ]);
  assert.deepEqual(routeHandlers('/v1/update_Outdoor_Duty/:id'), [
    'permissionAccess',
    'authorizeOutdoorDutyRecord',
    'updateOutdoorDuty',
  ]);
  assert.deepEqual(routeHandlers('/v1/listOutdoorDutyUserWise'), [
    'permissionAccess',
    'authorizeLeaveUserTarget',
    'listOutdoorDutyUserWise',
  ]);
});

test('manual leave validation and creation are tenant-scoped', () => {
  assert.deepEqual(routeHandlers('/v1/revalidateManualLeave'), [
    'permissionAccess',
    'requireCompanyAdminRole',
    'authorizeManualLeaveCompany',
    'revalidateManualLeave',
  ]);
  assert.deepEqual(routeHandlers('/v1/addValidateManualLeave'), [
    'permissionAccess',
    'requireCompanyAdminRole',
    'authorizeManualLeaveCompany',
    'authorizeBulkLeaveTargets',
    'addValidateManualLeave',
  ]);
});
