-- Defaults and primary-key constraints extracted from the schema-only dump.

-- TOC entry 6807 (class 2604 OID 38229)
-- Name: AuthorizationCriteriaMasters AuthorizationCriteriaID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."AuthorizationCriteriaMasters" ALTER COLUMN "AuthorizationCriteriaID" SET DEFAULT nextval('public."AuthorizationCriteriaMasters_AuthorizationCriteriaID_seq"'::regclass);


--


-- TOC entry 6809 (class 2604 OID 38230)
-- Name: AuthorizationRequests AuthorizationRequestId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."AuthorizationRequests" ALTER COLUMN "AuthorizationRequestId" SET DEFAULT nextval('public."AuthorizationRequests_AuthorizationRequestId_seq"'::regclass);


--


-- TOC entry 6810 (class 2604 OID 38231)
-- Name: ESICSetups ESICSetupID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ESICSetups" ALTER COLUMN "ESICSetupID" SET DEFAULT nextval('public."ESICSetups_ESICSetupID_seq"'::regclass);


--


-- TOC entry 6812 (class 2604 OID 38232)
-- Name: Mailfields mailfieldsid; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."Mailfields" ALTER COLUMN mailfieldsid SET DEFAULT nextval('public."Mailfields_mailfieldsid_seq"'::regclass);


--


-- TOC entry 6814 (class 2604 OID 38233)
-- Name: MasterAdmins adminid; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."MasterAdmins" ALTER COLUMN adminid SET DEFAULT nextval('public."MasterAdmins_adminid_seq"'::regclass);


--


-- TOC entry 6815 (class 2604 OID 38234)
-- Name: ModuleDetails moduleDetailsID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ModuleDetails" ALTER COLUMN "moduleDetailsID" SET DEFAULT nextval('public."ModuleDetails_moduleDetailsID_seq"'::regclass);


--


-- TOC entry 6817 (class 2604 OID 38235)
-- Name: ModuleLists moduleId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ModuleLists" ALTER COLUMN "moduleId" SET DEFAULT nextval('public."ModuleLists_moduleId_seq"'::regclass);


--


-- TOC entry 6819 (class 2604 OID 38236)
-- Name: Ndacategories Ndacategoryid; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."Ndacategories" ALTER COLUMN "Ndacategoryid" SET DEFAULT nextval('public."Ndacategories_Ndacategoryid_seq"'::regclass);


--


-- TOC entry 6821 (class 2604 OID 38237)
-- Name: NotificationPolicies notificationPolicyID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."NotificationPolicies" ALTER COLUMN "notificationPolicyID" SET DEFAULT nextval('public."NotificationPolicies_notificationPolicyID_seq"'::regclass);


--


-- TOC entry 6826 (class 2604 OID 38238)
-- Name: OverTimeCalculationMains overTimeCalculationMainID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."OverTimeCalculationMains" ALTER COLUMN "overTimeCalculationMainID" SET DEFAULT nextval('public."OverTimeCalculationMains_overTimeCalculationMainID_seq"'::regclass);


--


-- TOC entry 6827 (class 2604 OID 38239)
-- Name: OverTimeCalculations OverTimeID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."OverTimeCalculations" ALTER COLUMN "OverTimeID" SET DEFAULT nextval('public."OverTimeCalculations_OverTimeID_seq"'::regclass);


--


-- TOC entry 6828 (class 2604 OID 38240)
-- Name: OverTimePolicies overTimePolicyID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."OverTimePolicies" ALTER COLUMN "overTimePolicyID" SET DEFAULT nextval('public."OverTimePolicies_overTimePolicyID_seq"'::regclass);


--


-- TOC entry 6830 (class 2604 OID 38241)
-- Name: PFSetups PFSetupID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."PFSetups" ALTER COLUMN "PFSetupID" SET DEFAULT nextval('public."PFSetups_PFSetupID_seq"'::regclass);


--


-- TOC entry 6831 (class 2604 OID 38242)
-- Name: Payheadmasters payheadMasterId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."Payheadmasters" ALTER COLUMN "payheadMasterId" SET DEFAULT nextval('public."Payheadmasters_payheadMasterId_seq"'::regclass);


--


-- TOC entry 6834 (class 2604 OID 38243)
-- Name: ToursMasters ToursMasterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ToursMasters" ALTER COLUMN "ToursMasterID" SET DEFAULT nextval('public."ToursMasters_ToursMasterID_seq"'::regclass);


--


-- TOC entry 6836 (class 2604 OID 38244)
-- Name: TrackingKMs TrackingKMID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."TrackingKMs" ALTER COLUMN "TrackingKMID" SET DEFAULT nextval('public."TrackingKMs_TrackingKMID_seq"'::regclass);


--


-- TOC entry 6839 (class 2604 OID 38245)
-- Name: TrackingOutageCategories trackingCategoryID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."TrackingOutageCategories" ALTER COLUMN "trackingCategoryID" SET DEFAULT nextval('public."TrackingOutageCategories_trackingCategoryID_seq"'::regclass);


--


-- TOC entry 6841 (class 2604 OID 38246)
-- Name: TrackingOutageCategoryDetails categoryDetailsID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."TrackingOutageCategoryDetails" ALTER COLUMN "categoryDetailsID" SET DEFAULT nextval('public."TrackingOutageCategoryDetails_categoryDetailsID_seq"'::regclass);


--


-- TOC entry 6843 (class 2604 OID 38247)
-- Name: Trackings UserTrackingID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."Trackings" ALTER COLUMN "UserTrackingID" SET DEFAULT nextval('public."Trackings_UserTrackingID_seq"'::regclass);


--


-- TOC entry 6846 (class 2604 OID 38248)
-- Name: YTDIncomeTaxSlabs id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."YTDIncomeTaxSlabs" ALTER COLUMN id SET DEFAULT nextval('public."YTDIncomeTaxSlabs_id_seq"'::regclass);


--


-- TOC entry 6848 (class 2604 OID 38249)
-- Name: advancePayments advancePaymentID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."advancePayments" ALTER COLUMN "advancePaymentID" SET DEFAULT nextval('public."advancePayments_advancePaymentID_seq"'::regclass);


--


-- TOC entry 6852 (class 2604 OID 38250)
-- Name: aiBiometrics aiBiometricID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."aiBiometrics" ALTER COLUMN "aiBiometricID" SET DEFAULT nextval('public."aiBiometrics_aiBiometricID_seq"'::regclass);


--


-- TOC entry 6853 (class 2604 OID 38251)
-- Name: allocateOfficeExpenseRights allocateOfficeExpenseRightsID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."allocateOfficeExpenseRights" ALTER COLUMN "allocateOfficeExpenseRightsID" SET DEFAULT nextval('public."allocateOfficeExpenseRights_allocateOfficeExpenseRightsID_seq"'::regclass);


--


-- TOC entry 6855 (class 2604 OID 38252)
-- Name: announcements announcementID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.announcements ALTER COLUMN "announcementID" SET DEFAULT nextval('public."announcements_announcementID_seq"'::regclass);


--


-- TOC entry 6857 (class 2604 OID 38253)
-- Name: anonymousFeedbacks AnonymousFeedbackID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."anonymousFeedbacks" ALTER COLUMN "AnonymousFeedbackID" SET DEFAULT nextval('public."anonymousFeedbacks_AnonymousFeedbackID_seq"'::regclass);


--


-- TOC entry 6859 (class 2604 OID 38254)
-- Name: appVersions appVersionID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."appVersions" ALTER COLUMN "appVersionID" SET DEFAULT nextval('public."appVersions_appVersionID_seq"'::regclass);


--


-- TOC entry 6860 (class 2604 OID 38255)
-- Name: appointmentLetters appointmentLetterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."appointmentLetters" ALTER COLUMN "appointmentLetterID" SET DEFAULT nextval('public."appointmentLetters_appointmentLetterID_seq"'::regclass);


--


-- TOC entry 6863 (class 2604 OID 38256)
-- Name: approvedLeaveAuthorizations approvedLeaveAuthorizationID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."approvedLeaveAuthorizations" ALTER COLUMN "approvedLeaveAuthorizationID" SET DEFAULT nextval('public."approvedLeaveAuthorizations_approvedLeaveAuthorizationID_seq"'::regclass);


--


-- TOC entry 6865 (class 2604 OID 38257)
-- Name: assetCategories assetCategoryID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."assetCategories" ALTER COLUMN "assetCategoryID" SET DEFAULT nextval('public."assetCategories_assetCategoryID_seq"'::regclass);


--


-- TOC entry 6867 (class 2604 OID 38258)
-- Name: assetMasters assetMasterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."assetMasters" ALTER COLUMN "assetMasterID" SET DEFAULT nextval('public."assetMasters_assetMasterID_seq"'::regclass);


--


-- TOC entry 6869 (class 2604 OID 38259)
-- Name: assignAssetToEmployees assignAssetToEmployeeID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."assignAssetToEmployees" ALTER COLUMN "assignAssetToEmployeeID" SET DEFAULT nextval('public."assignAssetToEmployees_assignAssetToEmployeeID_seq"'::regclass);


--


-- TOC entry 6871 (class 2604 OID 38260)
-- Name: attedanceCorrections AttendanceCorrectionID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attedanceCorrections" ALTER COLUMN "AttendanceCorrectionID" SET DEFAULT nextval('public."attedanceCorrections_AttendanceCorrectionID_seq"'::regclass);


--


-- TOC entry 6873 (class 2604 OID 38261)
-- Name: attendanceBonusPolicies attendanceBonusPolicyId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceBonusPolicies" ALTER COLUMN "attendanceBonusPolicyId" SET DEFAULT nextval('public."attendanceBonusPolicies_attendanceBonusPolicyId_seq"'::regclass);


--


-- TOC entry 6876 (class 2604 OID 38262)
-- Name: attendanceCorrectionAuthorizations id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceCorrectionAuthorizations" ALTER COLUMN id SET DEFAULT nextval('public."attendanceCorrectionAuthorizations_id_seq"'::regclass);


--


-- TOC entry 6878 (class 2604 OID 38263)
-- Name: attendanceCorrectionLogs id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceCorrectionLogs" ALTER COLUMN id SET DEFAULT nextval('public."attendanceCorrectionLogs_id_seq"'::regclass);


--


-- TOC entry 6879 (class 2604 OID 38264)
-- Name: attendanceCorrectionReasons attendanceCorrectionReasonID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceCorrectionReasons" ALTER COLUMN "attendanceCorrectionReasonID" SET DEFAULT nextval('public."attendanceCorrectionReasons_attendanceCorrectionReasonID_seq"'::regclass);


--


-- TOC entry 6881 (class 2604 OID 38265)
-- Name: attendanceCorrectionRequests attendanceCorrectionRequestId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceCorrectionRequests" ALTER COLUMN "attendanceCorrectionRequestId" SET DEFAULT nextval('public."attendanceCorrectionRequests_attendanceCorrectionRequestId_seq"'::regclass);


--


-- TOC entry 6885 (class 2604 OID 38266)
-- Name: attendancePolicies attendancePolicyID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendancePolicies" ALTER COLUMN "attendancePolicyID" SET DEFAULT nextval('public."attendancePolicies_attendancePolicyID_seq"'::regclass);


--


-- TOC entry 6891 (class 2604 OID 38267)
-- Name: attendanceTransactions AttendanceTransID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceTransactions" ALTER COLUMN "AttendanceTransID" SET DEFAULT nextval('public."attendanceTransactions_AttendanceTransID_seq"'::regclass);


--


-- TOC entry 6893 (class 2604 OID 38268)
-- Name: attendancelogs attendanceLogID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.attendancelogs ALTER COLUMN "attendanceLogID" SET DEFAULT nextval('public."attendancelogs_attendanceLogID_seq"'::regclass);


--


-- TOC entry 6894 (class 2604 OID 38269)
-- Name: auditLogs auditLogsID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."auditLogs" ALTER COLUMN "auditLogsID" SET DEFAULT nextval('public."auditLogs_auditLogsID_seq"'::regclass);


--


-- TOC entry 6895 (class 2604 OID 38270)
-- Name: authorizationDetails AuthorizationDetailsId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."authorizationDetails" ALTER COLUMN "AuthorizationDetailsId" SET DEFAULT nextval('public."authorizationDetails_AuthorizationDetailsId_seq"'::regclass);


--


-- TOC entry 6897 (class 2604 OID 38271)
-- Name: authorizationMasters authorizationMasterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."authorizationMasters" ALTER COLUMN "authorizationMasterID" SET DEFAULT nextval('public."authorizationMasters_authorizationMasterID_seq"'::regclass);


--


-- TOC entry 6899 (class 2604 OID 38272)
-- Name: autoMailSetups id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."autoMailSetups" ALTER COLUMN id SET DEFAULT nextval('public."autoMailSetups_id_seq"'::regclass);


--


-- TOC entry 6901 (class 2604 OID 38273)
-- Name: bankBranches bankBranchID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."bankBranches" ALTER COLUMN "bankBranchID" SET DEFAULT nextval('public."bankBranches_bankBranchID_seq"'::regclass);


--


-- TOC entry 6903 (class 2604 OID 38274)
-- Name: bankMasters bankMasterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."bankMasters" ALTER COLUMN "bankMasterID" SET DEFAULT nextval('public."bankMasters_bankMasterID_seq"'::regclass);


--


-- TOC entry 6905 (class 2604 OID 38275)
-- Name: bankStatementFormats bankStatementFormatID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."bankStatementFormats" ALTER COLUMN "bankStatementFormatID" SET DEFAULT nextval('public."bankStatementFormats_bankStatementFormatID_seq"'::regclass);


--


-- TOC entry 6906 (class 2604 OID 38276)
-- Name: biometricLogs biometricLogsID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."biometricLogs" ALTER COLUMN "biometricLogsID" SET DEFAULT nextval('public."biometricLogs_biometricLogsID_seq"'::regclass);


--


-- TOC entry 6907 (class 2604 OID 38277)
-- Name: biometricUsers biometricUserID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."biometricUsers" ALTER COLUMN "biometricUserID" SET DEFAULT nextval('public."biometricUsers_biometricUserID_seq"'::regclass);


--


-- TOC entry 6909 (class 2604 OID 38278)
-- Name: biometric_integrations biometricIntegrationID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.biometric_integrations ALTER COLUMN "biometricIntegrationID" SET DEFAULT nextval('public."biometric_integrations_biometricIntegrationID_seq"'::regclass);


--


-- TOC entry 6911 (class 2604 OID 38279)
-- Name: bonusPolicies bonusPolicyId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."bonusPolicies" ALTER COLUMN "bonusPolicyId" SET DEFAULT nextval('public."bonusPolicies_bonusPolicyId_seq"'::regclass);


--


-- TOC entry 6913 (class 2604 OID 38280)
-- Name: branchMasters branchMasterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."branchMasters" ALTER COLUMN "branchMasterID" SET DEFAULT nextval('public."branchMasters_branchMasterID_seq"'::regclass);


--


-- TOC entry 6915 (class 2604 OID 38281)
-- Name: callFollowups callFollowUpID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."callFollowups" ALTER COLUMN "callFollowUpID" SET DEFAULT nextval('public."callFollowups_callFollowUpID_seq"'::regclass);


--


-- TOC entry 6917 (class 2604 OID 38282)
-- Name: canteenLogs canteenLogsID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."canteenLogs" ALTER COLUMN "canteenLogsID" SET DEFAULT nextval('public."canteenLogs_canteenLogsID_seq"'::regclass);


--


-- TOC entry 6918 (class 2604 OID 38283)
-- Name: checklistQuestions checkListQuestionID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."checklistQuestions" ALTER COLUMN "checkListQuestionID" SET DEFAULT nextval('public."checklistQuestions_checkListQuestionID_seq"'::regclass);


--


-- TOC entry 6920 (class 2604 OID 38284)
-- Name: checklists checkListID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.checklists ALTER COLUMN "checkListID" SET DEFAULT nextval('public."checklists_checkListID_seq"'::regclass);


--


-- TOC entry 6922 (class 2604 OID 38285)
-- Name: cityMasters cityMasterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."cityMasters" ALTER COLUMN "cityMasterID" SET DEFAULT nextval('public."cityMasters_cityMasterID_seq"'::regclass);


--


-- TOC entry 6924 (class 2604 OID 38286)
-- Name: coffMasters coffMasterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."coffMasters" ALTER COLUMN "coffMasterID" SET DEFAULT nextval('public."coffMasters_coffMasterID_seq"'::regclass);


--


-- TOC entry 6926 (class 2604 OID 38287)
-- Name: companyDocumentTypes companyDocumentTypeID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyDocumentTypes" ALTER COLUMN "companyDocumentTypeID" SET DEFAULT nextval('public."companyDocumentTypes_companyDocumentTypeID_seq"'::regclass);


--


-- TOC entry 6928 (class 2604 OID 38288)
-- Name: companyDocuments companyDocumentID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyDocuments" ALTER COLUMN "companyDocumentID" SET DEFAULT nextval('public."companyDocuments_companyDocumentID_seq"'::regclass);


--


-- TOC entry 6930 (class 2604 OID 38289)
-- Name: companyLetterFormats companyLetterFormatID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyLetterFormats" ALTER COLUMN "companyLetterFormatID" SET DEFAULT nextval('public."companyLetterFormats_companyLetterFormatID_seq"'::regclass);


--


-- TOC entry 6932 (class 2604 OID 38290)
-- Name: companyLetterheads companyLetterheadID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyLetterheads" ALTER COLUMN "companyLetterheadID" SET DEFAULT nextval('public."companyLetterheads_companyLetterheadID_seq"'::regclass);


--


-- TOC entry 6934 (class 2604 OID 38291)
-- Name: companyMasters companyMasterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyMasters" ALTER COLUMN "companyMasterID" SET DEFAULT nextval('public."companyMasters_companyMasterID_seq"'::regclass);


--


-- TOC entry 6939 (class 2604 OID 38292)
-- Name: companyNotificationSetups id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyNotificationSetups" ALTER COLUMN id SET DEFAULT nextval('public."companyNotificationSetups_id_seq"'::regclass);


--


-- TOC entry 6940 (class 2604 OID 38293)
-- Name: companyProgresses companyProgressID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyProgresses" ALTER COLUMN "companyProgressID" SET DEFAULT nextval('public."companyProgresses_companyProgressID_seq"'::regclass);


--


-- TOC entry 6942 (class 2604 OID 38294)
-- Name: companyRegisters companyRegisterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyRegisters" ALTER COLUMN "companyRegisterID" SET DEFAULT nextval('public."companyRegisters_companyRegisterID_seq"'::regclass);


--


-- TOC entry 6943 (class 2604 OID 38295)
-- Name: companyServiceStatuses CompanyServiceStatusID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyServiceStatuses" ALTER COLUMN "CompanyServiceStatusID" SET DEFAULT nextval('public."companyServiceStatuses_CompanyServiceStatusID_seq"'::regclass);


--


-- TOC entry 6945 (class 2604 OID 38296)
-- Name: companySubscriptions companyPlanMasterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companySubscriptions" ALTER COLUMN "companyPlanMasterID" SET DEFAULT nextval('public."companySubscriptions_companyPlanMasterID_seq"'::regclass);


--


-- TOC entry 6947 (class 2604 OID 38297)
-- Name: companyTrainings companyTrainingID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyTrainings" ALTER COLUMN "companyTrainingID" SET DEFAULT nextval('public."companyTrainings_companyTrainingID_seq"'::regclass);


--


-- TOC entry 6949 (class 2604 OID 38298)
-- Name: companyTypes companyTypeID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyTypes" ALTER COLUMN "companyTypeID" SET DEFAULT nextval('public."companyTypes_companyTypeID_seq"'::regclass);


--


-- TOC entry 6950 (class 2604 OID 38299)
-- Name: companywiseReports companywiseReportID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companywiseReports" ALTER COLUMN "companywiseReportID" SET DEFAULT nextval('public."companywiseReports_companywiseReportID_seq"'::regclass);


--


-- TOC entry 6952 (class 2604 OID 38300)
-- Name: compensatoryOffAuthorizations CompensatoryOffAuthorizationID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."compensatoryOffAuthorizations" ALTER COLUMN "CompensatoryOffAuthorizationID" SET DEFAULT nextval('public."compensatoryOffAuthorizations_CompensatoryOffAuthorizationI_seq"'::regclass);


--


-- TOC entry 6954 (class 2604 OID 38301)
-- Name: contractors contractorId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.contractors ALTER COLUMN "contractorId" SET DEFAULT nextval('public."contractors_contractorId_seq"'::regclass);


--


-- TOC entry 6956 (class 2604 OID 38302)
-- Name: corporations id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.corporations ALTER COLUMN id SET DEFAULT nextval('public.corporations_id_seq'::regclass);


--


-- TOC entry 6957 (class 2604 OID 38303)
-- Name: costCenters costCenterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."costCenters" ALTER COLUMN "costCenterID" SET DEFAULT nextval('public."costCenters_costCenterID_seq"'::regclass);


--


-- TOC entry 6959 (class 2604 OID 38304)
-- Name: countryMasters countryMasterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."countryMasters" ALTER COLUMN "countryMasterID" SET DEFAULT nextval('public."countryMasters_countryMasterID_seq"'::regclass);


--


-- TOC entry 6961 (class 2604 OID 38305)
-- Name: customers customerID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.customers ALTER COLUMN "customerID" SET DEFAULT nextval('public."customers_customerID_seq"'::regclass);


--


-- TOC entry 6963 (class 2604 OID 38306)
-- Name: customizeProfiles customizeProfileID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."customizeProfiles" ALTER COLUMN "customizeProfileID" SET DEFAULT nextval('public."customizeProfiles_customizeProfileID_seq"'::regclass);


--


-- TOC entry 6964 (class 2604 OID 38307)
-- Name: dailyTasks dailyTaskID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."dailyTasks" ALTER COLUMN "dailyTaskID" SET DEFAULT nextval('public."dailyTasks_dailyTaskID_seq"'::regclass);


--


-- TOC entry 6966 (class 2604 OID 38308)
-- Name: datewiseAttendancepolicies datewiseAttendancepolicyID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."datewiseAttendancepolicies" ALTER COLUMN "datewiseAttendancepolicyID" SET DEFAULT nextval('public."datewiseAttendancepolicies_datewiseAttendancepolicyID_seq"'::regclass);


