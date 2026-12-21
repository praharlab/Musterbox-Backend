const Sequelize = require('sequelize');
const message = require('../response_message/message');
const sequelize = require('../config/database');
const JobApplication = require('../models/jobApplication');
const companyMaster = require('../models/companyMaster');
const BranchMaster = require('../models/branchMaster');
const Department = require('../models/department');
const Designation = require('../models/designation');
const JobPosting = require('../models/jobPosting');
const moment = require('moment');
const { generateExcel } = require('../utils/exportData');
const fs = require('fs');
const { sendEmailForJobApplication } = require('../middleware/sendemail');
const PreboardingMaster = require('../models/preboardingMaster');
const mailTemplateEditor = require('../models/mailTemplateEditor');
const path = require('path');
const JobRoleClassification = require('../models/jobRoleClassification');
const CountryMaster = require('../models/countrymaster');
const { preboardingAppURL } = require('../utils/labelUtils');
const { sendApplicationNotification } = require('../utils/sendNotification');
const {
  findCompanyNotificationPolicy,
} = require('../utils/commonUtilFunctions');
const {
  mailTemplateTypes,
  InterViewTypeENUM,
  Nationality,
  roleType,
} = require('../utils/dbUtils');
const { getJobMailtemplate } = require('../utils/mailTemplate');
const UserInbox = require('../models/UserInbox');
const { getJobTenantWhere } = require('../utils/jobTenantScope');
const {
  buildPublicJobApplicationData,
  isPublicJobPostingOpen,
} = require('../utils/publicJobApplication');

function hasValue(value) {
  return value !== undefined && value !== null;
}

function isValidPositiveID(value) {
  if (typeof value === 'number') {
    return Number.isSafeInteger(value) && value > 0;
  }
  return (
    typeof value === 'string' &&
    /^\d+$/.test(value) &&
    Number.isSafeInteger(Number(value)) &&
    Number(value) > 0
  );
}

async function removeUploadedResume(file) {
  if (!file || !file.filename) return;

  try {
    await fs.promises.unlink(
      path.join(__dirname, '../uploads/job', file.filename)
    );
  } catch (error) {
    if (error.code !== 'ENOENT') throw error;
  }
}

async function jobPostingRelationshipsAreValid(jobPosting, transaction) {
  if (
    !isValidPositiveID(jobPosting.companyMasterID) ||
    !isValidPositiveID(jobPosting.branchMasterID)
  ) {
    return false;
  }

  const branch = await BranchMaster.findOne({
    where: {
      branchMasterID: jobPosting.branchMasterID,
      companyMasterID: jobPosting.companyMasterID,
      status: 1,
    },
    transaction,
  });
  if (!branch) return false;

  if (hasValue(jobPosting.departmentId)) {
    if (!isValidPositiveID(jobPosting.departmentId)) return false;
    const department = await Department.findOne({
      where: {
        departmentId: jobPosting.departmentId,
        companyMasterID: jobPosting.companyMasterID,
        status: 1,
      },
      transaction,
    });
    if (!department) return false;
  }

  if (hasValue(jobPosting.designationId)) {
    if (!isValidPositiveID(jobPosting.designationId)) return false;
    const designation = await Designation.findOne({
      where: {
        designationId: jobPosting.designationId,
        companyMasterID: jobPosting.companyMasterID,
        status: 1,
      },
      transaction,
    });
    if (!designation) return false;
  }

  return true;
}

