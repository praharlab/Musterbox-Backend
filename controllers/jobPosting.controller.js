const Sequelize = require("sequelize");
const sequelize = require("../config/database");
const JobPosting = require("../models/jobPosting");
const message = require("../response_message/message");
const companyMaster = require("../models/companyMaster");
const BranchMaster = require("../models/branchMaster");
const Department = require("../models/department");
const Designation = require("../models/designation");
const { generateExcel } = require("../utils/exportData");
const moment = require("moment");
const { generateSecretKey } = require("../utils/commonUtilFunctions");
const JobRoleClassification = require("../models/jobRoleClassification");
const {
  getJobCompanyWhere,
  getJobTenantWhere,
} = require("../utils/jobTenantScope");
const { roleType } = require("../utils/dbUtils");

async function validatePostingRelations(data, userDetails, transaction) {
  const {
    companyMasterID,
    branchMasterID,
    departmentId,
    designationId,
    jobRoleClassificationID,
  } = data;
  if (
    userDetails.role &&
    userDetails.role.roleType === roleType.BRANCH_WISE &&
    !branchMasterID
  ) {
    return false;
  }

  if (branchMasterID) {
    const branchWhere = getJobTenantWhere(userDetails, {
      companyMasterID,
      branchMasterID,
    });
    if (
      !branchWhere ||
      !(await BranchMaster.findOne({
        where: branchWhere,
        transaction,
        attributes: ["branchMasterID"],
      }))
    ) {
      return false;
    }
  }

  const relatedRecords = [
    [Department, "departmentId", departmentId],
    [Designation, "designationId", designationId],
    [
      JobRoleClassification,
      "jobRoleClassificationID",
      jobRoleClassificationID,
    ],
  ];
  for (const [Model, idField, id] of relatedRecords) {
    if (id === undefined || id === null || id === "") continue;
    if (
      !(await Model.findOne({
        where: { [idField]: id, companyMasterID },
        transaction,
        attributes: [idField],
      }))
    ) {
      return false;
    }
  }
  return true;
}

// add api
exports.addJobPosting = async (req, res, next) => {
  const transaction = await sequelize.transaction();
  try {
    const {
      jobTitle,
      employmentType,
      jobDescription,
      jobLocation,
      requirements,
      lastApplicableDate,
      minSalary,
      maxSalary,
      noOfPosition,
      companyMasterID,
      branchMasterID,
      departmentId,
      designationId,
      jobRoleClassificationID,
    } = await req.body;
    if (
      !Number.isInteger(Number(companyMasterID)) ||
      Number(companyMasterID) < 1
    ) {
      await transaction.rollback();
      return res.status(400).json({
        status: 400,
        message: "A valid company is required.",
      });
    }
    const companyWhere = getJobCompanyWhere(req.userDetails, {
      companyMasterID: Number(companyMasterID),
    });
    const company = companyWhere
      ? await companyMaster.findOne({
          where: companyWhere,
          transaction,
          attributes: ["companyMasterID"],
        })
      : null;
    if (
      !company ||
      !(await validatePostingRelations(
        {
          companyMasterID: Number(companyMasterID),
          branchMasterID,
          departmentId,
          designationId,
          jobRoleClassificationID,
        },
        req.userDetails,
        transaction
      ))
    ) {
      await transaction.rollback();
      return res.status(403).json({ msg: "Authorization Denied!" });
    }
    if (minSalary > maxSalary) {
      await transaction.rollback();
      return res.status(500).json({
        status: 500,
        message: "Max Salary Can Not be less then Min Salary",
      });
    }
    if (noOfPosition <= 0) {
      await transaction.rollback();
      return res.status(500).json({
        status: 500,
        message: "No. Of Position atleast 1",
      });
    }
    if (minSalary < 0) {
      await transaction.rollback();
      return res.status(500).json({
        status: 500,
        message: "Minimum Salary Can Not Be Negative",
      });
    }
    if (maxSalary < 0) {
      await transaction.rollback();
      return res.status(500).json({
        status: 500,
        message: "Maximum Salary Can Not Be Negative",
      });
    }
    const secretKey = await generateSecretKey(16);
    await JobPosting.create(
      {
        jobTitle,
        employmentType,
        jobDescription,
        jobLocation,
        requirements,
        lastApplicableDate,
        minSalary,
        maxSalary,
        noOfPosition,
        companyMasterID: Number(companyMasterID),
        branchMasterID,
        departmentId,
        designationId,
        secretKey,
        jobRoleClassificationID
      },
      { user: req.userDetails, transaction }
    );
    await transaction.commit();
    return res.status(200).json({
      status: 200,
      message: message.usermessage.addMessage("Job Posting"),
    });
  } catch (err) {
    await transaction.rollback();
    next(err);
  }
};

