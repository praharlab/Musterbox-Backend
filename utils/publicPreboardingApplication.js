const PreboardingMaster = require("../models/preboardingMaster");
const JobApplication = require("../models/jobApplication");
const JobPosting = require("../models/jobPosting");
const BranchMaster = require("../models/branchMaster");
const Designation = require("../models/designation");

const isValidSecretKey = (secretKey) =>
  typeof secretKey === "string" &&
  secretKey.length > 0 &&
  secretKey.length <= 255 &&
  secretKey.trim().length > 0 &&
  !/[\u0000-\u001f\u007f]/.test(secretKey);

const isValidJobApplicationID = (jobApplicationID) => {
  if (typeof jobApplicationID === "number") {
    return Number.isSafeInteger(jobApplicationID) && jobApplicationID > 0;
  }
  if (
    typeof jobApplicationID !== "string" ||
    !/^[1-9]\d*$/.test(jobApplicationID) ||
    jobApplicationID.length > 19
  ) {
    return false;
  }
  return (
    jobApplicationID.length < 19 ||
    jobApplicationID <= "9223372036854775807"
  );
};

const suppliedIdMismatch = (suppliedId, expectedId) =>
  suppliedId !== undefined &&
  suppliedId !== null &&
  Number(suppliedId) !== Number(expectedId);

const isPositiveIntegerID = (value) =>
  Number.isSafeInteger(Number(value)) && Number(value) > 0;

exports.isValidPublicPreboardingRequest = (secretKey, jobApplicationID) =>
  isValidSecretKey(secretKey) && isValidJobApplicationID(jobApplicationID);

exports.resolvePublicPreboardingApplication = async ({
  secretKey,
  jobApplicationID,
  transaction,
  suppliedIds = {},
}) => {
  if (!exports.isValidPublicPreboardingRequest(secretKey, jobApplicationID)) {
    return null;
  }

  const transactionOption = transaction ? { transaction } : {};
  const preboardingMaster = await PreboardingMaster.findOne({
    where: { secretKey, status: 1 },
    attributes: ["preboardingMasterID", "companyMasterID"],
    ...transactionOption,
  });
  if (!preboardingMaster) return null;

  const application = await JobApplication.findOne({
    where: {
      jobApplicationID,
      status: 1,
      jobApplicationStatus: 2,
    },
    attributes: [
      "jobApplicationID",
      "jobApplicationStatus",
      "status",
      "preboardingMasterID",
      "jobPostingID",
      "companyMasterID",
      "branchMasterID",
      "designationId",
    ],
    ...transactionOption,
  });
  if (!application) return null;
  if (!isPositiveIntegerID(application.jobPostingID)) return null;

  const jobPosting = await JobPosting.findOne({
    where: {
      jobPostingID: application.jobPostingID,
      status: 1,
    },
    attributes: [
      "jobPostingID",
      "companyMasterID",
      "branchMasterID",
      "designationId",
    ],
    raw: true,
    ...transactionOption,
  });
  if (!jobPosting) return null;
  if (
    !isPositiveIntegerID(jobPosting.companyMasterID) ||
    !isPositiveIntegerID(jobPosting.branchMasterID) ||
    !isPositiveIntegerID(jobPosting.designationId)
  ) {
    return null;
  }

  const branch = await BranchMaster.findOne({
    where: {
      branchMasterID: jobPosting.branchMasterID,
      companyMasterID: jobPosting.companyMasterID,
      status: 1,
    },
    attributes: ["branchMasterID", "branchName", "companyMasterID", "status"],
    raw: true,
    ...transactionOption,
  });
  const designation = await Designation.findOne({
    where: {
      designationId: jobPosting.designationId,
      companyMasterID: jobPosting.companyMasterID,
      status: 1,
    },
    attributes: [
      "designationId",
      "designationName",
      "companyMasterID",
      "status",
    ],
    raw: true,
    ...transactionOption,
  });

  const isAuthorized =
    branch &&
    designation &&
    Number(application.preboardingMasterID) ===
      Number(preboardingMaster.preboardingMasterID) &&
    Number(preboardingMaster.companyMasterID) ===
      Number(jobPosting.companyMasterID) &&
    Number(application.companyMasterID) ===
      Number(jobPosting.companyMasterID) &&
    Number(application.branchMasterID) === Number(jobPosting.branchMasterID) &&
    (!application.designationId ||
      Number(application.designationId) === Number(jobPosting.designationId)) &&
    !suppliedIdMismatch(
      suppliedIds.companyMasterID,
      jobPosting.companyMasterID
    ) &&
    !suppliedIdMismatch(suppliedIds.branchMasterID, jobPosting.branchMasterID) &&
    !suppliedIdMismatch(
      suppliedIds.designationID,
      jobPosting.designationId
    ) &&
    !suppliedIdMismatch(
      suppliedIds.jobApplicationID,
      application.jobApplicationID
    ) &&
    !suppliedIdMismatch(suppliedIds.jobPostingID, jobPosting.jobPostingID) &&
    !suppliedIdMismatch(
      suppliedIds.preboardingMasterID,
      preboardingMaster.preboardingMasterID
    );

  if (!isAuthorized) return null;

  return { preboardingMaster, application, jobPosting, branch, designation };
};