exports.addJobApplication = async (req, res, next) => {
  const transaction = await sequelize.transaction();
  try {
    let {
      firstName,
      middleName,
      lastName,
      userNumber,
      email,
      jobPostingID,
      candidateComment,
      userNumberCountryMasterID,
      employeeType,
      nationality,
    } = req.body;

    if (!jobPostingID) {
      await removeUploadedResume(req.file);
      await transaction.rollback();
      return res.status(400).json({
        status: 400,
        message: 'Job posting ID is required.',
      });
    }

    const jobPosting = await JobPosting.findOne({
      where: { jobPostingID, status: 1 },
      transaction,
    });
    if (
      !isPublicJobPostingOpen(jobPosting) ||
      !jobPosting.companyMasterID ||
      !jobPosting.branchMasterID ||
      !(await jobPostingRelationshipsAreValid(jobPosting, transaction))
    ) {
      await removeUploadedResume(req.file);
      await transaction.rollback();
      return res.status(404).json({
        status: 404,
        message: 'Job posting is unavailable.',
      });
    }

    const normalizedEmail =
      typeof email === 'string' && email.trim() ? email.trim() : null;
    const normalizedUserNumber =
      userNumber !== null &&
      userNumber !== undefined &&
      String(userNumber).trim()
        ? userNumber
        : null;
    if (!normalizedEmail && !normalizedUserNumber) {
      await removeUploadedResume(req.file);
      await transaction.rollback();
      return res.status(400).json({
        status: 400,
        message: 'An email address or phone number is required.',
      });
    }

    const duplicateCriteria = [];
    if (normalizedEmail) {
      duplicateCriteria.push(
        Sequelize.where(
          Sequelize.fn('LOWER', Sequelize.col('email')),
          normalizedEmail.toLowerCase()
        )
      );
    }
    if (normalizedUserNumber) {
      duplicateCriteria.push({ userNumber: normalizedUserNumber });
    }
    const alreadyApplied = await JobApplication.findOne({
      where: {
        jobPostingID: jobPosting.jobPostingID,
        [Sequelize.Op.or]: duplicateCriteria,
      },
      transaction,
    });
    if (alreadyApplied) {
      await removeUploadedResume(req.file);
      await transaction.rollback();
      return res.status(200).json({
        status: 200,
        message: 'You already Applied For this Job!!',
      });
    }
    const candidateData = {
      firstName,
      middleName,
      lastName,
      userNumber: normalizedUserNumber,
      email: normalizedEmail,
      candidateComment,
      userNumberCountryMasterID,
      employeeType,
      nationality,
    };
    const createApplication = await JobApplication.create(
      buildPublicJobApplicationData(
        candidateData,
        jobPosting,
        req.file ? 'uploads/job/' + req.file.filename : null
      ),
      { transaction }
    );
    const userName = `${firstName} ${lastName}`;
    // Create UserInbox
    await UserInbox.create(
      {
        activityTable: JobApplication.getTableName(),
        activityTablePK: createApplication.toJSON().jobApplicationID,
        message: `${userName} has applied for job at ${moment().format("DD/MM/YYYY HH:mm")}.`,
        assignedTo: null,
        assignedBy: null,
        companyMasterID: jobPosting.companyMasterID
      },
      { transaction }
    );


    await sendApplicationNotification(
      jobPosting.companyMasterID,
      userName,
      'JobApplication',
      'Job Application',
      'jobApplication',
      'Job'
    );

    await sendJobApplicationMail(
      +createApplication.jobApplicationID,
      +jobPosting.companyMasterID,
      mailTemplateTypes.jobApplicationAcknowledgementMailTemplate,
      normalizedEmail,
      transaction
    );
    await transaction.commit();
    return res.status(200).json({
      status: 200,
      message: 'Your Application Submitted Successfully!!',
    });
  } catch (err) {
    await transaction.rollback();
    try {
      await removeUploadedResume(req.file);
    } catch (cleanupError) {
      return next(cleanupError);
    }
    return next(err);
  }
};