// get all data api
exports.listJobPostingData = async (req, res, next) => {
  try {
    let {
      page,
      limit,
      companyMasterID,
      branchMasterID,
      departmentId,
      designationId,
      exportData,
      searchQuery,
    } = req.body;

    const condition = {};

    const paginationQuery = {};
    if (!exportData && page && limit) {
      paginationQuery.offset = (page - 1) * limit;
      paginationQuery.limit = limit;
    }
    if (companyMasterID) {
      condition.companyMasterID = companyMasterID;
    }
    if (branchMasterID) {
      condition.branchMasterID = branchMasterID;
    }
    if (departmentId) {
      condition.departmentId = departmentId;
    }
    if (designationId) {
      condition.designationId = designationId;
    }
    if (searchQuery) {
      condition[Sequelize.Op.or] = [
        {
          "$designation.designationName$": {
            [Sequelize.Op.iLike]: "%" + searchQuery + "%",
          },
        },
        {
          jobTitle: {
            [Sequelize.Op.iLike]: "%" + searchQuery + "%",
          },
        },
        {
          employmentType: {
            [Sequelize.Op.iLike]: "%" + searchQuery + "%",
          },
        },
        {
          jobLocation: {
            [Sequelize.Op.iLike]: "%" + searchQuery + "%",
          },
        },
      ];
    }
    const tenantWhere = getJobTenantWhere(req.userDetails, condition);
    if (!tenantWhere) {
      return res.status(403).json({ msg: "Authorization Denied!" });
    }
    const { rows: jobPostingData, count } = await JobPosting.findAndCountAll({
      // raw: true,
      where: tenantWhere,
      ...paginationQuery,
      include: [
        {
          model: companyMaster,
          attributes: ["companyMasterID", "companyName"],
        },
        {
          model: BranchMaster,
          attributes: ["branchMasterID", "branchName", "branchCode"],
        },
        {
          model: Department,
          attributes: ["departmentId", "departmentName"],
        },
        {
          model: Designation,
          attributes: ["designationId", "designationName"],
        },
        {
          model: JobRoleClassification,
          attributes: [
            "jobRoleClassificationID",
            "jobRoleClassificationName",
            "jobRoleClassificationDescription",
          ],
        },
      ],
      order: [["createdAt", "DESC"]],
    });

    const finaldata = jobPostingData.map((e) => {
      return {
        jobPostingID: e.jobPostingID,
        Company: e.companyMaster.companyName,
        Branch: e.branchMaster.branchName,
        Department: e.department.departmentName,
        Designation: e.designation.designationName,
        jobTitle: e.jobTitle,
        employmentType: e.employmentType,
        jobRoleClassificationName:
          e.jobRoleClassification?.jobRoleClassificationName,
        jobLocation: e.jobLocation,
        requirements: e.requirements,
        lastApplicableDate: e.lastApplicableDate
          ? moment(e.lastApplicableDate).format("DD-MM-YYYY")
          : "dd-MM-yyyy",
        minSalary: e.minSalary,
        maxSalary: e.maxSalary,
        noOfPosition: e.noOfPosition,
        postingDate: e.createdAt
          ? moment(e.createdAt).format("DD-MM-YYYY")
          : "",
      };
    });
    if (exportData) {
      const dataToEXport = jobPostingData.map((e) => {
        return {
          Company: e.companyMaster.companyName,
          Branch: e.branchMaster.branchName,
          Department: e.department.departmentName,
          Designation: e.designation.designationName,
          "Job Title": e.jobTitle,
          "Job Type": e.jobRoleClassification?.jobRoleClassificationName,
          "Employment Type": e.employmentType,
          "Job Location": e.jobLocation,
          Requirements: e.requirements,
          "Last ApplicableDate": e.lastApplicableDate
            ? moment(e.lastApplicableDate).format("DD-MM-YYYY")
            : "",
          "Min Salary": e.minSalary,
          "Max Salary": e.maxSalary,
          "No Of Position": e.noOfPosition,
          "Posting Date": e.createdAt
            ? moment(e.createdAt).format("DD-MM-YYYY")
            : "dd-MM-yyyy",
        };
      });
      await generateExcel(dataToEXport, "Job Posting", "xlsx", res);
      return;
    }

    return res
      .status(200)
      .json({ status: 200, data: finaldata, totalcount: count });
  } catch (error) {
    next(error);
  }
};

