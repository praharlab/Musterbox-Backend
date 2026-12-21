--
-- PostgreSQL database dump
--

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

-- Started on 2026-12-04 17:41:58

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--

-- TOC entry 2 (class 3079 OID 32768)
-- Name: pgcrypto; Type: EXTENSION; Schema: -; Owner: -
--

-- pgcrypto is provisioned separately by the RDS provisioning administrator.

ALTER DEFAULT PRIVILEGES FOR ROLE musterbox_migrator
    REVOKE USAGE ON TYPES FROM PUBLIC;

-- TOC entry 1620 (class 1247 OID 32807)
-- Name: enum_Payheadmasters_taxApplicability; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_Payheadmasters_taxApplicability" AS ENUM (
    'TX',
    'NT',
    'NA'
);



--


-- TOC entry 1623 (class 1247 OID 32814)
-- Name: enum_YTDIncomeTaxSlabs_type; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_YTDIncomeTaxSlabs_type" AS ENUM (
    'percent',
    'formula'
);



--


-- TOC entry 1626 (class 1247 OID 32820)
-- Name: enum_auditLogs_operation; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_auditLogs_operation" AS ENUM (
    'Create',
    'Get',
    'Update',
    'Delete'
);



--


-- TOC entry 1629 (class 1247 OID 32830)
-- Name: enum_bonusPolicies_bonusCreditCycle; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_bonusPolicies_bonusCreditCycle" AS ENUM (
    'monthly',
    'quarterly',
    'halfYearly',
    'yearly'
);



--


-- TOC entry 1632 (class 1247 OID 32840)
-- Name: enum_bonusPolicies_bonusCreditType; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_bonusPolicies_bonusCreditType" AS ENUM (
    'previous',
    'current'
);



--


-- TOC entry 1635 (class 1247 OID 32846)
-- Name: enum_bonusPolicies_bonusCycle; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_bonusPolicies_bonusCycle" AS ENUM (
    'January to December',
    'April to March'
);



--


-- TOC entry 1638 (class 1247 OID 32852)
-- Name: enum_companyMasters_ptDeduction; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_companyMasters_ptDeduction" AS ENUM (
    'monthly',
    'halfYearly'
);



--


-- TOC entry 1641 (class 1247 OID 32858)
-- Name: enum_companyMasters_weekOffSalaryType; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_companyMasters_weekOffSalaryType" AS ENUM (
    'regular',
    'separate'
);



--


-- TOC entry 1644 (class 1247 OID 32864)
-- Name: enum_companyNotificationSetups_notificationType; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_companyNotificationSetups_notificationType" AS ENUM (
    'punchIn',
    'punchOut',
    'holiday',
    'birthday',
    'workAnniversary'
);



--


-- TOC entry 1647 (class 1247 OID 32876)
-- Name: enum_companyNotificationSetups_timeFormat; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_companyNotificationSetups_timeFormat" AS ENUM (
    'days',
    'minutes',
    'hours'
);



--


-- TOC entry 1650 (class 1247 OID 32884)
-- Name: enum_companyNotificationSetups_timeType; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_companyNotificationSetups_timeType" AS ENUM (
    'before',
    'after'
);



--


-- TOC entry 1653 (class 1247 OID 32890)
-- Name: enum_designationWiseDocuments_requiredUserType; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_designationWiseDocuments_requiredUserType" AS ENUM (
    '1',
    '2',
    '3'
);



--


-- TOC entry 1656 (class 1247 OID 32898)
-- Name: enum_empNCSLDeductions_category; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_empNCSLDeductions_category" AS ENUM (
    'gen',
    'edu',
    'xmas',
    'poro',
    'loan',
    'vnasfund',
    'salarysacrifice'
);



--


-- TOC entry 1659 (class 1247 OID 32914)
-- Name: enum_employeeGatepassCheckInOuts_type; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_employeeGatepassCheckInOuts_type" AS ENUM (
    'Checkout',
    'Checkin',
    'FinalCheckin'
);



--


-- TOC entry 1662 (class 1247 OID 32922)
-- Name: enum_employeeGatepasses_purposeFor; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_employeeGatepasses_purposeFor" AS ENUM (
    'Company',
    'Personal'
);



--


-- TOC entry 1665 (class 1247 OID 32928)
-- Name: enum_employeeGatepasses_status; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_employeeGatepasses_status" AS ENUM (
    'Pending',
    'Approved',
    'Reject'
);



--


