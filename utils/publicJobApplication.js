const moment = require('moment');

function isPublicJobPostingOpen(jobPosting, today = moment()) {
  if (!jobPosting || Number(jobPosting.status) !== 1) return false;
  if (!jobPosting.lastApplicableDate) return true;

  const deadline = moment(jobPosting.lastApplicableDate, 'YYYY-MM-DD', true);
  return (
    deadline.isValid() &&
    !deadline.isBefore(moment(today).startOf('day'), 'day')
  );
}

function buildPublicJobApplicationData(
  candidateData,
  jobPosting,
  resumeAttachment
) {
  return {
    ...candidateData,
    companyMasterID: jobPosting.companyMasterID,
    branchMasterID: jobPosting.branchMasterID,
    departmentId: jobPosting.departmentId,
    designationId: jobPosting.designationId,
    jobPostingID: jobPosting.jobPostingID,
    resumeAttachment,
  };
}

module.exports = {
  isPublicJobPostingOpen,
  buildPublicJobApplicationData,
};