// get By ID
exports.getJobPostingByID = async (req, res, next) => {
  try {
    let { jobPostingID } = req.query;
    if (!jobPostingID) {
      return res.status(400).json({
        status: 400,
        message: "Job posting ID is required.",
      });
    }
    const tenantWhere = getJobTenantWhere(req.userDetails, {
      jobPostingID,
      status: 1,
    });
    if (!tenantWhere) {
      return res.status(403).json({ msg: "Authorization Denied!" });
    }
    const postingScope = await JobPosting.findOne({
      where: tenantWhere,
      attributes: ["jobPostingID", "companyMasterID"],
    });
    if (!postingScope || !postingScope.companyMasterID) {
      return res.status(200).json({ status: 200, data: null });
    }

    const companyID = postingScope.companyMasterID;
    const jobPostingData = await JobPosting.findOne({
      where: tenantWhere,
      include: [
        {
          model: companyMaster,
          attributes: ["companyMasterID", "companyName"],
          where: { companyMasterID: companyID },
          required: false,
        },
        {
          model: BranchMaster,
          attributes: ["branchMasterID", "branchName", "branchCode"],
          where: { companyMasterID: companyID },
          required: false,
        },
        {
          model: Department,
          attributes: ["departmentId", "departmentName"],
          where: { companyMasterID: companyID },
          required: false,
        },
        {
          model: Designation,
          attributes: ["designationId", "designationName"],
          where: { companyMasterID: companyID },
          required: false,
        },
        {
          model: JobRoleClassification,
          attributes: [
            "jobRoleClassificationID",
            "jobRoleClassificationName",
            "jobRoleClassificationDescription",
          ],
        }
      ],
    });
    return res.status(200).json({ status: 200, data: jobPostingData });
  } catch (err) {
    next(err);
  }
};

// Edit By ID
exports.editJobPosting = async (req, res, next) => {
  const transaction = await sequelize.transaction();
  try {
    let {
      jobPostingID,
      jobTitle,
      employmentType,
      jobDescription,
      jobLocation,
      requirements,
      lastApplicableDate,
      minSalary,
      maxSalary,
      noOfPosition,
      departmentId,
      designationId,
      jobRoleClassificationID,
    } = await req.body;
    if (!jobPostingID) {
      await transaction.rollback();
      return res.status(400).json({
        status: 400,
        message: "Job posting ID is required.",
      });
    }
    const tenantWhere = getJobTenantWhere(req.userDetails, { jobPostingID });
    if (!tenantWhere) {
      await transaction.rollback();
      return res.status(403).json({ msg: "Authorization Denied!" });
    }
    const existingPosting = await JobPosting.findOne({
      where: tenantWhere,
      transaction,
      attributes: ["companyMasterID", "branchMasterID"],
    });
    if (
      !existingPosting ||
      !(await validatePostingRelations(
        {
          companyMasterID: existingPosting.companyMasterID,
          branchMasterID: existingPosting.branchMasterID,
          departmentId,
          designationId,
          jobRoleClassificationID,
        },
        req.userDetails,
        transaction
      ))
    ) {
      await transaction.rollback();
      return res.status(403).json({ msg: "Authorization Denied!" });
    }
    if (minSalary > maxSalary) {
      await transaction.rollback();
      return res.status(500).json({
        status: 500,
        message: "Max Salary Can Not be less then Min Salary",
      });
    }
    if (noOfPosition <= 0) {
      await transaction.rollback();
      return res.status(500).json({
        status: 500,
        message: "No. Of Position atleast 1",
      });
    }
    if (minSalary < 0) {
      await transaction.rollback();
      return res.status(500).json({
        status: 500,
        message: "Minimum Salary Can Not Be Negative",
      });
    }
    if (maxSalary < 0) {
      await transaction.rollback();
      return res.status(500).json({
        status: 500,
        message: "Maximum Salary Can Not Be Negative",
      });
    }
    const [updatedCount] = await JobPosting.update(
      {
        jobTitle,
        employmentType,
        jobDescription,
        jobLocation,
        requirements,
        lastApplicableDate,
        minSalary,
        maxSalary,
        noOfPosition,
        departmentId,
        designationId,
        jobRoleClassificationID,
      },
      {
        where: tenantWhere,
        transaction,
        user: req.userDetails,
      }
    );
    if (!updatedCount) {
      await transaction.rollback();
      return res.status(404).json({
        status: 404,
        message: message.usermessage.notFoundMessage("Job Posting"),
      });
    }
    await transaction.commit();
    return res.status(200).json({
      status: 200,
      message: message.usermessage.updateMessage("Job Posting"),
    });
  } catch (err) {
    await transaction.rollback();
    next(err);
  }
};