--


-- TOC entry 6967 (class 2604 OID 38309)
-- Name: dealerPlans dealerPlanID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."dealerPlans" ALTER COLUMN "dealerPlanID" SET DEFAULT nextval('public."dealerPlans_dealerPlanID_seq"'::regclass);


--


-- TOC entry 6969 (class 2604 OID 38310)
-- Name: dealerSubscriptions dealerSubscriptionID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."dealerSubscriptions" ALTER COLUMN "dealerSubscriptionID" SET DEFAULT nextval('public."dealerSubscriptions_dealerSubscriptionID_seq"'::regclass);


--


-- TOC entry 6971 (class 2604 OID 38311)
-- Name: departments departmentId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.departments ALTER COLUMN "departmentId" SET DEFAULT nextval('public."departments_departmentId_seq"'::regclass);


--


-- TOC entry 6972 (class 2604 OID 38312)
-- Name: depositcategories depositcategoryid; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.depositcategories ALTER COLUMN depositcategoryid SET DEFAULT nextval('public.depositcategories_depositcategoryid_seq'::regclass);


--


-- TOC entry 6974 (class 2604 OID 38313)
-- Name: deposits depositId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.deposits ALTER COLUMN "depositId" SET DEFAULT nextval('public."deposits_depositId_seq"'::regclass);


--


-- TOC entry 6976 (class 2604 OID 38314)
-- Name: designationWiseDocuments designationWiseDocumentID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."designationWiseDocuments" ALTER COLUMN "designationWiseDocumentID" SET DEFAULT nextval('public."designationWiseDocuments_designationWiseDocumentID_seq"'::regclass);


--


-- TOC entry 6980 (class 2604 OID 38315)
-- Name: designations designationId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.designations ALTER COLUMN "designationId" SET DEFAULT nextval('public."designations_designationId_seq"'::regclass);


--


-- TOC entry 6981 (class 2604 OID 38316)
-- Name: discrepancyLetters discrepancyLetterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."discrepancyLetters" ALTER COLUMN "discrepancyLetterID" SET DEFAULT nextval('public."discrepancyLetters_discrepancyLetterID_seq"'::regclass);


--


-- TOC entry 6984 (class 2604 OID 38317)
-- Name: districtMasters districtID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."districtMasters" ALTER COLUMN "districtID" SET DEFAULT nextval('public."districtMasters_districtID_seq"'::regclass);


--


-- TOC entry 6986 (class 2604 OID 38318)
-- Name: divisions id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.divisions ALTER COLUMN id SET DEFAULT nextval('public.divisions_id_seq'::regclass);


--


-- TOC entry 6988 (class 2604 OID 38319)
-- Name: documentLists documentListID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."documentLists" ALTER COLUMN "documentListID" SET DEFAULT nextval('public."documentLists_documentListID_seq"'::regclass);


--


-- TOC entry 6990 (class 2604 OID 38320)
-- Name: empLeavePolicies id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."empLeavePolicies" ALTER COLUMN id SET DEFAULT nextval('public."empLeavePolicies_id_seq"'::regclass);


--


-- TOC entry 6992 (class 2604 OID 38321)
-- Name: empLetterHeads empLetterId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."empLetterHeads" ALTER COLUMN "empLetterId" SET DEFAULT nextval('public."empLetterHeads_empLetterId_seq"'::regclass);


--


-- TOC entry 6994 (class 2604 OID 38322)
-- Name: empNCSLDeductions id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."empNCSLDeductions" ALTER COLUMN id SET DEFAULT nextval('public."empNCSLDeductions_id_seq"'::regclass);


--


-- TOC entry 6996 (class 2604 OID 38323)
-- Name: employeeAccidents AccidentID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeAccidents" ALTER COLUMN "AccidentID" SET DEFAULT nextval('public."employeeAccidents_AccidentID_seq"'::regclass);


--


-- TOC entry 6998 (class 2604 OID 38324)
-- Name: employeeAttendanceBonusPolicies employeeAttendanceBonusID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeAttendanceBonusPolicies" ALTER COLUMN "employeeAttendanceBonusID" SET DEFAULT nextval('public."employeeAttendanceBonusPolicies_employeeAttendanceBonusID_seq"'::regclass);


--


-- TOC entry 7000 (class 2604 OID 38325)
-- Name: employeeAttendancePolicies employeeAttendancePolicyID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeAttendancePolicies" ALTER COLUMN "employeeAttendancePolicyID" SET DEFAULT nextval('public."employeeAttendancePolicies_employeeAttendancePolicyID_seq"'::regclass);


--


-- TOC entry 7002 (class 2604 OID 38326)
-- Name: employeeBonus id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeBonus" ALTER COLUMN id SET DEFAULT nextval('public."employeeBonus_id_seq"'::regclass);


--


-- TOC entry 7004 (class 2604 OID 38327)
-- Name: employeeBonusPolicies id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeBonusPolicies" ALTER COLUMN id SET DEFAULT nextval('public."employeeBonusPolicies_id_seq"'::regclass);


--


-- TOC entry 7006 (class 2604 OID 38328)
-- Name: employeeBranches employeeBranchID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeBranches" ALTER COLUMN "employeeBranchID" SET DEFAULT nextval('public."employeeBranches_employeeBranchID_seq"'::regclass);


--


-- TOC entry 7008 (class 2604 OID 38329)
-- Name: employeeDeclarations employeeDeclarationID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeDeclarations" ALTER COLUMN "employeeDeclarationID" SET DEFAULT nextval('public."employeeDeclarations_employeeDeclarationID_seq"'::regclass);


--


-- TOC entry 7011 (class 2604 OID 38330)
-- Name: employeeDepartments employeeDepartmentID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeDepartments" ALTER COLUMN "employeeDepartmentID" SET DEFAULT nextval('public."employeeDepartments_employeeDepartmentID_seq"'::regclass);


--


-- TOC entry 7013 (class 2604 OID 38331)
-- Name: employeeDesignations employeeDesignationID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeDesignations" ALTER COLUMN "employeeDesignationID" SET DEFAULT nextval('public."employeeDesignations_employeeDesignationID_seq"'::regclass);


--


-- TOC entry 7015 (class 2604 OID 38332)
-- Name: employeeDigitalSignatures employeeDigitalSignatureID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeDigitalSignatures" ALTER COLUMN "employeeDigitalSignatureID" SET DEFAULT nextval('public."employeeDigitalSignatures_employeeDigitalSignatureID_seq"'::regclass);


--


-- TOC entry 7017 (class 2604 OID 38333)
-- Name: employeeDiscrepancyLetters employeeDiscrepancyLetterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeDiscrepancyLetters" ALTER COLUMN "employeeDiscrepancyLetterID" SET DEFAULT nextval('public."employeeDiscrepancyLetters_employeeDiscrepancyLetterID_seq"'::regclass);


--


-- TOC entry 7019 (class 2604 OID 38334)
-- Name: employeeDivisions id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeDivisions" ALTER COLUMN id SET DEFAULT nextval('public."employeeDivisions_id_seq"'::regclass);


--


-- TOC entry 7021 (class 2604 OID 38335)
-- Name: employeeEmployeements employeeEmployeementId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeEmployeements" ALTER COLUMN "employeeEmployeementId" SET DEFAULT nextval('public."employeeEmployeements_employeeEmployeementId_seq"'::regclass);


--


-- TOC entry 7023 (class 2604 OID 38336)
-- Name: employeeFoodAllowancePolicies id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeFoodAllowancePolicies" ALTER COLUMN id SET DEFAULT nextval('public."employeeFoodAllowancePolicies_id_seq"'::regclass);


--


-- TOC entry 7025 (class 2604 OID 38337)
-- Name: employeeGatepassCheckInOuts id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGatepassCheckInOuts" ALTER COLUMN id SET DEFAULT nextval('public."employeeGatepassCheckInOuts_id_seq"'::regclass);


--


-- TOC entry 7027 (class 2604 OID 38338)
-- Name: employeeGatepasses id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGatepasses" ALTER COLUMN id SET DEFAULT nextval('public."employeeGatepasses_id_seq"'::regclass);


--


-- TOC entry 7028 (class 2604 OID 38339)
-- Name: employeeGoalReviewFeedbacks id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoalReviewFeedbacks" ALTER COLUMN id SET DEFAULT nextval('public."employeeGoalReviewFeedbacks_id_seq"'::regclass);


--


-- TOC entry 7030 (class 2604 OID 38340)
-- Name: employeeGoalReviewers id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoalReviewers" ALTER COLUMN id SET DEFAULT nextval('public."employeeGoalReviewers_id_seq"'::regclass);


--


-- TOC entry 7031 (class 2604 OID 38341)
-- Name: employeeGoalReviews id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoalReviews" ALTER COLUMN id SET DEFAULT nextval('public."employeeGoalReviews_id_seq"'::regclass);


--


-- TOC entry 7033 (class 2604 OID 38342)
-- Name: employeeGoalUpdates id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoalUpdates" ALTER COLUMN id SET DEFAULT nextval('public."employeeGoalUpdates_id_seq"'::regclass);


--


-- TOC entry 7034 (class 2604 OID 38343)
-- Name: employeeGoals id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoals" ALTER COLUMN id SET DEFAULT nextval('public."employeeGoals_id_seq"'::regclass);


--


-- TOC entry 7041 (class 2604 OID 38344)
-- Name: employeeHolidayPolicies employeeholidayPolicyID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeHolidayPolicies" ALTER COLUMN "employeeholidayPolicyID" SET DEFAULT nextval('public."employeeHolidayPolicies_employeeholidayPolicyID_seq"'::regclass);


--


-- TOC entry 7043 (class 2604 OID 38345)
-- Name: employeeJoiningDetails employeeJoiningDetailId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeJoiningDetails" ALTER COLUMN "employeeJoiningDetailId" SET DEFAULT nextval('public."employeeJoiningDetails_employeeJoiningDetailId_seq"'::regclass);


--


-- TOC entry 7049 (class 2604 OID 38346)
-- Name: employeeJoiningDetailsChanges employeeJoiningDetailChangesId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeJoiningDetailsChanges" ALTER COLUMN "employeeJoiningDetailChangesId" SET DEFAULT nextval('public."employeeJoiningDetailsChanges_employeeJoiningDetailChangesI_seq"'::regclass);


--


-- TOC entry 7051 (class 2604 OID 38347)
-- Name: employeeJoiningRequests employeeJoiningRequestID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeJoiningRequests" ALTER COLUMN "employeeJoiningRequestID" SET DEFAULT nextval('public."employeeJoiningRequests_employeeJoiningRequestID_seq"'::regclass);


--


-- TOC entry 7054 (class 2604 OID 38348)
-- Name: employeeLateEarlyPolicies employeeLateEarlyPolicyID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeLateEarlyPolicies" ALTER COLUMN "employeeLateEarlyPolicyID" SET DEFAULT nextval('public."employeeLateEarlyPolicies_employeeLateEarlyPolicyID_seq"'::regclass);


--


-- TOC entry 7056 (class 2604 OID 38349)
-- Name: employeeLeavePolicies id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeLeavePolicies" ALTER COLUMN id SET DEFAULT nextval('public."employeeLeavePolicies_id_seq"'::regclass);


--


-- TOC entry 7074 (class 2604 OID 38350)
-- Name: employeeNdas employeeNdaid; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeNdas" ALTER COLUMN "employeeNdaid" SET DEFAULT nextval('public."employeeNdas_employeeNdaid_seq"'::regclass);


--


-- TOC entry 7076 (class 2604 OID 38351)
-- Name: employeePayments employeePaymentId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeePayments" ALTER COLUMN "employeePaymentId" SET DEFAULT nextval('public."employeePayments_employeePaymentId_seq"'::regclass);


--


-- TOC entry 7078 (class 2604 OID 38352)
-- Name: employeePenalties employeePenaltyID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeePenalties" ALTER COLUMN "employeePenaltyID" SET DEFAULT nextval('public."employeePenalties_employeePenaltyID_seq"'::regclass);


--


-- TOC entry 7080 (class 2604 OID 38353)
-- Name: employeePerformanceReviews id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeePerformanceReviews" ALTER COLUMN id SET DEFAULT nextval('public."employeePerformanceReviews_id_seq"'::regclass);


--


-- TOC entry 7082 (class 2604 OID 38354)
-- Name: employeeProjects employeeProjectID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeProjects" ALTER COLUMN "employeeProjectID" SET DEFAULT nextval('public."employeeProjects_employeeProjectID_seq"'::regclass);


--


-- TOC entry 7084 (class 2604 OID 38355)
-- Name: employeeRentedResidences id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeRentedResidences" ALTER COLUMN id SET DEFAULT nextval('public."employeeRentedResidences_id_seq"'::regclass);


--


-- TOC entry 7087 (class 2604 OID 38356)
-- Name: employeeRepayments id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeRepayments" ALTER COLUMN id SET DEFAULT nextval('public."employeeRepayments_id_seq"'::regclass);


--


-- TOC entry 7089 (class 2604 OID 38357)
-- Name: employeeReportTos employeeReportToID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeReportTos" ALTER COLUMN "employeeReportToID" SET DEFAULT nextval('public."employeeReportTos_employeeReportToID_seq"'::regclass);


--


-- TOC entry 7091 (class 2604 OID 38358)
-- Name: employeeSalaryPolicies employeeSalaryPolicyID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeSalaryPolicies" ALTER COLUMN "employeeSalaryPolicyID" SET DEFAULT nextval('public."employeeSalaryPolicies_employeeSalaryPolicyID_seq"'::regclass);


--


-- TOC entry 7093 (class 2604 OID 38359)
-- Name: employeeShifts employeeShiftID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeShifts" ALTER COLUMN "employeeShiftID" SET DEFAULT nextval('public."employeeShifts_employeeShiftID_seq"'::regclass);


--


-- TOC entry 7095 (class 2604 OID 38360)
-- Name: employeeShortLeavePolicies id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeShortLeavePolicies" ALTER COLUMN id SET DEFAULT nextval('public."employeeShortLeavePolicies_id_seq"'::regclass);


--


-- TOC entry 7097 (class 2604 OID 38361)
-- Name: employeeSkillCategories id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeSkillCategories" ALTER COLUMN id SET DEFAULT nextval('public."employeeSkillCategories_id_seq"'::regclass);


--


-- TOC entry 7099 (class 2604 OID 38362)
-- Name: employeeTaxRegimes employeeTaxRegimeID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeTaxRegimes" ALTER COLUMN "employeeTaxRegimeID" SET DEFAULT nextval('public."employeeTaxRegimes_employeeTaxRegimeID_seq"'::regclass);


--


-- TOC entry 7101 (class 2604 OID 38363)
-- Name: employeeWeekOffs employeeWeekOffID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeWeekOffs" ALTER COLUMN "employeeWeekOffID" SET DEFAULT nextval('public."employeeWeekOffs_employeeWeekOffID_seq"'::regclass);


--


-- TOC entry 7103 (class 2604 OID 38364)
-- Name: employeeWorkingAreas id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeWorkingAreas" ALTER COLUMN id SET DEFAULT nextval('public."employeeWorkingAreas_id_seq"'::regclass);


--


-- TOC entry 7105 (class 2604 OID 38365)
-- Name: employeeWorkingLocations employeeWorkingLocationID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeWorkingLocations" ALTER COLUMN "employeeWorkingLocationID" SET DEFAULT nextval('public."employeeWorkingLocations_employeeWorkingLocationID_seq"'::regclass);


--


-- TOC entry 7107 (class 2604 OID 38366)
-- Name: employeeincentives employeeincentiveID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.employeeincentives ALTER COLUMN "employeeincentiveID" SET DEFAULT nextval('public."employeeincentives_employeeincentiveID_seq"'::regclass);


--


-- TOC entry 7109 (class 2604 OID 38367)
-- Name: employeements employeementId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.employeements ALTER COLUMN "employeementId" SET DEFAULT nextval('public."employeements_employeementId_seq"'::regclass);


--


-- TOC entry 7110 (class 2604 OID 38368)
-- Name: erpAcountMasters erpAcountMasterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."erpAcountMasters" ALTER COLUMN "erpAcountMasterID" SET DEFAULT nextval('public."erpAcountMasters_erpAcountMasterID_seq"'::regclass);


--


-- TOC entry 7111 (class 2604 OID 38369)
-- Name: erpIntegrations erpIntegrationID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."erpIntegrations" ALTER COLUMN "erpIntegrationID" SET DEFAULT nextval('public."erpIntegrations_erpIntegrationID_seq"'::regclass);


--


-- TOC entry 7112 (class 2604 OID 38370)
-- Name: esicFamilyDetails esicFamilyDetailsID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."esicFamilyDetails" ALTER COLUMN "esicFamilyDetailsID" SET DEFAULT nextval('public."esicFamilyDetails_esicFamilyDetailsID_seq"'::regclass);


--


-- TOC entry 7114 (class 2604 OID 38371)
-- Name: executionStatuses executionStatusID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."executionStatuses" ALTER COLUMN "executionStatusID" SET DEFAULT nextval('public."executionStatuses_executionStatusID_seq"'::regclass);


--


-- TOC entry 7116 (class 2604 OID 38372)
-- Name: expenseAuthorizationDeletes expenseAuthorizationDeletedataID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."expenseAuthorizationDeletes" ALTER COLUMN "expenseAuthorizationDeletedataID" SET DEFAULT nextval('public."expenseAuthorizationDeletes_expenseAuthorizationDeletedataI_seq"'::regclass);


--


-- TOC entry 7117 (class 2604 OID 38373)
-- Name: expenseAuthorizations AuthorizationRequestId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."expenseAuthorizations" ALTER COLUMN "AuthorizationRequestId" SET DEFAULT nextval('public."expenseAuthorizations_AuthorizationRequestId_seq"'::regclass);


--


-- TOC entry 7119 (class 2604 OID 38374)
-- Name: expenseCategories expenseCategoryId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."expenseCategories" ALTER COLUMN "expenseCategoryId" SET DEFAULT nextval('public."expenseCategories_expenseCategoryId_seq"'::regclass);


--


-- TOC entry 7121 (class 2604 OID 38375)
-- Name: expenseHeads expenseHeadId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."expenseHeads" ALTER COLUMN "expenseHeadId" SET DEFAULT nextval('public."expenseHeads_expenseHeadId_seq"'::regclass);


--


-- TOC entry 7123 (class 2604 OID 38376)
-- Name: expensePayments ExpensePaymentID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."expensePayments" ALTER COLUMN "ExpensePaymentID" SET DEFAULT nextval('public."expensePayments_ExpensePaymentID_seq"'::regclass);


--


-- TOC entry 7126 (class 2604 OID 38377)
-- Name: expensePriceRules expensePriceRuleID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."expensePriceRules" ALTER COLUMN "expensePriceRuleID" SET DEFAULT nextval('public."expensePriceRules_expensePriceRuleID_seq"'::regclass);


--


-- TOC entry 7128 (class 2604 OID 38378)
-- Name: experienceLetters experienceLetterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."experienceLetters" ALTER COLUMN "experienceLetterID" SET DEFAULT nextval('public."experienceLetters_experienceLetterID_seq"'::regclass);


--


-- TOC entry 7131 (class 2604 OID 38379)
-- Name: extraDays extraDaysID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."extraDays" ALTER COLUMN "extraDaysID" SET DEFAULT nextval('public."extraDays_extraDaysID_seq"'::regclass);


--


-- TOC entry 7133 (class 2604 OID 38380)
-- Name: extraDaysAuthorizations extraDaysAuthorizationID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."extraDaysAuthorizations" ALTER COLUMN "extraDaysAuthorizationID" SET DEFAULT nextval('public."extraDaysAuthorizations_extraDaysAuthorizationID_seq"'::regclass);


--


-- TOC entry 7135 (class 2604 OID 38381)
-- Name: foodAllowancePolicies id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."foodAllowancePolicies" ALTER COLUMN id SET DEFAULT nextval('public."foodAllowancePolicies_id_seq"'::regclass);


--


-- TOC entry 7140 (class 2604 OID 38382)
-- Name: foodAllowancePolicyDetails id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."foodAllowancePolicyDetails" ALTER COLUMN id SET DEFAULT nextval('public."foodAllowancePolicyDetails_id_seq"'::regclass);


--


-- TOC entry 7141 (class 2604 OID 38383)
-- Name: form16children Form16ChildID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.form16children ALTER COLUMN "Form16ChildID" SET DEFAULT nextval('public."form16children_Form16ChildID_seq"'::regclass);


--


-- TOC entry 7143 (class 2604 OID 38384)
-- Name: form16s Form16ID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.form16s ALTER COLUMN "Form16ID" SET DEFAULT nextval('public."form16s_Form16ID_seq"'::regclass);


--


-- TOC entry 7146 (class 2604 OID 38385)
-- Name: formAuthorizationDetails AuthorizationDetailsId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."formAuthorizationDetails" ALTER COLUMN "AuthorizationDetailsId" SET DEFAULT nextval('public."formAuthorizationDetails_AuthorizationDetailsId_seq"'::regclass);


--


-- TOC entry 7148 (class 2604 OID 38386)
-- Name: formMasters formMasterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."formMasters" ALTER COLUMN "formMasterID" SET DEFAULT nextval('public."formMasters_formMasterID_seq"'::regclass);


--


-- TOC entry 7150 (class 2604 OID 38387)
-- Name: gatePassAuthorizations AuthorizationRequestId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."gatePassAuthorizations" ALTER COLUMN "AuthorizationRequestId" SET DEFAULT nextval('public."gatePassAuthorizations_AuthorizationRequestId_seq"'::regclass);


--


-- TOC entry 7152 (class 2604 OID 38388)
-- Name: gatePasses gatePassid; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."gatePasses" ALTER COLUMN "gatePassid" SET DEFAULT nextval('public."gatePasses_gatePassid_seq"'::regclass);


--


-- TOC entry 7154 (class 2604 OID 38389)
-- Name: goalMasters id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."goalMasters" ALTER COLUMN id SET DEFAULT nextval('public."goalMasters_id_seq"'::regclass);


--


-- TOC entry 7156 (class 2604 OID 38390)
-- Name: goalSettings id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."goalSettings" ALTER COLUMN id SET DEFAULT nextval('public."goalSettings_id_seq"'::regclass);


