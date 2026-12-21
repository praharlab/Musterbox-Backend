# Incoming foreign-key audit

Source: `D:\Musterbox-schema-only.sql`, parsed offline. No database was accessed.
An omitted `ON DELETE` clause is PostgreSQL `NO ACTION`; an omitted deferrability clause is `NOT DEFERRABLE`.

## Registration tables (exact physical names)

- `public.companyMasters`
- `public.companySubscriptions`
- `public.biometric_integrations`
- `public.roleMasters`
- `public.rolePermissions`
- `public.userMasters`
- `public.userRoles`
- `public.branchMasters`
- `public.employeeBranches`
- `public.departments`
- `public.employeeDepartments`
- `public.designations`
- `public.employeeDesignations`
- `public.employeeJoiningDetails`
- `public.shifts`
- `public.shiftTimes`
- `public.employeeShifts`
- `public.hrSalaryFields`
- `public.hrLeaveTypes`
- `public.incentivetypes`
- `public.tasks_stages`

**Incoming FK constraints:** 588. **Column-pair rows:** 588. Composite constraints, if present, are represented once per corresponding column pair.

## Incoming constraints grouped by parent table

### `public.companyMasters` (115 constraints; 115 column pairs)

| Child table | Child column | Parent table | Parent column | ON DELETE | Child column nullable? | Deferrability | Constraint |
|---|---|---|---|---|---|---|---|
| `public.ESICSetups` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `ESICSetups_companyMasterID_fkey` |
| `public.Ndacategories` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `Ndacategories_companyMasterID_fkey` |
| `public.NotificationPolicies` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `NotificationPolicies_companyMasterID_fkey` |
| `public.OverTimeCalculations` | `CompanyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `OverTimeCalculations_CompanyMasterID_fkey` |
| `public.OverTimePolicies` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `OverTimePolicies_companyMasterID_fkey` |
| `public.PFSetups` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `PFSetups_companyMasterID_fkey` |
| `public.advancePayments` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `advancePayments_companyMasterID_fkey` |
| `public.announcements` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `announcements_companyMasterID_fkey` |
| `public.appointmentLetters` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `appointmentLetters_companyMasterID_fkey` |
| `public.assetCategories` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `assetCategories_companyMasterID_fkey` |
| `public.assetMasters` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `assetMasters_companyMasterID_fkey` |
| `public.attendanceBonusPolicies` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `attendanceBonusPolicies_companyMasterID_fkey` |
| `public.attendanceCorrectionReasons` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `attendanceCorrectionReasons_companyMasterID_fkey` |
| `public.attendancePolicies` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `attendancePolicies_companyMasterID_fkey` |
| `public.auditLogs` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `auditLogs_companyMasterID_fkey` |
| `public.authorizationDetails` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `authorizationDetails_companyMasterID_fkey` |
| `public.autoMailSetups` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `autoMailSetups_companyMasterID_fkey` |
| `public.bankStatementFormats` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `bankStatementFormats_companyMasterID_fkey` |
| `public.biometric_integrations` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `biometric_integrations_companyMasterID_fkey` |
| `public.bonusPolicies` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `bonusPolicies_companyMasterID_fkey` |
| `public.branchMasters` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `branchMasters_companyMasterID_fkey` |
| `public.companyLetterFormats` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `companyLetterFormats_companyMasterID_fkey` |
| `public.companyLetterheads` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `companyLetterheads_companyMasterID_fkey` |
| `public.companyNotificationSetups` | `companyMasterId` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `companyNotificationSetups_companyMasterId_fkey` |
| `public.companyProgresses` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `companyProgresses_companyMasterID_fkey` |
| `public.companySubscriptions` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `companySubscriptions_companyMasterID_fkey` |
| `public.companyTrainings` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `companyTrainings_companyMasterID_fkey` |
| `public.companywiseReports` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `companywiseReports_companyMasterID_fkey` |
| `public.contractors` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `contractors_companyMasterID_fkey` |
| `public.customers` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `customers_companyMasterID_fkey` |
| `public.customizeProfiles` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `customizeProfiles_companyMasterID_fkey` |
| `public.datewiseAttendancepolicies` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `datewiseAttendancepolicies_companyMasterID_fkey` |
| `public.departments` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `departments_companyMasterID_fkey` |
| `public.depositcategories` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `depositcategories_companyMasterID_fkey` |
| `public.deposits` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `deposits_companyMasterID_fkey` |
| `public.designations` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `designations_companyMasterID_fkey` |
| `public.discrepancyLetters` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `discrepancyLetters_companyMasterID_fkey` |
| `public.divisions` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `divisions_companyMasterID_fkey` |
| `public.employeeGatepasses` | `companyMasterId` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeGatepasses_companyMasterId_fkey` |
| `public.employeeJoiningRequests` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeJoiningRequests_companyMasterID_fkey` |
| `public.employeeLeavePolicies` | `companyMasterId` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeLeavePolicies_companyMasterId_fkey` |
| `public.employeeNdas` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeNdas_companyMasterID_fkey` |
| `public.employeements` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeements_companyMasterID_fkey` |
| `public.erpAcountMasters` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `erpAcountMasters_companyMasterID_fkey` |
| `public.erpIntegrations` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `erpIntegrations_companyMasterID_fkey` |
| `public.executionStatuses` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `executionStatuses_companyMasterID_fkey` |
| `public.expenseCategories` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `expenseCategories_companyMasterID_fkey` |
| `public.expenseHeads` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `expenseHeads_companyMasterID_fkey` |
| `public.experienceLetters` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `experienceLetters_companyMasterID_fkey` |
| `public.foodAllowancePolicies` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `foodAllowancePolicies_companyMasterID_fkey` |
| `public.formAuthorizationDetails` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `formAuthorizationDetails_companyMasterID_fkey` |
| `public.gatePasses` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `gatePasses_companyMasterID_fkey` |
| `public.goalMasters` | `companyMasterId` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `goalMasters_companyMasterId_fkey` |
| `public.goalSettings` | `companyMasterId` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `goalSettings_companyMasterId_fkey` |
| `public.gradeStructures` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `gradeStructures_companyMasterID_fkey` |
| `public.holidayPolicies` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `holidayPolicies_companyMasterID_fkey` |
| `public.hrLeaveTypes` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `hrLeaveTypes_companyMasterID_fkey` |
| `public.hrSalaryFields` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `hrSalaryFields_companyMasterID_fkey` |
| `public.incentivetypes` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `incentivetypes_companyMasterID_fkey` |
| `public.incrementLetters` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `incrementLetters_companyMasterID_fkey` |
| `public.jobApplications` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `jobApplications_companyMasterID_fkey` |
| `public.jobPostings` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `jobPostings_companyMasterID_fkey` |
| `public.jobRoleClassifications` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `jobRoleClassifications_companyMasterID_fkey` |
| `public.joiningDocumentTypes` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `joiningDocumentTypes_companyMasterID_fkey` |
| `public.joiningLetters` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `joiningLetters_companyMasterID_fkey` |
| `public.lateEarlyPolicies` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `lateEarlyPolicies_companyMasterID_fkey` |
| `public.letterHeadSetups` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `letterHeadSetups_companyMasterID_fkey` |
| `public.letterTemplateEditors` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `letterTemplateEditors_companyMasterID_fkey` |
| `public.loanMasters` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `loanMasters_companyMasterID_fkey` |
| `public.mailConfigurations` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `mailConfigurations_companyMasterID_fkey` |
| `public.mailTemplateEditors` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `mailTemplateEditors_companyMasterID_fkey` |
| `public.meetingPlaces` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `meetingPlaces_companyMasterID_fkey` |
| `public.minWagesMasters` | `companyMasterId` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `minWagesMasters_companyMasterId_fkey` |
| `public.monthlySkillsetsforms` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `monthlySkillsetsforms_companyMasterID_fkey` |
| `public.offerLetters` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `offerLetters_companyMasterID_fkey` |
| `public.officeExpenseCategories` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `officeExpenseCategories_companyMasterID_fkey` |
| `public.otherPaymentDetails` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `otherPaymentDetails_companyMasterID_fkey` |
| `public.penalties` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `penalties_companyMasterID_fkey` |
| `public.performanceReviews` | `companyMasterId` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `performanceReviews_companyMasterId_fkey` |
| `public.pmsPolicies` | `companyMasterId` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `pmsPolicies_companyMasterId_fkey` |
| `public.policyDocuments` | `companyMasterId` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `policyDocuments_companyMasterId_fkey` |
| `public.preboardingFormCustomizes` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `preboardingFormCustomizes_companyMasterID_fkey` |
| `public.preboardingMasters` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `preboardingMasters_companyMasterID_fkey` |
| `public.preboardings` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `preboardings_companyMasterID_fkey` |
| `public.probationPolicies` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `probationPolicies_companyMasterID_fkey` |
| `public.products` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `products_companyMasterID_fkey` |
| `public.professionalTaxSetups` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `professionalTaxSetups_companyMasterID_fkey` |
| `public.projects` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `projects_companyMasterID_fkey` |
| `public.resignProcesses` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `resignProcesses_companyMasterID_fkey` |
| `public.reviewForms` | `companyMasterId` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `reviewForms_companyMasterId_fkey` |
| `public.roleMasters` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `roleMasters_companyMasterID_fkey` |
| `public.salaryPolicies` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `salaryPolicies_companyMasterID_fkey` |
| `public.salaryRegisterFormats` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `salaryRegisterFormats_companyMasterID_fkey` |
| `public.shifts` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `shifts_companyMasterID_fkey` |
| `public.shortLeaves` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `shortLeaves_companyMasterID_fkey` |
| `public.sites` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `sites_companyMasterID_fkey` |
| `public.skillSets` | `companyMasterId` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `skillSets_companyMasterId_fkey` |
| `public.skillsetsforms` | `companyMasterId` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `skillsetsforms_companyMasterId_fkey` |
| `public.tasks_stages` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `tasks_stages_companyMasterID_fkey` |
| `public.terminationLetters` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `terminationLetters_companyMasterID_fkey` |
| `public.ticketCategories` | `companyMasterId` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `ticketCategories_companyMasterId_fkey` |
| `public.userInboxes` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `userInboxes_companyMasterID_fkey` |
| `public.userLeaves` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `userLeaves_companyMasterID_fkey` |
| `public.userLogs` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `userLogs_companyMasterID_fkey` |
| `public.userMasters` | `companyMasterId` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `userMasters_companyMasterId_fkey` |
| `public.userTrackings` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `userTrackings_companyMasterID_fkey` |
| `public.visitFormCustomizes` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `visitFormCustomizes_companyMasterID_fkey` |
| `public.visitPurposes` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `visitPurposes_companyMasterID_fkey` |
| `public.visitReportCustomizes` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `visitReportCustomizes_companyMasterID_fkey` |
| `public.visitReportMasters` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `visitReportMasters_companyMasterID_fkey` |
| `public.visitors` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `visitors_companyMasterID_fkey` |
| `public.visits` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `visits_companyMasterID_fkey` |
| `public.weekOffPolicies` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `weekOffPolicies_companyMasterID_fkey` |
| `public.workingAreas` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `workingAreas_companyMasterID_fkey` |
| `public.workingLocations` | `companyMasterID` | `public.companyMasters` | `companyMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `workingLocations_companyMasterID_fkey` |

### `public.companySubscriptions` (0 constraints; 0 column pairs)

| Child table | Child column | Parent table | Parent column | ON DELETE | Child column nullable? | Deferrability | Constraint |
|---|---|---|---|---|---|---|---|

### `public.biometric_integrations` (0 constraints; 0 column pairs)

| Child table | Child column | Parent table | Parent column | ON DELETE | Child column nullable? | Deferrability | Constraint |
|---|---|---|---|---|---|---|---|

### `public.roleMasters` (4 constraints; 4 column pairs)

| Child table | Child column | Parent table | Parent column | ON DELETE | Child column nullable? | Deferrability | Constraint |
|---|---|---|---|---|---|---|---|
| `public.roleMasterBranchWises` | `roleMasterID` | `public.roleMasters` | `roleMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `roleMasterBranchWises_roleMasterID_fkey` |
| `public.rolePermissions` | `roleMasterID` | `public.roleMasters` | `roleMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `rolePermissions_roleMasterID_fkey` |
| `public.userRightsMasters` | `roleMasterID` | `public.roleMasters` | `roleMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `userRightsMasters_roleMasterID_fkey` |
| `public.userRoles` | `roleMasterID` | `public.roleMasters` | `roleMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `userRoles_roleMasterID_fkey` |

### `public.rolePermissions` (0 constraints; 0 column pairs)

| Child table | Child column | Parent table | Parent column | ON DELETE | Child column nullable? | Deferrability | Constraint |
|---|---|---|---|---|---|---|---|

### `public.userMasters` (407 constraints; 407 column pairs)

| Child table | Child column | Parent table | Parent column | ON DELETE | Child column nullable? | Deferrability | Constraint |
|---|---|---|---|---|---|---|---|
| `public.AuthorizationRequests` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `AuthorizationRequests_createBy_fkey` |
| `public.OverTimeCalculationMains` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `OverTimeCalculationMains_userMasterID_fkey` |
| `public.OverTimeCalculations` | `UserMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `OverTimeCalculations_UserMasterID_fkey` |
| `public.ToursMasters` | `UserMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `ToursMasters_UserMasterID_fkey` |
| `public.ToursMasters` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `ToursMasters_createBy_fkey` |
| `public.ToursMasters` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `ToursMasters_updateBy_fkey` |
| `public.TrackingKMs` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `TrackingKMs_userMasterID_fkey` |
| `public.TrackingOutageCategories` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `TrackingOutageCategories_createBy_fkey` |
| `public.TrackingOutageCategories` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `TrackingOutageCategories_updateBy_fkey` |
| `public.Trackings` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `Trackings_userMasterID_fkey` |
| `public.advancePayments` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `advancePayments_createBy_fkey` |
| `public.advancePayments` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `advancePayments_updateBy_fkey` |
| `public.advancePayments` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `advancePayments_userMasterID_fkey` |
| `public.aiBiometrics` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `aiBiometrics_userMasterID_fkey` |
| `public.allocateOfficeExpenseRights` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `allocateOfficeExpenseRights_createBy_fkey` |
| `public.allocateOfficeExpenseRights` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `allocateOfficeExpenseRights_updateBy_fkey` |
| `public.allocateOfficeExpenseRights` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `allocateOfficeExpenseRights_userMasterID_fkey` |
| `public.anonymousFeedbacks` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `anonymousFeedbacks_userMasterID_fkey` |
| `public.approvedLeaveAuthorizations` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `approvedLeaveAuthorizations_createBy_fkey` |
| `public.approvedLeaveAuthorizations` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `approvedLeaveAuthorizations_updateBy_fkey` |
| `public.assignAssetToEmployees` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `assignAssetToEmployees_userMasterID_fkey` |
| `public.attedanceCorrections` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `attedanceCorrections_userMasterID_fkey` |
| `public.attendanceCorrectionAuthorizations` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `attendanceCorrectionAuthorizations_createBy_fkey` |
| `public.attendanceCorrectionAuthorizations` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `attendanceCorrectionAuthorizations_deleteBy_fkey` |
| `public.attendanceCorrectionAuthorizations` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `attendanceCorrectionAuthorizations_updateBy_fkey` |
| `public.attendanceCorrectionAuthorizations` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `attendanceCorrectionAuthorizations_userMasterID_fkey` |
| `public.attendanceCorrectionReasons` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `attendanceCorrectionReasons_createBy_fkey` |
| `public.attendanceCorrectionReasons` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `attendanceCorrectionReasons_deleteBy_fkey` |
| `public.attendanceCorrectionReasons` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `attendanceCorrectionReasons_updateBy_fkey` |
| `public.attendanceCorrectionRequests` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `attendanceCorrectionRequests_createBy_fkey` |
| `public.attendanceCorrectionRequests` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `attendanceCorrectionRequests_deleteBy_fkey` |
| `public.attendanceCorrectionRequests` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `attendanceCorrectionRequests_updateBy_fkey` |
| `public.attendanceCorrectionRequests` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `attendanceCorrectionRequests_userMasterID_fkey` |
| `public.attendancePolicies` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `attendancePolicies_createBy_fkey` |
| `public.attendancePolicies` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `attendancePolicies_updateBy_fkey` |
| `public.attendanceTransactions` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `attendanceTransactions_userMasterID_fkey` |
| `public.attendancelogs` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `attendancelogs_userMasterID_fkey` |
| `public.authorizationDetails` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `authorizationDetails_createBy_fkey` |
| `public.authorizationDetails` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `authorizationDetails_updateBy_fkey` |
| `public.authorizationDetails` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `authorizationDetails_userMasterID_fkey` |
| `public.bonusPolicies` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `bonusPolicies_createBy_fkey` |
| `public.bonusPolicies` | `deleteBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `bonusPolicies_deleteBy_fkey` |
| `public.bonusPolicies` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `bonusPolicies_updateBy_fkey` |
| `public.callFollowups` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `callFollowups_userMasterID_fkey` |
| `public.canteenLogs` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `canteenLogs_userMasterID_fkey` |
| `public.coffMasters` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `coffMasters_createBy_fkey` |
| `public.coffMasters` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `coffMasters_userMasterID_fkey` |
| `public.companyDocuments` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `companyDocuments_userMasterID_fkey` |
| `public.companyMasters` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `companyMasters_createBy_fkey` |
| `public.companyMasters` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `companyMasters_updateBy_fkey` |
| `public.companyNotificationSetups` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `companyNotificationSetups_createBy_fkey` |
| `public.companyNotificationSetups` | `deleteBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `companyNotificationSetups_deleteBy_fkey` |
| `public.companyNotificationSetups` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `companyNotificationSetups_updateBy_fkey` |
| `public.companyProgresses` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `companyProgresses_createBy_fkey` |
| `public.companyTrainings` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `companyTrainings_createBy_fkey` |
| `public.companyTrainings` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `companyTrainings_updateBy_fkey` |
| `public.compensatoryOffAuthorizations` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `compensatoryOffAuthorizations_deleteBy_fkey` |
| `public.compensatoryOffAuthorizations` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `compensatoryOffAuthorizations_updateBy_fkey` |
| `public.compensatoryOffAuthorizations` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `compensatoryOffAuthorizations_userMasterID_fkey` |
| `public.dailyTasks` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `dailyTasks_userMasterID_fkey` |
| `public.datewiseAttendancepolicies` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `datewiseAttendancepolicies_createBy_fkey` |
| `public.datewiseAttendancepolicies` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `datewiseAttendancepolicies_updateBy_fkey` |
| `public.datewiseAttendancepolicies` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `datewiseAttendancepolicies_userMasterID_fkey` |
| `public.dealerSubscriptions` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `dealerSubscriptions_userMasterID_fkey` |
| `public.departments` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `departments_createBy_fkey` |
| `public.departments` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `departments_updateBy_fkey` |
| `public.deposits` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `deposits_userMasterID_fkey` |
| `public.divisions` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `divisions_createBy_fkey` |
| `public.divisions` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `divisions_deleteBy_fkey` |
| `public.divisions` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `divisions_updateBy_fkey` |
| `public.empLeavePolicies` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `empLeavePolicies_updateBy_fkey` |
| `public.empLeavePolicies` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `empLeavePolicies_userMasterID_fkey` |
| `public.empLetterHeads` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `empLetterHeads_userMasterID_fkey` |
| `public.empNCSLDeductions` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `empNCSLDeductions_createBy_fkey` |
| `public.empNCSLDeductions` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `empNCSLDeductions_updateBy_fkey` |
| `public.empNCSLDeductions` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `empNCSLDeductions_userMasterID_fkey` |
| `public.employeeAccidents` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeAccidents_userMasterID_fkey` |
| `public.employeeAttendanceBonusPolicies` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeAttendanceBonusPolicies_createBy_fkey` |
| `public.employeeAttendanceBonusPolicies` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `employeeAttendanceBonusPolicies_deleteBy_fkey` |
| `public.employeeAttendanceBonusPolicies` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeAttendanceBonusPolicies_updateBy_fkey` |
| `public.employeeAttendanceBonusPolicies` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeAttendanceBonusPolicies_userMasterID_fkey` |
| `public.employeeAttendancePolicies` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | Yes | NOT DEFERRABLE (default) | `employeeAttendancePolicies_createBy_fkey` |
| `public.employeeAttendancePolicies` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeAttendancePolicies_updateBy_fkey` |
| `public.employeeAttendancePolicies` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeAttendancePolicies_userMasterID_fkey` |
| `public.employeeBonusPolicies` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `employeeBonusPolicies_createBy_fkey` |
| `public.employeeBonusPolicies` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `employeeBonusPolicies_deleteBy_fkey` |
| `public.employeeBonusPolicies` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `employeeBonusPolicies_updateBy_fkey` |
| `public.employeeBonusPolicies` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeBonusPolicies_userMasterID_fkey` |
| `public.employeeBonus` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `employeeBonus_createBy_fkey` |
| `public.employeeBonus` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `employeeBonus_updateBy_fkey` |
| `public.employeeBonus` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeBonus_userMasterID_fkey` |
| `public.employeeBranches` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeBranches_createBy_fkey` |
| `public.employeeBranches` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeBranches_updateBy_fkey` |
| `public.employeeBranches` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeBranches_userMasterID_fkey` |
| `public.employeeDeclarations` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeDeclarations_userMasterID_fkey` |
| `public.employeeDepartments` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeDepartments_createBy_fkey` |
| `public.employeeDepartments` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeDepartments_updateBy_fkey` |
| `public.employeeDepartments` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeDepartments_userMasterID_fkey` |
| `public.employeeDesignations` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeDesignations_createBy_fkey` |
| `public.employeeDesignations` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeDesignations_updateBy_fkey` |
| `public.employeeDesignations` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeDesignations_userMasterID_fkey` |
| `public.employeeDigitalSignatures` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeDigitalSignatures_userMasterID_fkey` |
| `public.employeeDiscrepancyLetters` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeDiscrepancyLetters_userMasterID_fkey` |
| `public.employeeDivisions` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `employeeDivisions_createBy_fkey` |
| `public.employeeDivisions` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `employeeDivisions_deleteBy_fkey` |
| `public.employeeDivisions` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `employeeDivisions_updateBy_fkey` |
| `public.employeeDivisions` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeDivisions_userMasterID_fkey` |
| `public.employeeEmployeements` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeEmployeements_userMasterID_fkey` |
| `public.employeeFoodAllowancePolicies` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `employeeFoodAllowancePolicies_createBy_fkey` |
| `public.employeeFoodAllowancePolicies` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `employeeFoodAllowancePolicies_deleteBy_fkey` |
| `public.employeeFoodAllowancePolicies` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `employeeFoodAllowancePolicies_updateBy_fkey` |
| `public.employeeFoodAllowancePolicies` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeFoodAllowancePolicies_userMasterID_fkey` |
| `public.employeeGatepassCheckInOuts` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeGatepassCheckInOuts_createBy_fkey` |
| `public.employeeGatepassCheckInOuts` | `deleteBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeGatepassCheckInOuts_deleteBy_fkey` |
| `public.employeeGatepassCheckInOuts` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeGatepassCheckInOuts_updateBy_fkey` |
| `public.employeeGatepasses` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeGatepasses_createBy_fkey` |
| `public.employeeGatepasses` | `deleteBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeGatepasses_deleteBy_fkey` |
| `public.employeeGatepasses` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeGatepasses_updateBy_fkey` |
| `public.employeeGatepasses` | `userMasterId` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeGatepasses_userMasterId_fkey` |
| `public.employeeGoalReviewFeedbacks` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeGoalReviewFeedbacks_createBy_fkey` |
| `public.employeeGoalReviewFeedbacks` | `deleteBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeGoalReviewFeedbacks_deleteBy_fkey` |
| `public.employeeGoalReviewFeedbacks` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeGoalReviewFeedbacks_updateBy_fkey` |
| `public.employeeGoalReviewers` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeGoalReviewers_createBy_fkey` |
| `public.employeeGoalReviewers` | `deleteBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeGoalReviewers_deleteBy_fkey` |
| `public.employeeGoalReviewers` | `reviewerId` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeGoalReviewers_reviewerId_fkey` |
| `public.employeeGoalReviewers` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeGoalReviewers_updateBy_fkey` |
| `public.employeeGoalReviews` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeGoalReviews_createBy_fkey` |
| `public.employeeGoalReviews` | `deleteBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeGoalReviews_deleteBy_fkey` |
| `public.employeeGoalReviews` | `reviewerId` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeGoalReviews_reviewerId_fkey` |
| `public.employeeGoalReviews` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeGoalReviews_updateBy_fkey` |
| `public.employeeGoalUpdates` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeGoalUpdates_createBy_fkey` |
| `public.employeeGoalUpdates` | `deleteBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeGoalUpdates_deleteBy_fkey` |
| `public.employeeGoalUpdates` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeGoalUpdates_updateBy_fkey` |
| `public.employeeGoals` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeGoals_createBy_fkey` |
| `public.employeeGoals` | `deleteBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeGoals_deleteBy_fkey` |
| `public.employeeGoals` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeGoals_updateBy_fkey` |
| `public.employeeGoals` | `userMasterId` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeGoals_userMasterId_fkey` |
| `public.employeeHolidayPolicies` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeHolidayPolicies_userMasterID_fkey` |
| `public.employeeJoiningDetailsChanges` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeJoiningDetailsChanges_userMasterID_fkey` |
| `public.employeeJoiningDetails` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeJoiningDetails_userMasterID_fkey` |
| `public.employeeJoiningRequests` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeJoiningRequests_userMasterID_fkey` |
| `public.employeeLateEarlyPolicies` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeLateEarlyPolicies_createBy_fkey` |
| `public.employeeLateEarlyPolicies` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeLateEarlyPolicies_updateBy_fkey` |
| `public.employeeLateEarlyPolicies` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeLateEarlyPolicies_userMasterID_fkey` |
| `public.employeeLeavePolicies` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `employeeLeavePolicies_createBy_fkey` |
| `public.employeeLeavePolicies` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `employeeLeavePolicies_deleteBy_fkey` |
| `public.employeeLeavePolicies` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `employeeLeavePolicies_updateBy_fkey` |
| `public.employeeNdas` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeNdas_userMasterID_fkey` |
| `public.employeePayments` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `employeePayments_createBy_fkey` |
| `public.employeePayments` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `employeePayments_updateBy_fkey` |
| `public.employeePenalties` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeePenalties_createBy_fkey` |
| `public.employeePenalties` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeePenalties_userMasterID_fkey` |
| `public.employeePerformanceReviews` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeePerformanceReviews_createBy_fkey` |
| `public.employeePerformanceReviews` | `deleteBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeePerformanceReviews_deleteBy_fkey` |
| `public.employeePerformanceReviews` | `revieweeId` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeePerformanceReviews_revieweeId_fkey` |
| `public.employeePerformanceReviews` | `reviewerId` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeePerformanceReviews_reviewerId_fkey` |
| `public.employeePerformanceReviews` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeePerformanceReviews_updateBy_fkey` |
| `public.employeeProjects` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `employeeProjects_createBy_fkey` |
| `public.employeeProjects` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `employeeProjects_deleteBy_fkey` |
| `public.employeeProjects` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `employeeProjects_updateBy_fkey` |
| `public.employeeProjects` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeProjects_userMasterID_fkey` |
| `public.employeeRentedResidences` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeRentedResidences_userMasterID_fkey` |
| `public.employeeReportTos` | `reportToID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeReportTos_reportToID_fkey` |
| `public.employeeReportTos` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeReportTos_userMasterID_fkey` |
| `public.employeeSalaryPolicies` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeSalaryPolicies_createBy_fkey` |
| `public.employeeSalaryPolicies` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeSalaryPolicies_updateBy_fkey` |
| `public.employeeSalaryPolicies` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeSalaryPolicies_userMasterID_fkey` |
| `public.employeeShifts` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeShifts_createBy_fkey` |
| `public.employeeShifts` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeShifts_updateBy_fkey` |
| `public.employeeShifts` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeShifts_userMasterID_fkey` |
| `public.employeeShortLeavePolicies` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `employeeShortLeavePolicies_createBy_fkey` |
| `public.employeeShortLeavePolicies` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `employeeShortLeavePolicies_deleteBy_fkey` |
| `public.employeeShortLeavePolicies` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `employeeShortLeavePolicies_updateBy_fkey` |
| `public.employeeShortLeavePolicies` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeShortLeavePolicies_userMasterID_fkey` |
| `public.employeeSkillCategories` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `employeeSkillCategories_createBy_fkey` |
| `public.employeeSkillCategories` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `employeeSkillCategories_deleteBy_fkey` |
| `public.employeeSkillCategories` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `employeeSkillCategories_updateBy_fkey` |
| `public.employeeSkillCategories` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeSkillCategories_userMasterID_fkey` |
| `public.employeeTaxRegimes` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeTaxRegimes_userMasterID_fkey` |
| `public.employeeWeekOffs` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeWeekOffs_createBy_fkey` |
| `public.employeeWeekOffs` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeWeekOffs_updateBy_fkey` |
| `public.employeeWeekOffs` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeWeekOffs_userMasterID_fkey` |
| `public.employeeWorkingAreas` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `employeeWorkingAreas_createBy_fkey` |
| `public.employeeWorkingAreas` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `employeeWorkingAreas_deleteBy_fkey` |
| `public.employeeWorkingAreas` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `employeeWorkingAreas_updateBy_fkey` |
| `public.employeeWorkingAreas` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeWorkingAreas_userMasterID_fkey` |
| `public.employeeWorkingLocations` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeWorkingLocations_createBy_fkey` |
| `public.employeeWorkingLocations` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeWorkingLocations_updateBy_fkey` |
| `public.employeeWorkingLocations` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeWorkingLocations_userMasterID_fkey` |
| `public.employeeincentives` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeincentives_userMasterID_fkey` |
| `public.erpAcountMasters` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `erpAcountMasters_userMasterID_fkey` |
| `public.executionStatuses` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `executionStatuses_userMasterID_fkey` |
| `public.expenseAuthorizationDeletes` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `expenseAuthorizationDeletes_createBy_fkey` |
| `public.expenseAuthorizations` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `expenseAuthorizations_createBy_fkey` |
| `public.expenseAuthorizations` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `expenseAuthorizations_userMasterID_fkey` |
| `public.expensePayments` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `expensePayments_userMasterID_fkey` |
| `public.extraDaysAuthorizations` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `extraDaysAuthorizations_createBy_fkey` |
| `public.extraDaysAuthorizations` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `extraDaysAuthorizations_deleteBy_fkey` |
| `public.extraDaysAuthorizations` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `extraDaysAuthorizations_updateBy_fkey` |
| `public.extraDaysAuthorizations` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `extraDaysAuthorizations_userMasterID_fkey` |
| `public.extraDays` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `extraDays_createBy_fkey` |
| `public.extraDays` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `extraDays_deleteBy_fkey` |
| `public.extraDays` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `extraDays_updateBy_fkey` |
| `public.extraDays` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `extraDays_userMasterID_fkey` |
| `public.foodAllowancePolicies` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `foodAllowancePolicies_createBy_fkey` |
| `public.foodAllowancePolicies` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `foodAllowancePolicies_deleteBy_fkey` |
| `public.foodAllowancePolicies` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `foodAllowancePolicies_updateBy_fkey` |
| `public.gatePassAuthorizations` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `gatePassAuthorizations_createBy_fkey` |
| `public.gatePasses` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `gatePasses_userMasterID_fkey` |
| `public.goalMasters` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `goalMasters_createBy_fkey` |
| `public.goalMasters` | `deleteBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `goalMasters_deleteBy_fkey` |
| `public.goalMasters` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `goalMasters_updateBy_fkey` |
| `public.goalSettings` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `goalSettings_createBy_fkey` |
| `public.goalSettings` | `deleteBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `goalSettings_deleteBy_fkey` |
| `public.goalSettings` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `goalSettings_updateBy_fkey` |
| `public.hrLeaveBalances` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `hrLeaveBalances_createBy_fkey` |
| `public.hrLeaveBalances` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `hrLeaveBalances_updateBy_fkey` |
| `public.hrLeaveBalances` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `hrLeaveBalances_userMasterID_fkey` |
| `public.hrLeaveMonthlyTrans` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `hrLeaveMonthlyTrans_userMasterID_fkey` |
| `public.hrSalaryMasters` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `hrSalaryMasters_userMasterID_fkey` |
| `public.hrSalarySlips` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `hrSalarySlips_userMasterID_fkey` |
| `public.hrSalaryTrasactions` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `hrSalaryTrasactions_createBy_fkey` |
| `public.hrSalaryTrasactions` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `hrSalaryTrasactions_userMasterID_fkey` |
| `public.incrementAuthorizations` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `incrementAuthorizations_createBy_fkey` |
| `public.investmentdetails` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `investmentdetails_userMasterID_fkey` |
| `public.jobApplications` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `jobApplications_createBy_fkey` |
| `public.jobApplications` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `jobApplications_updateBy_fkey` |
| `public.joiningDocuments` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `joiningDocuments_userMasterID_fkey` |
| `public.kpiMasters` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `kpiMasters_createBy_fkey` |
| `public.kpiMasters` | `deleteBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `kpiMasters_deleteBy_fkey` |
| `public.kpiMasters` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `kpiMasters_updateBy_fkey` |
| `public.kraMasters` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `kraMasters_createBy_fkey` |
| `public.kraMasters` | `deleteBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `kraMasters_deleteBy_fkey` |
| `public.kraMasters` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `kraMasters_updateBy_fkey` |
| `public.lateEarlyPolicies` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `lateEarlyPolicies_createBy_fkey` |
| `public.lateEarlyPolicies` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `lateEarlyPolicies_deleteBy_fkey` |
| `public.lateEarlyPolicies` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `lateEarlyPolicies_updateBy_fkey` |
| `public.lcegPenalties` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `lcegPenalties_createBy_fkey` |
| `public.lcegPenalties` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `lcegPenalties_updateBy_fkey` |
| `public.lcegPenalties` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `lcegPenalties_userMasterID_fkey` |
| `public.leaveAuthorizations` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `leaveAuthorizations_createBy_fkey` |
| `public.leaveAuthorizations` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `leaveAuthorizations_updateBy_fkey` |
| `public.leaveAuthorizations` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `leaveAuthorizations_userMasterID_fkey` |
| `public.leaveEncashments` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `leaveEncashments_createBy_fkey` |
| `public.leaveEncashments` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `leaveEncashments_updateBy_fkey` |
| `public.leaveEncashments` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `leaveEncashments_userMasterID_fkey` |
| `public.loanMasters` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `loanMasters_userMasterID_fkey` |
| `public.mailTemplateEditors` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `mailTemplateEditors_createBy_fkey` |
| `public.mailTemplateEditors` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `mailTemplateEditors_updateBy_fkey` |
| `public.manualIncomeTaxdeductions` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `manualIncomeTaxdeductions_createBy_fkey` |
| `public.manualIncomeTaxdeductions` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `manualIncomeTaxdeductions_userMasterID_fkey` |
| `public.manualOldAttendances` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `manualOldAttendances_userMasterID_fkey` |
| `public.menuClicks` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `menuClicks_createBy_fkey` |
| `public.menuClicks` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `menuClicks_deleteBy_fkey` |
| `public.menuClicks` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `menuClicks_updateBy_fkey` |
| `public.menuClicks` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `menuClicks_userMasterID_fkey` |
| `public.minWagesMasters` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `minWagesMasters_createBy_fkey` |
| `public.minWagesMasters` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `minWagesMasters_deleteBy_fkey` |
| `public.minWagesMasters` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `minWagesMasters_updateBy_fkey` |
| `public.monthlySkillsetsforms` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `monthlySkillsetsforms_userMasterID_fkey` |
| `public.officeExpenseAdvances` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `officeExpenseAdvances_createBy_fkey` |
| `public.officeExpenseAdvances` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `officeExpenseAdvances_userMasterID_fkey` |
| `public.officeExpenseAuths` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `officeExpenseAuths_createBy_fkey` |
| `public.officeExpenseAuths` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `officeExpenseAuths_userMasterID_fkey` |
| `public.officeExpenses` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `officeExpenses_createBy_fkey` |
| `public.organizationAuthorizations` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `organizationAuthorizations_createBy_fkey` |
| `public.organizationAuthorizations` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `organizationAuthorizations_updateBy_fkey` |
| `public.otherPaymentDetails` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `otherPaymentDetails_userMasterID_fkey` |
| `public.outsideNotifications` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `outsideNotifications_createBy_fkey` |
| `public.outsideNotifications` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `outsideNotifications_deleteBy_fkey` |
| `public.outsideNotifications` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `outsideNotifications_updateBy_fkey` |
| `public.outsideNotifications` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `outsideNotifications_userMasterID_fkey` |
| `public.overtimeAuthorizations` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `overtimeAuthorizations_createBy_fkey` |
| `public.overtimeAuthorizations` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `overtimeAuthorizations_userMasterID_fkey` |
| `public.paySlipGenerators` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `paySlipGenerators_userMasterID_fkey` |
| `public.paySlips` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `paySlips_userMasterID_fkey` |
| `public.performanceReviews` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `performanceReviews_createBy_fkey` |
| `public.performanceReviews` | `deleteBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `performanceReviews_deleteBy_fkey` |
| `public.performanceReviews` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `performanceReviews_updateBy_fkey` |
| `public.pmsPolicies` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `pmsPolicies_createBy_fkey` |
| `public.pmsPolicies` | `deleteBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `pmsPolicies_deleteBy_fkey` |
| `public.pmsPolicies` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `pmsPolicies_updateBy_fkey` |
| `public.preboardingFormCustomizeValues` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `preboardingFormCustomizeValues_createBy_fkey` |
| `public.preboardingFormCustomizeValues` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `preboardingFormCustomizeValues_updateBy_fkey` |
| `public.preboardingFormCustomizes` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `preboardingFormCustomizes_createBy_fkey` |
| `public.preboardingFormCustomizes` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `preboardingFormCustomizes_updateBy_fkey` |
| `public.preboardingMasters` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `preboardingMasters_createBy_fkey` |
| `public.preboardingMasters` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `preboardingMasters_updateBy_fkey` |
| `public.preboardingRequests` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `preboardingRequests_createBy_fkey` |
| `public.preboardingRequests` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `preboardingRequests_updateBy_fkey` |
| `public.preboardingRequests` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `preboardingRequests_userMasterID_fkey` |
| `public.preboardings` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `preboardings_createBy_fkey` |
| `public.preboardings` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `preboardings_updateBy_fkey` |
| `public.previousSalaries` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `previousSalaries_userMasterID_fkey` |
| `public.projects` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `projects_createBy_fkey` |
| `public.projects` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `projects_deleteBy_fkey` |
| `public.projects` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `projects_updateBy_fkey` |
| `public.quartertaxchallans` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `quartertaxchallans_userMasterID_fkey` |
| `public.resignTaskAssigns` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `resignTaskAssigns_userMasterID_fkey` |
| `public.resignTasks` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `resignTasks_userMasterID_fkey` |
| `public.resignationAuthorizations` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `resignationAuthorizations_createBy_fkey` |
| `public.resignations` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `resignations_userMasterID_fkey` |
| `public.reviewFormAnswers` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `reviewFormAnswers_createBy_fkey` |
| `public.reviewFormAnswers` | `deleteBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `reviewFormAnswers_deleteBy_fkey` |
| `public.reviewFormAnswers` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `reviewFormAnswers_updateBy_fkey` |
| `public.reviewFormQuestionCategories` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `reviewFormQuestionCategories_createBy_fkey` |
| `public.reviewFormQuestionCategories` | `deleteBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `reviewFormQuestionCategories_deleteBy_fkey` |
| `public.reviewFormQuestionCategories` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `reviewFormQuestionCategories_updateBy_fkey` |
| `public.reviewFormQuestions` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `reviewFormQuestions_createBy_fkey` |
| `public.reviewFormQuestions` | `deleteBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `reviewFormQuestions_deleteBy_fkey` |
| `public.reviewFormQuestions` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `reviewFormQuestions_updateBy_fkey` |
| `public.reviewForms` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `reviewForms_createBy_fkey` |
| `public.reviewForms` | `deleteBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `reviewForms_deleteBy_fkey` |
| `public.reviewForms` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `reviewForms_updateBy_fkey` |
| `public.salaryIncrements` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `salaryIncrements_userMasterID_fkey` |
| `public.salaryPolicies` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `salaryPolicies_createBy_fkey` |
| `public.salaryPolicies` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `salaryPolicies_updateBy_fkey` |
| `public.sentimentPunchIns` | `userMasterId` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `sentimentPunchIns_userMasterId_fkey` |
| `public.serviceCharges` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `serviceCharges_createBy_fkey` |
| `public.serviceCharges` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `serviceCharges_deleteBy_fkey` |
| `public.serviceCharges` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `serviceCharges_updateBy_fkey` |
| `public.shiftRosters` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `shiftRosters_createBy_fkey` |
| `public.shiftRosters` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `shiftRosters_userMasterID_fkey` |
| `public.shortLeaveAuthorizations` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `shortLeaveAuthorizations_createBy_fkey` |
| `public.shortLeaveAuthorizations` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `shortLeaveAuthorizations_deleteBy_fkey` |
| `public.shortLeaveAuthorizations` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `shortLeaveAuthorizations_updateBy_fkey` |
| `public.shortLeaveAuthorizations` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `shortLeaveAuthorizations_userMasterID_fkey` |
| `public.shortLeaves` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `shortLeaves_createBy_fkey` |
| `public.shortLeaves` | `deleteBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `shortLeaves_deleteBy_fkey` |
| `public.shortLeaves` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `shortLeaves_updateBy_fkey` |
| `public.sites` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `sites_createBy_fkey` |
| `public.sites` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `sites_deleteBy_fkey` |
| `public.sites` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `sites_updateBy_fkey` |
| `public.skipEmpNCSLDeductions` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `skipEmpNCSLDeductions_createBy_fkey` |
| `public.skipEmpNCSLDeductions` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `skipEmpNCSLDeductions_deleteBy_fkey` |
| `public.skipEmpNCSLDeductions` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `skipEmpNCSLDeductions_updateBy_fkey` |
| `public.sn_codes` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `sn_codes_userMasterID_fkey` |
| `public.task_reminders` | `receiverId` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `task_reminders_receiverId_fkey` |
| `public.task_reminders` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `task_reminders_userMasterID_fkey` |
| `public.taxchallanmasters` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `taxchallanmasters_userMasterID_fkey` |
| `public.ticketCategories` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `ticketCategories_createdBy_fkey` |
| `public.ticketCategories` | `defaultAssignee` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `ticketCategories_defaultAssignee_fkey` |
| `public.ticketCategories` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `ticketCategories_deletedBy_fkey` |
| `public.ticketCategories` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `ticketCategories_updatedBy_fkey` |
| `public.ticketSubCategories` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `ticketSubCategories_createdBy_fkey` |
| `public.ticketSubCategories` | `defaultAssignee` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `ticketSubCategories_defaultAssignee_fkey` |
| `public.ticketSubCategories` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `ticketSubCategories_deletedBy_fkey` |
| `public.ticketSubCategories` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `ticketSubCategories_updatedBy_fkey` |
| `public.ticketUpdates` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `ticketUpdates_createBy_fkey` |
| `public.tickets` | `assignee` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `tickets_assignee_fkey` |
| `public.tickets` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `tickets_createBy_fkey` |
| `public.tickets` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `tickets_deleteBy_fkey` |
| `public.tickets` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `tickets_updateBy_fkey` |
| `public.uniformDetails` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `uniformDetails_createBy_fkey` |
| `public.uniformDetails` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `uniformDetails_deleteBy_fkey` |
| `public.uniformDetails` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `uniformDetails_updateBy_fkey` |
| `public.uniformDetails` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `uniformDetails_userMasterID_fkey` |
| `public.userActivities` | `userMasterId` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `userActivities_userMasterId_fkey` |
| `public.userAddresses` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `userAddresses_userMasterID_fkey` |
| `public.userAnnouncements` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `userAnnouncements_userMasterID_fkey` |
| `public.userChats` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `userChats_userMasterID_fkey` |
| `public.userChecklists` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `userChecklists_userMasterID_fkey` |
| `public.userDocuments` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `userDocuments_userMasterID_fkey` |
| `public.userEducations` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `userEducations_userMasterID_fkey` |
| `public.userExpenses` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `userExpenses_userMasterID_fkey` |
| `public.userExperiences` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `userExperiences_userMasterID_fkey` |
| `public.userFamilies` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `userFamilies_userMasterID_fkey` |
| `public.userIPs` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `userIPs_userMasterID_fkey` |
| `public.userInboxes` | `assignedBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `userInboxes_assignedBy_fkey` |
| `public.userInboxes` | `assignedTo` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `userInboxes_assignedTo_fkey` |
| `public.userIncrementLetters` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `userIncrementLetters_userMasterID_fkey` |
| `public.userLeaveLapses` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `userLeaveLapses_createBy_fkey` |
| `public.userLeaveLapses` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `userLeaveLapses_updateBy_fkey` |
| `public.userLeaveLapses` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `userLeaveLapses_userMasterID_fkey` |
| `public.userLeaveTransactions` | `createBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `userLeaveTransactions_createBy_fkey` |
| `public.userLeaveTransactions` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `userLeaveTransactions_updateBy_fkey` |
| `public.userLeaves` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `userLeaves_createBy_fkey` |
| `public.userLeaves` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `userLeaves_updateBy_fkey` |
| `public.userLeaves` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `userLeaves_userMasterID_fkey` |
| `public.userLetters` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `userLetters_userMasterID_fkey` |
| `public.userLogs` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `userLogs_userMasterID_fkey` |
| `public.userMasters` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `userMasters_createBy_fkey` |
| `public.userMasters` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `userMasters_updateBy_fkey` |
| `public.userOverTimePolicyAssigns` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `userOverTimePolicyAssigns_userMasterID_fkey` |
| `public.userRightsMasters` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `userRightsMasters_userMasterID_fkey` |
| `public.userRoles` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `userRoles_createBy_fkey` |
| `public.userRoles` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `userRoles_userMasterID_fkey` |
| `public.userShortLeaves` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `userShortLeaves_createBy_fkey` |
| `public.userShortLeaves` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `userShortLeaves_deleteBy_fkey` |
| `public.userShortLeaves` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `userShortLeaves_updateBy_fkey` |
| `public.userShortLeaves` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `userShortLeaves_userMasterID_fkey` |
| `public.userSkills` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `userSkills_createBy_fkey` |
| `public.userSkills` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `userSkills_updateBy_fkey` |
| `public.userSkills` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `userSkills_userMasterID_fkey` |
| `public.userTasks` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `userTasks_createBy_fkey` |
| `public.userTasks` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `userTasks_updateBy_fkey` |
| `public.userTasks` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `userTasks_userMasterID_fkey` |
| `public.userTrackings` | `userMasterID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `userTrackings_userMasterID_fkey` |
| `public.vehicleUsages` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `vehicleUsages_userMasterID_fkey` |
| `public.visits` | `assignID` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `visits_assignID_fkey` |
| `public.weekOffShuffles` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `weekOffShuffles_userMasterID_fkey` |
| `public.weekoffHolidayTrans` | `userMasterID` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `weekoffHolidayTrans_userMasterID_fkey` |
| `public.workingAreas` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `workingAreas_createBy_fkey` |
| `public.workingAreas` | `deleteBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `workingAreas_deleteBy_fkey` |
| `public.workingAreas` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `workingAreas_updateBy_fkey` |
| `public.workingLocations` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `workingLocations_createBy_fkey` |
| `public.workingLocations` | `updateBy` | `public.userMasters` | `userMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `workingLocations_updateBy_fkey` |

