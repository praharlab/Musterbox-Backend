const PreboardingFormCustomize = require('../models/preboardingformcustomize');
const Designation = require('../models/designation');
const companyMaster = require('../models/companyMaster');
const PreboardingMaster = require('../models/preboardingMaster');
const BranchMaster = require('../models/branchMaster');
const {
  isValidPublicPreboardingRequest,
  resolvePublicPreboardingApplication,
} = require('../utils/publicPreboardingApplication');
const { getPreboardingCompanyScope } = require('../utils/preboardingAccess');

exports.getPreboardingFormCustomizeByCompanyId = async (req, res, next) => {
  try {
    const { page, limit, preboardingMasterID } = req.body;
    const companyScope = getPreboardingCompanyScope(req.userDetails);
    if (!companyScope) {
      return res.status(403).json({ msg: 'Authorization Denied!' });
    }

    const companyID = await PreboardingMaster.findOne({
      where: {
        preboardingMasterID: preboardingMasterID,
        status: 1,
        ...companyScope,
      },
      attributes: ['companyMasterID'],
    });

    if (!companyID)
      return res
        .status(200)
        .json({ status: 401, message: 'Preboarding Form not found!' });

    const paginationQuery = {};
    if (page && limit) {
      paginationQuery.offset = (page - 1) * limit;
      paginationQuery.limit = limit;
    }

    const preboardingMaster =
      await PreboardingFormCustomize.findAndCountAll({
        raw: true,
        where: {
          preboardingMasterID: preboardingMasterID,
          status: 1,
        },
        ...paginationQuery,
        order: [['sortingindex', 'ASC']],
      });

    const designation = await Designation.findAll({
      where: {
        companyMasterID: companyID.companyMasterID,
        status: 1,
      },
      order: [['designationName', 'ASC']],
    });

    const branch = await BranchMaster.findAll({
      where: {
        companyMasterID: companyID.companyMasterID,
        status: 1,
      },
      order: [['branchName', 'ASC']],
    });

    const companyData = await companyMaster.findOne({
      where: {
        companyMasterID: companyID.companyMasterID,
        status: [0, 1],
      },
      attributes: ['companyLogo', 'companyName', 'companyMasterID'],
    });

    res.status(200).json({
      status: 200,
      data: preboardingMaster.rows,
      totalcount: preboardingMaster.count,
      designation: designation,
      companyData: companyData,
      branch: branch,
    });
  } catch (err) {
    next(err);
  }
};

exports.getPreboardingFormCustomizeByCompanyBySecretKey = async (
  req,
  res,
  next
) => {
  try {
    const { page, limit, secretKey, jobApplicationID } = req.body || {};
    if (!isValidPublicPreboardingRequest(secretKey, jobApplicationID)) {
      return res
        .status(400)
        .json({ status: 400, message: 'Invalid preboarding link.' });
    }

    const publicApplication = await resolvePublicPreboardingApplication({
      secretKey,
      jobApplicationID,
    });
    if (!publicApplication) {
      return res.status(200).json({
        status: 401,
        message: 'Preboarding Form not found or invalid.',
      });
    }

    const paginationQuery = {};
    if (page && limit) {
      paginationQuery.offset = (page - 1) * limit;
      paginationQuery.limit = limit;
    }

    const preboardingMaster =
      await PreboardingFormCustomize.findAndCountAll({
        raw: true,
        attributes: [
          'preboardingFormCustomizeID',
          'fieldLabel',
          'inputType',
          'value',
          'mousehovermessage',
          'isRequired',
        ],
        where: {
          preboardingMasterID:
            publicApplication.preboardingMaster.preboardingMasterID,
          status: 1,
        },
        ...paginationQuery,
        order: [['sortingindex', 'ASC']],
      });

    const companyData = await companyMaster.findOne({
      where: {
        companyMasterID: publicApplication.jobPosting.companyMasterID,
        status: [0, 1],
      },
      attributes: ['companyLogo', 'companyName', 'companyMasterID'],
    });
    if (!companyData) {
      return res.status(200).json({
        status: 401,
        message: 'Preboarding Form not found or invalid.',
      });
    }

    return res.status(200).json({
      status: 200,
      data: preboardingMaster.rows.map((field) => ({
        preboardingFormCustomizeID: field.preboardingFormCustomizeID,
        fieldLabel: field.fieldLabel,
        inputType: field.inputType,
        value: field.value,
        mousehovermessage: field.mousehovermessage,
        isRequired: field.isRequired,
      })),
      totalcount: preboardingMaster.count,
      designation: [
        {
          designationId: publicApplication.designation.designationId,
          designationName: publicApplication.designation.designationName,
        },
      ],
      companyData: {
        companyLogo: companyData.companyLogo,
        companyName: companyData.companyName,
        companyMasterID: companyData.companyMasterID,
      },
      branch: [
        {
          branchMasterID: publicApplication.branch.branchMasterID,
          branchName: publicApplication.branch.branchName,
        },
      ],
    });
  } catch (err) {
    next(err);
  }
};