--


-- TOC entry 7157 (class 2604 OID 38391)
-- Name: gradeSalaryStructures gradeSalaryStructureID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."gradeSalaryStructures" ALTER COLUMN "gradeSalaryStructureID" SET DEFAULT nextval('public."gradeSalaryStructures_gradeSalaryStructureID_seq"'::regclass);


--


-- TOC entry 7159 (class 2604 OID 38392)
-- Name: gradeStructures gradeStructureID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."gradeStructures" ALTER COLUMN "gradeStructureID" SET DEFAULT nextval('public."gradeStructures_gradeStructureID_seq"'::regclass);


--


-- TOC entry 7163 (class 2604 OID 38393)
-- Name: holidayLists holidayListID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."holidayLists" ALTER COLUMN "holidayListID" SET DEFAULT nextval('public."holidayLists_holidayListID_seq"'::regclass);


--


-- TOC entry 7165 (class 2604 OID 38394)
-- Name: holidayPolicies holidayPolicyID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."holidayPolicies" ALTER COLUMN "holidayPolicyID" SET DEFAULT nextval('public."holidayPolicies_holidayPolicyID_seq"'::regclass);


--


-- TOC entry 7167 (class 2604 OID 38395)
-- Name: hrLeaveBalances LeaveBalTranId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrLeaveBalances" ALTER COLUMN "LeaveBalTranId" SET DEFAULT nextval('public."hrLeaveBalances_LeaveBalTranId_seq"'::regclass);


--


-- TOC entry 7168 (class 2604 OID 38396)
-- Name: hrLeaveMasters LeaveID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrLeaveMasters" ALTER COLUMN "LeaveID" SET DEFAULT nextval('public."hrLeaveMasters_LeaveID_seq"'::regclass);


--


-- TOC entry 7170 (class 2604 OID 38397)
-- Name: hrLeaveMonthlyTrans AttnTranId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrLeaveMonthlyTrans" ALTER COLUMN "AttnTranId" SET DEFAULT nextval('public."hrLeaveMonthlyTrans_AttnTranId_seq"'::regclass);


--


-- TOC entry 7173 (class 2604 OID 38398)
-- Name: hrLeaveTypes LeaveTranId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrLeaveTypes" ALTER COLUMN "LeaveTranId" SET DEFAULT nextval('public."hrLeaveTypes_LeaveTranId_seq"'::regclass);


--


-- TOC entry 7175 (class 2604 OID 38399)
-- Name: hrSalaryFieldChildren salaryFieldChildID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrSalaryFieldChildren" ALTER COLUMN "salaryFieldChildID" SET DEFAULT nextval('public."hrSalaryFieldChildren_salaryFieldChildID_seq"'::regclass);


--


-- TOC entry 7177 (class 2604 OID 38400)
-- Name: hrSalaryFields salaryFieldID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrSalaryFields" ALTER COLUMN "salaryFieldID" SET DEFAULT nextval('public."hrSalaryFields_salaryFieldID_seq"'::regclass);


--


-- TOC entry 7179 (class 2604 OID 38401)
-- Name: hrSalaryMasters salaryMasterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrSalaryMasters" ALTER COLUMN "salaryMasterID" SET DEFAULT nextval('public."hrSalaryMasters_salaryMasterID_seq"'::regclass);


--


-- TOC entry 7183 (class 2604 OID 38402)
-- Name: hrSalarySlips hrSalarySlipID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrSalarySlips" ALTER COLUMN "hrSalarySlipID" SET DEFAULT nextval('public."hrSalarySlips_hrSalarySlipID_seq"'::regclass);


--


-- TOC entry 7186 (class 2604 OID 38403)
-- Name: hrSalaryTrasactions userSalaryTranID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrSalaryTrasactions" ALTER COLUMN "userSalaryTranID" SET DEFAULT nextval('public."hrSalaryTrasactions_userSalaryTranID_seq"'::regclass);


--


-- TOC entry 7189 (class 2604 OID 38404)
-- Name: hrToolKits hrTollKitID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrToolKits" ALTER COLUMN "hrTollKitID" SET DEFAULT nextval('public."hrToolKits_hrTollKitID_seq"'::regclass);


--


-- TOC entry 7191 (class 2604 OID 38405)
-- Name: incentivetypes IncentivetypeID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.incentivetypes ALTER COLUMN "IncentivetypeID" SET DEFAULT nextval('public."incentivetypes_IncentivetypeID_seq"'::regclass);


--


-- TOC entry 7193 (class 2604 OID 38406)
-- Name: incomeTaxSlabMasters incomeTaxSlabMasterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."incomeTaxSlabMasters" ALTER COLUMN "incomeTaxSlabMasterID" SET DEFAULT nextval('public."incomeTaxSlabMasters_incomeTaxSlabMasterID_seq"'::regclass);


--


-- TOC entry 7195 (class 2604 OID 38407)
-- Name: incomeTaxSlabs incomeTaxSlabID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."incomeTaxSlabs" ALTER COLUMN "incomeTaxSlabID" SET DEFAULT nextval('public."incomeTaxSlabs_incomeTaxSlabID_seq"'::regclass);


--


-- TOC entry 7197 (class 2604 OID 38408)
-- Name: incrementAuthorizations AuthorizationRequestId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."incrementAuthorizations" ALTER COLUMN "AuthorizationRequestId" SET DEFAULT nextval('public."incrementAuthorizations_AuthorizationRequestId_seq"'::regclass);


--


-- TOC entry 7198 (class 2604 OID 38409)
-- Name: incrementLetters incrementLetterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."incrementLetters" ALTER COLUMN "incrementLetterID" SET DEFAULT nextval('public."incrementLetters_incrementLetterID_seq"'::regclass);


--


-- TOC entry 7201 (class 2604 OID 38410)
-- Name: investmentdetails InvestmentDetailsID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.investmentdetails ALTER COLUMN "InvestmentDetailsID" SET DEFAULT nextval('public."investmentdetails_InvestmentDetailsID_seq"'::regclass);


--


-- TOC entry 7203 (class 2604 OID 38411)
-- Name: jobApplications jobApplicationID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."jobApplications" ALTER COLUMN "jobApplicationID" SET DEFAULT nextval('public."jobApplications_jobApplicationID_seq"'::regclass);


--


-- TOC entry 7207 (class 2604 OID 38412)
-- Name: jobPostings jobPostingID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."jobPostings" ALTER COLUMN "jobPostingID" SET DEFAULT nextval('public."jobPostings_jobPostingID_seq"'::regclass);


--


-- TOC entry 7209 (class 2604 OID 38413)
-- Name: jobRoleClassifications jobRoleClassificationID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."jobRoleClassifications" ALTER COLUMN "jobRoleClassificationID" SET DEFAULT nextval('public."jobRoleClassifications_jobRoleClassificationID_seq"'::regclass);


--


-- TOC entry 7211 (class 2604 OID 38414)
-- Name: joiningDocumentTypes joiningDocumentMasterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."joiningDocumentTypes" ALTER COLUMN "joiningDocumentMasterID" SET DEFAULT nextval('public."joiningDocumentTypes_joiningDocumentMasterID_seq"'::regclass);


--


-- TOC entry 7218 (class 2604 OID 38415)
-- Name: joiningDocuments joiningDocumentID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."joiningDocuments" ALTER COLUMN "joiningDocumentID" SET DEFAULT nextval('public."joiningDocuments_joiningDocumentID_seq"'::regclass);


--


-- TOC entry 7220 (class 2604 OID 38416)
-- Name: joiningLetters joiningLetterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."joiningLetters" ALTER COLUMN "joiningLetterID" SET DEFAULT nextval('public."joiningLetters_joiningLetterID_seq"'::regclass);


--


-- TOC entry 7223 (class 2604 OID 38417)
-- Name: kpiMasters id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."kpiMasters" ALTER COLUMN id SET DEFAULT nextval('public."kpiMasters_id_seq"'::regclass);


--


-- TOC entry 7225 (class 2604 OID 38418)
-- Name: kraMasters id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."kraMasters" ALTER COLUMN id SET DEFAULT nextval('public."kraMasters_id_seq"'::regclass);


--


-- TOC entry 7226 (class 2604 OID 38419)
-- Name: lateEarlyPolicies lateEarlyPolicyMasterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."lateEarlyPolicies" ALTER COLUMN "lateEarlyPolicyMasterID" SET DEFAULT nextval('public."lateEarlyPolicies_lateEarlyPolicyMasterID_seq"'::regclass);


--


-- TOC entry 7238 (class 2604 OID 38420)
-- Name: lcegPenalties id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."lcegPenalties" ALTER COLUMN id SET DEFAULT nextval('public."lcegPenalties_id_seq"'::regclass);


--


-- TOC entry 7240 (class 2604 OID 38421)
-- Name: leadMasters leadMasterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."leadMasters" ALTER COLUMN "leadMasterID" SET DEFAULT nextval('public."leadMasters_leadMasterID_seq"'::regclass);


--


-- TOC entry 7242 (class 2604 OID 38422)
-- Name: leaveAuthorizations AuthorizationRequestId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."leaveAuthorizations" ALTER COLUMN "AuthorizationRequestId" SET DEFAULT nextval('public."leaveAuthorizations_AuthorizationRequestId_seq"'::regclass);


--


-- TOC entry 7244 (class 2604 OID 38423)
-- Name: leaveEncashments id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."leaveEncashments" ALTER COLUMN id SET DEFAULT nextval('public."leaveEncashments_id_seq"'::regclass);


--


-- TOC entry 7247 (class 2604 OID 38424)
-- Name: letterFields letterFieldsID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."letterFields" ALTER COLUMN "letterFieldsID" SET DEFAULT nextval('public."letterFields_letterFieldsID_seq"'::regclass);


--


-- TOC entry 7249 (class 2604 OID 38425)
-- Name: letterHeadSetups letterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."letterHeadSetups" ALTER COLUMN "letterID" SET DEFAULT nextval('public."letterHeadSetups_letterID_seq"'::regclass);


--


-- TOC entry 7251 (class 2604 OID 38426)
-- Name: letterTemplateEditors letterTemplateID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."letterTemplateEditors" ALTER COLUMN "letterTemplateID" SET DEFAULT nextval('public."letterTemplateEditors_letterTemplateID_seq"'::regclass);


--


-- TOC entry 7253 (class 2604 OID 38427)
-- Name: letterTemplateTypes letterTypeID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."letterTemplateTypes" ALTER COLUMN "letterTypeID" SET DEFAULT nextval('public."letterTemplateTypes_letterTypeID_seq"'::regclass);


--


-- TOC entry 7254 (class 2604 OID 38428)
-- Name: loanAdvances LoanAdvanceID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."loanAdvances" ALTER COLUMN "LoanAdvanceID" SET DEFAULT nextval('public."loanAdvances_LoanAdvanceID_seq"'::regclass);


--


-- TOC entry 7255 (class 2604 OID 38429)
-- Name: loanMasters LoanID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."loanMasters" ALTER COLUMN "LoanID" SET DEFAULT nextval('public."loanMasters_LoanID_seq"'::regclass);


--


-- TOC entry 7260 (class 2604 OID 38430)
-- Name: loanTransactions LoanTrasactionId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."loanTransactions" ALTER COLUMN "LoanTrasactionId" SET DEFAULT nextval('public."loanTransactions_LoanTrasactionId_seq"'::regclass);


--


-- TOC entry 7264 (class 2604 OID 38431)
-- Name: mailConfigurations mailConfigurationID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."mailConfigurations" ALTER COLUMN "mailConfigurationID" SET DEFAULT nextval('public."mailConfigurations_mailConfigurationID_seq"'::regclass);


--


-- TOC entry 7266 (class 2604 OID 38432)
-- Name: mailCrons id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."mailCrons" ALTER COLUMN id SET DEFAULT nextval('public."mailCrons_id_seq"'::regclass);


--


-- TOC entry 7268 (class 2604 OID 38433)
-- Name: mailTemplateEditors mailTemplateID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."mailTemplateEditors" ALTER COLUMN "mailTemplateID" SET DEFAULT nextval('public."mailTemplateEditors_mailTemplateID_seq"'::regclass);


--


-- TOC entry 7269 (class 2604 OID 38434)
-- Name: mailTemplateTypes mailTypeID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."mailTemplateTypes" ALTER COLUMN "mailTypeID" SET DEFAULT nextval('public."mailTemplateTypes_mailTypeID_seq"'::regclass);


--


-- TOC entry 7270 (class 2604 OID 38435)
-- Name: manualIncomeTaxdeductions manualIncomeTaxdeductionID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."manualIncomeTaxdeductions" ALTER COLUMN "manualIncomeTaxdeductionID" SET DEFAULT nextval('public."manualIncomeTaxdeductions_manualIncomeTaxdeductionID_seq"'::regclass);


--


-- TOC entry 7272 (class 2604 OID 38436)
-- Name: manualOldAttendances ManualOldAttendanceID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."manualOldAttendances" ALTER COLUMN "ManualOldAttendanceID" SET DEFAULT nextval('public."manualOldAttendances_ManualOldAttendanceID_seq"'::regclass);


--


-- TOC entry 7274 (class 2604 OID 38437)
-- Name: meetingPlaces meetingPlaceid; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."meetingPlaces" ALTER COLUMN "meetingPlaceid" SET DEFAULT nextval('public."meetingPlaces_meetingPlaceid_seq"'::regclass);


--


-- TOC entry 7276 (class 2604 OID 38438)
-- Name: menuClicks menuClickId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."menuClicks" ALTER COLUMN "menuClickId" SET DEFAULT nextval('public."menuClicks_menuClickId_seq"'::regclass);


--


-- TOC entry 7278 (class 2604 OID 38439)
-- Name: minWagesMasters id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."minWagesMasters" ALTER COLUMN id SET DEFAULT nextval('public."minWagesMasters_id_seq"'::regclass);


--


-- TOC entry 7280 (class 2604 OID 38440)
-- Name: monthlySkillsetsforms monthlySkillsetsFormID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."monthlySkillsetsforms" ALTER COLUMN "monthlySkillsetsFormID" SET DEFAULT nextval('public."monthlySkillsetsforms_monthlySkillsetsFormID_seq"'::regclass);


--


-- TOC entry 7284 (class 2604 OID 38441)
-- Name: notificationCrons id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."notificationCrons" ALTER COLUMN id SET DEFAULT nextval('public."notificationCrons_id_seq"'::regclass);


--


-- TOC entry 7286 (class 2604 OID 38442)
-- Name: offerLetters offerLetterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."offerLetters" ALTER COLUMN "offerLetterID" SET DEFAULT nextval('public."offerLetters_offerLetterID_seq"'::regclass);


--


-- TOC entry 7289 (class 2604 OID 38443)
-- Name: officeExpenseAdvances officeExpenseAdvanceID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."officeExpenseAdvances" ALTER COLUMN "officeExpenseAdvanceID" SET DEFAULT nextval('public."officeExpenseAdvances_officeExpenseAdvanceID_seq"'::regclass);


--


-- TOC entry 7291 (class 2604 OID 38444)
-- Name: officeExpenseAuths officeExpenseAuthRequestId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."officeExpenseAuths" ALTER COLUMN "officeExpenseAuthRequestId" SET DEFAULT nextval('public."officeExpenseAuths_officeExpenseAuthRequestId_seq"'::regclass);


--


-- TOC entry 7293 (class 2604 OID 38445)
-- Name: officeExpenseCategories officeExpenseCategoryID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."officeExpenseCategories" ALTER COLUMN "officeExpenseCategoryID" SET DEFAULT nextval('public."officeExpenseCategories_officeExpenseCategoryID_seq"'::regclass);


--


-- TOC entry 7295 (class 2604 OID 38446)
-- Name: officeExpenseHeads officeExpenseHeadID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."officeExpenseHeads" ALTER COLUMN "officeExpenseHeadID" SET DEFAULT nextval('public."officeExpenseHeads_officeExpenseHeadID_seq"'::regclass);


--


-- TOC entry 7297 (class 2604 OID 38447)
-- Name: officeExpenseTransactions officeExpenseTransactionID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."officeExpenseTransactions" ALTER COLUMN "officeExpenseTransactionID" SET DEFAULT nextval('public."officeExpenseTransactions_officeExpenseTransactionID_seq"'::regclass);


--


-- TOC entry 7299 (class 2604 OID 38448)
-- Name: officeExpenses officeExpenseID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."officeExpenses" ALTER COLUMN "officeExpenseID" SET DEFAULT nextval('public."officeExpenses_officeExpenseID_seq"'::regclass);


--


-- TOC entry 7301 (class 2604 OID 38449)
-- Name: operations operationID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.operations ALTER COLUMN "operationID" SET DEFAULT nextval('public."operations_operationID_seq"'::regclass);


--


-- TOC entry 7303 (class 2604 OID 38450)
-- Name: orgAuthorizationTypes orgAuthorizationTypeID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."orgAuthorizationTypes" ALTER COLUMN "orgAuthorizationTypeID" SET DEFAULT nextval('public."orgAuthorizationTypes_orgAuthorizationTypeID_seq"'::regclass);


--


-- TOC entry 7305 (class 2604 OID 38451)
-- Name: organizationAuthorizations organizationAuthorizationID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."organizationAuthorizations" ALTER COLUMN "organizationAuthorizationID" SET DEFAULT nextval('public."organizationAuthorizations_organizationAuthorizationID_seq"'::regclass);


--


-- TOC entry 7307 (class 2604 OID 38452)
-- Name: otherPaymentDetails otherPaymentDetailsID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."otherPaymentDetails" ALTER COLUMN "otherPaymentDetailsID" SET DEFAULT nextval('public."otherPaymentDetails_otherPaymentDetailsID_seq"'::regclass);


--


-- TOC entry 7309 (class 2604 OID 38453)
-- Name: outsideNotifications id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."outsideNotifications" ALTER COLUMN id SET DEFAULT nextval('public."outsideNotifications_id_seq"'::regclass);


--


-- TOC entry 7310 (class 2604 OID 38454)
-- Name: overtimeAuthorizations AuthorizationRequestId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."overtimeAuthorizations" ALTER COLUMN "AuthorizationRequestId" SET DEFAULT nextval('public."overtimeAuthorizations_AuthorizationRequestId_seq"'::regclass);


--


-- TOC entry 7312 (class 2604 OID 38455)
-- Name: paySlipGenerators id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."paySlipGenerators" ALTER COLUMN id SET DEFAULT nextval('public."paySlipGenerators_id_seq"'::regclass);


--


-- TOC entry 7314 (class 2604 OID 38456)
-- Name: paySlips id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."paySlips" ALTER COLUMN id SET DEFAULT nextval('public."paySlips_id_seq"'::regclass);


--


-- TOC entry 7315 (class 2604 OID 38457)
-- Name: penalties penaltyID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.penalties ALTER COLUMN "penaltyID" SET DEFAULT nextval('public."penalties_penaltyID_seq"'::regclass);


--


-- TOC entry 7317 (class 2604 OID 38458)
-- Name: performanceReviews id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."performanceReviews" ALTER COLUMN id SET DEFAULT nextval('public."performanceReviews_id_seq"'::regclass);


--


-- TOC entry 7319 (class 2604 OID 38459)
-- Name: pmsPolicies id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."pmsPolicies" ALTER COLUMN id SET DEFAULT nextval('public."pmsPolicies_id_seq"'::regclass);


--


-- TOC entry 7320 (class 2604 OID 38460)
-- Name: pngNationalTaxSlabs id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."pngNationalTaxSlabs" ALTER COLUMN id SET DEFAULT nextval('public."pngNationalTaxSlabs_id_seq"'::regclass);


--


-- TOC entry 7322 (class 2604 OID 38461)
-- Name: policyDocuments id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."policyDocuments" ALTER COLUMN id SET DEFAULT nextval('public."policyDocuments_id_seq"'::regclass);


--


-- TOC entry 7323 (class 2604 OID 38462)
-- Name: preboardingFormCustomizeValues preboardingFormCustomizeValueID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."preboardingFormCustomizeValues" ALTER COLUMN "preboardingFormCustomizeValueID" SET DEFAULT nextval('public."preboardingFormCustomizeValue_preboardingFormCustomizeValue_seq"'::regclass);


--


-- TOC entry 7324 (class 2604 OID 38463)
-- Name: preboardingFormCustomizes preboardingFormCustomizeID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."preboardingFormCustomizes" ALTER COLUMN "preboardingFormCustomizeID" SET DEFAULT nextval('public."preboardingFormCustomizes_preboardingFormCustomizeID_seq"'::regclass);


--


-- TOC entry 7327 (class 2604 OID 38464)
-- Name: preboardingMasters preboardingMasterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."preboardingMasters" ALTER COLUMN "preboardingMasterID" SET DEFAULT nextval('public."preboardingMasters_preboardingMasterID_seq"'::regclass);


--


-- TOC entry 7329 (class 2604 OID 38465)
-- Name: preboardingRequests preboardingRequestID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."preboardingRequests" ALTER COLUMN "preboardingRequestID" SET DEFAULT nextval('public."preboardingRequests_preboardingRequestID_seq"'::regclass);


--


-- TOC entry 7330 (class 2604 OID 38466)
-- Name: preboardings preboardingID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.preboardings ALTER COLUMN "preboardingID" SET DEFAULT nextval('public."preboardings_preboardingID_seq"'::regclass);


--


-- TOC entry 7335 (class 2604 OID 38467)
-- Name: prebordingDocuments prebordingDocID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."prebordingDocuments" ALTER COLUMN "prebordingDocID" SET DEFAULT nextval('public."prebordingDocuments_prebordingDocID_seq"'::regclass);


--


-- TOC entry 7338 (class 2604 OID 38468)
-- Name: previousSalaries id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."previousSalaries" ALTER COLUMN id SET DEFAULT nextval('public."previousSalaries_id_seq"'::regclass);


--


-- TOC entry 7340 (class 2604 OID 38469)
-- Name: probationPolicies probationPolicyID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."probationPolicies" ALTER COLUMN "probationPolicyID" SET DEFAULT nextval('public."probationPolicies_probationPolicyID_seq"'::regclass);


--


-- TOC entry 7342 (class 2604 OID 38470)
-- Name: productMasters productMasterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."productMasters" ALTER COLUMN "productMasterID" SET DEFAULT nextval('public."productMasters_productMasterID_seq"'::regclass);