### `public.userRoles` (0 constraints; 0 column pairs)

| Child table | Child column | Parent table | Parent column | ON DELETE | Child column nullable? | Deferrability | Constraint |
|---|---|---|---|---|---|---|---|

### `public.branchMasters` (18 constraints; 18 column pairs)

| Child table | Child column | Parent table | Parent column | ON DELETE | Child column nullable? | Deferrability | Constraint |
|---|---|---|---|---|---|---|---|
| `public.allocateOfficeExpenseRights` | `branchMasterID` | `public.branchMasters` | `branchMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `allocateOfficeExpenseRights_branchMasterID_fkey` |
| `public.announcements` | `branchMasterID` | `public.branchMasters` | `branchMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `announcements_branchMasterID_fkey` |
| `public.attedanceCorrections` | `branchID` | `public.branchMasters` | `branchMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `attedanceCorrections_branchID_fkey` |
| `public.attendanceTransactions` | `branchID` | `public.branchMasters` | `branchMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `attendanceTransactions_branchID_fkey` |
| `public.employeeBranches` | `branchID` | `public.branchMasters` | `branchMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeBranches_branchID_fkey` |
| `public.employeeJoiningRequests` | `branchMasterID` | `public.branchMasters` | `branchMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeJoiningRequests_branchMasterID_fkey` |
| `public.hrLeaveMonthlyTrans` | `branchId` | `public.branchMasters` | `branchMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `hrLeaveMonthlyTrans_branchId_fkey` |
| `public.hrSalaryTrasactions` | `branchId` | `public.branchMasters` | `branchMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `hrSalaryTrasactions_branchId_fkey` |
| `public.jobApplications` | `branchMasterID` | `public.branchMasters` | `branchMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `jobApplications_branchMasterID_fkey` |
| `public.jobApplications` | `interViewBranchMasterID` | `public.branchMasters` | `branchMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `jobApplications_interViewBranchMasterID_fkey` |
| `public.jobPostings` | `branchMasterID` | `public.branchMasters` | `branchMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `jobPostings_branchMasterID_fkey` |
| `public.officeExpenseAdvances` | `branchMasterID` | `public.branchMasters` | `branchMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `officeExpenseAdvances_branchMasterID_fkey` |
| `public.officeExpenses` | `branchMasterID` | `public.branchMasters` | `branchMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `officeExpenses_branchMasterID_fkey` |
| `public.organizationAuthorizations` | `branchMasterID` | `public.branchMasters` | `branchMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `organizationAuthorizations_branchMasterID_fkey` |
| `public.preboardings` | `branchMasterID` | `public.branchMasters` | `branchMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `preboardings_branchMasterID_fkey` |
| `public.projects` | `branchMasterID` | `public.branchMasters` | `branchMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `projects_branchMasterID_fkey` |
| `public.roleMasterBranchWises` | `branchMasterID` | `public.branchMasters` | `branchMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `roleMasterBranchWises_branchMasterID_fkey` |
| `public.sites` | `branchMasterID` | `public.branchMasters` | `branchMasterID` | SET NULL | No | NOT DEFERRABLE (default) | `sites_branchMasterID_fkey` |

### `public.employeeBranches` (0 constraints; 0 column pairs)

| Child table | Child column | Parent table | Parent column | ON DELETE | Child column nullable? | Deferrability | Constraint |
|---|---|---|---|---|---|---|---|

### `public.departments` (10 constraints; 10 column pairs)

| Child table | Child column | Parent table | Parent column | ON DELETE | Child column nullable? | Deferrability | Constraint |
|---|---|---|---|---|---|---|---|
| `public.announcements` | `departmentId` | `public.departments` | `departmentId` | SET NULL | No | NOT DEFERRABLE (default) | `announcements_departmentId_fkey` |
| `public.attedanceCorrections` | `departmentID` | `public.departments` | `departmentId` | SET NULL | No | NOT DEFERRABLE (default) | `attedanceCorrections_departmentID_fkey` |
| `public.attendanceTransactions` | `departmentID` | `public.departments` | `departmentId` | SET NULL | No | NOT DEFERRABLE (default) | `attendanceTransactions_departmentID_fkey` |
| `public.employeeDepartments` | `departmentID` | `public.departments` | `departmentId` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeDepartments_departmentID_fkey` |
| `public.employeeJoiningRequests` | `departmentId` | `public.departments` | `departmentId` | SET NULL | No | NOT DEFERRABLE (default) | `employeeJoiningRequests_departmentId_fkey` |
| `public.hrLeaveMonthlyTrans` | `departmentId` | `public.departments` | `departmentId` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `hrLeaveMonthlyTrans_departmentId_fkey` |
| `public.hrSalaryTrasactions` | `departmentId` | `public.departments` | `departmentId` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `hrSalaryTrasactions_departmentId_fkey` |
| `public.jobApplications` | `departmentId` | `public.departments` | `departmentId` | SET NULL | No | NOT DEFERRABLE (default) | `jobApplications_departmentId_fkey` |
| `public.jobPostings` | `departmentId` | `public.departments` | `departmentId` | SET NULL | No | NOT DEFERRABLE (default) | `jobPostings_departmentId_fkey` |
| `public.resignProcesses` | `departmentID` | `public.departments` | `departmentId` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `resignProcesses_departmentID_fkey` |

