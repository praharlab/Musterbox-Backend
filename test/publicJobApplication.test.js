const test = require('node:test');
const assert = require('node:assert/strict');
const {
  isPublicJobPostingOpen,
  buildPublicJobApplicationData,
} = require('../utils/publicJobApplication');

test('public applications only accept active postings before their deadline', () => {
  assert.equal(
    isPublicJobPostingOpen(
      { status: 1, lastApplicableDate: '2026-12-04' },
      '2026-12-04'
    ),
    true
  );
  assert.equal(
    isPublicJobPostingOpen(
      { status: 1, lastApplicableDate: '2026-12-03' },
      '2026-12-04'
    ),
    false
  );
  assert.equal(
    isPublicJobPostingOpen(
      { status: 0, lastApplicableDate: '2026-12-10' },
      '2026-12-04'
    ),
    false
  );
  assert.equal(
    isPublicJobPostingOpen(
      { status: 1, lastApplicableDate: null },
      '2026-12-04'
    ),
    true
  );
});

test('application tenant and posting IDs always come from the posting', () => {
  const application = buildPublicJobApplicationData(
    {
      firstName: 'Candidate',
      companyMasterID: 901,
      branchMasterID: 902,
      departmentId: 903,
      designationId: 904,
      jobPostingID: 905,
    },
    {
      jobPostingID: 5,
      companyMasterID: 10,
      branchMasterID: 20,
      departmentId: 30,
      designationId: 40,
    },
    'uploads/job/resume.pdf'
  );

  assert.deepEqual(application, {
    firstName: 'Candidate',
    companyMasterID: 10,
    branchMasterID: 20,
    departmentId: 30,
    designationId: 40,
    jobPostingID: 5,
    resumeAttachment: 'uploads/job/resume.pdf',
  });
});