--


-- TOC entry 7344 (class 2604 OID 38471)
-- Name: productPermissions productPermissionID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."productPermissions" ALTER COLUMN "productPermissionID" SET DEFAULT nextval('public."productPermissions_productPermissionID_seq"'::regclass);


--


-- TOC entry 7346 (class 2604 OID 38472)
-- Name: products productID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.products ALTER COLUMN "productID" SET DEFAULT nextval('public."products_productID_seq"'::regclass);


--


-- TOC entry 7348 (class 2604 OID 38473)
-- Name: professionalTaxSetups professionalTaxSetupID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."professionalTaxSetups" ALTER COLUMN "professionalTaxSetupID" SET DEFAULT nextval('public."professionalTaxSetups_professionalTaxSetupID_seq"'::regclass);


--


-- TOC entry 7350 (class 2604 OID 38474)
-- Name: professionalTaxSlabMasters professionalTaxID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."professionalTaxSlabMasters" ALTER COLUMN "professionalTaxID" SET DEFAULT nextval('public."professionalTaxSlabMasters_professionalTaxID_seq"'::regclass);


--


-- TOC entry 7353 (class 2604 OID 38475)
-- Name: projects projectID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.projects ALTER COLUMN "projectID" SET DEFAULT nextval('public."projects_projectID_seq"'::regclass);


--


-- TOC entry 7355 (class 2604 OID 38476)
-- Name: quartertaxchallans QuarterTaxChallanID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.quartertaxchallans ALTER COLUMN "QuarterTaxChallanID" SET DEFAULT nextval('public."quartertaxchallans_QuarterTaxChallanID_seq"'::regclass);


--


-- TOC entry 7357 (class 2604 OID 38477)
-- Name: resigantionReasons resigantionReasonID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."resigantionReasons" ALTER COLUMN "resigantionReasonID" SET DEFAULT nextval('public."resigantionReasons_resigantionReasonID_seq"'::regclass);


--


-- TOC entry 7358 (class 2604 OID 38478)
-- Name: resignProcesses resignProcessID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."resignProcesses" ALTER COLUMN "resignProcessID" SET DEFAULT nextval('public."resignProcesses_resignProcessID_seq"'::regclass);


--


-- TOC entry 7360 (class 2604 OID 38479)
-- Name: resignTaskAssigns resignTaskAssignID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."resignTaskAssigns" ALTER COLUMN "resignTaskAssignID" SET DEFAULT nextval('public."resignTaskAssigns_resignTaskAssignID_seq"'::regclass);


--


-- TOC entry 7362 (class 2604 OID 38480)
-- Name: resignTasks resignTaskID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."resignTasks" ALTER COLUMN "resignTaskID" SET DEFAULT nextval('public."resignTasks_resignTaskID_seq"'::regclass);


--


-- TOC entry 7364 (class 2604 OID 38481)
-- Name: resignationAuthorizations AuthorizationRequestId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."resignationAuthorizations" ALTER COLUMN "AuthorizationRequestId" SET DEFAULT nextval('public."resignationAuthorizations_AuthorizationRequestId_seq"'::regclass);


--


-- TOC entry 7365 (class 2604 OID 38482)
-- Name: resignations resignationID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.resignations ALTER COLUMN "resignationID" SET DEFAULT nextval('public."resignations_resignationID_seq"'::regclass);


--


-- TOC entry 7367 (class 2604 OID 38483)
-- Name: reviewFormAnswers id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."reviewFormAnswers" ALTER COLUMN id SET DEFAULT nextval('public."reviewFormAnswers_id_seq"'::regclass);


--


-- TOC entry 7368 (class 2604 OID 38484)
-- Name: reviewFormQuestionCategories id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."reviewFormQuestionCategories" ALTER COLUMN id SET DEFAULT nextval('public."reviewFormQuestionCategories_id_seq"'::regclass);


--


-- TOC entry 7369 (class 2604 OID 38485)
-- Name: reviewFormQuestions id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."reviewFormQuestions" ALTER COLUMN id SET DEFAULT nextval('public."reviewFormQuestions_id_seq"'::regclass);


--


-- TOC entry 7370 (class 2604 OID 38486)
-- Name: reviewForms id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."reviewForms" ALTER COLUMN id SET DEFAULT nextval('public."reviewForms_id_seq"'::regclass);


--


-- TOC entry 7371 (class 2604 OID 38487)
-- Name: roleMasterBranchWises roleMasterBranchWiseID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."roleMasterBranchWises" ALTER COLUMN "roleMasterBranchWiseID" SET DEFAULT nextval('public."roleMasterBranchWises_roleMasterBranchWiseID_seq"'::regclass);


--


-- TOC entry 7373 (class 2604 OID 38488)
-- Name: roleMasters roleMasterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."roleMasters" ALTER COLUMN "roleMasterID" SET DEFAULT nextval('public."roleMasters_roleMasterID_seq"'::regclass);


--


-- TOC entry 7375 (class 2604 OID 38489)
-- Name: rolePermissions rolePermissionID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."rolePermissions" ALTER COLUMN "rolePermissionID" SET DEFAULT nextval('public."rolePermissions_rolePermissionID_seq"'::regclass);


--


-- TOC entry 7377 (class 2604 OID 38490)
-- Name: salaryIncrementChildren salaryIncrementChildID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."salaryIncrementChildren" ALTER COLUMN "salaryIncrementChildID" SET DEFAULT nextval('public."salaryIncrementChildren_salaryIncrementChildID_seq"'::regclass);


--


-- TOC entry 7379 (class 2604 OID 38491)
-- Name: salaryIncrements salaryIncrementID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."salaryIncrements" ALTER COLUMN "salaryIncrementID" SET DEFAULT nextval('public."salaryIncrements_salaryIncrementID_seq"'::regclass);


--


-- TOC entry 7381 (class 2604 OID 38492)
-- Name: salaryPolicies salaryPolicyID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."salaryPolicies" ALTER COLUMN "salaryPolicyID" SET DEFAULT nextval('public."salaryPolicies_salaryPolicyID_seq"'::regclass);


--


-- TOC entry 7384 (class 2604 OID 38493)
-- Name: salaryRegisterFormats id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."salaryRegisterFormats" ALTER COLUMN id SET DEFAULT nextval('public."salaryRegisterFormats_id_seq"'::regclass);


--


-- TOC entry 7385 (class 2604 OID 38494)
-- Name: sentimentPunchIns id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."sentimentPunchIns" ALTER COLUMN id SET DEFAULT nextval('public."sentimentPunchIns_id_seq"'::regclass);


--


-- TOC entry 7386 (class 2604 OID 38495)
-- Name: serviceChargeSlabs id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."serviceChargeSlabs" ALTER COLUMN id SET DEFAULT nextval('public."serviceChargeSlabs_id_seq"'::regclass);


--


-- TOC entry 7387 (class 2604 OID 38496)
-- Name: serviceCharges id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."serviceCharges" ALTER COLUMN id SET DEFAULT nextval('public."serviceCharges_id_seq"'::regclass);


--


-- TOC entry 7389 (class 2604 OID 38497)
-- Name: shiftRosters shiftRosterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."shiftRosters" ALTER COLUMN "shiftRosterID" SET DEFAULT nextval('public."shiftRosters_shiftRosterID_seq"'::regclass);


--


-- TOC entry 7391 (class 2604 OID 38498)
-- Name: shiftTimes shiftTimeID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."shiftTimes" ALTER COLUMN "shiftTimeID" SET DEFAULT nextval('public."shiftTimes_shiftTimeID_seq"'::regclass);


--


-- TOC entry 7392 (class 2604 OID 38499)
-- Name: shifts shiftID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.shifts ALTER COLUMN "shiftID" SET DEFAULT nextval('public."shifts_shiftID_seq"'::regclass);


--


-- TOC entry 7395 (class 2604 OID 38500)
-- Name: shortLeaveAuthorizations id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."shortLeaveAuthorizations" ALTER COLUMN id SET DEFAULT nextval('public."shortLeaveAuthorizations_id_seq"'::regclass);


--


-- TOC entry 7397 (class 2604 OID 38501)
-- Name: shortLeaves id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."shortLeaves" ALTER COLUMN id SET DEFAULT nextval('public."shortLeaves_id_seq"'::regclass);


--


-- TOC entry 7399 (class 2604 OID 38502)
-- Name: sites siteID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.sites ALTER COLUMN "siteID" SET DEFAULT nextval('public."sites_siteID_seq"'::regclass);


--


-- TOC entry 7400 (class 2604 OID 38503)
-- Name: skillSets skillSetID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."skillSets" ALTER COLUMN "skillSetID" SET DEFAULT nextval('public."skillSets_skillSetID_seq"'::regclass);


--


-- TOC entry 7402 (class 2604 OID 38504)
-- Name: skillsetsforms skillsetsFormID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.skillsetsforms ALTER COLUMN "skillsetsFormID" SET DEFAULT nextval('public."skillsetsforms_skillsetsFormID_seq"'::regclass);


--


-- TOC entry 7404 (class 2604 OID 38505)
-- Name: skipEmpNCSLDeductions id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."skipEmpNCSLDeductions" ALTER COLUMN id SET DEFAULT nextval('public."skipEmpNCSLDeductions_id_seq"'::regclass);


--


-- TOC entry 7407 (class 2604 OID 38506)
-- Name: sn_codes sn_codeID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.sn_codes ALTER COLUMN "sn_codeID" SET DEFAULT nextval('public."sn_codes_sn_codeID_seq"'::regclass);


--


-- TOC entry 7409 (class 2604 OID 38507)
-- Name: stateMasters stateMasterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."stateMasters" ALTER COLUMN "stateMasterID" SET DEFAULT nextval('public."stateMasters_stateMasterID_seq"'::regclass);


--


-- TOC entry 7411 (class 2604 OID 38508)
-- Name: task_reminders taskReminderID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.task_reminders ALTER COLUMN "taskReminderID" SET DEFAULT nextval('public."task_reminders_taskReminderID_seq"'::regclass);


--


-- TOC entry 7413 (class 2604 OID 38509)
-- Name: taskremarks taskremarkID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.taskremarks ALTER COLUMN "taskremarkID" SET DEFAULT nextval('public."taskremarks_taskremarkID_seq"'::regclass);


--


-- TOC entry 7415 (class 2604 OID 38510)
-- Name: tasks_stages tasks_stagesID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.tasks_stages ALTER COLUMN "tasks_stagesID" SET DEFAULT nextval('public."tasks_stages_tasks_stagesID_seq"'::regclass);


--


-- TOC entry 7417 (class 2604 OID 38511)
-- Name: taxRebates id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."taxRebates" ALTER COLUMN id SET DEFAULT nextval('public."taxRebates_id_seq"'::regclass);


--


-- TOC entry 7419 (class 2604 OID 38512)
-- Name: taxStandardDeductions id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."taxStandardDeductions" ALTER COLUMN id SET DEFAULT nextval('public."taxStandardDeductions_id_seq"'::regclass);


--


-- TOC entry 7421 (class 2604 OID 38513)
-- Name: taxchallanmasters TaxChallanMasterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.taxchallanmasters ALTER COLUMN "TaxChallanMasterID" SET DEFAULT nextval('public."taxchallanmasters_TaxChallanMasterID_seq"'::regclass);


--


-- TOC entry 7423 (class 2604 OID 38514)
-- Name: tdsSections tdsSectionID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."tdsSections" ALTER COLUMN "tdsSectionID" SET DEFAULT nextval('public."tdsSections_tdsSectionID_seq"'::regclass);


--


-- TOC entry 7425 (class 2604 OID 38515)
-- Name: tdsSubSectionCategories tdsSubSectionCategoryID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."tdsSubSectionCategories" ALTER COLUMN "tdsSubSectionCategoryID" SET DEFAULT nextval('public."tdsSubSectionCategories_tdsSubSectionCategoryID_seq"'::regclass);


--


-- TOC entry 7427 (class 2604 OID 38516)
-- Name: tdsSubSectionLimits id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."tdsSubSectionLimits" ALTER COLUMN id SET DEFAULT nextval('public."tdsSubSectionLimits_id_seq"'::regclass);


--


-- TOC entry 7429 (class 2604 OID 38517)
-- Name: tdsSubSections tdsSubSectionID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."tdsSubSections" ALTER COLUMN "tdsSubSectionID" SET DEFAULT nextval('public."tdsSubSections_tdsSubSectionID_seq"'::regclass);


--


-- TOC entry 7431 (class 2604 OID 38518)
-- Name: tdsslabmasters TdsSlabMasterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.tdsslabmasters ALTER COLUMN "TdsSlabMasterID" SET DEFAULT nextval('public."tdsslabmasters_TdsSlabMasterID_seq"'::regclass);


--


-- TOC entry 7433 (class 2604 OID 38519)
-- Name: terminationLetters terminationLetterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."terminationLetters" ALTER COLUMN "terminationLetterID" SET DEFAULT nextval('public."terminationLetters_terminationLetterID_seq"'::regclass);


--


-- TOC entry 7436 (class 2604 OID 38520)
-- Name: tests id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.tests ALTER COLUMN id SET DEFAULT nextval('public.tests_id_seq'::regclass);


--


-- TOC entry 7437 (class 2604 OID 38521)
-- Name: ticketCategories id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ticketCategories" ALTER COLUMN id SET DEFAULT nextval('public."ticketCategories_id_seq"'::regclass);


--


-- TOC entry 7438 (class 2604 OID 38522)
-- Name: ticketSubCategories id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ticketSubCategories" ALTER COLUMN id SET DEFAULT nextval('public."ticketSubCategories_id_seq"'::regclass);


--


-- TOC entry 7439 (class 2604 OID 38523)
-- Name: ticketUpdates id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ticketUpdates" ALTER COLUMN id SET DEFAULT nextval('public."ticketUpdates_id_seq"'::regclass);


--


-- TOC entry 7440 (class 2604 OID 38524)
-- Name: tickets id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.tickets ALTER COLUMN id SET DEFAULT nextval('public.tickets_id_seq'::regclass);


--


-- TOC entry 7443 (class 2604 OID 38525)
-- Name: uniformDetails uniformDetailID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."uniformDetails" ALTER COLUMN "uniformDetailID" SET DEFAULT nextval('public."uniformDetails_uniformDetailID_seq"'::regclass);


--


-- TOC entry 7445 (class 2604 OID 38526)
-- Name: userActivities id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userActivities" ALTER COLUMN id SET DEFAULT nextval('public."userActivities_id_seq"'::regclass);


--


-- TOC entry 7446 (class 2604 OID 38527)
-- Name: userAddresses userAddressID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userAddresses" ALTER COLUMN "userAddressID" SET DEFAULT nextval('public."userAddresses_userAddressID_seq"'::regclass);


--


-- TOC entry 7449 (class 2604 OID 38528)
-- Name: userAnnouncements userAnnouncementID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userAnnouncements" ALTER COLUMN "userAnnouncementID" SET DEFAULT nextval('public."userAnnouncements_userAnnouncementID_seq"'::regclass);


--


-- TOC entry 7451 (class 2604 OID 38529)
-- Name: userChats userChatsID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userChats" ALTER COLUMN "userChatsID" SET DEFAULT nextval('public."userChats_userChatsID_seq"'::regclass);


--


-- TOC entry 7453 (class 2604 OID 38530)
-- Name: userChecklists userChecklistID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userChecklists" ALTER COLUMN "userChecklistID" SET DEFAULT nextval('public."userChecklists_userChecklistID_seq"'::regclass);


--


-- TOC entry 7455 (class 2604 OID 38531)
-- Name: userDocuments userDocumentID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userDocuments" ALTER COLUMN "userDocumentID" SET DEFAULT nextval('public."userDocuments_userDocumentID_seq"'::regclass);


--


-- TOC entry 7459 (class 2604 OID 38532)
-- Name: userEducations userEducationID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userEducations" ALTER COLUMN "userEducationID" SET DEFAULT nextval('public."userEducations_userEducationID_seq"'::regclass);


--


-- TOC entry 7462 (class 2604 OID 38533)
-- Name: userExpenseTransactionDeleteData ExpenseTransactionDeleteDataID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userExpenseTransactionDeleteData" ALTER COLUMN "ExpenseTransactionDeleteDataID" SET DEFAULT nextval('public."userExpenseTransactionDeleteD_ExpenseTransactionDeleteDataI_seq"'::regclass);


--


-- TOC entry 7464 (class 2604 OID 38534)
-- Name: userExpenseTransactions userExpenseTransactionID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userExpenseTransactions" ALTER COLUMN "userExpenseTransactionID" SET DEFAULT nextval('public."userExpenseTransactions_userExpenseTransactionID_seq"'::regclass);


--


-- TOC entry 7466 (class 2604 OID 38535)
-- Name: userExpenses userExpenseID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userExpenses" ALTER COLUMN "userExpenseID" SET DEFAULT nextval('public."userExpenses_userExpenseID_seq"'::regclass);


--


-- TOC entry 7468 (class 2604 OID 38536)
-- Name: userExperiences userExperienceID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userExperiences" ALTER COLUMN "userExperienceID" SET DEFAULT nextval('public."userExperiences_userExperienceID_seq"'::regclass);


--


-- TOC entry 7471 (class 2604 OID 38537)
-- Name: userFamilies userFamilyID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userFamilies" ALTER COLUMN "userFamilyID" SET DEFAULT nextval('public."userFamilies_userFamilyID_seq"'::regclass);


--


-- TOC entry 7474 (class 2604 OID 38538)
-- Name: userIPs useripID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userIPs" ALTER COLUMN "useripID" SET DEFAULT nextval('public."userIPs_useripID_seq"'::regclass);


--


-- TOC entry 7476 (class 2604 OID 38539)
-- Name: userInboxes id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userInboxes" ALTER COLUMN id SET DEFAULT nextval('public."userInboxes_id_seq"'::regclass);


--


-- TOC entry 7477 (class 2604 OID 38540)
-- Name: userIncrementLetters userincrementLetterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userIncrementLetters" ALTER COLUMN "userincrementLetterID" SET DEFAULT nextval('public."userIncrementLetters_userincrementLetterID_seq"'::regclass);


--


-- TOC entry 7478 (class 2604 OID 38541)
-- Name: userLeaveLapses UserLeaveLapseID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLeaveLapses" ALTER COLUMN "UserLeaveLapseID" SET DEFAULT nextval('public."userLeaveLapses_UserLeaveLapseID_seq"'::regclass);


--


-- TOC entry 7479 (class 2604 OID 38542)
-- Name: userLeaveTransactions userLeaveTransactionID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLeaveTransactions" ALTER COLUMN "userLeaveTransactionID" SET DEFAULT nextval('public."userLeaveTransactions_userLeaveTransactionID_seq"'::regclass);


--


-- TOC entry 7481 (class 2604 OID 38543)
-- Name: userLeaves UserLeaveApplicationID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLeaves" ALTER COLUMN "UserLeaveApplicationID" SET DEFAULT nextval('public."userLeaves_UserLeaveApplicationID_seq"'::regclass);


--


-- TOC entry 7482 (class 2604 OID 38544)
-- Name: userLetters userLettersID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLetters" ALTER COLUMN "userLettersID" SET DEFAULT nextval('public."userLetters_userLettersID_seq"'::regclass);


--


-- TOC entry 7483 (class 2604 OID 38545)
-- Name: userLogs userLogsID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLogs" ALTER COLUMN "userLogsID" SET DEFAULT nextval('public."userLogs_userLogsID_seq"'::regclass);


--


-- TOC entry 7484 (class 2604 OID 38546)
-- Name: userMasters userMasterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userMasters" ALTER COLUMN "userMasterID" SET DEFAULT nextval('public."userMasters_userMasterID_seq"'::regclass);


--


-- TOC entry 7489 (class 2604 OID 38547)
-- Name: userOverTimePolicyAssigns userOverTimePolicyAssignID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userOverTimePolicyAssigns" ALTER COLUMN "userOverTimePolicyAssignID" SET DEFAULT nextval('public."userOverTimePolicyAssigns_userOverTimePolicyAssignID_seq"'::regclass);


--


-- TOC entry 7491 (class 2604 OID 38548)
-- Name: userRightsMasters userRightsID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userRightsMasters" ALTER COLUMN "userRightsID" SET DEFAULT nextval('public."userRightsMasters_userRightsID_seq"'::regclass);


--


-- TOC entry 7493 (class 2604 OID 38549)
-- Name: userRoles userRoleID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userRoles" ALTER COLUMN "userRoleID" SET DEFAULT nextval('public."userRoles_userRoleID_seq"'::regclass);


--


-- TOC entry 7495 (class 2604 OID 38550)
-- Name: userShortLeaves userShortLeaveId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userShortLeaves" ALTER COLUMN "userShortLeaveId" SET DEFAULT nextval('public."userShortLeaves_userShortLeaveId_seq"'::regclass);


--


-- TOC entry 7498 (class 2604 OID 38551)
-- Name: userSkills userSkillsID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userSkills" ALTER COLUMN "userSkillsID" SET DEFAULT nextval('public."userSkills_userSkillsID_seq"'::regclass);


--


-- TOC entry 7500 (class 2604 OID 38552)
-- Name: userTasks user_TasksID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userTasks" ALTER COLUMN "user_TasksID" SET DEFAULT nextval('public."userTasks_user_TasksID_seq"'::regclass);


--


-- TOC entry 7503 (class 2604 OID 38553)
-- Name: userTrackings userTrackingID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userTrackings" ALTER COLUMN "userTrackingID" SET DEFAULT nextval('public."userTrackings_userTrackingID_seq"'::regclass);


--


-- TOC entry 7507 (class 2604 OID 38554)
-- Name: vehicleUsages vehicleUsageID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."vehicleUsages" ALTER COLUMN "vehicleUsageID" SET DEFAULT nextval('public."vehicleUsages_vehicleUsageID_seq"'::regclass);


--


-- TOC entry 7509 (class 2604 OID 38555)
-- Name: visitFormCustomizeValues visitFormCustomizeValueID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."visitFormCustomizeValues" ALTER COLUMN "visitFormCustomizeValueID" SET DEFAULT nextval('public."visitFormCustomizeValues_visitFormCustomizeValueID_seq"'::regclass);


--


