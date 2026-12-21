const PreboardingCustomizeFieldValue = require('../models/preboardingformcustomizevalue');
const PreboardingFormCustomize = require('../models/preboardingformcustomize');
const Preboarding = require('../models/preboarding');
const { getPreboardingTenantWhere } = require('../utils/preboardingAccess');

exports.getPreboardingIDCustomizeFieldValueById = async (req, res, next) => {
  try {
    const preboardingWhere = getPreboardingTenantWhere(
      req.userDetails,
      req.params.id
    );
    if (
      !preboardingWhere ||
      !(await Preboarding.findOne({
        where: preboardingWhere,
        attributes: ['preboardingID'],
      }))
    ) {
      return res.status(403).json({ msg: 'Authorization Denied!' });
    }

    const get_one_data = await PreboardingCustomizeFieldValue.findAll({
      where: {
        preboardingID: req.params.id,
      },
      include: [{ model: PreboardingFormCustomize }],
    });

    return res.status(200).json({ status: 200, data: get_one_data });
  } catch (err) {
    next(err);
  }
};