-- TOC entry 1668 (class 1247 OID 32936)
-- Name: enum_employeeGoalUpdates_status; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_employeeGoalUpdates_status" AS ENUM (
    'Open',
    'Completed',
    'In Progress'
);



--


-- TOC entry 1671 (class 1247 OID 32944)
-- Name: enum_employeeGoals_evaluationPeriod; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_employeeGoals_evaluationPeriod" AS ENUM (
    'Weekly',
    'Monthly',
    'Quarterly',
    'Annually',
    'Semi Annually'
);



--


-- TOC entry 1674 (class 1247 OID 32956)
-- Name: enum_employeeGoals_reviewPeriod; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_employeeGoals_reviewPeriod" AS ENUM (
    'Monthly',
    'Quarterly',
    'Annually',
    'Semi Annually'
);



--


-- TOC entry 1677 (class 1247 OID 32966)
-- Name: enum_employeeGoals_reviewType; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_employeeGoals_reviewType" AS ENUM (
    'Sequence',
    'Any'
);



--


-- TOC entry 1680 (class 1247 OID 32972)
-- Name: enum_employeeGoals_reviewerRole; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_employeeGoals_reviewerRole" AS ENUM (
    'Reported To',
    'Other'
);



--


-- TOC entry 1683 (class 1247 OID 32978)
-- Name: enum_employeeGoals_status; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_employeeGoals_status" AS ENUM (
    'Open',
    'Completed',
    'In Progress'
);



--


-- TOC entry 1686 (class 1247 OID 32986)
-- Name: enum_employeeJoiningDetails_payrollFrequency; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_employeeJoiningDetails_payrollFrequency" AS ENUM (
    'Monthly',
    'Fortnightly',
    'Weekly'
);



--


-- TOC entry 1689 (class 1247 OID 32994)
-- Name: enum_employeeJoiningRequests_JoiningRequestStatus; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_employeeJoiningRequests_JoiningRequestStatus" AS ENUM (
    'Pending',
    'Approved',
    'Reject'
);



--


-- TOC entry 1692 (class 1247 OID 33002)
-- Name: enum_employeePayments_paymentMode; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_employeePayments_paymentMode" AS ENUM (
    'Cash',
    'Cheque',
    'UPI'
);



--


-- TOC entry 1695 (class 1247 OID 33010)
-- Name: enum_employeeRepayments_paymentMode; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_employeeRepayments_paymentMode" AS ENUM (
    'Cash',
    'Cheque',
    'UPI',
    'Waive Off'
);



--


-- TOC entry 1698 (class 1247 OID 33020)
-- Name: enum_employeeRepayments_type; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_employeeRepayments_type" AS ENUM (
    'Advance',
    'Penalty'
);



--


-- TOC entry 1701 (class 1247 OID 33026)
-- Name: enum_employeeSkillCategories_skillCategory; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_employeeSkillCategories_skillCategory" AS ENUM (
    'skilled',
    'semiskilled',
    'unskilled'
);



--


-- TOC entry 1704 (class 1247 OID 33034)
-- Name: enum_foodAllowancePolicies_foodAllowanceType; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_foodAllowancePolicies_foodAllowanceType" AS ENUM (
    'noFoodAllowance',
    'onInOutTime',
    'onWorkingHours'
);



--


-- TOC entry 1707 (class 1247 OID 33042)
-- Name: enum_foodAllowancePolicies_teaAllowanceType; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_foodAllowancePolicies_teaAllowanceType" AS ENUM (
    'noTeaAllowance',
    'onInTime',
    'onAttnStatus'
);



--


-- TOC entry 1710 (class 1247 OID 33050)
-- Name: enum_foodAllowancePolicyDetails_allowanceType; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_foodAllowancePolicyDetails_allowanceType" AS ENUM (
    'food',
    'tea'
);



--


-- TOC entry 1713 (class 1247 OID 33056)
-- Name: enum_goalMasters_evaluationPeriod; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_goalMasters_evaluationPeriod" AS ENUM (
    'Weekly',
    'Monthly',
    'Quarterly',
    'Annually',
    'Semi Annually'
);



--


-- TOC entry 1716 (class 1247 OID 33068)
-- Name: enum_goalMasters_type; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_goalMasters_type" AS ENUM (
    'Individual',
    'Group'
);



--


-- TOC entry 1719 (class 1247 OID 33074)
-- Name: enum_gradeSalaryStructures_formulaPreference; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_gradeSalaryStructures_formulaPreference" AS ENUM (
    'higher',
    'lower'
);