-- TOC entry 7510 (class 2604 OID 38556)
-- Name: visitFormCustomizes visitFormCustomizeID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."visitFormCustomizes" ALTER COLUMN "visitFormCustomizeID" SET DEFAULT nextval('public."visitFormCustomizes_visitFormCustomizeID_seq"'::regclass);


--


-- TOC entry 7512 (class 2604 OID 38557)
-- Name: visitPurposes visitPurposeID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."visitPurposes" ALTER COLUMN "visitPurposeID" SET DEFAULT nextval('public."visitPurposes_visitPurposeID_seq"'::regclass);


--


-- TOC entry 7514 (class 2604 OID 38558)
-- Name: visitReportCustomizeValues visitReportCustomizeValueID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."visitReportCustomizeValues" ALTER COLUMN "visitReportCustomizeValueID" SET DEFAULT nextval('public."visitReportCustomizeValues_visitReportCustomizeValueID_seq"'::regclass);


--


-- TOC entry 7515 (class 2604 OID 38559)
-- Name: visitReportCustomizes visitReportCustomizeID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."visitReportCustomizes" ALTER COLUMN "visitReportCustomizeID" SET DEFAULT nextval('public."visitReportCustomizes_visitReportCustomizeID_seq"'::regclass);


--


-- TOC entry 7517 (class 2604 OID 38560)
-- Name: visitReportMasters visitReportMasterID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."visitReportMasters" ALTER COLUMN "visitReportMasterID" SET DEFAULT nextval('public."visitReportMasters_visitReportMasterID_seq"'::regclass);


--


-- TOC entry 7519 (class 2604 OID 38561)
-- Name: visitors visitorsid; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.visitors ALTER COLUMN visitorsid SET DEFAULT nextval('public.visitors_visitorsid_seq'::regclass);


--


-- TOC entry 7521 (class 2604 OID 38562)
-- Name: visits visitID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.visits ALTER COLUMN "visitID" SET DEFAULT nextval('public."visits_visitID_seq"'::regclass);


--


-- TOC entry 7523 (class 2604 OID 38563)
-- Name: weekOffOptions weekOffOptionsID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."weekOffOptions" ALTER COLUMN "weekOffOptionsID" SET DEFAULT nextval('public."weekOffOptions_weekOffOptionsID_seq"'::regclass);


--


-- TOC entry 7524 (class 2604 OID 38564)
-- Name: weekOffPolicies weekOffPolicyID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."weekOffPolicies" ALTER COLUMN "weekOffPolicyID" SET DEFAULT nextval('public."weekOffPolicies_weekOffPolicyID_seq"'::regclass);


--


-- TOC entry 7526 (class 2604 OID 38565)
-- Name: weekOffShuffles weekoffShuffleId; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."weekOffShuffles" ALTER COLUMN "weekoffShuffleId" SET DEFAULT nextval('public."weekOffShuffles_weekoffShuffleId_seq"'::regclass);


--


-- TOC entry 7528 (class 2604 OID 38566)
-- Name: weekoffHolidayTrans weekoffHolidayTranID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."weekoffHolidayTrans" ALTER COLUMN "weekoffHolidayTranID" SET DEFAULT nextval('public."weekoffHolidayTrans_weekoffHolidayTranID_seq"'::regclass);


--


-- TOC entry 7530 (class 2604 OID 38567)
-- Name: workingAreas id; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."workingAreas" ALTER COLUMN id SET DEFAULT nextval('public."workingAreas_id_seq"'::regclass);


--


-- TOC entry 7532 (class 2604 OID 38568)
-- Name: workingLocations workingLocationID; Type: DEFAULT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."workingLocations" ALTER COLUMN "workingLocationID" SET DEFAULT nextval('public."workingLocations_workingLocationID_seq"'::regclass);


--


-- TOC entry 7537 (class 2606 OID 159796)
-- Name: AuthorizationCriteriaMasters AuthorizationCriteriaMasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."AuthorizationCriteriaMasters"
    ADD CONSTRAINT "AuthorizationCriteriaMasters_pkey" PRIMARY KEY ("AuthorizationCriteriaID");


--


-- TOC entry 7539 (class 2606 OID 159798)
-- Name: AuthorizationRequests AuthorizationRequests_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."AuthorizationRequests"
    ADD CONSTRAINT "AuthorizationRequests_pkey" PRIMARY KEY ("AuthorizationRequestId");


--


-- TOC entry 7541 (class 2606 OID 159800)
-- Name: ESICSetups ESICSetups_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ESICSetups"
    ADD CONSTRAINT "ESICSetups_pkey" PRIMARY KEY ("ESICSetupID");


--


-- TOC entry 7543 (class 2606 OID 159802)
-- Name: Mailfields Mailfields_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."Mailfields"
    ADD CONSTRAINT "Mailfields_pkey" PRIMARY KEY (mailfieldsid);


--


-- TOC entry 7545 (class 2606 OID 159804)
-- Name: MasterAdmins MasterAdmins_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."MasterAdmins"
    ADD CONSTRAINT "MasterAdmins_pkey" PRIMARY KEY (adminid);


--


-- TOC entry 7547 (class 2606 OID 159806)
-- Name: ModuleDetails ModuleDetails_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ModuleDetails"
    ADD CONSTRAINT "ModuleDetails_pkey" PRIMARY KEY ("moduleDetailsID");


--


-- TOC entry 7549 (class 2606 OID 159808)
-- Name: ModuleLists ModuleLists_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ModuleLists"
    ADD CONSTRAINT "ModuleLists_pkey" PRIMARY KEY ("moduleId");


--


-- TOC entry 7551 (class 2606 OID 159810)
-- Name: Ndacategories Ndacategories_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."Ndacategories"
    ADD CONSTRAINT "Ndacategories_pkey" PRIMARY KEY ("Ndacategoryid");


--


-- TOC entry 7553 (class 2606 OID 159812)
-- Name: NotificationPolicies NotificationPolicies_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."NotificationPolicies"
    ADD CONSTRAINT "NotificationPolicies_pkey" PRIMARY KEY ("notificationPolicyID");


--


-- TOC entry 7555 (class 2606 OID 159814)
-- Name: OverTimeCalculationMains OverTimeCalculationMains_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."OverTimeCalculationMains"
    ADD CONSTRAINT "OverTimeCalculationMains_pkey" PRIMARY KEY ("overTimeCalculationMainID");


--


-- TOC entry 7557 (class 2606 OID 159816)
-- Name: OverTimeCalculations OverTimeCalculations_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."OverTimeCalculations"
    ADD CONSTRAINT "OverTimeCalculations_pkey" PRIMARY KEY ("OverTimeID");


--


-- TOC entry 7559 (class 2606 OID 159818)
-- Name: OverTimePolicies OverTimePolicies_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."OverTimePolicies"
    ADD CONSTRAINT "OverTimePolicies_pkey" PRIMARY KEY ("overTimePolicyID");


--


-- TOC entry 7561 (class 2606 OID 159820)
-- Name: PFSetups PFSetups_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."PFSetups"
    ADD CONSTRAINT "PFSetups_pkey" PRIMARY KEY ("PFSetupID");


--


-- TOC entry 7563 (class 2606 OID 159822)
-- Name: Payheadmasters Payheadmasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."Payheadmasters"
    ADD CONSTRAINT "Payheadmasters_pkey" PRIMARY KEY ("payheadMasterId");


--


-- TOC entry 7535 (class 2606 OID 24581)
-- Name: SequelizeMeta SequelizeMeta_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."SequelizeMeta"
    ADD CONSTRAINT "SequelizeMeta_pkey" PRIMARY KEY (name);


--


-- TOC entry 7565 (class 2606 OID 159824)
-- Name: ToursMasters ToursMasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ToursMasters"
    ADD CONSTRAINT "ToursMasters_pkey" PRIMARY KEY ("ToursMasterID");


--


-- TOC entry 7567 (class 2606 OID 159826)
-- Name: TrackingKMs TrackingKMs_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."TrackingKMs"
    ADD CONSTRAINT "TrackingKMs_pkey" PRIMARY KEY ("TrackingKMID");


--


-- TOC entry 7569 (class 2606 OID 159828)
-- Name: TrackingOutageCategories TrackingOutageCategories_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."TrackingOutageCategories"
    ADD CONSTRAINT "TrackingOutageCategories_pkey" PRIMARY KEY ("trackingCategoryID");


--


-- TOC entry 7571 (class 2606 OID 159830)
-- Name: TrackingOutageCategoryDetails TrackingOutageCategoryDetails_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."TrackingOutageCategoryDetails"
    ADD CONSTRAINT "TrackingOutageCategoryDetails_pkey" PRIMARY KEY ("categoryDetailsID");


--


-- TOC entry 7573 (class 2606 OID 159832)
-- Name: Trackings Trackings_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."Trackings"
    ADD CONSTRAINT "Trackings_pkey" PRIMARY KEY ("UserTrackingID");


--


-- TOC entry 7577 (class 2606 OID 159834)
-- Name: YTDIncomeTaxSlabs YTDIncomeTaxSlabs_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."YTDIncomeTaxSlabs"
    ADD CONSTRAINT "YTDIncomeTaxSlabs_pkey" PRIMARY KEY (id);


--


-- TOC entry 7579 (class 2606 OID 159836)
-- Name: advancePayments advancePayments_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."advancePayments"
    ADD CONSTRAINT "advancePayments_pkey" PRIMARY KEY ("advancePaymentID");


--


-- TOC entry 7581 (class 2606 OID 159838)
-- Name: aiBiometrics aiBiometrics_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."aiBiometrics"
    ADD CONSTRAINT "aiBiometrics_pkey" PRIMARY KEY ("aiBiometricID");


--


-- TOC entry 7583 (class 2606 OID 159840)
-- Name: allocateOfficeExpenseRights allocateOfficeExpenseRights_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."allocateOfficeExpenseRights"
    ADD CONSTRAINT "allocateOfficeExpenseRights_pkey" PRIMARY KEY ("allocateOfficeExpenseRightsID");


--


-- TOC entry 7588 (class 2606 OID 159842)
-- Name: announcements announcements_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.announcements
    ADD CONSTRAINT announcements_pkey PRIMARY KEY ("announcementID");


--


-- TOC entry 7590 (class 2606 OID 159844)
-- Name: anonymousFeedbacks anonymousFeedbacks_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."anonymousFeedbacks"
    ADD CONSTRAINT "anonymousFeedbacks_pkey" PRIMARY KEY ("AnonymousFeedbackID");


--


-- TOC entry 7592 (class 2606 OID 159846)
-- Name: appVersions appVersions_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."appVersions"
    ADD CONSTRAINT "appVersions_pkey" PRIMARY KEY ("appVersionID");


--


-- TOC entry 7594 (class 2606 OID 159848)
-- Name: appointmentLetters appointmentLetters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."appointmentLetters"
    ADD CONSTRAINT "appointmentLetters_pkey" PRIMARY KEY ("appointmentLetterID");


--


-- TOC entry 7596 (class 2606 OID 159850)
-- Name: approvedLeaveAuthorizations approvedLeaveAuthorizations_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."approvedLeaveAuthorizations"
    ADD CONSTRAINT "approvedLeaveAuthorizations_pkey" PRIMARY KEY ("approvedLeaveAuthorizationID");


--


-- TOC entry 7598 (class 2606 OID 159852)
-- Name: assetCategories assetCategories_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."assetCategories"
    ADD CONSTRAINT "assetCategories_pkey" PRIMARY KEY ("assetCategoryID");


--


-- TOC entry 7602 (class 2606 OID 159854)
-- Name: assetMasters assetMasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."assetMasters"
    ADD CONSTRAINT "assetMasters_pkey" PRIMARY KEY ("assetMasterID");


--


-- TOC entry 7606 (class 2606 OID 159856)
-- Name: assignAssetToEmployees assignAssetToEmployees_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."assignAssetToEmployees"
    ADD CONSTRAINT "assignAssetToEmployees_pkey" PRIMARY KEY ("assignAssetToEmployeeID");


--


-- TOC entry 7613 (class 2606 OID 159858)
-- Name: attedanceCorrections attedanceCorrections_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attedanceCorrections"
    ADD CONSTRAINT "attedanceCorrections_pkey" PRIMARY KEY ("AttendanceCorrectionID");


--


-- TOC entry 7617 (class 2606 OID 159860)
-- Name: attendanceBonusPolicies attendanceBonusPolicies_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceBonusPolicies"
    ADD CONSTRAINT "attendanceBonusPolicies_pkey" PRIMARY KEY ("attendanceBonusPolicyId");


--


-- TOC entry 7619 (class 2606 OID 159862)
-- Name: attendanceCorrectionAuthorizations attendanceCorrectionAuthorizations_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceCorrectionAuthorizations"
    ADD CONSTRAINT "attendanceCorrectionAuthorizations_pkey" PRIMARY KEY (id);


--


-- TOC entry 7621 (class 2606 OID 159864)
-- Name: attendanceCorrectionLogs attendanceCorrectionLogs_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceCorrectionLogs"
    ADD CONSTRAINT "attendanceCorrectionLogs_pkey" PRIMARY KEY (id);


--


-- TOC entry 7623 (class 2606 OID 159866)
-- Name: attendanceCorrectionReasons attendanceCorrectionReasons_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceCorrectionReasons"
    ADD CONSTRAINT "attendanceCorrectionReasons_pkey" PRIMARY KEY ("attendanceCorrectionReasonID");


--


-- TOC entry 7625 (class 2606 OID 159868)
-- Name: attendanceCorrectionRequests attendanceCorrectionRequests_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceCorrectionRequests"
    ADD CONSTRAINT "attendanceCorrectionRequests_pkey" PRIMARY KEY ("attendanceCorrectionRequestId");


--


-- TOC entry 7627 (class 2606 OID 159870)
-- Name: attendancePolicies attendancePolicies_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendancePolicies"
    ADD CONSTRAINT "attendancePolicies_pkey" PRIMARY KEY ("attendancePolicyID");


--


-- TOC entry 7629 (class 2606 OID 159872)
-- Name: attendanceTransactions attendanceTransactions_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceTransactions"
    ADD CONSTRAINT "attendanceTransactions_pkey" PRIMARY KEY ("AttendanceTransID");


--


-- TOC entry 7635 (class 2606 OID 159874)
-- Name: attendancelogs attendancelogs_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.attendancelogs
    ADD CONSTRAINT attendancelogs_pkey PRIMARY KEY ("attendanceLogID");


--


-- TOC entry 7638 (class 2606 OID 159876)
-- Name: auditLogs auditLogs_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."auditLogs"
    ADD CONSTRAINT "auditLogs_pkey" PRIMARY KEY ("auditLogsID");


--


-- TOC entry 7640 (class 2606 OID 159878)
-- Name: authorizationDetails authorizationDetails_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."authorizationDetails"
    ADD CONSTRAINT "authorizationDetails_pkey" PRIMARY KEY ("AuthorizationDetailsId");


--


-- TOC entry 7645 (class 2606 OID 159880)
-- Name: authorizationMasters authorizationMasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."authorizationMasters"
    ADD CONSTRAINT "authorizationMasters_pkey" PRIMARY KEY ("authorizationMasterID");


--


-- TOC entry 7648 (class 2606 OID 159882)
-- Name: autoMailSetups autoMailSetups_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."autoMailSetups"
    ADD CONSTRAINT "autoMailSetups_pkey" PRIMARY KEY (id);


--


-- TOC entry 7650 (class 2606 OID 159884)
-- Name: bankBranches bankBranches_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."bankBranches"
    ADD CONSTRAINT "bankBranches_pkey" PRIMARY KEY ("bankBranchID");


--


-- TOC entry 7652 (class 2606 OID 159886)
-- Name: bankMasters bankMasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."bankMasters"
    ADD CONSTRAINT "bankMasters_pkey" PRIMARY KEY ("bankMasterID");


--


-- TOC entry 7655 (class 2606 OID 159888)
-- Name: bankStatementFormats bankStatementFormats_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."bankStatementFormats"
    ADD CONSTRAINT "bankStatementFormats_pkey" PRIMARY KEY ("bankStatementFormatID");


--


-- TOC entry 7657 (class 2606 OID 159890)
-- Name: biometricLogs biometricLogs_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."biometricLogs"
    ADD CONSTRAINT "biometricLogs_pkey" PRIMARY KEY ("biometricLogsID");


--


-- TOC entry 7659 (class 2606 OID 159892)
-- Name: biometricUsers biometricUsers_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."biometricUsers"
    ADD CONSTRAINT "biometricUsers_pkey" PRIMARY KEY ("biometricUserID");


--


-- TOC entry 7661 (class 2606 OID 159894)
-- Name: biometric_integrations biometric_integrations_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.biometric_integrations
    ADD CONSTRAINT biometric_integrations_pkey PRIMARY KEY ("biometricIntegrationID");


--


-- TOC entry 7663 (class 2606 OID 159896)
-- Name: bonusPolicies bonusPolicies_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."bonusPolicies"
    ADD CONSTRAINT "bonusPolicies_pkey" PRIMARY KEY ("bonusPolicyId");


--


-- TOC entry 7665 (class 2606 OID 159898)
-- Name: branchMasters branchMasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."branchMasters"
    ADD CONSTRAINT "branchMasters_pkey" PRIMARY KEY ("branchMasterID");


--


-- TOC entry 7670 (class 2606 OID 159900)
-- Name: callFollowups callFollowups_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."callFollowups"
    ADD CONSTRAINT "callFollowups_pkey" PRIMARY KEY ("callFollowUpID");


--


-- TOC entry 7672 (class 2606 OID 159902)
-- Name: canteenLogs canteenLogs_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."canteenLogs"
    ADD CONSTRAINT "canteenLogs_pkey" PRIMARY KEY ("canteenLogsID");


--


-- TOC entry 7674 (class 2606 OID 159904)
-- Name: checklistQuestions checklistQuestions_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."checklistQuestions"
    ADD CONSTRAINT "checklistQuestions_pkey" PRIMARY KEY ("checkListQuestionID");


--


-- TOC entry 7676 (class 2606 OID 159906)
-- Name: checklists checklists_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.checklists
    ADD CONSTRAINT checklists_pkey PRIMARY KEY ("checkListID");


--


-- TOC entry 7678 (class 2606 OID 159908)
-- Name: cityMasters cityMasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."cityMasters"
    ADD CONSTRAINT "cityMasters_pkey" PRIMARY KEY ("cityMasterID");


--


-- TOC entry 7680 (class 2606 OID 159910)
-- Name: coffMasters coffMasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."coffMasters"
    ADD CONSTRAINT "coffMasters_pkey" PRIMARY KEY ("coffMasterID");


--


-- TOC entry 7685 (class 2606 OID 159912)
-- Name: companyDocumentTypes companyDocumentTypes_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyDocumentTypes"
    ADD CONSTRAINT "companyDocumentTypes_pkey" PRIMARY KEY ("companyDocumentTypeID");


--


-- TOC entry 7688 (class 2606 OID 159914)
-- Name: companyDocuments companyDocuments_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyDocuments"
    ADD CONSTRAINT "companyDocuments_pkey" PRIMARY KEY ("companyDocumentID");


--


-- TOC entry 7692 (class 2606 OID 159916)
-- Name: companyLetterFormats companyLetterFormats_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyLetterFormats"
    ADD CONSTRAINT "companyLetterFormats_pkey" PRIMARY KEY ("companyLetterFormatID");


--


-- TOC entry 7694 (class 2606 OID 159918)
-- Name: companyLetterheads companyLetterheads_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyLetterheads"
    ADD CONSTRAINT "companyLetterheads_pkey" PRIMARY KEY ("companyLetterheadID");


--


-- TOC entry 7697 (class 2606 OID 159920)
-- Name: companyMasters companyMasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyMasters"
    ADD CONSTRAINT "companyMasters_pkey" PRIMARY KEY ("companyMasterID");


--


-- TOC entry 7702 (class 2606 OID 159922)
-- Name: companyNotificationSetups companyNotificationSetups_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyNotificationSetups"
    ADD CONSTRAINT "companyNotificationSetups_pkey" PRIMARY KEY (id);


--


-- TOC entry 7705 (class 2606 OID 159924)
-- Name: companyProgresses companyProgresses_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyProgresses"
    ADD CONSTRAINT "companyProgresses_pkey" PRIMARY KEY ("companyProgressID");


--


-- TOC entry 7707 (class 2606 OID 159926)
-- Name: companyRegisters companyRegisters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyRegisters"
    ADD CONSTRAINT "companyRegisters_pkey" PRIMARY KEY ("companyRegisterID");


--


-- TOC entry 7709 (class 2606 OID 159928)
-- Name: companyServiceStatuses companyServiceStatuses_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyServiceStatuses"
    ADD CONSTRAINT "companyServiceStatuses_pkey" PRIMARY KEY ("CompanyServiceStatusID");


--


-- TOC entry 7711 (class 2606 OID 159930)
-- Name: companySubscriptions companySubscriptions_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companySubscriptions"
    ADD CONSTRAINT "companySubscriptions_pkey" PRIMARY KEY ("companyPlanMasterID");


--


-- TOC entry 7715 (class 2606 OID 159932)
-- Name: companyTrainings companyTrainings_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyTrainings"
    ADD CONSTRAINT "companyTrainings_pkey" PRIMARY KEY ("companyTrainingID");


--


-- TOC entry 7717 (class 2606 OID 159934)
-- Name: companyTypes companyTypes_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyTypes"
    ADD CONSTRAINT "companyTypes_pkey" PRIMARY KEY ("companyTypeID");


--


-- TOC entry 7720 (class 2606 OID 159936)
-- Name: companywiseReports companywiseReports_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companywiseReports"
    ADD CONSTRAINT "companywiseReports_pkey" PRIMARY KEY ("companywiseReportID");


--


-- TOC entry 7722 (class 2606 OID 159938)
-- Name: compensatoryOffAuthorizations compensatoryOffAuthorizations_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."compensatoryOffAuthorizations"
    ADD CONSTRAINT "compensatoryOffAuthorizations_pkey" PRIMARY KEY ("CompensatoryOffAuthorizationID");


--


-- TOC entry 7724 (class 2606 OID 159940)
-- Name: contractors contractors_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.contractors
    ADD CONSTRAINT contractors_pkey PRIMARY KEY ("contractorId");


--