### `public.employeeDepartments` (0 constraints; 0 column pairs)

| Child table | Child column | Parent table | Parent column | ON DELETE | Child column nullable? | Deferrability | Constraint |
|---|---|---|---|---|---|---|---|

### `public.designations` (13 constraints; 13 column pairs)

| Child table | Child column | Parent table | Parent column | ON DELETE | Child column nullable? | Deferrability | Constraint |
|---|---|---|---|---|---|---|---|
| `public.announcements` | `designationId` | `public.designations` | `designationId` | SET NULL | No | NOT DEFERRABLE (default) | `announcements_designationId_fkey` |
| `public.attedanceCorrections` | `designationID` | `public.designations` | `designationId` | SET NULL | No | NOT DEFERRABLE (default) | `attedanceCorrections_designationID_fkey` |
| `public.attendanceTransactions` | `designationID` | `public.designations` | `designationId` | SET NULL | No | NOT DEFERRABLE (default) | `attendanceTransactions_designationID_fkey` |
| `public.checklists` | `designationId` | `public.designations` | `designationId` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `checklists_designationId_fkey` |
| `public.designationWiseDocuments` | `designationId` | `public.designations` | `designationId` | SET NULL | No | NOT DEFERRABLE (default) | `designationWiseDocuments_designationId_fkey` |
| `public.employeeDesignations` | `designationID` | `public.designations` | `designationId` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `employeeDesignations_designationID_fkey` |
| `public.employeeJoiningRequests` | `designationId` | `public.designations` | `designationId` | SET NULL | No | NOT DEFERRABLE (default) | `employeeJoiningRequests_designationId_fkey` |
| `public.hrLeaveMonthlyTrans` | `designationId` | `public.designations` | `designationId` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `hrLeaveMonthlyTrans_designationId_fkey` |
| `public.hrSalaryTrasactions` | `designationId` | `public.designations` | `designationId` | NO ACTION (default) | No | NOT DEFERRABLE (default) | `hrSalaryTrasactions_designationId_fkey` |
| `public.jobApplications` | `designationId` | `public.designations` | `designationId` | SET NULL | No | NOT DEFERRABLE (default) | `jobApplications_designationId_fkey` |
| `public.jobPostings` | `designationId` | `public.designations` | `designationId` | SET NULL | No | NOT DEFERRABLE (default) | `jobPostings_designationId_fkey` |
| `public.preboardings` | `designationID` | `public.designations` | `designationId` | SET NULL | No | NOT DEFERRABLE (default) | `preboardings_designationID_fkey` |
| `public.skillsetsforms` | `designationID` | `public.designations` | `designationId` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `skillsetsforms_designationID_fkey` |

