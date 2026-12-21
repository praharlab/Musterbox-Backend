function buildRolePermissionEntries(
  productPermissions,
  activeForms,
  roleMasterID,
  createBy,
  createByIp,
  employeeOnly = false
) {
  const formsByID = new Map(
    activeForms.map((form) => [String(form.formMasterID), form])
  );
  const seenPermissions = new Set();

  return productPermissions.reduce((entries, permission) => {
    if (Number(permission.status) !== 1) {
      return entries;
    }

    const formID = String(permission.formMasterID);
    const form = formsByID.get(formID);
    if (!form || (employeeOnly && form.defaultRight !== true)) {
      return entries;
    }

    const operationID = String(permission.operationID);
    const permissionKey = `${formID}:${operationID}`;
    if (seenPermissions.has(permissionKey)) {
      return entries;
    }

    seenPermissions.add(permissionKey);
    entries.push({
      roleMasterID,
      formMasterID: permission.formMasterID,
      operationID: permission.operationID,
      createBy,
      createByIp,
    });
    return entries;
  }, []);
}

module.exports = { buildRolePermissionEntries };