--


-- TOC entry 1722 (class 1247 OID 33080)
-- Name: enum_gradeStructures_payrollFrequency; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_gradeStructures_payrollFrequency" AS ENUM (
    'Monthly',
    'Fortnightly',
    'Weekly'
);



--


-- TOC entry 1725 (class 1247 OID 33088)
-- Name: enum_gradeStructures_skillCategory; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_gradeStructures_skillCategory" AS ENUM (
    'skilled',
    'semiskilled',
    'unskilled'
);



--


-- TOC entry 1728 (class 1247 OID 33096)
-- Name: enum_hrLeaveMonthlyTrans_payrollFrequency; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_hrLeaveMonthlyTrans_payrollFrequency" AS ENUM (
    'Monthly',
    'Fortnightly',
    'Weekly'
);



--


-- TOC entry 1731 (class 1247 OID 33104)
-- Name: enum_hrSalaryMasters_skillCategory; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_hrSalaryMasters_skillCategory" AS ENUM (
    'skilled',
    'semiskilled',
    'unskilled'
);



--


-- TOC entry 1734 (class 1247 OID 33112)
-- Name: enum_hrSalarySlips_payrollFrequency; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_hrSalarySlips_payrollFrequency" AS ENUM (
    'Monthly',
    'Fortnightly',
    'Weekly'
);



--


-- TOC entry 1737 (class 1247 OID 33120)
-- Name: enum_hrSalaryTrasactions_payrollFrequency; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_hrSalaryTrasactions_payrollFrequency" AS ENUM (
    'Monthly',
    'Fortnightly',
    'Weekly'
);



--


-- TOC entry 1740 (class 1247 OID 33128)
-- Name: enum_joiningDocumentTypes_reminderFrequency; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_joiningDocumentTypes_reminderFrequency" AS ENUM (
    'once',
    'daily',
    'weekly',
    'fortnight',
    'monthly'
);



--


-- TOC entry 1743 (class 1247 OID 33140)
-- Name: enum_kpiMasters_overAchieve; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_kpiMasters_overAchieve" AS ENUM (
    'Yes',
    'No'
);



--


-- TOC entry 1746 (class 1247 OID 33146)
-- Name: enum_lateEarlyPolicies_deductFrom; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_lateEarlyPolicies_deductFrom" AS ENUM (
    'attendance',
    'salary'
);



--


-- TOC entry 1749 (class 1247 OID 33152)
-- Name: enum_lcegPenalties_penaltyType; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_lcegPenalties_penaltyType" AS ENUM (
    'min',
    'day',
    'percent',
    'amount'
);



--


-- TOC entry 1752 (class 1247 OID 33162)
-- Name: enum_leadMasters_registrationStatus; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_leadMasters_registrationStatus" AS ENUM (
    'Pending',
    'Registered'
);



--


-- TOC entry 1755 (class 1247 OID 33168)
-- Name: enum_leaveEncashments_payrollFrequency; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_leaveEncashments_payrollFrequency" AS ENUM (
    'Monthly',
    'Fortnightly',
    'Weekly'
);



--


-- TOC entry 1758 (class 1247 OID 33176)
-- Name: enum_mailCrons_type; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_mailCrons_type" AS ENUM (
    'attendanceReport',
    'leaveReport',
    'dailypuncinoutReport',
    'dailyleaveReport',
    'visitReport',
    'shiftdepartmentwiseDailyattendancecountReport',
    'FYleaveReport',
    'lateComeEarlyGoReport',
    'departmentwiseDailyCostReport'
);



--


-- TOC entry 1761 (class 1247 OID 33196)
-- Name: enum_notificationCrons_type; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_notificationCrons_type" AS ENUM (
    'punchIn',
    'punchOut',
    'holiday',
    'birthday',
    'workAnniversary'
);



--


-- TOC entry 1764 (class 1247 OID 33208)
-- Name: enum_paySlipGenerators_payrollFrequency; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_paySlipGenerators_payrollFrequency" AS ENUM (
    'Monthly',
    'Fortnightly',
    'Weekly'
);



--


-- TOC entry 1767 (class 1247 OID 33216)
-- Name: enum_paySlips_payrollFrequency; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_paySlips_payrollFrequency" AS ENUM (
    'Monthly',
    'Fortnightly',
    'Weekly'
);



--