// get all data api
exports.listJobApplication = async (req, res, next) => {
  try {
    let {
      page,
      limit,
      companyMasterID,
      branchMasterID,
      departmentId,
      designationId,
      jobPostingID,
      exportData,
      searchQuery,
      jobApplicationStatus,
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
    if (jobPostingID) {
      condition.jobPostingID = jobPostingID;
    }
    if (jobApplicationStatus) {
      condition.jobApplicationStatus = jobApplicationStatus;
    }
    if (searchQuery) {
      condition[Sequelize.Op.or] = [
        {
          firstName: {
            [Sequelize.Op.iLike]: '%' + searchQuery + '%',
          },
        },
        {
          middleName: {
            [Sequelize.Op.iLike]: '%' + searchQuery + '%',
          },
        },
        {
          lastName: {
            [Sequelize.Op.iLike]: '%' + searchQuery + '%',
          },
        },
        {
          userNumber: {
            [Sequelize.Op.iLike]: '%' + searchQuery + '%',
          },
        },
        {
          email: {
            [Sequelize.Op.iLike]: '%' + searchQuery + '%',
          },
        },
        {
          '$jobPosting.jobTitle$': {
            [Sequelize.Op.iLike]: '%' + searchQuery + '%',
          },
        },
        {
          '$jobPosting.employmentType$': {
            [Sequelize.Op.iLike]: '%' + searchQuery + '%',
          },
        },
        {
          '$jobPosting.jobLocation$': {
            [Sequelize.Op.iLike]: '%' + searchQuery + '%',
          },
        },
      ];
    }
    const tenantWhere = getJobTenantWhere(req.userDetails, condition);
    if (!tenantWhere) {
      return res.status(403).json({ msg: 'Authorization Denied!' });
    }
    const { rows: jobApplication, count } =
      await JobApplication.findAndCountAll({
        // raw: true,
        where: tenantWhere,
        ...paginationQuery,
        include: [
          {
            model: companyMaster,
            attributes: ['companyMasterID', 'companyName'],
          },
          {
            model: BranchMaster,
            attributes: ['branchMasterID', 'branchName', 'branchCode'],
          },
          {
            model: Department,
            attributes: ['departmentId', 'departmentName'],
          },
          {
            model: Designation,
            attributes: ['designationId', 'designationName'],
          },
          {
            model: JobPosting,
            attributes: ['jobTitle', 'employmentType', 'jobLocation'],
          },
          {
            model: BranchMaster,
            as: 'interviewBranch',
            attributes: [
              'branchMasterID',
              'branchName',
              'branchCode',
              'branchAddress',
            ],
          },
          {
            model: PreboardingMaster,
            attributes: [
              'preboardingMasterID',
              'preboardingMasterName',
              'preboardingMasterDescription',
              'jobDescription',
              'companyMasterID',
            ],
          },
          { model: CountryMaster, attributes: ['countryName', 'countryCode'] },
        ],
        order: [['createdAt', 'DESC']],
      });
    if (exportData) {
      const dataToEXport = jobApplication.map((e) => {
        return {
          'Application Status':
            e.jobApplicationStatus == 1
              ? 'Applied'
              : e.jobApplicationStatus == 0
                ? 'Rejected'
                : 'Accepted',
          Company: e.companyMaster.companyName,
          Branch: e.branchMaster.branchName,
          Department: e.department.departmentName,
          Designation: e.designation.designationName,
          'Job Title': e.jobPosting.jobTitle,
          'First Name': e.firstName,
          'Middle Name': e.middleName,
          'Last Name': e.lastName,
          'User Number': e.userNumberCountryMasterID
            ? `${e.countryMaster?.countryCode}-${e.userNumber}`
            : e.userNumber,
          Email: e.email,
          Nationality: e.nationality,
          "Employee Typee": e.employeeType,
          'Applied Date': e.createdAt
            ? moment(e.createdAt).format('DD-MM-YYYY')
            : '',
        };
      });
      await generateExcel(dataToEXport, 'Job Application', 'xlsx', res);
      return;
    }

    return res
      .status(200)
      .json({ status: 200, data: jobApplication, totalcount: count });
  } catch (error) {
    next(error);
  }
};

// get By ID
exports.getApplicationByID = async (req, res, next) => {
  try {
    let { jobApplicationID } = req.query;
    if (!jobApplicationID) {
      return res.status(400).json({
        status: 400,
        message: 'Job application ID is required.',
      });
    }
    const tenantWhere = getJobTenantWhere(req.userDetails, {
      jobApplicationID,
      status: 1,
    });
    if (!tenantWhere) {
      return res.status(403).json({ msg: 'Authorization Denied!' });
    }
    const applicationScope = await JobApplication.findOne({
      where: tenantWhere,
      attributes: ['jobApplicationID', 'companyMasterID'],
    });
    if (!applicationScope || !hasValue(applicationScope.companyMasterID)) {
      return res.status(200).json({ status: 200, data: null });
    }

    const companyID = applicationScope.companyMasterID;
    const jobApplicationData = await JobApplication.findOne({
      where: tenantWhere,
      include: [
        {
          model: companyMaster,
          attributes: ['companyMasterID', 'companyName'],
          where: { companyMasterID: companyID },
          required: false,
        },
        {
          model: BranchMaster,
          attributes: [
            'branchMasterID',
            'branchName',
            'branchCode',
            'branchAddress',
          ],
          where: { companyMasterID: companyID },
          required: false,
        },
        {
          model: Department,
          attributes: ['departmentId', 'departmentName'],
          where: { companyMasterID: companyID },
          required: false,
        },
        {
          model: Designation,
          attributes: ['designationId', 'designationName'],
          where: { companyMasterID: companyID },
          required: false,
        },
        {
          model: JobPosting,
          attributes: [
            'jobPostingID',
            'jobTitle',
            'employmentType',
            'jobLocation',
            'requirements',
            'lastApplicableDate',
            'jobRoleClassificationID',
          ],
          where: { companyMasterID: companyID },
          required: false,
          include: [
            {
              model: JobRoleClassification,
              attributes: [
                'jobRoleClassificationID',
                'jobRoleClassificationName',
                'jobRoleClassificationDescription',
              ],
            },
          ],
        },
        {
          model: BranchMaster,
          as: 'interviewBranch',
          attributes: [
            'branchMasterID',
            'branchName',
            'branchCode',
            'branchAddress',
          ],
          where: { companyMasterID: companyID },
          required: false,
        },
        {
          model: PreboardingMaster,
          attributes: [
            'preboardingMasterID',
            'preboardingMasterName',
            'preboardingMasterDescription',
            'jobDescription',
            'companyMasterID',
          ],
          where: { companyMasterID: companyID },
          required: false,
        },
        { model: CountryMaster, attributes: ['countryName', 'countryCode'] },
      ],
    });
    return res.status(200).json({ status: 200, data: jobApplicationData });
  } catch (err) {
    next(err);
  }
};

exports.jobApplicationAcceptreject = async (req, res, next) => {
  const transaction = await sequelize.transaction();
  try {
    const {
      jobApplicationID,
      jobApplicationStatus,
      interViewType,
      interViewDate,
      interViewTime,
      interViewLink,
      acceptRemarks,
      rejectionRemarks,
      interViewBranchMasterID,
      preboardingMasterID,
    } = req.body;

    if (!jobApplicationID) {
      await transaction.rollback();
      return res.status(400).json({
        status: 400,
        message: 'Job application ID is required.',
      });
    }
    const status = Number(jobApplicationStatus);
    if (![0, 2].includes(status)) {
      await transaction.rollback();
      return res.status(400).json({
        status: 400,
        message: 'Invalid job application status.',
      });
    }
    if (
      interViewType &&
      !Object.values(InterViewTypeENUM).includes(interViewType)
    ) {
      await transaction.rollback();
      return res.status(400).json({
        status: 400,
        message: 'Invalid interview type.',
      });
    }
    if (
      hasValue(interViewBranchMasterID) &&
      !isValidPositiveID(interViewBranchMasterID)
    ) {
      await transaction.rollback();
      return res.status(400).json({
        status: 400,
        message: 'Interview branch ID must be a positive integer.',
      });
    }
    if (
      hasValue(preboardingMasterID) &&
      !isValidPositiveID(preboardingMasterID)
    ) {
      await transaction.rollback();
      return res.status(400).json({
        status: 400,
        message: 'Preboarding master ID must be a positive integer.',
      });
    }

    const tenantWhere = getJobTenantWhere(req.userDetails, {
      jobApplicationID,
      status: 1,
    });
    if (!tenantWhere) {
      await transaction.rollback();
      return res.status(403).json({ msg: 'Authorization Denied!' });
    }

    const jobApplicationData = await JobApplication.findOne({
      where: tenantWhere,
      include: [
        {
          model: companyMaster,
          attributes: ['companyMasterID', 'companyName'],
        },
        {
          model: BranchMaster,
          attributes: [
            'branchMasterID',
            'branchName',
            'branchCode',
            'branchAddress',
          ],
        },
        {
          model: Department,
          attributes: ['departmentId', 'departmentName'],
        },
        {
          model: Designation,
          attributes: ['designationId', 'designationName'],
        },
        {
          model: JobPosting,
          attributes: ['jobTitle', 'employmentType', 'jobLocation'],
        },
        {
          model: BranchMaster,
          as: 'interviewBranch',
          attributes: [
            'branchMasterID',
            'branchName',
            'branchCode',
            'branchAddress',
          ],
        },
        {
          model: PreboardingMaster,
          attributes: [
            'preboardingMasterID',
            'preboardingMasterName',
            'preboardingMasterDescription',
            'jobDescription',
            'companyMasterID',
          ],
        },
      ],
      transaction,
    });

    if (!jobApplicationData) {
      await transaction.rollback();
      return res.status(200).json({
        status: 500,
        message: message.usermessage.notFoundMessage('Job Application'),
      });
    }
    if (Number(jobApplicationData.jobApplicationStatus) !== 1) {
      await transaction.rollback();
      return res.status(409).json({
        status: 409,
        message: 'Only applied applications can be accepted or rejected.',
      });
    }

    if (hasValue(interViewBranchMasterID)) {
      const branchRole =
        req.userDetails.role &&
        req.userDetails.role.roleType === roleType.BRANCH_WISE;
      const privilegedAdmin = [2, 3, 4].includes(Number(req.userDetails.admin));
      const accessibleBranches = (req.userDetails.accessibleBranches || []).map(
        Number
      );
      if (
        branchRole &&
        !privilegedAdmin &&
        !accessibleBranches.includes(Number(interViewBranchMasterID))
      ) {
        await transaction.rollback();
        return res.status(403).json({ msg: 'Authorization Denied!' });
      }

      const interviewBranch = await BranchMaster.findOne({
        where: {
          branchMasterID: interViewBranchMasterID,
          companyMasterID: jobApplicationData.companyMasterID,
          status: 1,
        },
        transaction,
      });
      if (!interviewBranch) {
        await transaction.rollback();
        return res.status(400).json({
          status: 400,
          message: 'Interview branch must belong to the application company.',
        });
      }
    }

    if (hasValue(preboardingMasterID)) {
      const preboardingMaster = await PreboardingMaster.findOne({
        where: {
          preboardingMasterID,
          companyMasterID: jobApplicationData.companyMasterID,
          status: 1,
        },
        transaction,
      });
      if (!preboardingMaster) {
        await transaction.rollback();
        return res.status(400).json({
          status: 400,
          message:
            'Preboarding configuration must belong to the application company.',
        });
      }
    }

    const updateValues = {
      jobApplicationStatus: status,
      interViewType,
      interViewDate,
      interViewTime,
      interViewLink,
      acceptRemarks,
      rejectionRemarks,
      updateBy: req.userDetails.userMasterId,
      updateByIp: req.userDetails.userIpAddress,
    };
    if (hasValue(interViewBranchMasterID)) {
      updateValues.interViewBranchMasterID = interViewBranchMasterID;
    }
    if (hasValue(preboardingMasterID)) {
      updateValues.preboardingMasterID = preboardingMasterID;
    }

    const [updatedCount] = await JobApplication.update(
      updateValues,
      {
        where: getJobTenantWhere(
          req.userDetails,
          { jobApplicationID, status: 1, jobApplicationStatus: 1 }
        ),
        transaction,
      }
    );
    if (!updatedCount) {
      await transaction.rollback();
      return res.status(409).json({
        status: 409,
        message: 'The application is no longer available for an update.',
      });
    }

    await UserInbox.destroy({
      where: {
        activityTable: JobApplication.getTableName(),
        activityTablePK: jobApplicationID,
        companyMasterID: jobApplicationData.companyMasterID,
      },
      transaction,
    });
    const mailTypeID =
      status === 2
        ? mailTemplateTypes.jobApplicationAcceptMailTemplate
        : mailTemplateTypes.jobApplicationRejectMailTemplate;

    await sendJobApplicationMail(
      +jobApplicationID,
      +jobApplicationData.companyMasterID,
      mailTypeID,
      jobApplicationData.email,
      transaction
    );
    await transaction.commit();
    return res.status(200).json({
      status: 200,
      message:
        status === 2
          ? 'Job Application Accept Successfully'
          : 'Job Application Reject Successfully',
    });
  } catch (err) {
    await transaction.rollback();
    next(err);
  }
};

async function sendJobApplicationMail(
  jobApplicationID,
  companyMasterID,
  mailTypeID,
  receiverEmail,
  transaction
) {
  try {
    if (!receiverEmail) return;
    const get_NotificationPolicy =
      await findCompanyNotificationPolicy(companyMasterID);
    if (!get_NotificationPolicy) return;
    const mailHeader = await getJobMailtemplate(
      jobApplicationID,
      companyMasterID,
      mailTypeID,
      transaction
    );

    if (mailHeader) {
      let data = {
        email_id: receiverEmail,
        body: mailHeader.body,
        subject: mailHeader.subject,
        email: get_NotificationPolicy.email,
        password: get_NotificationPolicy.password,
        port: get_NotificationPolicy.port,
        host: get_NotificationPolicy.hostmail,
        secure: get_NotificationPolicy.secure,
      };
      sendEmailForJobApplication(data);
    }
  } catch (error) {
    throw new Error('Error in Sending Job Mail: ' + error.message);
  }
}