-- TOC entry 7726 (class 2606 OID 159942)
-- Name: corporations corporations_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.corporations
    ADD CONSTRAINT corporations_pkey PRIMARY KEY (id);


--


-- TOC entry 7728 (class 2606 OID 159944)
-- Name: costCenters costCenters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."costCenters"
    ADD CONSTRAINT "costCenters_pkey" PRIMARY KEY ("costCenterID");


--


-- TOC entry 7732 (class 2606 OID 159946)
-- Name: countryMasters countryMasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."countryMasters"
    ADD CONSTRAINT "countryMasters_pkey" PRIMARY KEY ("countryMasterID");


--


-- TOC entry 7734 (class 2606 OID 159948)
-- Name: cronNotifications cronNotifications_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."cronNotifications"
    ADD CONSTRAINT "cronNotifications_pkey" PRIMARY KEY ("userId");


--


-- TOC entry 7739 (class 2606 OID 159950)
-- Name: customers customers_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.customers
    ADD CONSTRAINT customers_pkey PRIMARY KEY ("customerID");


--


-- TOC entry 7741 (class 2606 OID 159952)
-- Name: customizeProfiles customizeProfiles_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."customizeProfiles"
    ADD CONSTRAINT "customizeProfiles_pkey" PRIMARY KEY ("customizeProfileID");


--


-- TOC entry 7743 (class 2606 OID 159954)
-- Name: dailyTasks dailyTasks_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."dailyTasks"
    ADD CONSTRAINT "dailyTasks_pkey" PRIMARY KEY ("dailyTaskID");


--


-- TOC entry 7745 (class 2606 OID 159956)
-- Name: datewiseAttendancepolicies datewiseAttendancepolicies_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."datewiseAttendancepolicies"
    ADD CONSTRAINT "datewiseAttendancepolicies_pkey" PRIMARY KEY ("datewiseAttendancepolicyID");


--


-- TOC entry 7747 (class 2606 OID 159958)
-- Name: dealerPlans dealerPlans_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."dealerPlans"
    ADD CONSTRAINT "dealerPlans_pkey" PRIMARY KEY ("dealerPlanID");


--


-- TOC entry 7749 (class 2606 OID 159960)
-- Name: dealerSubscriptions dealerSubscriptions_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."dealerSubscriptions"
    ADD CONSTRAINT "dealerSubscriptions_pkey" PRIMARY KEY ("dealerSubscriptionID");


--


-- TOC entry 7753 (class 2606 OID 159962)
-- Name: departments departments_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.departments
    ADD CONSTRAINT departments_pkey PRIMARY KEY ("departmentId");


--


-- TOC entry 7755 (class 2606 OID 159964)
-- Name: depositcategories depositcategories_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.depositcategories
    ADD CONSTRAINT depositcategories_pkey PRIMARY KEY (depositcategoryid);


--


-- TOC entry 7757 (class 2606 OID 159966)
-- Name: deposits deposits_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.deposits
    ADD CONSTRAINT deposits_pkey PRIMARY KEY ("depositId");


--


-- TOC entry 7759 (class 2606 OID 159968)
-- Name: designationWiseDocuments designationWiseDocuments_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."designationWiseDocuments"
    ADD CONSTRAINT "designationWiseDocuments_pkey" PRIMARY KEY ("designationWiseDocumentID");


--


-- TOC entry 7763 (class 2606 OID 159970)
-- Name: designations designations_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.designations
    ADD CONSTRAINT designations_pkey PRIMARY KEY ("designationId");


--


-- TOC entry 7765 (class 2606 OID 159972)
-- Name: discrepancyLetters discrepancyLetters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."discrepancyLetters"
    ADD CONSTRAINT "discrepancyLetters_pkey" PRIMARY KEY ("discrepancyLetterID");


--


-- TOC entry 7767 (class 2606 OID 159974)
-- Name: districtMasters districtMasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."districtMasters"
    ADD CONSTRAINT "districtMasters_pkey" PRIMARY KEY ("districtID");


--


-- TOC entry 7769 (class 2606 OID 159976)
-- Name: divisions divisions_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.divisions
    ADD CONSTRAINT divisions_pkey PRIMARY KEY (id);


--


-- TOC entry 7771 (class 2606 OID 159978)
-- Name: documentLists documentLists_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."documentLists"
    ADD CONSTRAINT "documentLists_pkey" PRIMARY KEY ("documentListID");


--


-- TOC entry 7774 (class 2606 OID 159980)
-- Name: empLeavePolicies empLeavePolicies_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."empLeavePolicies"
    ADD CONSTRAINT "empLeavePolicies_pkey" PRIMARY KEY (id);


--


-- TOC entry 7776 (class 2606 OID 159982)
-- Name: empLetterHeads empLetterHeads_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."empLetterHeads"
    ADD CONSTRAINT "empLetterHeads_pkey" PRIMARY KEY ("empLetterId");


--


-- TOC entry 7780 (class 2606 OID 159984)
-- Name: empNCSLDeductions empNCSLDeductions_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."empNCSLDeductions"
    ADD CONSTRAINT "empNCSLDeductions_pkey" PRIMARY KEY (id);


--


-- TOC entry 7785 (class 2606 OID 159986)
-- Name: employeeAccidents employeeAccidents_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeAccidents"
    ADD CONSTRAINT "employeeAccidents_pkey" PRIMARY KEY ("AccidentID");


--


-- TOC entry 7788 (class 2606 OID 159988)
-- Name: employeeAttendanceBonusPolicies employeeAttendanceBonusPolicies_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeAttendanceBonusPolicies"
    ADD CONSTRAINT "employeeAttendanceBonusPolicies_pkey" PRIMARY KEY ("employeeAttendanceBonusID");


--


-- TOC entry 7790 (class 2606 OID 159990)
-- Name: employeeAttendancePolicies employeeAttendancePolicies_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeAttendancePolicies"
    ADD CONSTRAINT "employeeAttendancePolicies_pkey" PRIMARY KEY ("employeeAttendancePolicyID");


--


-- TOC entry 7795 (class 2606 OID 159992)
-- Name: employeeBonusPolicies employeeBonusPolicies_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeBonusPolicies"
    ADD CONSTRAINT "employeeBonusPolicies_pkey" PRIMARY KEY (id);


--


-- TOC entry 7793 (class 2606 OID 159994)
-- Name: employeeBonus employeeBonus_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeBonus"
    ADD CONSTRAINT "employeeBonus_pkey" PRIMARY KEY (id);


--


-- TOC entry 7797 (class 2606 OID 159996)
-- Name: employeeBranches employeeBranches_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeBranches"
    ADD CONSTRAINT "employeeBranches_pkey" PRIMARY KEY ("employeeBranchID");


--


-- TOC entry 7801 (class 2606 OID 159998)
-- Name: employeeDeclarations employeeDeclarations_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeDeclarations"
    ADD CONSTRAINT "employeeDeclarations_pkey" PRIMARY KEY ("employeeDeclarationID");


--


-- TOC entry 7803 (class 2606 OID 160000)
-- Name: employeeDepartments employeeDepartments_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeDepartments"
    ADD CONSTRAINT "employeeDepartments_pkey" PRIMARY KEY ("employeeDepartmentID");


--


-- TOC entry 7809 (class 2606 OID 160002)
-- Name: employeeDesignations employeeDesignations_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeDesignations"
    ADD CONSTRAINT "employeeDesignations_pkey" PRIMARY KEY ("employeeDesignationID");


--


-- TOC entry 7815 (class 2606 OID 160004)
-- Name: employeeDigitalSignatures employeeDigitalSignatures_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeDigitalSignatures"
    ADD CONSTRAINT "employeeDigitalSignatures_pkey" PRIMARY KEY ("employeeDigitalSignatureID");


--


-- TOC entry 7818 (class 2606 OID 160006)
-- Name: employeeDiscrepancyLetters employeeDiscrepancyLetters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeDiscrepancyLetters"
    ADD CONSTRAINT "employeeDiscrepancyLetters_pkey" PRIMARY KEY ("employeeDiscrepancyLetterID");


--


-- TOC entry 7820 (class 2606 OID 160008)
-- Name: employeeDivisions employeeDivisions_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeDivisions"
    ADD CONSTRAINT "employeeDivisions_pkey" PRIMARY KEY (id);


--


-- TOC entry 7822 (class 2606 OID 160010)
-- Name: employeeEmployeements employeeEmployeements_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeEmployeements"
    ADD CONSTRAINT "employeeEmployeements_pkey" PRIMARY KEY ("employeeEmployeementId");


--


-- TOC entry 7827 (class 2606 OID 160012)
-- Name: employeeFoodAllowancePolicies employeeFoodAllowancePolicies_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeFoodAllowancePolicies"
    ADD CONSTRAINT "employeeFoodAllowancePolicies_pkey" PRIMARY KEY (id);


--


-- TOC entry 7829 (class 2606 OID 160014)
-- Name: employeeGatepassCheckInOuts employeeGatepassCheckInOuts_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGatepassCheckInOuts"
    ADD CONSTRAINT "employeeGatepassCheckInOuts_pkey" PRIMARY KEY (id);


--


-- TOC entry 7831 (class 2606 OID 160016)
-- Name: employeeGatepasses employeeGatepasses_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGatepasses"
    ADD CONSTRAINT "employeeGatepasses_pkey" PRIMARY KEY (id);


--


-- TOC entry 7833 (class 2606 OID 160018)
-- Name: employeeGoalReviewFeedbacks employeeGoalReviewFeedbacks_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoalReviewFeedbacks"
    ADD CONSTRAINT "employeeGoalReviewFeedbacks_pkey" PRIMARY KEY (id);


--


-- TOC entry 7835 (class 2606 OID 160020)
-- Name: employeeGoalReviewers employeeGoalReviewers_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoalReviewers"
    ADD CONSTRAINT "employeeGoalReviewers_pkey" PRIMARY KEY (id);


--


-- TOC entry 7837 (class 2606 OID 160022)
-- Name: employeeGoalReviews employeeGoalReviews_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoalReviews"
    ADD CONSTRAINT "employeeGoalReviews_pkey" PRIMARY KEY (id);


--


-- TOC entry 7839 (class 2606 OID 160024)
-- Name: employeeGoalUpdates employeeGoalUpdates_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoalUpdates"
    ADD CONSTRAINT "employeeGoalUpdates_pkey" PRIMARY KEY (id);


--


-- TOC entry 7841 (class 2606 OID 160026)
-- Name: employeeGoals employeeGoals_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoals"
    ADD CONSTRAINT "employeeGoals_pkey" PRIMARY KEY (id);


--


-- TOC entry 7843 (class 2606 OID 160028)
-- Name: employeeHolidayPolicies employeeHolidayPolicies_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeHolidayPolicies"
    ADD CONSTRAINT "employeeHolidayPolicies_pkey" PRIMARY KEY ("employeeholidayPolicyID");


--


-- TOC entry 7849 (class 2606 OID 160030)
-- Name: employeeJoiningDetailsChanges employeeJoiningDetailsChanges_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeJoiningDetailsChanges"
    ADD CONSTRAINT "employeeJoiningDetailsChanges_pkey" PRIMARY KEY ("employeeJoiningDetailChangesId");


--


-- TOC entry 7845 (class 2606 OID 160032)
-- Name: employeeJoiningDetails employeeJoiningDetails_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeJoiningDetails"
    ADD CONSTRAINT "employeeJoiningDetails_pkey" PRIMARY KEY ("employeeJoiningDetailId");


--


-- TOC entry 7851 (class 2606 OID 160034)
-- Name: employeeJoiningRequests employeeJoiningRequests_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeJoiningRequests"
    ADD CONSTRAINT "employeeJoiningRequests_pkey" PRIMARY KEY ("employeeJoiningRequestID");


--


-- TOC entry 7853 (class 2606 OID 160036)
-- Name: employeeLateEarlyPolicies employeeLateEarlyPolicies_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeLateEarlyPolicies"
    ADD CONSTRAINT "employeeLateEarlyPolicies_pkey" PRIMARY KEY ("employeeLateEarlyPolicyID");


--


-- TOC entry 7855 (class 2606 OID 160038)
-- Name: employeeLeavePolicies employeeLeavePolicies_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeLeavePolicies"
    ADD CONSTRAINT "employeeLeavePolicies_pkey" PRIMARY KEY (id);


--


-- TOC entry 7857 (class 2606 OID 160040)
-- Name: employeeNdas employeeNdas_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeNdas"
    ADD CONSTRAINT "employeeNdas_pkey" PRIMARY KEY ("employeeNdaid");


--


-- TOC entry 7859 (class 2606 OID 160042)
-- Name: employeePayments employeePayments_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeePayments"
    ADD CONSTRAINT "employeePayments_pkey" PRIMARY KEY ("employeePaymentId");


--


-- TOC entry 7861 (class 2606 OID 160044)
-- Name: employeePenalties employeePenalties_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeePenalties"
    ADD CONSTRAINT "employeePenalties_pkey" PRIMARY KEY ("employeePenaltyID");


--


-- TOC entry 7867 (class 2606 OID 160046)
-- Name: employeePerformanceReviews employeePerformanceReviews_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeePerformanceReviews"
    ADD CONSTRAINT "employeePerformanceReviews_pkey" PRIMARY KEY (id);


--


-- TOC entry 7869 (class 2606 OID 160048)
-- Name: employeeProjects employeeProjects_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeProjects"
    ADD CONSTRAINT "employeeProjects_pkey" PRIMARY KEY ("employeeProjectID");


--


-- TOC entry 7871 (class 2606 OID 160050)
-- Name: employeeRentedResidences employeeRentedResidences_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeRentedResidences"
    ADD CONSTRAINT "employeeRentedResidences_pkey" PRIMARY KEY (id);


--


-- TOC entry 7873 (class 2606 OID 160052)
-- Name: employeeRepayments employeeRepayments_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeRepayments"
    ADD CONSTRAINT "employeeRepayments_pkey" PRIMARY KEY (id);


--


-- TOC entry 7875 (class 2606 OID 160054)
-- Name: employeeReportTos employeeReportTos_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeReportTos"
    ADD CONSTRAINT "employeeReportTos_pkey" PRIMARY KEY ("employeeReportToID");


--


-- TOC entry 7879 (class 2606 OID 160056)
-- Name: employeeSalaryPolicies employeeSalaryPolicies_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeSalaryPolicies"
    ADD CONSTRAINT "employeeSalaryPolicies_pkey" PRIMARY KEY ("employeeSalaryPolicyID");


--


-- TOC entry 7881 (class 2606 OID 160058)
-- Name: employeeShifts employeeShifts_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeShifts"
    ADD CONSTRAINT "employeeShifts_pkey" PRIMARY KEY ("employeeShiftID");


--


-- TOC entry 7887 (class 2606 OID 160060)
-- Name: employeeShortLeavePolicies employeeShortLeavePolicies_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeShortLeavePolicies"
    ADD CONSTRAINT "employeeShortLeavePolicies_pkey" PRIMARY KEY (id);


--


-- TOC entry 7889 (class 2606 OID 160062)
-- Name: employeeSkillCategories employeeSkillCategories_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeSkillCategories"
    ADD CONSTRAINT "employeeSkillCategories_pkey" PRIMARY KEY (id);


--


-- TOC entry 7891 (class 2606 OID 160064)
-- Name: employeeTaxRegimes employeeTaxRegimes_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeTaxRegimes"
    ADD CONSTRAINT "employeeTaxRegimes_pkey" PRIMARY KEY ("employeeTaxRegimeID");


--


-- TOC entry 7893 (class 2606 OID 160066)
-- Name: employeeWeekOffs employeeWeekOffs_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeWeekOffs"
    ADD CONSTRAINT "employeeWeekOffs_pkey" PRIMARY KEY ("employeeWeekOffID");


--


-- TOC entry 7898 (class 2606 OID 160068)
-- Name: employeeWorkingAreas employeeWorkingAreas_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeWorkingAreas"
    ADD CONSTRAINT "employeeWorkingAreas_pkey" PRIMARY KEY (id);


--


-- TOC entry 7900 (class 2606 OID 160070)
-- Name: employeeWorkingLocations employeeWorkingLocations_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeWorkingLocations"
    ADD CONSTRAINT "employeeWorkingLocations_pkey" PRIMARY KEY ("employeeWorkingLocationID");


--


-- TOC entry 7905 (class 2606 OID 160072)
-- Name: employeeincentives employeeincentives_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.employeeincentives
    ADD CONSTRAINT employeeincentives_pkey PRIMARY KEY ("employeeincentiveID");


--


-- TOC entry 7908 (class 2606 OID 160074)
-- Name: employeements employeements_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.employeements
    ADD CONSTRAINT employeements_pkey PRIMARY KEY ("employeementId");


--


-- TOC entry 7910 (class 2606 OID 160076)
-- Name: erpAcountMasters erpAcountMasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."erpAcountMasters"
    ADD CONSTRAINT "erpAcountMasters_pkey" PRIMARY KEY ("erpAcountMasterID");


--


-- TOC entry 7914 (class 2606 OID 160078)
-- Name: erpIntegrations erpIntegrations_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."erpIntegrations"
    ADD CONSTRAINT "erpIntegrations_pkey" PRIMARY KEY ("erpIntegrationID");


--


-- TOC entry 7916 (class 2606 OID 160080)
-- Name: esicFamilyDetails esicFamilyDetails_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."esicFamilyDetails"
    ADD CONSTRAINT "esicFamilyDetails_pkey" PRIMARY KEY ("esicFamilyDetailsID");


--


-- TOC entry 7918 (class 2606 OID 160082)
-- Name: executionStatuses executionStatuses_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."executionStatuses"
    ADD CONSTRAINT "executionStatuses_pkey" PRIMARY KEY ("executionStatusID");


--


-- TOC entry 7920 (class 2606 OID 160084)
-- Name: expenseAuthorizationDeletes expenseAuthorizationDeletes_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."expenseAuthorizationDeletes"
    ADD CONSTRAINT "expenseAuthorizationDeletes_pkey" PRIMARY KEY ("expenseAuthorizationDeletedataID");


--


-- TOC entry 7922 (class 2606 OID 160086)
-- Name: expenseAuthorizations expenseAuthorizations_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."expenseAuthorizations"
    ADD CONSTRAINT "expenseAuthorizations_pkey" PRIMARY KEY ("AuthorizationRequestId");


--


-- TOC entry 7925 (class 2606 OID 160088)
-- Name: expenseCategories expenseCategories_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."expenseCategories"
    ADD CONSTRAINT "expenseCategories_pkey" PRIMARY KEY ("expenseCategoryId");


--


-- TOC entry 7927 (class 2606 OID 160090)
-- Name: expenseHeads expenseHeads_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."expenseHeads"
    ADD CONSTRAINT "expenseHeads_pkey" PRIMARY KEY ("expenseHeadId");


--


-- TOC entry 7929 (class 2606 OID 160092)
-- Name: expensePayments expensePayments_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."expensePayments"
    ADD CONSTRAINT "expensePayments_pkey" PRIMARY KEY ("ExpensePaymentID");


--


-- TOC entry 7931 (class 2606 OID 160094)
-- Name: expensePriceRules expensePriceRules_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."expensePriceRules"
    ADD CONSTRAINT "expensePriceRules_pkey" PRIMARY KEY ("expensePriceRuleID");


--


-- TOC entry 7933 (class 2606 OID 160096)
-- Name: experienceLetters experienceLetters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."experienceLetters"
    ADD CONSTRAINT "experienceLetters_pkey" PRIMARY KEY ("experienceLetterID");


--


-- TOC entry 7937 (class 2606 OID 160098)
-- Name: extraDaysAuthorizations extraDaysAuthorizations_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."extraDaysAuthorizations"
    ADD CONSTRAINT "extraDaysAuthorizations_pkey" PRIMARY KEY ("extraDaysAuthorizationID");


--


-- TOC entry 7935 (class 2606 OID 160100)
-- Name: extraDays extraDays_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."extraDays"
    ADD CONSTRAINT "extraDays_pkey" PRIMARY KEY ("extraDaysID");


--


-- TOC entry 7939 (class 2606 OID 160102)
-- Name: foodAllowancePolicies foodAllowancePolicies_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."foodAllowancePolicies"
    ADD CONSTRAINT "foodAllowancePolicies_pkey" PRIMARY KEY (id);


--


-- TOC entry 7941 (class 2606 OID 160104)
-- Name: foodAllowancePolicyDetails foodAllowancePolicyDetails_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."foodAllowancePolicyDetails"
    ADD CONSTRAINT "foodAllowancePolicyDetails_pkey" PRIMARY KEY (id);


--


-- TOC entry 7943 (class 2606 OID 160106)
-- Name: form16children form16children_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.form16children
    ADD CONSTRAINT form16children_pkey PRIMARY KEY ("Form16ChildID");


--


-- TOC entry 7945 (class 2606 OID 160108)
-- Name: form16s form16s_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.form16s
    ADD CONSTRAINT form16s_pkey PRIMARY KEY ("Form16ID");


--


-- TOC entry 7947 (class 2606 OID 160110)
-- Name: formAuthorizationDetails formAuthorizationDetails_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."formAuthorizationDetails"
    ADD CONSTRAINT "formAuthorizationDetails_pkey" PRIMARY KEY ("AuthorizationDetailsId");


--


-- TOC entry 7952 (class 2606 OID 160112)
-- Name: formMasters formMasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."formMasters"
    ADD CONSTRAINT "formMasters_pkey" PRIMARY KEY ("formMasterID");


--


-- TOC entry 7954 (class 2606 OID 160114)
-- Name: gatePassAuthorizations gatePassAuthorizations_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."gatePassAuthorizations"
    ADD CONSTRAINT "gatePassAuthorizations_pkey" PRIMARY KEY ("AuthorizationRequestId");


--


-- TOC entry 7956 (class 2606 OID 160116)
-- Name: gatePasses gatePasses_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."gatePasses"
    ADD CONSTRAINT "gatePasses_pkey" PRIMARY KEY ("gatePassid");


--


-- TOC entry 7958 (class 2606 OID 160118)
-- Name: goalMasters goalMasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."goalMasters"
    ADD CONSTRAINT "goalMasters_pkey" PRIMARY KEY (id);


--


-- TOC entry 7960 (class 2606 OID 160120)
-- Name: goalSettings goalSettings_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."goalSettings"
    ADD CONSTRAINT "goalSettings_pkey" PRIMARY KEY (id);