### `public.employeeDesignations` (0 constraints; 0 column pairs)

| Child table | Child column | Parent table | Parent column | ON DELETE | Child column nullable? | Deferrability | Constraint |
|---|---|---|---|---|---|---|---|

### `public.employeeJoiningDetails` (0 constraints; 0 column pairs)

| Child table | Child column | Parent table | Parent column | ON DELETE | Child column nullable? | Deferrability | Constraint |
|---|---|---|---|---|---|---|---|

### `public.shifts` (6 constraints; 6 column pairs)

| Child table | Child column | Parent table | Parent column | ON DELETE | Child column nullable? | Deferrability | Constraint |
|---|---|---|---|---|---|---|---|
| `public.attedanceCorrections` | `Shift` | `public.shifts` | `shiftID` | SET NULL | No | NOT DEFERRABLE (default) | `attedanceCorrections_Shift_fkey` |
| `public.attendanceTransactions` | `Shift` | `public.shifts` | `shiftID` | SET NULL | No | NOT DEFERRABLE (default) | `attendanceTransactions_Shift_fkey` |
| `public.employeeShifts` | `shiftID` | `public.shifts` | `shiftID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeShifts_shiftID_fkey` |
| `public.foodAllowancePolicyDetails` | `shiftID` | `public.shifts` | `shiftID` | SET NULL | No | NOT DEFERRABLE (default) | `foodAllowancePolicyDetails_shiftID_fkey` |
| `public.shiftRosters` | `shiftID` | `public.shifts` | `shiftID` | SET NULL | No | NOT DEFERRABLE (default) | `shiftRosters_shiftID_fkey` |
| `public.shiftTimes` | `shiftID` | `public.shifts` | `shiftID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `shiftTimes_shiftID_fkey` |

### `public.shiftTimes` (0 constraints; 0 column pairs)

| Child table | Child column | Parent table | Parent column | ON DELETE | Child column nullable? | Deferrability | Constraint |
|---|---|---|---|---|---|---|---|

### `public.employeeShifts` (0 constraints; 0 column pairs)

| Child table | Child column | Parent table | Parent column | ON DELETE | Child column nullable? | Deferrability | Constraint |
|---|---|---|---|---|---|---|---|

### `public.hrSalaryFields` (4 constraints; 4 column pairs)

| Child table | Child column | Parent table | Parent column | ON DELETE | Child column nullable? | Deferrability | Constraint |
|---|---|---|---|---|---|---|---|
| `public.gradeSalaryStructures` | `salaryFieldID` | `public.hrSalaryFields` | `salaryFieldID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `gradeSalaryStructures_salaryFieldID_fkey` |
| `public.hrSalaryFieldChildren` | `salaryFieldsEffect` | `public.hrSalaryFields` | `salaryFieldID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `hrSalaryFieldChildren_salaryFieldsEffect_fkey` |
| `public.otherPaymentDetails` | `salaryFieldID` | `public.hrSalaryFields` | `salaryFieldID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `otherPaymentDetails_salaryFieldID_fkey` |
| `public.paySlipGenerators` | `salaryFieldID` | `public.hrSalaryFields` | `salaryFieldID` | SET NULL | No | NOT DEFERRABLE (default) | `paySlipGenerators_salaryFieldID_fkey` |

### `public.hrLeaveTypes` (8 constraints; 8 column pairs)

| Child table | Child column | Parent table | Parent column | ON DELETE | Child column nullable? | Deferrability | Constraint |
|---|---|---|---|---|---|---|---|
| `public.approvedLeaveAuthorizations` | `LeaveTranId` | `public.hrLeaveTypes` | `LeaveTranId` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `approvedLeaveAuthorizations_LeaveTranId_fkey` |
| `public.coffMasters` | `LeaveTranId` | `public.hrLeaveTypes` | `LeaveTranId` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `coffMasters_LeaveTranId_fkey` |
| `public.hrLeaveBalances` | `LeaveTranId` | `public.hrLeaveTypes` | `LeaveTranId` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `hrLeaveBalances_LeaveTranId_fkey` |
| `public.hrLeaveMonthlyTrans` | `LeaveTranId` | `public.hrLeaveTypes` | `LeaveTranId` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `hrLeaveMonthlyTrans_LeaveTranId_fkey` |
| `public.leaveEncashments` | `LeaveTranId` | `public.hrLeaveTypes` | `LeaveTranId` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `leaveEncashments_LeaveTranId_fkey` |
| `public.userLeaveLapses` | `LeaveTranId` | `public.hrLeaveTypes` | `LeaveTranId` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `userLeaveLapses_LeaveTranId_fkey` |
| `public.userLeaveTransactions` | `LeaveTranId` | `public.hrLeaveTypes` | `LeaveTranId` | SET NULL | No | NOT DEFERRABLE (default) | `userLeaveTransactions_LeaveTranId_fkey` |
| `public.userLeaves` | `LeaveTranId` | `public.hrLeaveTypes` | `LeaveTranId` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `userLeaves_LeaveTranId_fkey` |

### `public.incentivetypes` (1 constraints; 1 column pairs)

| Child table | Child column | Parent table | Parent column | ON DELETE | Child column nullable? | Deferrability | Constraint |
|---|---|---|---|---|---|---|---|
| `public.employeeincentives` | `IncentivetypeID` | `public.incentivetypes` | `IncentivetypeID` | SET NULL | No | NOT DEFERRABLE (default) | `employeeincentives_IncentivetypeID_fkey` |

### `public.tasks_stages` (2 constraints; 2 column pairs)

| Child table | Child column | Parent table | Parent column | ON DELETE | Child column nullable? | Deferrability | Constraint |
|---|---|---|---|---|---|---|---|
| `public.taskremarks` | `tasks_stagesID` | `public.tasks_stages` | `tasks_stagesID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `taskremarks_tasks_stagesID_fkey` |
| `public.userTasks` | `tasks_stagesID` | `public.tasks_stages` | `tasks_stagesID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) | `userTasks_tasks_stagesID_fkey` |

## Required company/user circular relationship