//Delete
exports.deleteJobPosting = async (req, res, next) => {
  const transaction = await sequelize.transaction();
  try {
    const { jobPostingID } = req.body;
    if (!jobPostingID) {
      await transaction.rollback();
      return res.status(400).json({
        status: 400,
        message: "Job posting ID is required.",
      });
    }

    const tenantWhere = getJobTenantWhere(req.userDetails, { jobPostingID });
    if (!tenantWhere) {
      await transaction.rollback();
      return res.status(403).json({ msg: "Authorization Denied!" });
    }
    const findData = await JobPosting.findOne({
      where: tenantWhere,
      transaction,
    });

    if (!findData) {
      await transaction.rollback();
      return res.status(404).json({
        status: 404,
        message: message.usermessage.notFoundMessage("Job Posting"),
      });
    }
    await findData.destroy({ user: req.userDetails, transaction });
    await transaction.commit();
    return res.status(200).json({
      status: 200,
      message: message.usermessage.deleteMessage("Job Posting"),
    });
  } catch (err) {
    await transaction.rollback();
    next(err);
  }
};

// get By Post ID
exports.getJobPostingBySecrectKey = async (req, res, next) => {
  try {
    let { secretKey } = req.query;
    if (
      typeof secretKey !== "string" ||
      !secretKey.trim() ||
      secretKey.length > 255 ||
      /[\u0000-\u001f\u007f]/.test(secretKey)
    ) {
      return res.status(400).json({
        status: 400,
        message: "A valid job link is required.",
      });
    }
    const jobPostingData = await JobPosting.findOne({
      where: {
        secretKey,
        status: 1,
      },
      attributes: [
        "jobPostingID",
        "jobTitle",
        "employmentType",
        "jobDescription",
        "jobLocation",
        "requirements",
        "lastApplicableDate",
        "minSalary",
        "maxSalary",
        "noOfPosition",
      ],
      include: [
        {
          model: companyMaster,
          attributes: ["companyName", "companyLogo"],
        },
        {
          model: BranchMaster,
          attributes: ["branchName"],
        },
        {
          model: Department,
          attributes: ["departmentName"],
        },
        {
          model: Designation,
          attributes: ["designationName"],
        },
        {
          model: JobRoleClassification,
          attributes: ["jobRoleClassificationName"],
        }
      ],
    });
    const posting = jobPostingData && jobPostingData.get({ plain: true });
    return res.status(200).json({
      status: 200,
      data: posting
        ? {
            jobPostingID: posting.jobPostingID,
            jobTitle: posting.jobTitle,
            employmentType: posting.employmentType,
            jobDescription: posting.jobDescription,
            jobLocation: posting.jobLocation,
            requirements: posting.requirements,
            lastApplicableDate: posting.lastApplicableDate,
            minSalary: posting.minSalary,
            maxSalary: posting.maxSalary,
            noOfPosition: posting.noOfPosition,
            companyMaster: posting.companyMaster
              ? {
                  companyName: posting.companyMaster.companyName,
                  companyLogo: posting.companyMaster.companyLogo,
                }
              : null,
            branchMaster: posting.branchMaster
              ? { branchName: posting.branchMaster.branchName }
              : null,
            department: posting.department
              ? { departmentName: posting.department.departmentName }
              : null,
            designation: posting.designation
              ? { designationName: posting.designation.designationName }
              : null,
            jobRoleClassification: posting.jobRoleClassification
              ? {
                  jobRoleClassificationName:
                    posting.jobRoleClassification.jobRoleClassificationName,
                }
              : null,
          }
        : null,
    });
  } catch (err) {
    next(err);
  }
};