--


-- TOC entry 7962 (class 2606 OID 160122)
-- Name: gradeSalaryStructures gradeSalaryStructures_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."gradeSalaryStructures"
    ADD CONSTRAINT "gradeSalaryStructures_pkey" PRIMARY KEY ("gradeSalaryStructureID");


--


-- TOC entry 7966 (class 2606 OID 160124)
-- Name: gradeStructures gradeStructures_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."gradeStructures"
    ADD CONSTRAINT "gradeStructures_pkey" PRIMARY KEY ("gradeStructureID");


--


-- TOC entry 7972 (class 2606 OID 160126)
-- Name: holidayLists holidayLists_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."holidayLists"
    ADD CONSTRAINT "holidayLists_pkey" PRIMARY KEY ("holidayListID");


--


-- TOC entry 7974 (class 2606 OID 160128)
-- Name: holidayPolicies holidayPolicies_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."holidayPolicies"
    ADD CONSTRAINT "holidayPolicies_pkey" PRIMARY KEY ("holidayPolicyID");


--


-- TOC entry 7976 (class 2606 OID 160130)
-- Name: hrLeaveBalances hrLeaveBalances_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrLeaveBalances"
    ADD CONSTRAINT "hrLeaveBalances_pkey" PRIMARY KEY ("LeaveBalTranId");


--


-- TOC entry 7980 (class 2606 OID 160132)
-- Name: hrLeaveMasters hrLeaveMasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrLeaveMasters"
    ADD CONSTRAINT "hrLeaveMasters_pkey" PRIMARY KEY ("LeaveID");


--


-- TOC entry 7982 (class 2606 OID 160134)
-- Name: hrLeaveMonthlyTrans hrLeaveMonthlyTrans_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrLeaveMonthlyTrans"
    ADD CONSTRAINT "hrLeaveMonthlyTrans_pkey" PRIMARY KEY ("AttnTranId");


--


-- TOC entry 7989 (class 2606 OID 160136)
-- Name: hrLeaveTypes hrLeaveTypes_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrLeaveTypes"
    ADD CONSTRAINT "hrLeaveTypes_pkey" PRIMARY KEY ("LeaveTranId");


--


-- TOC entry 7995 (class 2606 OID 160138)
-- Name: hrSalaryFieldChildren hrSalaryFieldChildren_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrSalaryFieldChildren"
    ADD CONSTRAINT "hrSalaryFieldChildren_pkey" PRIMARY KEY ("salaryFieldChildID");


--


-- TOC entry 7998 (class 2606 OID 160140)
-- Name: hrSalaryFields hrSalaryFields_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrSalaryFields"
    ADD CONSTRAINT "hrSalaryFields_pkey" PRIMARY KEY ("salaryFieldID");


--


-- TOC entry 8003 (class 2606 OID 160142)
-- Name: hrSalaryMasters hrSalaryMasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrSalaryMasters"
    ADD CONSTRAINT "hrSalaryMasters_pkey" PRIMARY KEY ("salaryMasterID");


--


-- TOC entry 8008 (class 2606 OID 160144)
-- Name: hrSalarySlips hrSalarySlips_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrSalarySlips"
    ADD CONSTRAINT "hrSalarySlips_pkey" PRIMARY KEY ("hrSalarySlipID");


--


-- TOC entry 8013 (class 2606 OID 160146)
-- Name: hrSalaryTrasactions hrSalaryTrasactions_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrSalaryTrasactions"
    ADD CONSTRAINT "hrSalaryTrasactions_pkey" PRIMARY KEY ("userSalaryTranID");


--


-- TOC entry 8018 (class 2606 OID 160148)
-- Name: hrToolKits hrToolKits_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrToolKits"
    ADD CONSTRAINT "hrToolKits_pkey" PRIMARY KEY ("hrTollKitID");


--


-- TOC entry 8020 (class 2606 OID 160150)
-- Name: incentivetypes incentivetypes_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.incentivetypes
    ADD CONSTRAINT incentivetypes_pkey PRIMARY KEY ("IncentivetypeID");


--


-- TOC entry 8022 (class 2606 OID 160152)
-- Name: incomeTaxSlabMasters incomeTaxSlabMasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."incomeTaxSlabMasters"
    ADD CONSTRAINT "incomeTaxSlabMasters_pkey" PRIMARY KEY ("incomeTaxSlabMasterID");


--


-- TOC entry 8024 (class 2606 OID 160154)
-- Name: incomeTaxSlabs incomeTaxSlabs_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."incomeTaxSlabs"
    ADD CONSTRAINT "incomeTaxSlabs_pkey" PRIMARY KEY ("incomeTaxSlabID");


--


-- TOC entry 8026 (class 2606 OID 160156)
-- Name: incrementAuthorizations incrementAuthorizations_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."incrementAuthorizations"
    ADD CONSTRAINT "incrementAuthorizations_pkey" PRIMARY KEY ("AuthorizationRequestId");


--


-- TOC entry 8028 (class 2606 OID 160158)
-- Name: incrementLetters incrementLetters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."incrementLetters"
    ADD CONSTRAINT "incrementLetters_pkey" PRIMARY KEY ("incrementLetterID");


--


-- TOC entry 8030 (class 2606 OID 160160)
-- Name: investmentdetails investmentdetails_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.investmentdetails
    ADD CONSTRAINT investmentdetails_pkey PRIMARY KEY ("InvestmentDetailsID");


--


-- TOC entry 8032 (class 2606 OID 160162)
-- Name: jobApplications jobApplications_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."jobApplications"
    ADD CONSTRAINT "jobApplications_pkey" PRIMARY KEY ("jobApplicationID");


--


-- TOC entry 8034 (class 2606 OID 160164)
-- Name: jobPostings jobPostings_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."jobPostings"
    ADD CONSTRAINT "jobPostings_pkey" PRIMARY KEY ("jobPostingID");


--


-- TOC entry 8036 (class 2606 OID 160166)
-- Name: jobRoleClassifications jobRoleClassifications_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."jobRoleClassifications"
    ADD CONSTRAINT "jobRoleClassifications_pkey" PRIMARY KEY ("jobRoleClassificationID");


--


-- TOC entry 8038 (class 2606 OID 160168)
-- Name: joiningDocumentTypes joiningDocumentTypes_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."joiningDocumentTypes"
    ADD CONSTRAINT "joiningDocumentTypes_pkey" PRIMARY KEY ("joiningDocumentMasterID");


--


-- TOC entry 8040 (class 2606 OID 160170)
-- Name: joiningDocuments joiningDocuments_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."joiningDocuments"
    ADD CONSTRAINT "joiningDocuments_pkey" PRIMARY KEY ("joiningDocumentID");


--


-- TOC entry 8042 (class 2606 OID 160172)
-- Name: joiningLetters joiningLetters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."joiningLetters"
    ADD CONSTRAINT "joiningLetters_pkey" PRIMARY KEY ("joiningLetterID");


--


-- TOC entry 8044 (class 2606 OID 160174)
-- Name: kpiMasters kpiMasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."kpiMasters"
    ADD CONSTRAINT "kpiMasters_pkey" PRIMARY KEY (id);


--


-- TOC entry 8046 (class 2606 OID 160176)
-- Name: kraMasters kraMasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."kraMasters"
    ADD CONSTRAINT "kraMasters_pkey" PRIMARY KEY (id);


--


-- TOC entry 8048 (class 2606 OID 160178)
-- Name: lateEarlyPolicies lateEarlyPolicies_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."lateEarlyPolicies"
    ADD CONSTRAINT "lateEarlyPolicies_pkey" PRIMARY KEY ("lateEarlyPolicyMasterID");


--


-- TOC entry 8050 (class 2606 OID 160180)
-- Name: lcegPenalties lcegPenalties_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."lcegPenalties"
    ADD CONSTRAINT "lcegPenalties_pkey" PRIMARY KEY (id);


--


-- TOC entry 8055 (class 2606 OID 160182)
-- Name: leadMasters leadMasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."leadMasters"
    ADD CONSTRAINT "leadMasters_pkey" PRIMARY KEY ("leadMasterID");


--


-- TOC entry 8057 (class 2606 OID 160184)
-- Name: leaveAuthorizations leaveAuthorizations_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."leaveAuthorizations"
    ADD CONSTRAINT "leaveAuthorizations_pkey" PRIMARY KEY ("AuthorizationRequestId");


--


-- TOC entry 8059 (class 2606 OID 160186)
-- Name: leaveEncashments leaveEncashments_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."leaveEncashments"
    ADD CONSTRAINT "leaveEncashments_pkey" PRIMARY KEY (id);


--


-- TOC entry 8066 (class 2606 OID 160188)
-- Name: letterFields letterFields_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."letterFields"
    ADD CONSTRAINT "letterFields_pkey" PRIMARY KEY ("letterFieldsID");


--


-- TOC entry 8069 (class 2606 OID 160190)
-- Name: letterHeadSetups letterHeadSetups_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."letterHeadSetups"
    ADD CONSTRAINT "letterHeadSetups_pkey" PRIMARY KEY ("letterID");


--


-- TOC entry 8072 (class 2606 OID 160192)
-- Name: letterTemplateEditors letterTemplateEditors_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."letterTemplateEditors"
    ADD CONSTRAINT "letterTemplateEditors_pkey" PRIMARY KEY ("letterTemplateID");


--


-- TOC entry 8074 (class 2606 OID 160194)
-- Name: letterTemplateTypes letterTemplateTypes_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."letterTemplateTypes"
    ADD CONSTRAINT "letterTemplateTypes_pkey" PRIMARY KEY ("letterTypeID");


--


-- TOC entry 8077 (class 2606 OID 160196)
-- Name: loanAdvances loanAdvances_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."loanAdvances"
    ADD CONSTRAINT "loanAdvances_pkey" PRIMARY KEY ("LoanAdvanceID");


--


-- TOC entry 8080 (class 2606 OID 160198)
-- Name: loanMasters loanMasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."loanMasters"
    ADD CONSTRAINT "loanMasters_pkey" PRIMARY KEY ("LoanID");


--


-- TOC entry 8084 (class 2606 OID 160200)
-- Name: loanTransactions loanTransactions_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."loanTransactions"
    ADD CONSTRAINT "loanTransactions_pkey" PRIMARY KEY ("LoanTrasactionId");


--


-- TOC entry 8087 (class 2606 OID 160202)
-- Name: mailConfigurations mailConfigurations_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."mailConfigurations"
    ADD CONSTRAINT "mailConfigurations_pkey" PRIMARY KEY ("mailConfigurationID");


--


-- TOC entry 8089 (class 2606 OID 160204)
-- Name: mailCrons mailCrons_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."mailCrons"
    ADD CONSTRAINT "mailCrons_pkey" PRIMARY KEY (id);


--


-- TOC entry 8091 (class 2606 OID 160206)
-- Name: mailTemplateEditors mailTemplateEditors_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."mailTemplateEditors"
    ADD CONSTRAINT "mailTemplateEditors_pkey" PRIMARY KEY ("mailTemplateID");


--


-- TOC entry 8093 (class 2606 OID 160208)
-- Name: mailTemplateTypes mailTemplateTypes_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."mailTemplateTypes"
    ADD CONSTRAINT "mailTemplateTypes_pkey" PRIMARY KEY ("mailTypeID");


--


-- TOC entry 8096 (class 2606 OID 160210)
-- Name: manualIncomeTaxdeductions manualIncomeTaxdeductions_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."manualIncomeTaxdeductions"
    ADD CONSTRAINT "manualIncomeTaxdeductions_pkey" PRIMARY KEY ("manualIncomeTaxdeductionID");


--


-- TOC entry 8098 (class 2606 OID 160212)
-- Name: manualOldAttendances manualOldAttendances_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."manualOldAttendances"
    ADD CONSTRAINT "manualOldAttendances_pkey" PRIMARY KEY ("ManualOldAttendanceID");


--


-- TOC entry 8102 (class 2606 OID 160214)
-- Name: meetingPlaces meetingPlaces_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."meetingPlaces"
    ADD CONSTRAINT "meetingPlaces_pkey" PRIMARY KEY ("meetingPlaceid");


--


-- TOC entry 8104 (class 2606 OID 160216)
-- Name: menuClicks menuClicks_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."menuClicks"
    ADD CONSTRAINT "menuClicks_pkey" PRIMARY KEY ("menuClickId");


--


-- TOC entry 8106 (class 2606 OID 160218)
-- Name: minWagesMasters minWagesMasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."minWagesMasters"
    ADD CONSTRAINT "minWagesMasters_pkey" PRIMARY KEY (id);


--


-- TOC entry 8108 (class 2606 OID 160220)
-- Name: monthlySkillsetsforms monthlySkillsetsforms_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."monthlySkillsetsforms"
    ADD CONSTRAINT "monthlySkillsetsforms_pkey" PRIMARY KEY ("monthlySkillsetsFormID");


--


-- TOC entry 8110 (class 2606 OID 160222)
-- Name: notificationCrons notificationCrons_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."notificationCrons"
    ADD CONSTRAINT "notificationCrons_pkey" PRIMARY KEY (id);


--


-- TOC entry 8112 (class 2606 OID 160224)
-- Name: offerLetters offerLetters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."offerLetters"
    ADD CONSTRAINT "offerLetters_pkey" PRIMARY KEY ("offerLetterID");


--


-- TOC entry 8114 (class 2606 OID 160226)
-- Name: officeExpenseAdvances officeExpenseAdvances_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."officeExpenseAdvances"
    ADD CONSTRAINT "officeExpenseAdvances_pkey" PRIMARY KEY ("officeExpenseAdvanceID");


--


-- TOC entry 8116 (class 2606 OID 160228)
-- Name: officeExpenseAuths officeExpenseAuths_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."officeExpenseAuths"
    ADD CONSTRAINT "officeExpenseAuths_pkey" PRIMARY KEY ("officeExpenseAuthRequestId");


--


-- TOC entry 8118 (class 2606 OID 160230)
-- Name: officeExpenseCategories officeExpenseCategories_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."officeExpenseCategories"
    ADD CONSTRAINT "officeExpenseCategories_pkey" PRIMARY KEY ("officeExpenseCategoryID");


--


-- TOC entry 8120 (class 2606 OID 160232)
-- Name: officeExpenseHeads officeExpenseHeads_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."officeExpenseHeads"
    ADD CONSTRAINT "officeExpenseHeads_pkey" PRIMARY KEY ("officeExpenseHeadID");


--


-- TOC entry 8122 (class 2606 OID 160234)
-- Name: officeExpenseTransactions officeExpenseTransactions_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."officeExpenseTransactions"
    ADD CONSTRAINT "officeExpenseTransactions_pkey" PRIMARY KEY ("officeExpenseTransactionID");


--


-- TOC entry 8124 (class 2606 OID 160236)
-- Name: officeExpenses officeExpenses_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."officeExpenses"
    ADD CONSTRAINT "officeExpenses_pkey" PRIMARY KEY ("officeExpenseID");


--


-- TOC entry 8128 (class 2606 OID 160238)
-- Name: operations operations_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.operations
    ADD CONSTRAINT operations_pkey PRIMARY KEY ("operationID");


--


-- TOC entry 8130 (class 2606 OID 160240)
-- Name: orgAuthorizationTypes orgAuthorizationTypes_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."orgAuthorizationTypes"
    ADD CONSTRAINT "orgAuthorizationTypes_pkey" PRIMARY KEY ("orgAuthorizationTypeID");


--


-- TOC entry 8132 (class 2606 OID 160242)
-- Name: organizationAuthorizations organizationAuthorizations_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."organizationAuthorizations"
    ADD CONSTRAINT "organizationAuthorizations_pkey" PRIMARY KEY ("organizationAuthorizationID");


--


-- TOC entry 8136 (class 2606 OID 160244)
-- Name: otherPaymentDetails otherPaymentDetails_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."otherPaymentDetails"
    ADD CONSTRAINT "otherPaymentDetails_pkey" PRIMARY KEY ("otherPaymentDetailsID");


--


-- TOC entry 8141 (class 2606 OID 160246)
-- Name: outsideNotifications outsideNotifications_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."outsideNotifications"
    ADD CONSTRAINT "outsideNotifications_pkey" PRIMARY KEY (id);


--


-- TOC entry 8144 (class 2606 OID 160248)
-- Name: overtimeAuthorizations overtimeAuthorizations_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."overtimeAuthorizations"
    ADD CONSTRAINT "overtimeAuthorizations_pkey" PRIMARY KEY ("AuthorizationRequestId");


--


-- TOC entry 8146 (class 2606 OID 160250)
-- Name: paySlipGenerators paySlipGenerators_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."paySlipGenerators"
    ADD CONSTRAINT "paySlipGenerators_pkey" PRIMARY KEY (id);


--


-- TOC entry 8148 (class 2606 OID 160252)
-- Name: paySlips paySlips_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."paySlips"
    ADD CONSTRAINT "paySlips_pkey" PRIMARY KEY (id);


--


-- TOC entry 8154 (class 2606 OID 160254)
-- Name: penalties penalties_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.penalties
    ADD CONSTRAINT penalties_pkey PRIMARY KEY ("penaltyID");


--


-- TOC entry 8156 (class 2606 OID 160256)
-- Name: performanceReviews performanceReviews_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."performanceReviews"
    ADD CONSTRAINT "performanceReviews_pkey" PRIMARY KEY (id);


--


-- TOC entry 8158 (class 2606 OID 160258)
-- Name: pmsPolicies pmsPolicies_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."pmsPolicies"
    ADD CONSTRAINT "pmsPolicies_pkey" PRIMARY KEY (id);


--


-- TOC entry 8160 (class 2606 OID 160260)
-- Name: pngNationalTaxSlabs pngNationalTaxSlabs_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."pngNationalTaxSlabs"
    ADD CONSTRAINT "pngNationalTaxSlabs_pkey" PRIMARY KEY (id);


--


-- TOC entry 8162 (class 2606 OID 160262)
-- Name: policyDocuments policyDocuments_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."policyDocuments"
    ADD CONSTRAINT "policyDocuments_pkey" PRIMARY KEY (id);


--


-- TOC entry 8164 (class 2606 OID 160264)
-- Name: preboardingFormCustomizeValues preboardingFormCustomizeValues_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."preboardingFormCustomizeValues"
    ADD CONSTRAINT "preboardingFormCustomizeValues_pkey" PRIMARY KEY ("preboardingFormCustomizeValueID");


--


-- TOC entry 8166 (class 2606 OID 160266)
-- Name: preboardingFormCustomizes preboardingFormCustomizes_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."preboardingFormCustomizes"
    ADD CONSTRAINT "preboardingFormCustomizes_pkey" PRIMARY KEY ("preboardingFormCustomizeID");


--


-- TOC entry 8168 (class 2606 OID 160268)
-- Name: preboardingMasters preboardingMasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."preboardingMasters"
    ADD CONSTRAINT "preboardingMasters_pkey" PRIMARY KEY ("preboardingMasterID");


--


-- TOC entry 8170 (class 2606 OID 160270)
-- Name: preboardingRequests preboardingRequests_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."preboardingRequests"
    ADD CONSTRAINT "preboardingRequests_pkey" PRIMARY KEY ("preboardingRequestID");


--


-- TOC entry 8172 (class 2606 OID 160272)
-- Name: preboardings preboardings_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.preboardings
    ADD CONSTRAINT preboardings_pkey PRIMARY KEY ("preboardingID");


--


-- TOC entry 8174 (class 2606 OID 160274)
-- Name: prebordingDocuments prebordingDocuments_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."prebordingDocuments"
    ADD CONSTRAINT "prebordingDocuments_pkey" PRIMARY KEY ("prebordingDocID");


--


-- TOC entry 8176 (class 2606 OID 160276)
-- Name: previousSalaries previousSalaries_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."previousSalaries"
    ADD CONSTRAINT "previousSalaries_pkey" PRIMARY KEY (id);


--


-- TOC entry 8178 (class 2606 OID 160278)
-- Name: probationPolicies probationPolicies_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."probationPolicies"
    ADD CONSTRAINT "probationPolicies_pkey" PRIMARY KEY ("probationPolicyID");


--


-- TOC entry 8183 (class 2606 OID 160280)
-- Name: productMasters productMasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."productMasters"
    ADD CONSTRAINT "productMasters_pkey" PRIMARY KEY ("productMasterID");


--


-- TOC entry 8188 (class 2606 OID 160282)
-- Name: productPermissions productPermissions_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."productPermissions"
    ADD CONSTRAINT "productPermissions_pkey" PRIMARY KEY ("productPermissionID");


--


-- TOC entry 8191 (class 2606 OID 160284)
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY ("productID");


--


-- TOC entry 8194 (class 2606 OID 160286)
-- Name: professionalTaxSetups professionalTaxSetups_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."professionalTaxSetups"
    ADD CONSTRAINT "professionalTaxSetups_pkey" PRIMARY KEY ("professionalTaxSetupID");


--


-- TOC entry 8196 (class 2606 OID 160288)
-- Name: professionalTaxSlabMasters professionalTaxSlabMasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."professionalTaxSlabMasters"
    ADD CONSTRAINT "professionalTaxSlabMasters_pkey" PRIMARY KEY ("professionalTaxID");


--


-- TOC entry 8201 (class 2606 OID 160290)
-- Name: projects projects_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.projects
    ADD CONSTRAINT projects_pkey PRIMARY KEY ("projectID");


--


-- TOC entry 8203 (class 2606 OID 160292)
-- Name: quartertaxchallans quartertaxchallans_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.quartertaxchallans
    ADD CONSTRAINT quartertaxchallans_pkey PRIMARY KEY ("QuarterTaxChallanID");


--


-- TOC entry 8205 (class 2606 OID 160294)
-- Name: resigantionReasons resigantionReasons_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."resigantionReasons"
    ADD CONSTRAINT "resigantionReasons_pkey" PRIMARY KEY ("resigantionReasonID");


--


-- TOC entry 8207 (class 2606 OID 160296)
-- Name: resignProcesses resignProcesses_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."resignProcesses"
    ADD CONSTRAINT "resignProcesses_pkey" PRIMARY KEY ("resignProcessID");


--