| Child table | Child column | Parent table | Parent column | ON DELETE | Nullable | Deferrability |
|---|---|---|---|---|---|---|
| `public.companyMasters` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) |
| `public.companyMasters` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) |
| `public.userMasters` | `companyMasterId` | `public.companyMasters` | `companyMasterID` | NO ACTION (default) | Yes | NOT DEFERRABLE (default) |
| `public.userMasters` | `createBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) |
| `public.userMasters` | `updateBy` | `public.userMasters` | `userMasterID` | NO ACTION (default) | No | NOT DEFERRABLE (default) |

The company↔user links form a two-table cycle; `userMasters.createBy` and `userMasters.updateBy` are self-references.

## Other self-references and cycles in the directly related FK graph

### Self-referencing constraints

- `public.formMasters`.parentFormMasterID → `public.formMasters`.formMasterID (`formMasters_parentFormMasterID_fkey`)

### Other strongly connected table groups

- Tables: `public.branchMasters`, `public.companyMasters`, `public.departments`, `public.designations`, `public.jobApplications`, `public.jobPostings`, `public.jobRoleClassifications`, `public.offerLetters`, `public.preboardingMasters`, `public.preboardings`, `public.userMasters`
  - `public.branchMasters`.companyMasterID → `public.companyMasters`.companyMasterID (`branchMasters_companyMasterID_fkey`)
  - `public.companyMasters`.createBy → `public.userMasters`.userMasterID (`companyMasters_createBy_fkey`)
  - `public.companyMasters`.updateBy → `public.userMasters`.userMasterID (`companyMasters_updateBy_fkey`)
  - `public.departments`.companyMasterID → `public.companyMasters`.companyMasterID (`departments_companyMasterID_fkey`)
  - `public.departments`.createBy → `public.userMasters`.userMasterID (`departments_createBy_fkey`)
  - `public.departments`.updateBy → `public.userMasters`.userMasterID (`departments_updateBy_fkey`)
  - `public.designations`.companyMasterID → `public.companyMasters`.companyMasterID (`designations_companyMasterID_fkey`)
  - `public.jobApplications`.branchMasterID → `public.branchMasters`.branchMasterID (`jobApplications_branchMasterID_fkey`)
  - `public.jobApplications`.companyMasterID → `public.companyMasters`.companyMasterID (`jobApplications_companyMasterID_fkey`)
  - `public.jobApplications`.createBy → `public.userMasters`.userMasterID (`jobApplications_createBy_fkey`)
  - `public.jobApplications`.departmentId → `public.departments`.departmentId (`jobApplications_departmentId_fkey`)
  - `public.jobApplications`.designationId → `public.designations`.designationId (`jobApplications_designationId_fkey`)
  - `public.jobApplications`.interViewBranchMasterID → `public.branchMasters`.branchMasterID (`jobApplications_interViewBranchMasterID_fkey`)
  - `public.jobApplications`.jobPostingID → `public.jobPostings`.jobPostingID (`jobApplications_jobPostingID_fkey`)
  - `public.jobApplications`.preboardingMasterID → `public.preboardingMasters`.preboardingMasterID (`jobApplications_preboardingMasterID_fkey`)
  - `public.jobApplications`.updateBy → `public.userMasters`.userMasterID (`jobApplications_updateBy_fkey`)
  - `public.jobPostings`.branchMasterID → `public.branchMasters`.branchMasterID (`jobPostings_branchMasterID_fkey`)
  - `public.jobPostings`.companyMasterID → `public.companyMasters`.companyMasterID (`jobPostings_companyMasterID_fkey`)
  - `public.jobPostings`.departmentId → `public.departments`.departmentId (`jobPostings_departmentId_fkey`)
  - `public.jobPostings`.designationId → `public.designations`.designationId (`jobPostings_designationId_fkey`)
  - `public.jobPostings`.jobRoleClassificationID → `public.jobRoleClassifications`.jobRoleClassificationID (`jobPostings_jobRoleClassificationID_fkey`)
  - `public.jobRoleClassifications`.companyMasterID → `public.companyMasters`.companyMasterID (`jobRoleClassifications_companyMasterID_fkey`)
  - `public.offerLetters`.companyMasterID → `public.companyMasters`.companyMasterID (`offerLetters_companyMasterID_fkey`)
  - `public.preboardingMasters`.companyMasterID → `public.companyMasters`.companyMasterID (`preboardingMasters_companyMasterID_fkey`)
  - `public.preboardingMasters`.createBy → `public.userMasters`.userMasterID (`preboardingMasters_createBy_fkey`)
  - `public.preboardingMasters`.updateBy → `public.userMasters`.userMasterID (`preboardingMasters_updateBy_fkey`)
  - `public.preboardings`.branchMasterID → `public.branchMasters`.branchMasterID (`preboardings_branchMasterID_fkey`)
  - `public.preboardings`.companyMasterID → `public.companyMasters`.companyMasterID (`preboardings_companyMasterID_fkey`)
  - `public.preboardings`.createBy → `public.userMasters`.userMasterID (`preboardings_createBy_fkey`)
  - `public.preboardings`.designationID → `public.designations`.designationId (`preboardings_designationID_fkey`)
  - `public.preboardings`.jobApplicationID → `public.jobApplications`.jobApplicationID (`preboardings_jobApplicationID_fkey`)
  - `public.preboardings`.offerLetterID → `public.offerLetters`.offerLetterID (`preboardings_offerLetterID_fkey`)
  - `public.preboardings`.preboardingMasterID → `public.preboardingMasters`.preboardingMasterID (`preboardings_preboardingMasterID_fkey`)
  - `public.preboardings`.updateBy → `public.userMasters`.userMasterID (`preboardings_updateBy_fkey`)
  - `public.userMasters`.companyMasterId → `public.companyMasters`.companyMasterID (`userMasters_companyMasterId_fkey`)
  - `public.userMasters`.createBy → `public.userMasters`.userMasterID (`userMasters_createBy_fkey`)
  - `public.userMasters`.preboardingID → `public.preboardings`.preboardingID (`userMasters_preboardingID_fkey`)
  - `public.userMasters`.updateBy → `public.userMasters`.userMasterID (`userMasters_updateBy_fkey`)

## Additional tables requiring reset-scope investigation

The child tables listed in the incoming-constraint sections are directly dependent on registration tables and need record-scope review. The schema alone cannot prove that every row in any child table belongs to one company.

Direct `companyMasterID` child-table candidates (115 tables; investigate ownership before selecting rows):

- `public.ESICSetups`
- `public.Ndacategories`
- `public.NotificationPolicies`
- `public.OverTimeCalculations`
- `public.OverTimePolicies`
- `public.PFSetups`
- `public.advancePayments`
- `public.announcements`
- `public.appointmentLetters`
- `public.assetCategories`
- `public.assetMasters`
- `public.attendanceBonusPolicies`
- `public.attendanceCorrectionReasons`
- `public.attendancePolicies`
- `public.auditLogs`
- `public.authorizationDetails`
- `public.autoMailSetups`
- `public.bankStatementFormats`
- `public.biometric_integrations`
- `public.bonusPolicies`
- `public.branchMasters`
- `public.companyLetterFormats`
- `public.companyLetterheads`
- `public.companyNotificationSetups`
- `public.companyProgresses`
- `public.companySubscriptions`
- `public.companyTrainings`
- `public.companywiseReports`
- `public.contractors`
- `public.customers`
- `public.customizeProfiles`
- `public.datewiseAttendancepolicies`
- `public.departments`
- `public.depositcategories`
- `public.deposits`
- `public.designations`
- `public.discrepancyLetters`
- `public.divisions`
- `public.employeeGatepasses`
- `public.employeeJoiningRequests`
- `public.employeeLeavePolicies`
- `public.employeeNdas`
- `public.employeements`
- `public.erpAcountMasters`
- `public.erpIntegrations`
- `public.executionStatuses`
- `public.expenseCategories`
- `public.expenseHeads`
- `public.experienceLetters`
- `public.foodAllowancePolicies`
- `public.formAuthorizationDetails`
- `public.gatePasses`
- `public.goalMasters`
- `public.goalSettings`
- `public.gradeStructures`
- `public.holidayPolicies`
- `public.hrLeaveTypes`
- `public.hrSalaryFields`
- `public.incentivetypes`
- `public.incrementLetters`
- `public.jobApplications`
- `public.jobPostings`
- `public.jobRoleClassifications`
- `public.joiningDocumentTypes`
- `public.joiningLetters`
- `public.lateEarlyPolicies`
- `public.letterHeadSetups`
- `public.letterTemplateEditors`
- `public.loanMasters`
- `public.mailConfigurations`
- `public.mailTemplateEditors`
- `public.meetingPlaces`
- `public.minWagesMasters`
- `public.monthlySkillsetsforms`
- `public.offerLetters`
- `public.officeExpenseCategories`
- `public.otherPaymentDetails`
- `public.penalties`
- `public.performanceReviews`
- `public.pmsPolicies`
- `public.policyDocuments`
- `public.preboardingFormCustomizes`
- `public.preboardingMasters`
- `public.preboardings`
- `public.probationPolicies`
- `public.products`
- `public.professionalTaxSetups`
- `public.projects`
- `public.resignProcesses`
- `public.reviewForms`
- `public.roleMasters`
- `public.salaryPolicies`
- `public.salaryRegisterFormats`
- `public.shifts`
- `public.shortLeaves`
- `public.sites`
- `public.skillSets`
- `public.skillsetsforms`
- `public.tasks_stages`
- `public.terminationLetters`
- `public.ticketCategories`
- `public.userInboxes`
- `public.userLeaves`
- `public.userLogs`
- `public.userMasters`
- `public.userTrackings`
- `public.visitFormCustomizes`
- `public.visitPurposes`
- `public.visitReportCustomizes`
- `public.visitReportMasters`
- `public.visitors`
- `public.visits`
- `public.weekOffPolicies`
- `public.workingAreas`
- `public.workingLocations`

## Shared master/configuration preservation candidates

These are non-registration parent tables referenced by one or more registration tables. The schema indicates dependencies, not whether their rows are shared; treat them as preserve/review candidates until application and data ownership are verified.

- `public.Payheadmasters` — referenced by `public.hrSalaryFields`
- `public.bankBranches` — referenced by `public.employeeJoiningDetails`
- `public.bankMasters` — referenced by `public.employeeJoiningDetails`
- `public.cityMasters` — referenced by `public.branchMasters`, `public.companyMasters`
- `public.companyTypes` — referenced by `public.companyMasters`
- `public.contractors` — referenced by `public.employeeJoiningDetails`
- `public.countryMasters` — referenced by `public.userMasters`
- `public.form16s` — referenced by `public.hrSalaryFields`
- `public.formMasters` — referenced by `public.rolePermissions`
- `public.hrLeaveMasters` — referenced by `public.hrLeaveTypes`
- `public.operations` — referenced by `public.rolePermissions`
- `public.preboardings` — referenced by `public.userMasters`
- `public.productMasters` — referenced by `public.companySubscriptions`

## NOT NULL incoming-FK columns

These are incoming FK column-pair rows whose child column is declared `NOT NULL` in its `CREATE TABLE` definition:

- `public.AuthorizationRequests`.createBy → `public.userMasters`.userMasterID (`AuthorizationRequests_createBy_fkey`)
- `public.ESICSetups`.companyMasterID → `public.companyMasters`.companyMasterID (`ESICSetups_companyMasterID_fkey`)
- `public.OverTimeCalculationMains`.userMasterID → `public.userMasters`.userMasterID (`OverTimeCalculationMains_userMasterID_fkey`)
- `public.OverTimeCalculations`.CompanyMasterID → `public.companyMasters`.companyMasterID (`OverTimeCalculations_CompanyMasterID_fkey`)
- `public.OverTimeCalculations`.UserMasterID → `public.userMasters`.userMasterID (`OverTimeCalculations_UserMasterID_fkey`)
- `public.PFSetups`.companyMasterID → `public.companyMasters`.companyMasterID (`PFSetups_companyMasterID_fkey`)
- `public.ToursMasters`.UserMasterID → `public.userMasters`.userMasterID (`ToursMasters_UserMasterID_fkey`)
- `public.ToursMasters`.updateBy → `public.userMasters`.userMasterID (`ToursMasters_updateBy_fkey`)
- `public.TrackingKMs`.userMasterID → `public.userMasters`.userMasterID (`TrackingKMs_userMasterID_fkey`)
- `public.TrackingOutageCategories`.createBy → `public.userMasters`.userMasterID (`TrackingOutageCategories_createBy_fkey`)
- `public.TrackingOutageCategories`.updateBy → `public.userMasters`.userMasterID (`TrackingOutageCategories_updateBy_fkey`)
- `public.Trackings`.userMasterID → `public.userMasters`.userMasterID (`Trackings_userMasterID_fkey`)
- `public.advancePayments`.companyMasterID → `public.companyMasters`.companyMasterID (`advancePayments_companyMasterID_fkey`)
- `public.advancePayments`.updateBy → `public.userMasters`.userMasterID (`advancePayments_updateBy_fkey`)
- `public.aiBiometrics`.userMasterID → `public.userMasters`.userMasterID (`aiBiometrics_userMasterID_fkey`)
- `public.allocateOfficeExpenseRights`.branchMasterID → `public.branchMasters`.branchMasterID (`allocateOfficeExpenseRights_branchMasterID_fkey`)
- `public.allocateOfficeExpenseRights`.createBy → `public.userMasters`.userMasterID (`allocateOfficeExpenseRights_createBy_fkey`)
- `public.allocateOfficeExpenseRights`.updateBy → `public.userMasters`.userMasterID (`allocateOfficeExpenseRights_updateBy_fkey`)
- `public.announcements`.branchMasterID → `public.branchMasters`.branchMasterID (`announcements_branchMasterID_fkey`)
- `public.announcements`.departmentId → `public.departments`.departmentId (`announcements_departmentId_fkey`)
- `public.announcements`.designationId → `public.designations`.designationId (`announcements_designationId_fkey`)
- `public.appointmentLetters`.companyMasterID → `public.companyMasters`.companyMasterID (`appointmentLetters_companyMasterID_fkey`)
- `public.approvedLeaveAuthorizations`.createBy → `public.userMasters`.userMasterID (`approvedLeaveAuthorizations_createBy_fkey`)
- `public.approvedLeaveAuthorizations`.updateBy → `public.userMasters`.userMasterID (`approvedLeaveAuthorizations_updateBy_fkey`)
- `public.assetCategories`.companyMasterID → `public.companyMasters`.companyMasterID (`assetCategories_companyMasterID_fkey`)
- `public.attedanceCorrections`.Shift → `public.shifts`.shiftID (`attedanceCorrections_Shift_fkey`)
- `public.attedanceCorrections`.branchID → `public.branchMasters`.branchMasterID (`attedanceCorrections_branchID_fkey`)
- `public.attedanceCorrections`.departmentID → `public.departments`.departmentId (`attedanceCorrections_departmentID_fkey`)
- `public.attedanceCorrections`.designationID → `public.designations`.designationId (`attedanceCorrections_designationID_fkey`)
- `public.attendanceCorrectionAuthorizations`.createBy → `public.userMasters`.userMasterID (`attendanceCorrectionAuthorizations_createBy_fkey`)
- `public.attendanceCorrectionAuthorizations`.deleteBy → `public.userMasters`.userMasterID (`attendanceCorrectionAuthorizations_deleteBy_fkey`)
- `public.attendanceCorrectionAuthorizations`.updateBy → `public.userMasters`.userMasterID (`attendanceCorrectionAuthorizations_updateBy_fkey`)
- `public.attendanceCorrectionReasons`.companyMasterID → `public.companyMasters`.companyMasterID (`attendanceCorrectionReasons_companyMasterID_fkey`)
- `public.attendanceCorrectionReasons`.createBy → `public.userMasters`.userMasterID (`attendanceCorrectionReasons_createBy_fkey`)
- `public.attendanceCorrectionReasons`.deleteBy → `public.userMasters`.userMasterID (`attendanceCorrectionReasons_deleteBy_fkey`)
- `public.attendanceCorrectionReasons`.updateBy → `public.userMasters`.userMasterID (`attendanceCorrectionReasons_updateBy_fkey`)
- `public.attendanceCorrectionRequests`.createBy → `public.userMasters`.userMasterID (`attendanceCorrectionRequests_createBy_fkey`)
- `public.attendanceCorrectionRequests`.deleteBy → `public.userMasters`.userMasterID (`attendanceCorrectionRequests_deleteBy_fkey`)
- `public.attendanceCorrectionRequests`.updateBy → `public.userMasters`.userMasterID (`attendanceCorrectionRequests_updateBy_fkey`)
- `public.attendanceCorrectionRequests`.userMasterID → `public.userMasters`.userMasterID (`attendanceCorrectionRequests_userMasterID_fkey`)
- `public.attendancePolicies`.companyMasterID → `public.companyMasters`.companyMasterID (`attendancePolicies_companyMasterID_fkey`)
- `public.attendancePolicies`.updateBy → `public.userMasters`.userMasterID (`attendancePolicies_updateBy_fkey`)
- `public.attendanceTransactions`.Shift → `public.shifts`.shiftID (`attendanceTransactions_Shift_fkey`)
- `public.attendanceTransactions`.branchID → `public.branchMasters`.branchMasterID (`attendanceTransactions_branchID_fkey`)
- `public.attendanceTransactions`.departmentID → `public.departments`.departmentId (`attendanceTransactions_departmentID_fkey`)
- `public.attendanceTransactions`.designationID → `public.designations`.designationId (`attendanceTransactions_designationID_fkey`)
- `public.auditLogs`.companyMasterID → `public.companyMasters`.companyMasterID (`auditLogs_companyMasterID_fkey`)
- `public.authorizationDetails`.companyMasterID → `public.companyMasters`.companyMasterID (`authorizationDetails_companyMasterID_fkey`)
- `public.authorizationDetails`.updateBy → `public.userMasters`.userMasterID (`authorizationDetails_updateBy_fkey`)
- `public.autoMailSetups`.companyMasterID → `public.companyMasters`.companyMasterID (`autoMailSetups_companyMasterID_fkey`)
- `public.bonusPolicies`.createBy → `public.userMasters`.userMasterID (`bonusPolicies_createBy_fkey`)
- `public.bonusPolicies`.deleteBy → `public.userMasters`.userMasterID (`bonusPolicies_deleteBy_fkey`)
- `public.bonusPolicies`.updateBy → `public.userMasters`.userMasterID (`bonusPolicies_updateBy_fkey`)
- `public.branchMasters`.companyMasterID → `public.companyMasters`.companyMasterID (`branchMasters_companyMasterID_fkey`)
- `public.callFollowups`.userMasterID → `public.userMasters`.userMasterID (`callFollowups_userMasterID_fkey`)
- `public.companyDocuments`.userMasterID → `public.userMasters`.userMasterID (`companyDocuments_userMasterID_fkey`)
- `public.companyLetterheads`.companyMasterID → `public.companyMasters`.companyMasterID (`companyLetterheads_companyMasterID_fkey`)
- `public.companyMasters`.updateBy → `public.userMasters`.userMasterID (`companyMasters_updateBy_fkey`)
- `public.companyNotificationSetups`.createBy → `public.userMasters`.userMasterID (`companyNotificationSetups_createBy_fkey`)
- `public.companyNotificationSetups`.deleteBy → `public.userMasters`.userMasterID (`companyNotificationSetups_deleteBy_fkey`)
- `public.companyNotificationSetups`.updateBy → `public.userMasters`.userMasterID (`companyNotificationSetups_updateBy_fkey`)
- `public.companyProgresses`.createBy → `public.userMasters`.userMasterID (`companyProgresses_createBy_fkey`)
- `public.companyTrainings`.createBy → `public.userMasters`.userMasterID (`companyTrainings_createBy_fkey`)
- `public.companyTrainings`.updateBy → `public.userMasters`.userMasterID (`companyTrainings_updateBy_fkey`)
- `public.companywiseReports`.companyMasterID → `public.companyMasters`.companyMasterID (`companywiseReports_companyMasterID_fkey`)
- `public.compensatoryOffAuthorizations`.deleteBy → `public.userMasters`.userMasterID (`compensatoryOffAuthorizations_deleteBy_fkey`)
- `public.compensatoryOffAuthorizations`.updateBy → `public.userMasters`.userMasterID (`compensatoryOffAuthorizations_updateBy_fkey`)
- `public.datewiseAttendancepolicies`.updateBy → `public.userMasters`.userMasterID (`datewiseAttendancepolicies_updateBy_fkey`)
- `public.departments`.updateBy → `public.userMasters`.userMasterID (`departments_updateBy_fkey`)
- `public.deposits`.userMasterID → `public.userMasters`.userMasterID (`deposits_userMasterID_fkey`)
- `public.designationWiseDocuments`.designationId → `public.designations`.designationId (`designationWiseDocuments_designationId_fkey`)
- `public.discrepancyLetters`.companyMasterID → `public.companyMasters`.companyMasterID (`discrepancyLetters_companyMasterID_fkey`)
- `public.divisions`.createBy → `public.userMasters`.userMasterID (`divisions_createBy_fkey`)
- `public.divisions`.deleteBy → `public.userMasters`.userMasterID (`divisions_deleteBy_fkey`)
- `public.divisions`.updateBy → `public.userMasters`.userMasterID (`divisions_updateBy_fkey`)
- `public.empLeavePolicies`.updateBy → `public.userMasters`.userMasterID (`empLeavePolicies_updateBy_fkey`)
- `public.empNCSLDeductions`.createBy → `public.userMasters`.userMasterID (`empNCSLDeductions_createBy_fkey`)
- `public.empNCSLDeductions`.updateBy → `public.userMasters`.userMasterID (`empNCSLDeductions_updateBy_fkey`)
- `public.employeeAttendanceBonusPolicies`.deleteBy → `public.userMasters`.userMasterID (`employeeAttendanceBonusPolicies_deleteBy_fkey`)
- `public.employeeAttendanceBonusPolicies`.updateBy → `public.userMasters`.userMasterID (`employeeAttendanceBonusPolicies_updateBy_fkey`)
- `public.employeeAttendancePolicies`.updateBy → `public.userMasters`.userMasterID (`employeeAttendancePolicies_updateBy_fkey`)
- `public.employeeBonusPolicies`.createBy → `public.userMasters`.userMasterID (`employeeBonusPolicies_createBy_fkey`)
- `public.employeeBonusPolicies`.deleteBy → `public.userMasters`.userMasterID (`employeeBonusPolicies_deleteBy_fkey`)
- `public.employeeBonusPolicies`.updateBy → `public.userMasters`.userMasterID (`employeeBonusPolicies_updateBy_fkey`)
- `public.employeeBonus`.createBy → `public.userMasters`.userMasterID (`employeeBonus_createBy_fkey`)
- `public.employeeBonus`.updateBy → `public.userMasters`.userMasterID (`employeeBonus_updateBy_fkey`)
- `public.employeeBranches`.updateBy → `public.userMasters`.userMasterID (`employeeBranches_updateBy_fkey`)
- `public.employeeDeclarations`.userMasterID → `public.userMasters`.userMasterID (`employeeDeclarations_userMasterID_fkey`)
- `public.employeeDepartments`.updateBy → `public.userMasters`.userMasterID (`employeeDepartments_updateBy_fkey`)
- `public.employeeDesignations`.updateBy → `public.userMasters`.userMasterID (`employeeDesignations_updateBy_fkey`)
- `public.employeeDigitalSignatures`.userMasterID → `public.userMasters`.userMasterID (`employeeDigitalSignatures_userMasterID_fkey`)
- `public.employeeDiscrepancyLetters`.userMasterID → `public.userMasters`.userMasterID (`employeeDiscrepancyLetters_userMasterID_fkey`)
- `public.employeeDivisions`.createBy → `public.userMasters`.userMasterID (`employeeDivisions_createBy_fkey`)
- `public.employeeDivisions`.deleteBy → `public.userMasters`.userMasterID (`employeeDivisions_deleteBy_fkey`)
- `public.employeeDivisions`.updateBy → `public.userMasters`.userMasterID (`employeeDivisions_updateBy_fkey`)
- `public.employeeDivisions`.userMasterID → `public.userMasters`.userMasterID (`employeeDivisions_userMasterID_fkey`)
- `public.employeeFoodAllowancePolicies`.createBy → `public.userMasters`.userMasterID (`employeeFoodAllowancePolicies_createBy_fkey`)
- `public.employeeFoodAllowancePolicies`.deleteBy → `public.userMasters`.userMasterID (`employeeFoodAllowancePolicies_deleteBy_fkey`)
- `public.employeeFoodAllowancePolicies`.updateBy → `public.userMasters`.userMasterID (`employeeFoodAllowancePolicies_updateBy_fkey`)
- `public.employeeFoodAllowancePolicies`.userMasterID → `public.userMasters`.userMasterID (`employeeFoodAllowancePolicies_userMasterID_fkey`)
- `public.employeeGatepassCheckInOuts`.createBy → `public.userMasters`.userMasterID (`employeeGatepassCheckInOuts_createBy_fkey`)
- `public.employeeGatepassCheckInOuts`.deleteBy → `public.userMasters`.userMasterID (`employeeGatepassCheckInOuts_deleteBy_fkey`)
- `public.employeeGatepassCheckInOuts`.updateBy → `public.userMasters`.userMasterID (`employeeGatepassCheckInOuts_updateBy_fkey`)
- `public.employeeGatepasses`.createBy → `public.userMasters`.userMasterID (`employeeGatepasses_createBy_fkey`)
- `public.employeeGatepasses`.deleteBy → `public.userMasters`.userMasterID (`employeeGatepasses_deleteBy_fkey`)
- `public.employeeGatepasses`.updateBy → `public.userMasters`.userMasterID (`employeeGatepasses_updateBy_fkey`)
- `public.employeeGatepasses`.userMasterId → `public.userMasters`.userMasterID (`employeeGatepasses_userMasterId_fkey`)
- `public.employeeGoalReviewFeedbacks`.createBy → `public.userMasters`.userMasterID (`employeeGoalReviewFeedbacks_createBy_fkey`)
- `public.employeeGoalReviewFeedbacks`.deleteBy → `public.userMasters`.userMasterID (`employeeGoalReviewFeedbacks_deleteBy_fkey`)
- `public.employeeGoalReviewFeedbacks`.updateBy → `public.userMasters`.userMasterID (`employeeGoalReviewFeedbacks_updateBy_fkey`)
- `public.employeeGoalReviewers`.createBy → `public.userMasters`.userMasterID (`employeeGoalReviewers_createBy_fkey`)
- `public.employeeGoalReviewers`.deleteBy → `public.userMasters`.userMasterID (`employeeGoalReviewers_deleteBy_fkey`)
- `public.employeeGoalReviewers`.updateBy → `public.userMasters`.userMasterID (`employeeGoalReviewers_updateBy_fkey`)
- `public.employeeGoalReviews`.createBy → `public.userMasters`.userMasterID (`employeeGoalReviews_createBy_fkey`)
- `public.employeeGoalReviews`.deleteBy → `public.userMasters`.userMasterID (`employeeGoalReviews_deleteBy_fkey`)
- `public.employeeGoalReviews`.updateBy → `public.userMasters`.userMasterID (`employeeGoalReviews_updateBy_fkey`)
- `public.employeeGoalUpdates`.createBy → `public.userMasters`.userMasterID (`employeeGoalUpdates_createBy_fkey`)
- `public.employeeGoalUpdates`.deleteBy → `public.userMasters`.userMasterID (`employeeGoalUpdates_deleteBy_fkey`)
- `public.employeeGoalUpdates`.updateBy → `public.userMasters`.userMasterID (`employeeGoalUpdates_updateBy_fkey`)
- `public.employeeGoals`.createBy → `public.userMasters`.userMasterID (`employeeGoals_createBy_fkey`)
- `public.employeeGoals`.deleteBy → `public.userMasters`.userMasterID (`employeeGoals_deleteBy_fkey`)
- `public.employeeGoals`.updateBy → `public.userMasters`.userMasterID (`employeeGoals_updateBy_fkey`)
- `public.employeeJoiningRequests`.branchMasterID → `public.branchMasters`.branchMasterID (`employeeJoiningRequests_branchMasterID_fkey`)
- `public.employeeJoiningRequests`.companyMasterID → `public.companyMasters`.companyMasterID (`employeeJoiningRequests_companyMasterID_fkey`)
- `public.employeeJoiningRequests`.departmentId → `public.departments`.departmentId (`employeeJoiningRequests_departmentId_fkey`)
- `public.employeeJoiningRequests`.designationId → `public.designations`.designationId (`employeeJoiningRequests_designationId_fkey`)
- `public.employeeJoiningRequests`.userMasterID → `public.userMasters`.userMasterID (`employeeJoiningRequests_userMasterID_fkey`)
- `public.employeeLateEarlyPolicies`.updateBy → `public.userMasters`.userMasterID (`employeeLateEarlyPolicies_updateBy_fkey`)
- `public.employeeLateEarlyPolicies`.userMasterID → `public.userMasters`.userMasterID (`employeeLateEarlyPolicies_userMasterID_fkey`)
- `public.employeeLeavePolicies`.companyMasterId → `public.companyMasters`.companyMasterID (`employeeLeavePolicies_companyMasterId_fkey`)
- `public.employeeLeavePolicies`.createBy → `public.userMasters`.userMasterID (`employeeLeavePolicies_createBy_fkey`)
- `public.employeeLeavePolicies`.deleteBy → `public.userMasters`.userMasterID (`employeeLeavePolicies_deleteBy_fkey`)
- `public.employeeLeavePolicies`.updateBy → `public.userMasters`.userMasterID (`employeeLeavePolicies_updateBy_fkey`)
- `public.employeePayments`.createBy → `public.userMasters`.userMasterID (`employeePayments_createBy_fkey`)
- `public.employeePayments`.updateBy → `public.userMasters`.userMasterID (`employeePayments_updateBy_fkey`)
- `public.employeePerformanceReviews`.createBy → `public.userMasters`.userMasterID (`employeePerformanceReviews_createBy_fkey`)
- `public.employeePerformanceReviews`.deleteBy → `public.userMasters`.userMasterID (`employeePerformanceReviews_deleteBy_fkey`)
- `public.employeePerformanceReviews`.reviewerId → `public.userMasters`.userMasterID (`employeePerformanceReviews_reviewerId_fkey`)
- `public.employeePerformanceReviews`.updateBy → `public.userMasters`.userMasterID (`employeePerformanceReviews_updateBy_fkey`)
- `public.employeeProjects`.createBy → `public.userMasters`.userMasterID (`employeeProjects_createBy_fkey`)
- `public.employeeProjects`.deleteBy → `public.userMasters`.userMasterID (`employeeProjects_deleteBy_fkey`)
- `public.employeeProjects`.updateBy → `public.userMasters`.userMasterID (`employeeProjects_updateBy_fkey`)
- `public.employeeProjects`.userMasterID → `public.userMasters`.userMasterID (`employeeProjects_userMasterID_fkey`)
- `public.employeeSalaryPolicies`.updateBy → `public.userMasters`.userMasterID (`employeeSalaryPolicies_updateBy_fkey`)
- `public.employeeShifts`.shiftID → `public.shifts`.shiftID (`employeeShifts_shiftID_fkey`)
- `public.employeeShifts`.updateBy → `public.userMasters`.userMasterID (`employeeShifts_updateBy_fkey`)
- `public.employeeShortLeavePolicies`.createBy → `public.userMasters`.userMasterID (`employeeShortLeavePolicies_createBy_fkey`)
- `public.employeeShortLeavePolicies`.deleteBy → `public.userMasters`.userMasterID (`employeeShortLeavePolicies_deleteBy_fkey`)
- `public.employeeShortLeavePolicies`.updateBy → `public.userMasters`.userMasterID (`employeeShortLeavePolicies_updateBy_fkey`)
- `public.employeeSkillCategories`.createBy → `public.userMasters`.userMasterID (`employeeSkillCategories_createBy_fkey`)
- `public.employeeSkillCategories`.deleteBy → `public.userMasters`.userMasterID (`employeeSkillCategories_deleteBy_fkey`)
- `public.employeeSkillCategories`.updateBy → `public.userMasters`.userMasterID (`employeeSkillCategories_updateBy_fkey`)
- `public.employeeWeekOffs`.updateBy → `public.userMasters`.userMasterID (`employeeWeekOffs_updateBy_fkey`)
- `public.employeeWorkingAreas`.createBy → `public.userMasters`.userMasterID (`employeeWorkingAreas_createBy_fkey`)
- `public.employeeWorkingAreas`.deleteBy → `public.userMasters`.userMasterID (`employeeWorkingAreas_deleteBy_fkey`)
- `public.employeeWorkingAreas`.updateBy → `public.userMasters`.userMasterID (`employeeWorkingAreas_updateBy_fkey`)
- `public.employeeWorkingAreas`.userMasterID → `public.userMasters`.userMasterID (`employeeWorkingAreas_userMasterID_fkey`)
- `public.employeeWorkingLocations`.updateBy → `public.userMasters`.userMasterID (`employeeWorkingLocations_updateBy_fkey`)
- `public.employeeincentives`.IncentivetypeID → `public.incentivetypes`.IncentivetypeID (`employeeincentives_IncentivetypeID_fkey`)
- `public.expenseAuthorizationDeletes`.createBy → `public.userMasters`.userMasterID (`expenseAuthorizationDeletes_createBy_fkey`)
- `public.expenseAuthorizations`.createBy → `public.userMasters`.userMasterID (`expenseAuthorizations_createBy_fkey`)
- `public.experienceLetters`.companyMasterID → `public.companyMasters`.companyMasterID (`experienceLetters_companyMasterID_fkey`)
- `public.extraDaysAuthorizations`.createBy → `public.userMasters`.userMasterID (`extraDaysAuthorizations_createBy_fkey`)
- `public.extraDaysAuthorizations`.deleteBy → `public.userMasters`.userMasterID (`extraDaysAuthorizations_deleteBy_fkey`)
- `public.extraDaysAuthorizations`.updateBy → `public.userMasters`.userMasterID (`extraDaysAuthorizations_updateBy_fkey`)
- `public.extraDays`.createBy → `public.userMasters`.userMasterID (`extraDays_createBy_fkey`)
- `public.extraDays`.deleteBy → `public.userMasters`.userMasterID (`extraDays_deleteBy_fkey`)
- `public.extraDays`.updateBy → `public.userMasters`.userMasterID (`extraDays_updateBy_fkey`)
- `public.foodAllowancePolicies`.createBy → `public.userMasters`.userMasterID (`foodAllowancePolicies_createBy_fkey`)
- `public.foodAllowancePolicies`.deleteBy → `public.userMasters`.userMasterID (`foodAllowancePolicies_deleteBy_fkey`)
- `public.foodAllowancePolicies`.updateBy → `public.userMasters`.userMasterID (`foodAllowancePolicies_updateBy_fkey`)
- `public.foodAllowancePolicyDetails`.shiftID → `public.shifts`.shiftID (`foodAllowancePolicyDetails_shiftID_fkey`)
- `public.formAuthorizationDetails`.companyMasterID → `public.companyMasters`.companyMasterID (`formAuthorizationDetails_companyMasterID_fkey`)
- `public.gatePassAuthorizations`.createBy → `public.userMasters`.userMasterID (`gatePassAuthorizations_createBy_fkey`)
- `public.gatePasses`.companyMasterID → `public.companyMasters`.companyMasterID (`gatePasses_companyMasterID_fkey`)
- `public.gatePasses`.userMasterID → `public.userMasters`.userMasterID (`gatePasses_userMasterID_fkey`)
- `public.goalMasters`.createBy → `public.userMasters`.userMasterID (`goalMasters_createBy_fkey`)
- `public.goalMasters`.deleteBy → `public.userMasters`.userMasterID (`goalMasters_deleteBy_fkey`)
- `public.goalMasters`.updateBy → `public.userMasters`.userMasterID (`goalMasters_updateBy_fkey`)
- `public.goalSettings`.createBy → `public.userMasters`.userMasterID (`goalSettings_createBy_fkey`)
- `public.goalSettings`.deleteBy → `public.userMasters`.userMasterID (`goalSettings_deleteBy_fkey`)
- `public.goalSettings`.updateBy → `public.userMasters`.userMasterID (`goalSettings_updateBy_fkey`)
- `public.gradeStructures`.companyMasterID → `public.companyMasters`.companyMasterID (`gradeStructures_companyMasterID_fkey`)
- `public.hrLeaveBalances`.updateBy → `public.userMasters`.userMasterID (`hrLeaveBalances_updateBy_fkey`)
- `public.hrLeaveMonthlyTrans`.branchId → `public.branchMasters`.branchMasterID (`hrLeaveMonthlyTrans_branchId_fkey`)
- `public.hrLeaveMonthlyTrans`.departmentId → `public.departments`.departmentId (`hrLeaveMonthlyTrans_departmentId_fkey`)
- `public.hrLeaveMonthlyTrans`.designationId → `public.designations`.designationId (`hrLeaveMonthlyTrans_designationId_fkey`)
- `public.hrSalaryTrasactions`.branchId → `public.branchMasters`.branchMasterID (`hrSalaryTrasactions_branchId_fkey`)
- `public.hrSalaryTrasactions`.departmentId → `public.departments`.departmentId (`hrSalaryTrasactions_departmentId_fkey`)
- `public.hrSalaryTrasactions`.designationId → `public.designations`.designationId (`hrSalaryTrasactions_designationId_fkey`)
- `public.incentivetypes`.companyMasterID → `public.companyMasters`.companyMasterID (`incentivetypes_companyMasterID_fkey`)
- `public.incrementAuthorizations`.createBy → `public.userMasters`.userMasterID (`incrementAuthorizations_createBy_fkey`)
- `public.incrementLetters`.companyMasterID → `public.companyMasters`.companyMasterID (`incrementLetters_companyMasterID_fkey`)
- `public.jobApplications`.companyMasterID → `public.companyMasters`.companyMasterID (`jobApplications_companyMasterID_fkey`)
- `public.jobApplications`.createBy → `public.userMasters`.userMasterID (`jobApplications_createBy_fkey`)
- `public.jobApplications`.departmentId → `public.departments`.departmentId (`jobApplications_departmentId_fkey`)
- `public.jobApplications`.designationId → `public.designations`.designationId (`jobApplications_designationId_fkey`)
- `public.jobApplications`.interViewBranchMasterID → `public.branchMasters`.branchMasterID (`jobApplications_interViewBranchMasterID_fkey`)
- `public.jobApplications`.updateBy → `public.userMasters`.userMasterID (`jobApplications_updateBy_fkey`)
- `public.jobPostings`.branchMasterID → `public.branchMasters`.branchMasterID (`jobPostings_branchMasterID_fkey`)
- `public.jobPostings`.companyMasterID → `public.companyMasters`.companyMasterID (`jobPostings_companyMasterID_fkey`)
- `public.jobPostings`.departmentId → `public.departments`.departmentId (`jobPostings_departmentId_fkey`)
- `public.jobPostings`.designationId → `public.designations`.designationId (`jobPostings_designationId_fkey`)
- `public.joiningDocumentTypes`.companyMasterID → `public.companyMasters`.companyMasterID (`joiningDocumentTypes_companyMasterID_fkey`)
- `public.joiningDocuments`.userMasterID → `public.userMasters`.userMasterID (`joiningDocuments_userMasterID_fkey`)
- `public.joiningLetters`.companyMasterID → `public.companyMasters`.companyMasterID (`joiningLetters_companyMasterID_fkey`)
- `public.kpiMasters`.createBy → `public.userMasters`.userMasterID (`kpiMasters_createBy_fkey`)
- `public.kpiMasters`.deleteBy → `public.userMasters`.userMasterID (`kpiMasters_deleteBy_fkey`)
- `public.kpiMasters`.updateBy → `public.userMasters`.userMasterID (`kpiMasters_updateBy_fkey`)
- `public.kraMasters`.createBy → `public.userMasters`.userMasterID (`kraMasters_createBy_fkey`)
- `public.kraMasters`.deleteBy → `public.userMasters`.userMasterID (`kraMasters_deleteBy_fkey`)
- `public.kraMasters`.updateBy → `public.userMasters`.userMasterID (`kraMasters_updateBy_fkey`)
- `public.lateEarlyPolicies`.companyMasterID → `public.companyMasters`.companyMasterID (`lateEarlyPolicies_companyMasterID_fkey`)
- `public.lateEarlyPolicies`.deleteBy → `public.userMasters`.userMasterID (`lateEarlyPolicies_deleteBy_fkey`)
- `public.lateEarlyPolicies`.updateBy → `public.userMasters`.userMasterID (`lateEarlyPolicies_updateBy_fkey`)
- `public.lcegPenalties`.createBy → `public.userMasters`.userMasterID (`lcegPenalties_createBy_fkey`)
- `public.lcegPenalties`.updateBy → `public.userMasters`.userMasterID (`lcegPenalties_updateBy_fkey`)
- `public.leaveAuthorizations`.createBy → `public.userMasters`.userMasterID (`leaveAuthorizations_createBy_fkey`)
- `public.leaveAuthorizations`.updateBy → `public.userMasters`.userMasterID (`leaveAuthorizations_updateBy_fkey`)
- `public.leaveEncashments`.updateBy → `public.userMasters`.userMasterID (`leaveEncashments_updateBy_fkey`)
- `public.mailConfigurations`.companyMasterID → `public.companyMasters`.companyMasterID (`mailConfigurations_companyMasterID_fkey`)
- `public.mailTemplateEditors`.updateBy → `public.userMasters`.userMasterID (`mailTemplateEditors_updateBy_fkey`)
- `public.menuClicks`.createBy → `public.userMasters`.userMasterID (`menuClicks_createBy_fkey`)
- `public.menuClicks`.deleteBy → `public.userMasters`.userMasterID (`menuClicks_deleteBy_fkey`)
- `public.menuClicks`.updateBy → `public.userMasters`.userMasterID (`menuClicks_updateBy_fkey`)
- `public.minWagesMasters`.createBy → `public.userMasters`.userMasterID (`minWagesMasters_createBy_fkey`)
- `public.minWagesMasters`.deleteBy → `public.userMasters`.userMasterID (`minWagesMasters_deleteBy_fkey`)
- `public.minWagesMasters`.updateBy → `public.userMasters`.userMasterID (`minWagesMasters_updateBy_fkey`)
- `public.monthlySkillsetsforms`.companyMasterID → `public.companyMasters`.companyMasterID (`monthlySkillsetsforms_companyMasterID_fkey`)
- `public.offerLetters`.companyMasterID → `public.companyMasters`.companyMasterID (`offerLetters_companyMasterID_fkey`)
- `public.officeExpenseAdvances`.branchMasterID → `public.branchMasters`.branchMasterID (`officeExpenseAdvances_branchMasterID_fkey`)
- `public.officeExpenseAdvances`.createBy → `public.userMasters`.userMasterID (`officeExpenseAdvances_createBy_fkey`)
- `public.officeExpenseAuths`.createBy → `public.userMasters`.userMasterID (`officeExpenseAuths_createBy_fkey`)
- `public.officeExpenses`.branchMasterID → `public.branchMasters`.branchMasterID (`officeExpenses_branchMasterID_fkey`)
- `public.officeExpenses`.createBy → `public.userMasters`.userMasterID (`officeExpenses_createBy_fkey`)
- `public.organizationAuthorizations`.branchMasterID → `public.branchMasters`.branchMasterID (`organizationAuthorizations_branchMasterID_fkey`)
- `public.organizationAuthorizations`.createBy → `public.userMasters`.userMasterID (`organizationAuthorizations_createBy_fkey`)
- `public.organizationAuthorizations`.updateBy → `public.userMasters`.userMasterID (`organizationAuthorizations_updateBy_fkey`)
- `public.outsideNotifications`.createBy → `public.userMasters`.userMasterID (`outsideNotifications_createBy_fkey`)
- `public.outsideNotifications`.deleteBy → `public.userMasters`.userMasterID (`outsideNotifications_deleteBy_fkey`)
- `public.outsideNotifications`.updateBy → `public.userMasters`.userMasterID (`outsideNotifications_updateBy_fkey`)
- `public.overtimeAuthorizations`.createBy → `public.userMasters`.userMasterID (`overtimeAuthorizations_createBy_fkey`)
- `public.paySlipGenerators`.salaryFieldID → `public.hrSalaryFields`.salaryFieldID (`paySlipGenerators_salaryFieldID_fkey`)
- `public.paySlipGenerators`.userMasterID → `public.userMasters`.userMasterID (`paySlipGenerators_userMasterID_fkey`)
- `public.penalties`.companyMasterID → `public.companyMasters`.companyMasterID (`penalties_companyMasterID_fkey`)
- `public.performanceReviews`.createBy → `public.userMasters`.userMasterID (`performanceReviews_createBy_fkey`)
- `public.performanceReviews`.deleteBy → `public.userMasters`.userMasterID (`performanceReviews_deleteBy_fkey`)
- `public.performanceReviews`.updateBy → `public.userMasters`.userMasterID (`performanceReviews_updateBy_fkey`)
- `public.pmsPolicies`.createBy → `public.userMasters`.userMasterID (`pmsPolicies_createBy_fkey`)
- `public.pmsPolicies`.deleteBy → `public.userMasters`.userMasterID (`pmsPolicies_deleteBy_fkey`)
- `public.pmsPolicies`.updateBy → `public.userMasters`.userMasterID (`pmsPolicies_updateBy_fkey`)
- `public.policyDocuments`.companyMasterId → `public.companyMasters`.companyMasterID (`policyDocuments_companyMasterId_fkey`)
- `public.preboardingFormCustomizeValues`.createBy → `public.userMasters`.userMasterID (`preboardingFormCustomizeValues_createBy_fkey`)
- `public.preboardingFormCustomizeValues`.updateBy → `public.userMasters`.userMasterID (`preboardingFormCustomizeValues_updateBy_fkey`)
- `public.preboardingFormCustomizes`.companyMasterID → `public.companyMasters`.companyMasterID (`preboardingFormCustomizes_companyMasterID_fkey`)
- `public.preboardingFormCustomizes`.createBy → `public.userMasters`.userMasterID (`preboardingFormCustomizes_createBy_fkey`)
- `public.preboardingFormCustomizes`.updateBy → `public.userMasters`.userMasterID (`preboardingFormCustomizes_updateBy_fkey`)
- `public.preboardingMasters`.companyMasterID → `public.companyMasters`.companyMasterID (`preboardingMasters_companyMasterID_fkey`)
- `public.preboardingMasters`.createBy → `public.userMasters`.userMasterID (`preboardingMasters_createBy_fkey`)
- `public.preboardingMasters`.updateBy → `public.userMasters`.userMasterID (`preboardingMasters_updateBy_fkey`)
- `public.preboardingRequests`.createBy → `public.userMasters`.userMasterID (`preboardingRequests_createBy_fkey`)
- `public.preboardingRequests`.updateBy → `public.userMasters`.userMasterID (`preboardingRequests_updateBy_fkey`)
- `public.preboardingRequests`.userMasterID → `public.userMasters`.userMasterID (`preboardingRequests_userMasterID_fkey`)
- `public.preboardings`.branchMasterID → `public.branchMasters`.branchMasterID (`preboardings_branchMasterID_fkey`)
- `public.preboardings`.companyMasterID → `public.companyMasters`.companyMasterID (`preboardings_companyMasterID_fkey`)
- `public.preboardings`.createBy → `public.userMasters`.userMasterID (`preboardings_createBy_fkey`)
- `public.preboardings`.designationID → `public.designations`.designationId (`preboardings_designationID_fkey`)
- `public.preboardings`.updateBy → `public.userMasters`.userMasterID (`preboardings_updateBy_fkey`)
- `public.probationPolicies`.companyMasterID → `public.companyMasters`.companyMasterID (`probationPolicies_companyMasterID_fkey`)
- `public.professionalTaxSetups`.companyMasterID → `public.companyMasters`.companyMasterID (`professionalTaxSetups_companyMasterID_fkey`)
- `public.projects`.branchMasterID → `public.branchMasters`.branchMasterID (`projects_branchMasterID_fkey`)
- `public.projects`.companyMasterID → `public.companyMasters`.companyMasterID (`projects_companyMasterID_fkey`)
- `public.projects`.createBy → `public.userMasters`.userMasterID (`projects_createBy_fkey`)
- `public.projects`.deleteBy → `public.userMasters`.userMasterID (`projects_deleteBy_fkey`)
- `public.projects`.updateBy → `public.userMasters`.userMasterID (`projects_updateBy_fkey`)
- `public.resignationAuthorizations`.createBy → `public.userMasters`.userMasterID (`resignationAuthorizations_createBy_fkey`)
- `public.reviewFormAnswers`.createBy → `public.userMasters`.userMasterID (`reviewFormAnswers_createBy_fkey`)
- `public.reviewFormAnswers`.deleteBy → `public.userMasters`.userMasterID (`reviewFormAnswers_deleteBy_fkey`)
- `public.reviewFormAnswers`.updateBy → `public.userMasters`.userMasterID (`reviewFormAnswers_updateBy_fkey`)
- `public.reviewFormQuestionCategories`.createBy → `public.userMasters`.userMasterID (`reviewFormQuestionCategories_createBy_fkey`)
- `public.reviewFormQuestionCategories`.deleteBy → `public.userMasters`.userMasterID (`reviewFormQuestionCategories_deleteBy_fkey`)
- `public.reviewFormQuestionCategories`.updateBy → `public.userMasters`.userMasterID (`reviewFormQuestionCategories_updateBy_fkey`)
- `public.reviewFormQuestions`.createBy → `public.userMasters`.userMasterID (`reviewFormQuestions_createBy_fkey`)
- `public.reviewFormQuestions`.deleteBy → `public.userMasters`.userMasterID (`reviewFormQuestions_deleteBy_fkey`)
- `public.reviewFormQuestions`.updateBy → `public.userMasters`.userMasterID (`reviewFormQuestions_updateBy_fkey`)
- `public.reviewForms`.createBy → `public.userMasters`.userMasterID (`reviewForms_createBy_fkey`)
- `public.reviewForms`.deleteBy → `public.userMasters`.userMasterID (`reviewForms_deleteBy_fkey`)
- `public.reviewForms`.updateBy → `public.userMasters`.userMasterID (`reviewForms_updateBy_fkey`)
- `public.roleMasterBranchWises`.branchMasterID → `public.branchMasters`.branchMasterID (`roleMasterBranchWises_branchMasterID_fkey`)
- `public.roleMasterBranchWises`.roleMasterID → `public.roleMasters`.roleMasterID (`roleMasterBranchWises_roleMasterID_fkey`)
- `public.roleMasters`.companyMasterID → `public.companyMasters`.companyMasterID (`roleMasters_companyMasterID_fkey`)
- `public.rolePermissions`.roleMasterID → `public.roleMasters`.roleMasterID (`rolePermissions_roleMasterID_fkey`)
- `public.salaryPolicies`.companyMasterID → `public.companyMasters`.companyMasterID (`salaryPolicies_companyMasterID_fkey`)
- `public.salaryPolicies`.updateBy → `public.userMasters`.userMasterID (`salaryPolicies_updateBy_fkey`)
- `public.sentimentPunchIns`.userMasterId → `public.userMasters`.userMasterID (`sentimentPunchIns_userMasterId_fkey`)
- `public.serviceCharges`.createBy → `public.userMasters`.userMasterID (`serviceCharges_createBy_fkey`)
- `public.serviceCharges`.deleteBy → `public.userMasters`.userMasterID (`serviceCharges_deleteBy_fkey`)
- `public.serviceCharges`.updateBy → `public.userMasters`.userMasterID (`serviceCharges_updateBy_fkey`)
- `public.shiftRosters`.createBy → `public.userMasters`.userMasterID (`shiftRosters_createBy_fkey`)
- `public.shiftRosters`.shiftID → `public.shifts`.shiftID (`shiftRosters_shiftID_fkey`)
- `public.shiftRosters`.userMasterID → `public.userMasters`.userMasterID (`shiftRosters_userMasterID_fkey`)
- `public.shifts`.companyMasterID → `public.companyMasters`.companyMasterID (`shifts_companyMasterID_fkey`)
- `public.shortLeaveAuthorizations`.createBy → `public.userMasters`.userMasterID (`shortLeaveAuthorizations_createBy_fkey`)
- `public.shortLeaveAuthorizations`.deleteBy → `public.userMasters`.userMasterID (`shortLeaveAuthorizations_deleteBy_fkey`)
- `public.shortLeaveAuthorizations`.updateBy → `public.userMasters`.userMasterID (`shortLeaveAuthorizations_updateBy_fkey`)
- `public.shortLeaveAuthorizations`.userMasterID → `public.userMasters`.userMasterID (`shortLeaveAuthorizations_userMasterID_fkey`)
- `public.shortLeaves`.createBy → `public.userMasters`.userMasterID (`shortLeaves_createBy_fkey`)
- `public.shortLeaves`.deleteBy → `public.userMasters`.userMasterID (`shortLeaves_deleteBy_fkey`)
- `public.shortLeaves`.updateBy → `public.userMasters`.userMasterID (`shortLeaves_updateBy_fkey`)
- `public.sites`.branchMasterID → `public.branchMasters`.branchMasterID (`sites_branchMasterID_fkey`)
- `public.sites`.companyMasterID → `public.companyMasters`.companyMasterID (`sites_companyMasterID_fkey`)
- `public.sites`.createBy → `public.userMasters`.userMasterID (`sites_createBy_fkey`)
- `public.sites`.deleteBy → `public.userMasters`.userMasterID (`sites_deleteBy_fkey`)
- `public.sites`.updateBy → `public.userMasters`.userMasterID (`sites_updateBy_fkey`)
- `public.skipEmpNCSLDeductions`.createBy → `public.userMasters`.userMasterID (`skipEmpNCSLDeductions_createBy_fkey`)
- `public.skipEmpNCSLDeductions`.deleteBy → `public.userMasters`.userMasterID (`skipEmpNCSLDeductions_deleteBy_fkey`)
- `public.skipEmpNCSLDeductions`.updateBy → `public.userMasters`.userMasterID (`skipEmpNCSLDeductions_updateBy_fkey`)
- `public.sn_codes`.userMasterID → `public.userMasters`.userMasterID (`sn_codes_userMasterID_fkey`)
- `public.task_reminders`.receiverId → `public.userMasters`.userMasterID (`task_reminders_receiverId_fkey`)
- `public.task_reminders`.userMasterID → `public.userMasters`.userMasterID (`task_reminders_userMasterID_fkey`)
- `public.terminationLetters`.companyMasterID → `public.companyMasters`.companyMasterID (`terminationLetters_companyMasterID_fkey`)
- `public.ticketCategories`.companyMasterId → `public.companyMasters`.companyMasterID (`ticketCategories_companyMasterId_fkey`)
- `public.ticketCategories`.createBy → `public.userMasters`.userMasterID (`ticketCategories_createdBy_fkey`)
- `public.ticketCategories`.defaultAssignee → `public.userMasters`.userMasterID (`ticketCategories_defaultAssignee_fkey`)
- `public.ticketCategories`.deleteBy → `public.userMasters`.userMasterID (`ticketCategories_deletedBy_fkey`)
- `public.ticketCategories`.updateBy → `public.userMasters`.userMasterID (`ticketCategories_updatedBy_fkey`)
- `public.ticketSubCategories`.createBy → `public.userMasters`.userMasterID (`ticketSubCategories_createdBy_fkey`)
- `public.ticketSubCategories`.defaultAssignee → `public.userMasters`.userMasterID (`ticketSubCategories_defaultAssignee_fkey`)
- `public.ticketSubCategories`.deleteBy → `public.userMasters`.userMasterID (`ticketSubCategories_deletedBy_fkey`)
- `public.ticketSubCategories`.updateBy → `public.userMasters`.userMasterID (`ticketSubCategories_updatedBy_fkey`)
- `public.ticketUpdates`.createBy → `public.userMasters`.userMasterID (`ticketUpdates_createBy_fkey`)
- `public.tickets`.assignee → `public.userMasters`.userMasterID (`tickets_assignee_fkey`)
- `public.tickets`.createBy → `public.userMasters`.userMasterID (`tickets_createBy_fkey`)
- `public.tickets`.deleteBy → `public.userMasters`.userMasterID (`tickets_deleteBy_fkey`)
- `public.tickets`.updateBy → `public.userMasters`.userMasterID (`tickets_updateBy_fkey`)
- `public.uniformDetails`.createBy → `public.userMasters`.userMasterID (`uniformDetails_createBy_fkey`)
- `public.uniformDetails`.deleteBy → `public.userMasters`.userMasterID (`uniformDetails_deleteBy_fkey`)
- `public.uniformDetails`.updateBy → `public.userMasters`.userMasterID (`uniformDetails_updateBy_fkey`)
- `public.uniformDetails`.userMasterID → `public.userMasters`.userMasterID (`uniformDetails_userMasterID_fkey`)
- `public.userActivities`.userMasterId → `public.userMasters`.userMasterID (`userActivities_userMasterId_fkey`)
- `public.userAddresses`.userMasterID → `public.userMasters`.userMasterID (`userAddresses_userMasterID_fkey`)
- `public.userChats`.userMasterID → `public.userMasters`.userMasterID (`userChats_userMasterID_fkey`)
- `public.userDocuments`.userMasterID → `public.userMasters`.userMasterID (`userDocuments_userMasterID_fkey`)
- `public.userEducations`.userMasterID → `public.userMasters`.userMasterID (`userEducations_userMasterID_fkey`)
- `public.userExpenses`.userMasterID → `public.userMasters`.userMasterID (`userExpenses_userMasterID_fkey`)
- `public.userExperiences`.userMasterID → `public.userMasters`.userMasterID (`userExperiences_userMasterID_fkey`)
- `public.userFamilies`.userMasterID → `public.userMasters`.userMasterID (`userFamilies_userMasterID_fkey`)
- `public.userInboxes`.assignedBy → `public.userMasters`.userMasterID (`userInboxes_assignedBy_fkey`)
- `public.userInboxes`.assignedTo → `public.userMasters`.userMasterID (`userInboxes_assignedTo_fkey`)
- `public.userInboxes`.companyMasterID → `public.companyMasters`.companyMasterID (`userInboxes_companyMasterID_fkey`)
- `public.userLeaveLapses`.updateBy → `public.userMasters`.userMasterID (`userLeaveLapses_updateBy_fkey`)
- `public.userLeaveTransactions`.LeaveTranId → `public.hrLeaveTypes`.LeaveTranId (`userLeaveTransactions_LeaveTranId_fkey`)
- `public.userLeaveTransactions`.createBy → `public.userMasters`.userMasterID (`userLeaveTransactions_createBy_fkey`)
- `public.userLeaveTransactions`.updateBy → `public.userMasters`.userMasterID (`userLeaveTransactions_updateBy_fkey`)
- `public.userLeaves`.updateBy → `public.userMasters`.userMasterID (`userLeaves_updateBy_fkey`)
- `public.userLogs`.companyMasterID → `public.companyMasters`.companyMasterID (`userLogs_companyMasterID_fkey`)
- `public.userMasters`.createBy → `public.userMasters`.userMasterID (`userMasters_createBy_fkey`)
- `public.userMasters`.updateBy → `public.userMasters`.userMasterID (`userMasters_updateBy_fkey`)
- `public.userRightsMasters`.roleMasterID → `public.roleMasters`.roleMasterID (`userRightsMasters_roleMasterID_fkey`)
- `public.userRightsMasters`.userMasterID → `public.userMasters`.userMasterID (`userRightsMasters_userMasterID_fkey`)
- `public.userRoles`.createBy → `public.userMasters`.userMasterID (`userRoles_createBy_fkey`)
- `public.userShortLeaves`.createBy → `public.userMasters`.userMasterID (`userShortLeaves_createBy_fkey`)
- `public.userShortLeaves`.deleteBy → `public.userMasters`.userMasterID (`userShortLeaves_deleteBy_fkey`)
- `public.userShortLeaves`.updateBy → `public.userMasters`.userMasterID (`userShortLeaves_updateBy_fkey`)
- `public.userShortLeaves`.userMasterID → `public.userMasters`.userMasterID (`userShortLeaves_userMasterID_fkey`)
- `public.userSkills`.updateBy → `public.userMasters`.userMasterID (`userSkills_updateBy_fkey`)
- `public.userSkills`.userMasterID → `public.userMasters`.userMasterID (`userSkills_userMasterID_fkey`)
- `public.userTasks`.updateBy → `public.userMasters`.userMasterID (`userTasks_updateBy_fkey`)
- `public.userTrackings`.companyMasterID → `public.companyMasters`.companyMasterID (`userTrackings_companyMasterID_fkey`)
- `public.userTrackings`.userMasterID → `public.userMasters`.userMasterID (`userTrackings_userMasterID_fkey`)
- `public.visitFormCustomizes`.companyMasterID → `public.companyMasters`.companyMasterID (`visitFormCustomizes_companyMasterID_fkey`)
- `public.visitReportCustomizes`.companyMasterID → `public.companyMasters`.companyMasterID (`visitReportCustomizes_companyMasterID_fkey`)
- `public.visitReportMasters`.companyMasterID → `public.companyMasters`.companyMasterID (`visitReportMasters_companyMasterID_fkey`)
- `public.visits`.assignID → `public.userMasters`.userMasterID (`visits_assignID_fkey`)
- `public.visits`.companyMasterID → `public.companyMasters`.companyMasterID (`visits_companyMasterID_fkey`)
- `public.workingAreas`.createBy → `public.userMasters`.userMasterID (`workingAreas_createBy_fkey`)
- `public.workingAreas`.deleteBy → `public.userMasters`.userMasterID (`workingAreas_deleteBy_fkey`)
- `public.workingAreas`.updateBy → `public.userMasters`.userMasterID (`workingAreas_updateBy_fkey`)
- `public.workingLocations`.companyMasterID → `public.companyMasters`.companyMasterID (`workingLocations_companyMasterID_fkey`)
- `public.workingLocations`.updateBy → `public.userMasters`.userMasterID (`workingLocations_updateBy_fkey`)

## Deferrability

- Explicitly `DEFERRABLE`: 0 incoming column-pair rows.
- `NOT DEFERRABLE` (explicit or PostgreSQL default): 588 incoming column-pair rows.

## Count reconciliation and schema limits

The schema contains 804 FK column-pair rows in total; 588 distinct constraints point to the 21 registration tables. This matches the previously reported 588 only if that earlier figure counts incoming constraints (not unique child tables). The incoming list contains 588 column-pair rows and 588 distinct constraints.

Nullable status was read from the child table column declaration. Every incoming FK column matched a child-column declaration.
The dump describes declared schema constraints only; it cannot establish data-dependent company ownership, whether a related table holds shared master/configuration rows, or which records are safe to delete. Such tables require data/application-level investigation before reset decisions.