-- TOC entry 1770 (class 1247 OID 33224)
-- Name: enum_performanceReviews_status; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_performanceReviews_status" AS ENUM (
    'Initiated',
    'Completed',
    'In Progress'
);



--


-- TOC entry 1773 (class 1247 OID 33232)
-- Name: enum_pmsPolicies_goalType; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_pmsPolicies_goalType" AS ENUM (
    'FinancialYear',
    'CalendarYear'
);



--


-- TOC entry 1776 (class 1247 OID 33238)
-- Name: enum_pngNationalTaxSlabs_type; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_pngNationalTaxSlabs_type" AS ENUM (
    'fix',
    'formula'
);



--


-- TOC entry 1779 (class 1247 OID 33244)
-- Name: enum_professionalTaxSlabMasters_ptCalculation; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_professionalTaxSlabMasters_ptCalculation" AS ENUM (
    'monthly',
    'halfYearly'
);



--


-- TOC entry 1782 (class 1247 OID 33250)
-- Name: enum_requiredusertype; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public.enum_requiredusertype AS ENUM (
    '1',
    '2',
    '3'
);



--


-- TOC entry 1785 (class 1247 OID 33258)
-- Name: enum_reviewFormQuestions_responseType; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_reviewFormQuestions_responseType" AS ENUM (
    'Rating',
    'Text',
    'Grade',
    'Rating and Text',
    'Grade and Text'
);



--


-- TOC entry 1788 (class 1247 OID 33270)
-- Name: enum_roleMasters_companyAccessType; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_roleMasters_companyAccessType" AS ENUM (
    'ownCompany',
    'ownPlusChildCompany'
);



--


-- TOC entry 1791 (class 1247 OID 33276)
-- Name: enum_roleMasters_roleType; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_roleMasters_roleType" AS ENUM (
    'companyWise',
    'branchWise'
);



--


-- TOC entry 1794 (class 1247 OID 33282)
-- Name: enum_salaryPolicies_MonthDaysType; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_salaryPolicies_MonthDaysType" AS ENUM (
    'fix',
    'monthDays'
);



--


-- TOC entry 1797 (class 1247 OID 33288)
-- Name: enum_salaryPolicies_otGiveIn; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_salaryPolicies_otGiveIn" AS ENUM (
    'ot',
    'ph'
);



--


-- TOC entry 1800 (class 1247 OID 33294)
-- Name: enum_salaryPolicies_payrollFrequency; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_salaryPolicies_payrollFrequency" AS ENUM (
    'Monthly',
    'Fortnightly',
    'Weekly'
);



--


-- TOC entry 1803 (class 1247 OID 33302)
-- Name: enum_sentimentPunchIns_mood; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_sentimentPunchIns_mood" AS ENUM (
    'sad',
    'happy',
    'stressed',
    'angry',
    'notSure',
    'ok'
);



--


-- TOC entry 1806 (class 1247 OID 33316)
-- Name: enum_taxRebates_regime; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_taxRebates_regime" AS ENUM (
    'New Regime',
    'Old Regime'
);



--


-- TOC entry 1809 (class 1247 OID 33322)
-- Name: enum_taxStandardDeductions_regime; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_taxStandardDeductions_regime" AS ENUM (
    'New Regime',
    'Old Regime'
);



--


-- TOC entry 1812 (class 1247 OID 33328)
-- Name: enum_tickets_priority; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public.enum_tickets_priority AS ENUM (
    'High',
    'Low',
    'Medium'
);



--


-- TOC entry 1815 (class 1247 OID 33336)
-- Name: enum_tickets_status; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public.enum_tickets_status AS ENUM (
    'Created',
    'In Progress',
    'On Hold',
    'Closed',
    'Reopen',
    'Closed By Assignee'
);



--


-- TOC entry 1818 (class 1247 OID 33350)
-- Name: enum_userActivities_activityType; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_userActivities_activityType" AS ENUM (
    'Create',
    'Get',
    'Update',
    'Delete'
);



--


-- TOC entry 1821 (class 1247 OID 33360)
-- Name: enum_userAddresses_addressType; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_userAddresses_addressType" AS ENUM (
    'permanent',
    'temporary'
);



--


-- TOC entry 1824 (class 1247 OID 33366)
-- Name: enum_weekOffPolicies_weekoffType; Type: TYPE; Schema: public; Owner: musterbox_migrator
--

CREATE TYPE public."enum_weekOffPolicies_weekoffType" AS ENUM (
    'fix',
    'monthlyFix',
    'onPresentDay'
);



--