-- TOC entry 8209 (class 2606 OID 160298)
-- Name: resignTaskAssigns resignTaskAssigns_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."resignTaskAssigns"
    ADD CONSTRAINT "resignTaskAssigns_pkey" PRIMARY KEY ("resignTaskAssignID");


--


-- TOC entry 8211 (class 2606 OID 160300)
-- Name: resignTasks resignTasks_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."resignTasks"
    ADD CONSTRAINT "resignTasks_pkey" PRIMARY KEY ("resignTaskID");


--


-- TOC entry 8213 (class 2606 OID 160302)
-- Name: resignationAuthorizations resignationAuthorizations_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."resignationAuthorizations"
    ADD CONSTRAINT "resignationAuthorizations_pkey" PRIMARY KEY ("AuthorizationRequestId");


--


-- TOC entry 8215 (class 2606 OID 160304)
-- Name: resignations resignations_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.resignations
    ADD CONSTRAINT resignations_pkey PRIMARY KEY ("resignationID");


--


-- TOC entry 8217 (class 2606 OID 160306)
-- Name: reviewFormAnswers reviewFormAnswers_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."reviewFormAnswers"
    ADD CONSTRAINT "reviewFormAnswers_pkey" PRIMARY KEY (id);


--


-- TOC entry 8219 (class 2606 OID 160308)
-- Name: reviewFormQuestionCategories reviewFormQuestionCategories_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."reviewFormQuestionCategories"
    ADD CONSTRAINT "reviewFormQuestionCategories_pkey" PRIMARY KEY (id);


--


-- TOC entry 8221 (class 2606 OID 160310)
-- Name: reviewFormQuestions reviewFormQuestions_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."reviewFormQuestions"
    ADD CONSTRAINT "reviewFormQuestions_pkey" PRIMARY KEY (id);


--


-- TOC entry 8223 (class 2606 OID 160312)
-- Name: reviewForms reviewForms_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."reviewForms"
    ADD CONSTRAINT "reviewForms_pkey" PRIMARY KEY (id);


--


-- TOC entry 8225 (class 2606 OID 160314)
-- Name: roleMasterBranchWises roleMasterBranchWises_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."roleMasterBranchWises"
    ADD CONSTRAINT "roleMasterBranchWises_pkey" PRIMARY KEY ("roleMasterBranchWiseID");


--


-- TOC entry 8227 (class 2606 OID 160316)
-- Name: roleMasters roleMasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."roleMasters"
    ADD CONSTRAINT "roleMasters_pkey" PRIMARY KEY ("roleMasterID");


--


-- TOC entry 8229 (class 2606 OID 160318)
-- Name: rolePermissions rolePermissions_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."rolePermissions"
    ADD CONSTRAINT "rolePermissions_pkey" PRIMARY KEY ("rolePermissionID");


--


-- TOC entry 8232 (class 2606 OID 160320)
-- Name: salaryIncrementChildren salaryIncrementChildren_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."salaryIncrementChildren"
    ADD CONSTRAINT "salaryIncrementChildren_pkey" PRIMARY KEY ("salaryIncrementChildID");


--


-- TOC entry 8234 (class 2606 OID 160322)
-- Name: salaryIncrements salaryIncrements_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."salaryIncrements"
    ADD CONSTRAINT "salaryIncrements_pkey" PRIMARY KEY ("salaryIncrementID");


--


-- TOC entry 8236 (class 2606 OID 160324)
-- Name: salaryPolicies salaryPolicies_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."salaryPolicies"
    ADD CONSTRAINT "salaryPolicies_pkey" PRIMARY KEY ("salaryPolicyID");


--


-- TOC entry 8238 (class 2606 OID 160326)
-- Name: salaryRegisterFormats salaryRegisterFormats_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."salaryRegisterFormats"
    ADD CONSTRAINT "salaryRegisterFormats_pkey" PRIMARY KEY (id);


--


-- TOC entry 8240 (class 2606 OID 160328)
-- Name: sentimentPunchIns sentimentPunchIns_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."sentimentPunchIns"
    ADD CONSTRAINT "sentimentPunchIns_pkey" PRIMARY KEY (id);


--

ALTER TABLE ONLY public."platformBootstrapCompletions"
    ADD CONSTRAINT "platformBootstrapCompletions_pkey" PRIMARY KEY ("bootstrapKey");


ALTER TABLE ONLY public."platformBootstrapCompletions"
    ADD CONSTRAINT "platformBootstrapCompletions_companyMasterID_key" UNIQUE ("companyMasterID");


ALTER TABLE ONLY public."platformBootstrapCompletions"
    ADD CONSTRAINT "platformBootstrapCompletions_userMasterID_key" UNIQUE ("userMasterID");


--

-- TOC entry 8242 (class 2606 OID 160330)
-- Name: serviceChargeSlabs serviceChargeSlabs_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."serviceChargeSlabs"
    ADD CONSTRAINT "serviceChargeSlabs_pkey" PRIMARY KEY (id);


--


-- TOC entry 8244 (class 2606 OID 160332)
-- Name: serviceCharges serviceCharges_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."serviceCharges"
    ADD CONSTRAINT "serviceCharges_pkey" PRIMARY KEY (id);


--


-- TOC entry 8247 (class 2606 OID 160334)
-- Name: shiftRosters shiftRosters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."shiftRosters"
    ADD CONSTRAINT "shiftRosters_pkey" PRIMARY KEY ("shiftRosterID");


--


-- TOC entry 8249 (class 2606 OID 160336)
-- Name: shiftTimes shiftTimes_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."shiftTimes"
    ADD CONSTRAINT "shiftTimes_pkey" PRIMARY KEY ("shiftTimeID");


--


-- TOC entry 8254 (class 2606 OID 160338)
-- Name: shifts shifts_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.shifts
    ADD CONSTRAINT shifts_pkey PRIMARY KEY ("shiftID");


--


-- TOC entry 8258 (class 2606 OID 160340)
-- Name: shortLeaveAuthorizations shortLeaveAuthorizations_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."shortLeaveAuthorizations"
    ADD CONSTRAINT "shortLeaveAuthorizations_pkey" PRIMARY KEY (id);


--


-- TOC entry 8260 (class 2606 OID 160342)
-- Name: shortLeaves shortLeaves_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."shortLeaves"
    ADD CONSTRAINT "shortLeaves_pkey" PRIMARY KEY (id);


--


-- TOC entry 8262 (class 2606 OID 160344)
-- Name: sites sites_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.sites
    ADD CONSTRAINT sites_pkey PRIMARY KEY ("siteID");


--


-- TOC entry 8264 (class 2606 OID 160346)
-- Name: skillSets skillSets_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."skillSets"
    ADD CONSTRAINT "skillSets_pkey" PRIMARY KEY ("skillSetID");


--


-- TOC entry 8266 (class 2606 OID 160348)
-- Name: skillsetsforms skillsetsforms_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.skillsetsforms
    ADD CONSTRAINT skillsetsforms_pkey PRIMARY KEY ("skillsetsFormID");


--


-- TOC entry 8268 (class 2606 OID 160350)
-- Name: skipEmpNCSLDeductions skipEmpNCSLDeductions_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."skipEmpNCSLDeductions"
    ADD CONSTRAINT "skipEmpNCSLDeductions_pkey" PRIMARY KEY (id);


--


-- TOC entry 8270 (class 2606 OID 160352)
-- Name: sn_codes sn_codes_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.sn_codes
    ADD CONSTRAINT sn_codes_pkey PRIMARY KEY ("sn_codeID");


--


-- TOC entry 8272 (class 2606 OID 160354)
-- Name: stateMasters stateMasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."stateMasters"
    ADD CONSTRAINT "stateMasters_pkey" PRIMARY KEY ("stateMasterID");


--


-- TOC entry 8274 (class 2606 OID 160356)
-- Name: task_reminders task_reminders_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.task_reminders
    ADD CONSTRAINT task_reminders_pkey PRIMARY KEY ("taskReminderID");


--


-- TOC entry 8276 (class 2606 OID 160358)
-- Name: taskremarks taskremarks_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.taskremarks
    ADD CONSTRAINT taskremarks_pkey PRIMARY KEY ("taskremarkID");


--


-- TOC entry 8278 (class 2606 OID 160360)
-- Name: tasks_stages tasks_stages_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.tasks_stages
    ADD CONSTRAINT tasks_stages_pkey PRIMARY KEY ("tasks_stagesID");


--


-- TOC entry 8280 (class 2606 OID 160362)
-- Name: taxRebates taxRebates_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."taxRebates"
    ADD CONSTRAINT "taxRebates_pkey" PRIMARY KEY (id);


--


-- TOC entry 8283 (class 2606 OID 160364)
-- Name: taxStandardDeductions taxStandardDeductions_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."taxStandardDeductions"
    ADD CONSTRAINT "taxStandardDeductions_pkey" PRIMARY KEY (id);


--


-- TOC entry 8286 (class 2606 OID 160366)
-- Name: taxchallanmasters taxchallanmasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.taxchallanmasters
    ADD CONSTRAINT taxchallanmasters_pkey PRIMARY KEY ("TaxChallanMasterID");


--


-- TOC entry 8288 (class 2606 OID 160368)
-- Name: tdsSections tdsSections_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."tdsSections"
    ADD CONSTRAINT "tdsSections_pkey" PRIMARY KEY ("tdsSectionID");


--


-- TOC entry 8290 (class 2606 OID 160370)
-- Name: tdsSubSectionCategories tdsSubSectionCategories_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."tdsSubSectionCategories"
    ADD CONSTRAINT "tdsSubSectionCategories_pkey" PRIMARY KEY ("tdsSubSectionCategoryID");


--


-- TOC entry 8292 (class 2606 OID 160372)
-- Name: tdsSubSectionLimits tdsSubSectionLimits_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."tdsSubSectionLimits"
    ADD CONSTRAINT "tdsSubSectionLimits_pkey" PRIMARY KEY (id);


--


-- TOC entry 8294 (class 2606 OID 160374)
-- Name: tdsSubSections tdsSubSections_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."tdsSubSections"
    ADD CONSTRAINT "tdsSubSections_pkey" PRIMARY KEY ("tdsSubSectionID");


--


-- TOC entry 8296 (class 2606 OID 160376)
-- Name: tdsslabmasters tdsslabmasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.tdsslabmasters
    ADD CONSTRAINT tdsslabmasters_pkey PRIMARY KEY ("TdsSlabMasterID");


--


-- TOC entry 8298 (class 2606 OID 160378)
-- Name: terminationLetters terminationLetters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."terminationLetters"
    ADD CONSTRAINT "terminationLetters_pkey" PRIMARY KEY ("terminationLetterID");


--


-- TOC entry 8300 (class 2606 OID 160380)
-- Name: tests tests_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.tests
    ADD CONSTRAINT tests_pkey PRIMARY KEY (id);


--


-- TOC entry 8302 (class 2606 OID 160382)
-- Name: ticketCategories ticketCategories_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ticketCategories"
    ADD CONSTRAINT "ticketCategories_pkey" PRIMARY KEY (id);


--


-- TOC entry 8304 (class 2606 OID 160384)
-- Name: ticketSubCategories ticketSubCategories_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ticketSubCategories"
    ADD CONSTRAINT "ticketSubCategories_pkey" PRIMARY KEY (id);


--


-- TOC entry 8306 (class 2606 OID 160386)
-- Name: ticketUpdates ticketUpdates_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ticketUpdates"
    ADD CONSTRAINT "ticketUpdates_pkey" PRIMARY KEY (id);


--


-- TOC entry 8308 (class 2606 OID 160388)
-- Name: tickets tickets_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.tickets
    ADD CONSTRAINT tickets_pkey PRIMARY KEY (id);


--


-- TOC entry 8310 (class 2606 OID 160390)
-- Name: uniformDetails uniformDetails_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."uniformDetails"
    ADD CONSTRAINT "uniformDetails_pkey" PRIMARY KEY ("uniformDetailID");


--


-- TOC entry 8312 (class 2606 OID 160392)
-- Name: userActivities userActivities_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userActivities"
    ADD CONSTRAINT "userActivities_pkey" PRIMARY KEY (id);


--


-- TOC entry 8314 (class 2606 OID 160394)
-- Name: userAddresses userAddresses_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userAddresses"
    ADD CONSTRAINT "userAddresses_pkey" PRIMARY KEY ("userAddressID");


--


-- TOC entry 8317 (class 2606 OID 160396)
-- Name: userAnnouncements userAnnouncements_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userAnnouncements"
    ADD CONSTRAINT "userAnnouncements_pkey" PRIMARY KEY ("userAnnouncementID");


--


-- TOC entry 8319 (class 2606 OID 160398)
-- Name: userChats userChats_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userChats"
    ADD CONSTRAINT "userChats_pkey" PRIMARY KEY ("userChatsID");


--


-- TOC entry 8321 (class 2606 OID 160400)
-- Name: userChecklists userChecklists_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userChecklists"
    ADD CONSTRAINT "userChecklists_pkey" PRIMARY KEY ("userChecklistID");


--


-- TOC entry 8323 (class 2606 OID 160402)
-- Name: userDocuments userDocuments_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userDocuments"
    ADD CONSTRAINT "userDocuments_pkey" PRIMARY KEY ("userDocumentID");


--


-- TOC entry 8327 (class 2606 OID 160404)
-- Name: userEducations userEducations_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userEducations"
    ADD CONSTRAINT "userEducations_pkey" PRIMARY KEY ("userEducationID");


--


-- TOC entry 8330 (class 2606 OID 160406)
-- Name: userExpenseTransactionDeleteData userExpenseTransactionDeleteData_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userExpenseTransactionDeleteData"
    ADD CONSTRAINT "userExpenseTransactionDeleteData_pkey" PRIMARY KEY ("ExpenseTransactionDeleteDataID");


--


-- TOC entry 8332 (class 2606 OID 160408)
-- Name: userExpenseTransactions userExpenseTransactions_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userExpenseTransactions"
    ADD CONSTRAINT "userExpenseTransactions_pkey" PRIMARY KEY ("userExpenseTransactionID");


--


-- TOC entry 8335 (class 2606 OID 160410)
-- Name: userExpenses userExpenses_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userExpenses"
    ADD CONSTRAINT "userExpenses_pkey" PRIMARY KEY ("userExpenseID");


--


-- TOC entry 8339 (class 2606 OID 160412)
-- Name: userExperiences userExperiences_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userExperiences"
    ADD CONSTRAINT "userExperiences_pkey" PRIMARY KEY ("userExperienceID");


--


-- TOC entry 8343 (class 2606 OID 160414)
-- Name: userFamilies userFamilies_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userFamilies"
    ADD CONSTRAINT "userFamilies_pkey" PRIMARY KEY ("userFamilyID");


--


-- TOC entry 8346 (class 2606 OID 160416)
-- Name: userIPs userIPs_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userIPs"
    ADD CONSTRAINT "userIPs_pkey" PRIMARY KEY ("useripID");


--


-- TOC entry 8348 (class 2606 OID 160418)
-- Name: userInboxes userInboxes_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userInboxes"
    ADD CONSTRAINT "userInboxes_pkey" PRIMARY KEY (id);


--


-- TOC entry 8350 (class 2606 OID 160420)
-- Name: userIncrementLetters userIncrementLetters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userIncrementLetters"
    ADD CONSTRAINT "userIncrementLetters_pkey" PRIMARY KEY ("userincrementLetterID");


--


-- TOC entry 8352 (class 2606 OID 160422)
-- Name: userLeaveLapses userLeaveLapses_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLeaveLapses"
    ADD CONSTRAINT "userLeaveLapses_pkey" PRIMARY KEY ("UserLeaveLapseID");


--


-- TOC entry 8354 (class 2606 OID 160424)
-- Name: userLeaveTransactions userLeaveTransactions_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLeaveTransactions"
    ADD CONSTRAINT "userLeaveTransactions_pkey" PRIMARY KEY ("userLeaveTransactionID");


--


-- TOC entry 8356 (class 2606 OID 160426)
-- Name: userLeaves userLeaves_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLeaves"
    ADD CONSTRAINT "userLeaves_pkey" PRIMARY KEY ("UserLeaveApplicationID");


--


-- TOC entry 8358 (class 2606 OID 160428)
-- Name: userLetters userLetters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLetters"
    ADD CONSTRAINT "userLetters_pkey" PRIMARY KEY ("userLettersID");


--


-- TOC entry 8360 (class 2606 OID 160430)
-- Name: userLogs userLogs_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLogs"
    ADD CONSTRAINT "userLogs_pkey" PRIMARY KEY ("userLogsID");


--


-- TOC entry 8362 (class 2606 OID 160432)
-- Name: userMasters userMasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userMasters"
    ADD CONSTRAINT "userMasters_pkey" PRIMARY KEY ("userMasterID");


ALTER TABLE ONLY public."userMasters"
    ADD CONSTRAINT "userMasters_userMasterID_companyMasterId_key" UNIQUE ("userMasterID", "companyMasterId");


--


-- TOC entry 8368 (class 2606 OID 160434)
-- Name: userOverTimePolicyAssigns userOverTimePolicyAssigns_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userOverTimePolicyAssigns"
    ADD CONSTRAINT "userOverTimePolicyAssigns_pkey" PRIMARY KEY ("userOverTimePolicyAssignID");


--


-- TOC entry 8370 (class 2606 OID 160436)
-- Name: userRightsMasters userRightsMasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userRightsMasters"
    ADD CONSTRAINT "userRightsMasters_pkey" PRIMARY KEY ("userRightsID");


--


-- TOC entry 8374 (class 2606 OID 160438)
-- Name: userRoles userRoles_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userRoles"
    ADD CONSTRAINT "userRoles_pkey" PRIMARY KEY ("userRoleID");


--


-- TOC entry 8377 (class 2606 OID 160440)
-- Name: userShortLeaves userShortLeaves_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userShortLeaves"
    ADD CONSTRAINT "userShortLeaves_pkey" PRIMARY KEY ("userShortLeaveId");


--


-- TOC entry 8379 (class 2606 OID 160442)
-- Name: userSkills userSkills_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userSkills"
    ADD CONSTRAINT "userSkills_pkey" PRIMARY KEY ("userSkillsID");


--


-- TOC entry 8383 (class 2606 OID 160444)
-- Name: userTasks userTasks_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userTasks"
    ADD CONSTRAINT "userTasks_pkey" PRIMARY KEY ("user_TasksID");


--


-- TOC entry 8385 (class 2606 OID 160446)
-- Name: userTrackings userTrackings_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userTrackings"
    ADD CONSTRAINT "userTrackings_pkey" PRIMARY KEY ("userTrackingID");


--


-- TOC entry 8390 (class 2606 OID 160448)
-- Name: vehicleUsages vehicleUsages_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."vehicleUsages"
    ADD CONSTRAINT "vehicleUsages_pkey" PRIMARY KEY ("vehicleUsageID");


--


-- TOC entry 8393 (class 2606 OID 160450)
-- Name: visitFormCustomizeValues visitFormCustomizeValues_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."visitFormCustomizeValues"
    ADD CONSTRAINT "visitFormCustomizeValues_pkey" PRIMARY KEY ("visitFormCustomizeValueID");


--


-- TOC entry 8395 (class 2606 OID 160452)
-- Name: visitFormCustomizes visitFormCustomizes_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."visitFormCustomizes"
    ADD CONSTRAINT "visitFormCustomizes_pkey" PRIMARY KEY ("visitFormCustomizeID");


--


-- TOC entry 8397 (class 2606 OID 160454)
-- Name: visitPurposes visitPurposes_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."visitPurposes"
    ADD CONSTRAINT "visitPurposes_pkey" PRIMARY KEY ("visitPurposeID");


--


-- TOC entry 8401 (class 2606 OID 160456)
-- Name: visitReportCustomizeValues visitReportCustomizeValues_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."visitReportCustomizeValues"
    ADD CONSTRAINT "visitReportCustomizeValues_pkey" PRIMARY KEY ("visitReportCustomizeValueID");


--


-- TOC entry 8403 (class 2606 OID 160458)
-- Name: visitReportCustomizes visitReportCustomizes_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."visitReportCustomizes"
    ADD CONSTRAINT "visitReportCustomizes_pkey" PRIMARY KEY ("visitReportCustomizeID");


--


-- TOC entry 8405 (class 2606 OID 160460)
-- Name: visitReportMasters visitReportMasters_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."visitReportMasters"
    ADD CONSTRAINT "visitReportMasters_pkey" PRIMARY KEY ("visitReportMasterID");


--


-- TOC entry 8408 (class 2606 OID 160462)
-- Name: visitors visitors_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.visitors
    ADD CONSTRAINT visitors_pkey PRIMARY KEY (visitorsid);


--


-- TOC entry 8412 (class 2606 OID 160464)
-- Name: visits visits_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.visits
    ADD CONSTRAINT visits_pkey PRIMARY KEY ("visitID");


--


-- TOC entry 8417 (class 2606 OID 160466)
-- Name: weekOffOptions weekOffOptions_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."weekOffOptions"
    ADD CONSTRAINT "weekOffOptions_pkey" PRIMARY KEY ("weekOffOptionsID");


--


-- TOC entry 8421 (class 2606 OID 160468)
-- Name: weekOffPolicies weekOffPolicies_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."weekOffPolicies"
    ADD CONSTRAINT "weekOffPolicies_pkey" PRIMARY KEY ("weekOffPolicyID");


--


-- TOC entry 8425 (class 2606 OID 160470)
-- Name: weekOffShuffles weekOffShuffles_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."weekOffShuffles"
    ADD CONSTRAINT "weekOffShuffles_pkey" PRIMARY KEY ("weekoffShuffleId");


--


-- TOC entry 8427 (class 2606 OID 160472)
-- Name: weekoffHolidayTrans weekoffHolidayTrans_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."weekoffHolidayTrans"
    ADD CONSTRAINT "weekoffHolidayTrans_pkey" PRIMARY KEY ("weekoffHolidayTranID");


--


-- TOC entry 8429 (class 2606 OID 160474)
-- Name: workingAreas workingAreas_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."workingAreas"
    ADD CONSTRAINT "workingAreas_pkey" PRIMARY KEY (id);


--


-- TOC entry 8431 (class 2606 OID 160476)
-- Name: workingLocations workingLocations_pkey; Type: CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."workingLocations"
    ADD CONSTRAINT "workingLocations_pkey" PRIMARY KEY ("workingLocationID");


--


