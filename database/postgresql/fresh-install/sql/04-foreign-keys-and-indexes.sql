-- Foreign keys, unique/check constraints and indexes extracted from the schema-only dump.



-- TOC entry 7584 (class 1259 OID 160477)
-- Name: announcements_announcement; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX announcements_announcement ON public.announcements USING btree (announcement);


--


-- TOC entry 7585 (class 1259 OID 160478)
-- Name: announcements_announcement_date; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX announcements_announcement_date ON public.announcements USING btree ("announcementDate");


--


-- TOC entry 7586 (class 1259 OID 160479)
-- Name: announcements_company_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX announcements_company_master_i_d ON public.announcements USING btree ("companyMasterID");


--


-- TOC entry 7599 (class 1259 OID 160480)
-- Name: asset_categories_asset_category; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX asset_categories_asset_category ON public."assetCategories" USING btree ("assetCategory");


--


-- TOC entry 7600 (class 1259 OID 160481)
-- Name: asset_categories_company_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX asset_categories_company_master_i_d ON public."assetCategories" USING btree ("companyMasterID");


--


-- TOC entry 7603 (class 1259 OID 160482)
-- Name: asset_masters_asset_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX asset_masters_asset_master_i_d ON public."assetMasters" USING btree ("assetMasterID");


--


-- TOC entry 7604 (class 1259 OID 160483)
-- Name: asset_masters_company_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX asset_masters_company_master_i_d ON public."assetMasters" USING btree ("companyMasterID");


--


-- TOC entry 7607 (class 1259 OID 160484)
-- Name: assign_asset_to_employees_asset_category_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX assign_asset_to_employees_asset_category_i_d ON public."assignAssetToEmployees" USING btree ("assetCategoryID");


--


-- TOC entry 7608 (class 1259 OID 160485)
-- Name: assign_asset_to_employees_asset_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX assign_asset_to_employees_asset_master_i_d ON public."assignAssetToEmployees" USING btree ("assetMasterID");


--


-- TOC entry 7609 (class 1259 OID 160486)
-- Name: assign_asset_to_employees_assign_date; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX assign_asset_to_employees_assign_date ON public."assignAssetToEmployees" USING btree ("assignDate");


--


-- TOC entry 7610 (class 1259 OID 160487)
-- Name: assign_asset_to_employees_return_date; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX assign_asset_to_employees_return_date ON public."assignAssetToEmployees" USING btree ("returnDate");


--


-- TOC entry 7611 (class 1259 OID 160488)
-- Name: assign_asset_to_employees_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX assign_asset_to_employees_user_master_i_d ON public."assignAssetToEmployees" USING btree ("userMasterID");


--


-- TOC entry 7614 (class 1259 OID 160489)
-- Name: attedance_corrections__attendance_date; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX attedance_corrections__attendance_date ON public."attedanceCorrections" USING btree ("AttendanceDate");


--


-- TOC entry 7615 (class 1259 OID 160490)
-- Name: attedance_corrections_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX attedance_corrections_user_master_i_d ON public."attedanceCorrections" USING btree ("userMasterID");


--


-- TOC entry 7630 (class 1259 OID 160491)
-- Name: attendance_transactions__attendance_date; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX attendance_transactions__attendance_date ON public."attendanceTransactions" USING btree ("AttendanceDate");


--


-- TOC entry 7631 (class 1259 OID 160492)
-- Name: attendance_transactions_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX attendance_transactions_user_master_i_d ON public."attendanceTransactions" USING btree ("userMasterID");


--


-- TOC entry 7632 (class 1259 OID 160493)
-- Name: attendancelogs_attendance_log_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX attendancelogs_attendance_log_i_d ON public.attendancelogs USING btree ("attendanceLogID");


--


-- TOC entry 7633 (class 1259 OID 160494)
-- Name: attendancelogs_log_date_time; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX attendancelogs_log_date_time ON public.attendancelogs USING btree ("logDateTime");


--


-- TOC entry 7636 (class 1259 OID 160495)
-- Name: attendancelogs_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX attendancelogs_user_master_i_d ON public.attendancelogs USING btree ("userMasterID");


--


-- TOC entry 7641 (class 1259 OID 160496)
-- Name: authorization_details__authorization_criteria_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX authorization_details__authorization_criteria_i_d ON public."authorizationDetails" USING btree ("AuthorizationCriteriaID");


--


-- TOC entry 7642 (class 1259 OID 160497)
-- Name: authorization_details__authorization_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX authorization_details__authorization_master_i_d ON public."authorizationDetails" USING btree ("AuthorizationMasterID");


--


-- TOC entry 7643 (class 1259 OID 160498)
-- Name: authorization_details__authorized_by_user_master_id; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX authorization_details__authorized_by_user_master_id ON public."authorizationDetails" USING btree ("AuthorizedByUserMasterId");


--


-- TOC entry 7646 (class 1259 OID 160499)
-- Name: authorization_masters_authorization_master_name; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX authorization_masters_authorization_master_name ON public."authorizationMasters" USING btree ("authorizationMasterName");


--


-- TOC entry 7653 (class 1259 OID 160500)
-- Name: bank_masters_bank_name; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX bank_masters_bank_name ON public."bankMasters" USING btree ("bankName");


--


-- TOC entry 7666 (class 1259 OID 160501)
-- Name: branch_masters_branch_code; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX branch_masters_branch_code ON public."branchMasters" USING btree ("branchCode");


--


-- TOC entry 7667 (class 1259 OID 160502)
-- Name: branch_masters_branch_name; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX branch_masters_branch_name ON public."branchMasters" USING btree ("branchName");


--


-- TOC entry 7668 (class 1259 OID 160503)
-- Name: branch_masters_company_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX branch_masters_company_master_i_d ON public."branchMasters" USING btree ("companyMasterID");


--


-- TOC entry 7681 (class 1259 OID 160504)
-- Name: coff_masters__leave_bal_tran_id; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX coff_masters__leave_bal_tran_id ON public."coffMasters" USING btree ("LeaveBalTranId");


--


-- TOC entry 7682 (class 1259 OID 160505)
-- Name: coff_masters__leave_tran_id; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX coff_masters__leave_tran_id ON public."coffMasters" USING btree ("LeaveTranId");


--


-- TOC entry 7683 (class 1259 OID 160506)
-- Name: coff_masters_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX coff_masters_user_master_i_d ON public."coffMasters" USING btree ("userMasterID");


--


-- TOC entry 7686 (class 1259 OID 160507)
-- Name: company_document_types_document_name; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX company_document_types_document_name ON public."companyDocumentTypes" USING btree ("documentName");


--


-- TOC entry 7689 (class 1259 OID 160508)
-- Name: company_documents_company_document_type_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX company_documents_company_document_type_i_d ON public."companyDocuments" USING btree ("companyDocumentTypeID");


--


-- TOC entry 7690 (class 1259 OID 160509)
-- Name: company_documents_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX company_documents_user_master_i_d ON public."companyDocuments" USING btree ("userMasterID");


--


-- TOC entry 7695 (class 1259 OID 160510)
-- Name: company_letterheads_company_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX company_letterheads_company_master_i_d ON public."companyLetterheads" USING btree ("companyMasterID");


--


-- TOC entry 7698 (class 1259 OID 160511)
-- Name: company_masters_company_name; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX company_masters_company_name ON public."companyMasters" USING btree ("companyName");


--


-- TOC entry 7699 (class 1259 OID 160512)
-- Name: company_masters_company_typeid; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX company_masters_company_typeid ON public."companyMasters" USING btree ("companyTypeid");


--


-- TOC entry 7700 (class 1259 OID 160513)
-- Name: company_masters_parent_company_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX company_masters_parent_company_master_i_d ON public."companyMasters" USING btree ("parentCompanyMasterID");


--


-- TOC entry 7703 (class 1259 OID 160514)
-- Name: company_notification_setups_company_master_id_notification_type; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE UNIQUE INDEX company_notification_setups_company_master_id_notification_type ON public."companyNotificationSetups" USING btree ("companyMasterId", "notificationType") WHERE ("deletedAt" IS NULL);


--


-- TOC entry 7712 (class 1259 OID 160515)
-- Name: company_subscriptions_company_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX company_subscriptions_company_master_i_d ON public."companySubscriptions" USING btree ("companyMasterID");


--


-- TOC entry 7713 (class 1259 OID 160516)
-- Name: company_subscriptions_product_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX company_subscriptions_product_master_i_d ON public."companySubscriptions" USING btree ("productMasterID");


--


-- TOC entry 7718 (class 1259 OID 160517)
-- Name: company_types_company_typename; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX company_types_company_typename ON public."companyTypes" USING btree ("companyTypename");


--


-- TOC entry 7729 (class 1259 OID 160518)
-- Name: cost_centers_cost_center_code; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX cost_centers_cost_center_code ON public."costCenters" USING btree ("costCenterCode");


--


-- TOC entry 7730 (class 1259 OID 160519)
-- Name: cost_centers_cost_center_name; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX cost_centers_cost_center_name ON public."costCenters" USING btree ("costCenterName");


--


-- TOC entry 7735 (class 1259 OID 160520)
-- Name: customers_company_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX customers_company_master_i_d ON public.customers USING btree ("companyMasterID");


--


-- TOC entry 7736 (class 1259 OID 160521)
-- Name: customers_company_name; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX customers_company_name ON public.customers USING btree ("companyName");


--


-- TOC entry 7737 (class 1259 OID 160522)
-- Name: customers_customer_name; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX customers_customer_name ON public.customers USING btree ("customerName");


--


-- TOC entry 7750 (class 1259 OID 160523)
-- Name: departments_company_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX departments_company_master_i_d ON public.departments USING btree ("companyMasterID");


--


-- TOC entry 7751 (class 1259 OID 160524)
-- Name: departments_department_name; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX departments_department_name ON public.departments USING btree ("departmentName");


--


-- TOC entry 7760 (class 1259 OID 160525)
-- Name: designations_company_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX designations_company_master_i_d ON public.designations USING btree ("companyMasterID");


--


-- TOC entry 7761 (class 1259 OID 160526)
-- Name: designations_designation_name; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX designations_designation_name ON public.designations USING btree ("designationName");


--


-- TOC entry 7772 (class 1259 OID 160527)
-- Name: document_lists_document_name; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX document_lists_document_name ON public."documentLists" USING btree ("documentName");


--


-- TOC entry 7777 (class 1259 OID 160528)
-- Name: emp_letter_heads_letter_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX emp_letter_heads_letter_i_d ON public."empLetterHeads" USING btree ("letterID");


--


-- TOC entry 7778 (class 1259 OID 160529)
-- Name: emp_letter_heads_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX emp_letter_heads_user_master_i_d ON public."empLetterHeads" USING btree ("userMasterID");


--


-- TOC entry 7781 (class 1259 OID 160530)
-- Name: emp_n_c_s_l_deductions_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX emp_n_c_s_l_deductions_user_master_i_d ON public."empNCSLDeductions" USING btree ("userMasterID");


--


-- TOC entry 7782 (class 1259 OID 160531)
-- Name: emp_n_c_s_l_deductions_user_master_i_d_category; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX emp_n_c_s_l_deductions_user_master_i_d_category ON public."empNCSLDeductions" USING btree ("userMasterID", category);


--


-- TOC entry 7783 (class 1259 OID 160532)
-- Name: emp_n_c_s_l_deductions_user_master_i_d_status; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX emp_n_c_s_l_deductions_user_master_i_d_status ON public."empNCSLDeductions" USING btree ("userMasterID", status);


--


-- TOC entry 7786 (class 1259 OID 160533)
-- Name: employee_accidents_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_accidents_user_master_i_d ON public."employeeAccidents" USING btree ("userMasterID");


--


-- TOC entry 7791 (class 1259 OID 160534)
-- Name: employee_attendance_policies_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_attendance_policies_user_master_i_d ON public."employeeAttendancePolicies" USING btree ("userMasterID");


--


-- TOC entry 7798 (class 1259 OID 160535)
-- Name: employee_branches_status_branch_i_d_applicable_date_end_date; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_branches_status_branch_i_d_applicable_date_end_date ON public."employeeBranches" USING btree (status, "branchID", "applicableDate", "endDate");


--


-- TOC entry 7799 (class 1259 OID 160536)
-- Name: employee_branches_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_branches_user_master_i_d ON public."employeeBranches" USING btree ("userMasterID");


--


-- TOC entry 7804 (class 1259 OID 160537)
-- Name: employee_departments_applicable_date; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_departments_applicable_date ON public."employeeDepartments" USING btree ("applicableDate");


--


-- TOC entry 7805 (class 1259 OID 160538)
-- Name: employee_departments_department_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_departments_department_i_d ON public."employeeDepartments" USING btree ("departmentID");


--


-- TOC entry 7806 (class 1259 OID 160539)
-- Name: employee_departments_end_date; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_departments_end_date ON public."employeeDepartments" USING btree ("endDate");


--


-- TOC entry 7807 (class 1259 OID 160540)
-- Name: employee_departments_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_departments_user_master_i_d ON public."employeeDepartments" USING btree ("userMasterID");


--


-- TOC entry 7810 (class 1259 OID 160541)
-- Name: employee_designations_applicable_date; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_designations_applicable_date ON public."employeeDesignations" USING btree ("applicableDate");


--


-- TOC entry 7811 (class 1259 OID 160542)
-- Name: employee_designations_designation_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_designations_designation_i_d ON public."employeeDesignations" USING btree ("designationID");


--


-- TOC entry 7812 (class 1259 OID 160543)
-- Name: employee_designations_end_date; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_designations_end_date ON public."employeeDesignations" USING btree ("endDate");


--


-- TOC entry 7813 (class 1259 OID 160544)
-- Name: employee_designations_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_designations_user_master_i_d ON public."employeeDesignations" USING btree ("userMasterID");


--


-- TOC entry 7816 (class 1259 OID 160545)
-- Name: employee_digital_signatures_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_digital_signatures_user_master_i_d ON public."employeeDigitalSignatures" USING btree ("userMasterID");


--


-- TOC entry 7823 (class 1259 OID 160546)
-- Name: employee_employeements_applicable_date; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_employeements_applicable_date ON public."employeeEmployeements" USING btree ("applicableDate");


--


-- TOC entry 7824 (class 1259 OID 160547)
-- Name: employee_employeements_end_date; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_employeements_end_date ON public."employeeEmployeements" USING btree ("endDate");


--


-- TOC entry 7825 (class 1259 OID 160548)
-- Name: employee_employeements_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_employeements_user_master_i_d ON public."employeeEmployeements" USING btree ("userMasterID");


--


-- TOC entry 7846 (class 1259 OID 160549)
-- Name: employee_joining_details_employee_joining_detail_id; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_joining_details_employee_joining_detail_id ON public."employeeJoiningDetails" USING btree ("employeeJoiningDetailId");


--


-- TOC entry 7847 (class 1259 OID 160550)
-- Name: employee_joining_details_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_joining_details_user_master_i_d ON public."employeeJoiningDetails" USING btree ("userMasterID");


--


-- TOC entry 7862 (class 1259 OID 160551)
-- Name: employee_penalties_penalty_amount; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_penalties_penalty_amount ON public."employeePenalties" USING btree ("penaltyAmount");


--


-- TOC entry 7863 (class 1259 OID 160552)
-- Name: employee_penalties_penalty_date; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_penalties_penalty_date ON public."employeePenalties" USING btree ("penaltyDate");


--


-- TOC entry 7864 (class 1259 OID 160553)
-- Name: employee_penalties_penalty_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_penalties_penalty_i_d ON public."employeePenalties" USING btree ("penaltyID");


--


-- TOC entry 7865 (class 1259 OID 160554)
-- Name: employee_penalties_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_penalties_user_master_i_d ON public."employeePenalties" USING btree ("userMasterID");


--


-- TOC entry 7876 (class 1259 OID 160555)
-- Name: employee_report_tos_report_to_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_report_tos_report_to_i_d ON public."employeeReportTos" USING btree ("reportToID");


--


-- TOC entry 7877 (class 1259 OID 160556)
-- Name: employee_report_tos_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_report_tos_user_master_i_d ON public."employeeReportTos" USING btree ("userMasterID");


--


-- TOC entry 7882 (class 1259 OID 160557)
-- Name: employee_shifts_end_date; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_shifts_end_date ON public."employeeShifts" USING btree ("endDate");


--


-- TOC entry 7883 (class 1259 OID 160558)
-- Name: employee_shifts_shift_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_shifts_shift_i_d ON public."employeeShifts" USING btree ("shiftID");


--


-- TOC entry 7884 (class 1259 OID 160559)
-- Name: employee_shifts_start_date; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_shifts_start_date ON public."employeeShifts" USING btree ("startDate");


--


-- TOC entry 7885 (class 1259 OID 160560)
-- Name: employee_shifts_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_shifts_user_master_i_d ON public."employeeShifts" USING btree ("userMasterID");


--


-- TOC entry 7894 (class 1259 OID 160561)
-- Name: employee_week_offs_applicable_date; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_week_offs_applicable_date ON public."employeeWeekOffs" USING btree ("applicableDate");


--


-- TOC entry 7895 (class 1259 OID 160562)
-- Name: employee_week_offs_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_week_offs_user_master_i_d ON public."employeeWeekOffs" USING btree ("userMasterID");


--


-- TOC entry 7896 (class 1259 OID 160563)
-- Name: employee_week_offs_week_off_policy_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_week_offs_week_off_policy_i_d ON public."employeeWeekOffs" USING btree ("weekOffPolicyID");


--


-- TOC entry 7901 (class 1259 OID 160564)
-- Name: employee_working_locations_end_date; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_working_locations_end_date ON public."employeeWorkingLocations" USING btree ("endDate");


--


-- TOC entry 7902 (class 1259 OID 160565)
-- Name: employee_working_locations_start_date; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_working_locations_start_date ON public."employeeWorkingLocations" USING btree ("startDate");


--


-- TOC entry 7903 (class 1259 OID 160566)
-- Name: employee_working_locations_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employee_working_locations_user_master_i_d ON public."employeeWorkingLocations" USING btree ("userMasterID");


--


-- TOC entry 7906 (class 1259 OID 160567)
-- Name: employeements_company_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX employeements_company_master_i_d ON public.employeements USING btree ("companyMasterID");


--


-- TOC entry 7911 (class 1259 OID 160568)
-- Name: erp_acount_masters_erp_acount_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX erp_acount_masters_erp_acount_i_d ON public."erpAcountMasters" USING btree ("erpAcountID");


--


-- TOC entry 7912 (class 1259 OID 160569)
-- Name: erp_acount_masters_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX erp_acount_masters_user_master_i_d ON public."erpAcountMasters" USING btree ("userMasterID");


--


-- TOC entry 7923 (class 1259 OID 160570)
-- Name: expense_authorizations__reference_i_d_user_master_i_d_status_au; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX expense_authorizations__reference_i_d_user_master_i_d_status_au ON public."expenseAuthorizations" USING btree ("ReferenceID", "userMasterID", status, authstatus);


--


-- TOC entry 7948 (class 1259 OID 160571)
-- Name: form_authorization_details__authorization_criteria_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX form_authorization_details__authorization_criteria_i_d ON public."formAuthorizationDetails" USING btree ("AuthorizationCriteriaID");


--


-- TOC entry 7949 (class 1259 OID 160572)
-- Name: form_authorization_details__authorized_by_user_master_id; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX form_authorization_details__authorized_by_user_master_id ON public."formAuthorizationDetails" USING btree ("AuthorizedByUserMasterId");


--


-- TOC entry 7950 (class 1259 OID 160573)
-- Name: form_authorization_details__form_master_id; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX form_authorization_details__form_master_id ON public."formAuthorizationDetails" USING btree ("FormMasterId");


--


-- TOC entry 7963 (class 1259 OID 160574)
-- Name: grade_salary_structures_grade_structure_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX grade_salary_structures_grade_structure_i_d ON public."gradeSalaryStructures" USING btree ("gradeStructureID");


--


-- TOC entry 7964 (class 1259 OID 160575)
-- Name: grade_salary_structures_salary_field_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX grade_salary_structures_salary_field_i_d ON public."gradeSalaryStructures" USING btree ("salaryFieldID");


--


-- TOC entry 7967 (class 1259 OID 160576)
-- Name: grade_structures_base_on_calculation; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX grade_structures_base_on_calculation ON public."gradeStructures" USING btree ("baseOnCalculation");


--


-- TOC entry 7968 (class 1259 OID 160577)
-- Name: grade_structures_grade_from; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX grade_structures_grade_from ON public."gradeStructures" USING btree ("gradeFrom");


--


-- TOC entry 7969 (class 1259 OID 160578)
-- Name: grade_structures_grade_name; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX grade_structures_grade_name ON public."gradeStructures" USING btree ("gradeName");


--


-- TOC entry 7970 (class 1259 OID 160579)
-- Name: grade_structures_grade_to; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX grade_structures_grade_to ON public."gradeStructures" USING btree ("gradeTo");


--


-- TOC entry 7977 (class 1259 OID 160580)
-- Name: hr_leave_balances__leave_tran_id; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX hr_leave_balances__leave_tran_id ON public."hrLeaveBalances" USING btree ("LeaveTranId");


--


-- TOC entry 7978 (class 1259 OID 160581)
-- Name: hr_leave_balances_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX hr_leave_balances_user_master_i_d ON public."hrLeaveBalances" USING btree ("userMasterID");


--


-- TOC entry 7983 (class 1259 OID 160582)
-- Name: hr_leave_monthly_trans__attn_year_mon; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX hr_leave_monthly_trans__attn_year_mon ON public."hrLeaveMonthlyTrans" USING btree ("AttnYearMon");


--


-- TOC entry 7984 (class 1259 OID 160583)
-- Name: hr_leave_monthly_trans__attn_year_mon_verified; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX hr_leave_monthly_trans__attn_year_mon_verified ON public."hrLeaveMonthlyTrans" USING btree ("AttnYearMon", verified);


--


-- TOC entry 7985 (class 1259 OID 160584)
-- Name: hr_leave_monthly_trans__leave_tran_id; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX hr_leave_monthly_trans__leave_tran_id ON public."hrLeaveMonthlyTrans" USING btree ("LeaveTranId");


--


-- TOC entry 7986 (class 1259 OID 160585)
-- Name: hr_leave_monthly_trans_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX hr_leave_monthly_trans_user_master_i_d ON public."hrLeaveMonthlyTrans" USING btree ("userMasterID");


--


-- TOC entry 7987 (class 1259 OID 160586)
-- Name: hr_leave_monthly_trans_verified; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX hr_leave_monthly_trans_verified ON public."hrLeaveMonthlyTrans" USING btree (verified);


--


-- TOC entry 7990 (class 1259 OID 160587)
-- Name: hr_leave_types__allow__field__entry; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX hr_leave_types__allow__field__entry ON public."hrLeaveTypes" USING btree ("Allow_Field_Entry");


--


-- TOC entry 7991 (class 1259 OID 160588)
-- Name: hr_leave_types__allow__on__h; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX hr_leave_types__allow__on__h ON public."hrLeaveTypes" USING btree ("Allow_On_H");


--


-- TOC entry 7992 (class 1259 OID 160589)
-- Name: hr_leave_types__leave_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX hr_leave_types__leave_i_d ON public."hrLeaveTypes" USING btree ("LeaveID");


--


-- TOC entry 7993 (class 1259 OID 160590)
-- Name: hr_leave_types__sort_index; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX hr_leave_types__sort_index ON public."hrLeaveTypes" USING btree ("SortIndex");


--


-- TOC entry 7996 (class 1259 OID 160591)
-- Name: hr_salary_field_children_salary_field_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX hr_salary_field_children_salary_field_i_d ON public."hrSalaryFieldChildren" USING btree ("salaryFieldID");


--


-- TOC entry 7999 (class 1259 OID 160592)
-- Name: hr_salary_fields_salary_field_active; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX hr_salary_fields_salary_field_active ON public."hrSalaryFields" USING btree ("salaryFieldActive");


--


-- TOC entry 8000 (class 1259 OID 160593)
-- Name: hr_salary_fields_salary_field_default_per; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX hr_salary_fields_salary_field_default_per ON public."hrSalaryFields" USING btree ("salaryFieldDefaultPer");


--


-- TOC entry 8001 (class 1259 OID 160594)
-- Name: hr_salary_fields_salary_field_sr_no; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX hr_salary_fields_salary_field_sr_no ON public."hrSalaryFields" USING btree ("salaryFieldSrNo");


--


-- TOC entry 8004 (class 1259 OID 160595)
-- Name: hr_salary_masters_grade_salary_structure_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX hr_salary_masters_grade_salary_structure_i_d ON public."hrSalaryMasters" USING btree ("gradeSalaryStructureID");


--


-- TOC entry 8005 (class 1259 OID 160596)
-- Name: hr_salary_masters_salary_from_y_y_y_y_m_m; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX hr_salary_masters_salary_from_y_y_y_y_m_m ON public."hrSalaryMasters" USING btree ("salaryFromYYYYMM");


--


-- TOC entry 8006 (class 1259 OID 160597)
-- Name: hr_salary_masters_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX hr_salary_masters_user_master_i_d ON public."hrSalaryMasters" USING btree ("userMasterID");


--


-- TOC entry 8009 (class 1259 OID 160598)
-- Name: hr_salary_slips_salary_y_y_y_y_m_m; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX hr_salary_slips_salary_y_y_y_y_m_m ON public."hrSalarySlips" USING btree ("salaryYYYYMM");


--


-- TOC entry 8010 (class 1259 OID 160599)
-- Name: hr_salary_slips_salary_y_y_y_y_m_m_salary_slip_issue; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX hr_salary_slips_salary_y_y_y_y_m_m_salary_slip_issue ON public."hrSalarySlips" USING btree ("salaryYYYYMM", "salarySlipIssue");


--


-- TOC entry 8011 (class 1259 OID 160600)
-- Name: hr_salary_slips_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX hr_salary_slips_user_master_i_d ON public."hrSalarySlips" USING btree ("userMasterID");


--


-- TOC entry 8014 (class 1259 OID 160601)
-- Name: hr_salary_trasactions_salary_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX hr_salary_trasactions_salary_master_i_d ON public."hrSalaryTrasactions" USING btree ("salaryMasterID");


--


-- TOC entry 8015 (class 1259 OID 160602)
-- Name: hr_salary_trasactions_salary_y_y_y_y_m_m; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX hr_salary_trasactions_salary_y_y_y_y_m_m ON public."hrSalaryTrasactions" USING btree ("salaryYYYYMM");


--


-- TOC entry 8016 (class 1259 OID 160603)
-- Name: hr_salary_trasactions_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX hr_salary_trasactions_user_master_i_d ON public."hrSalaryTrasactions" USING btree ("userMasterID");


--


-- TOC entry 7574 (class 1259 OID 160604)
-- Name: idx_track_datetime; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX idx_track_datetime ON public."Trackings" USING btree ("Track_datetime");


--


-- TOC entry 7575 (class 1259 OID 160605)
-- Name: idx_track_type; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX idx_track_type ON public."Trackings" USING btree (type);


--


-- TOC entry 8051 (class 1259 OID 160606)
-- Name: lceg_penalties__y_y_y_y_m_m; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX lceg_penalties__y_y_y_y_m_m ON public."lcegPenalties" USING btree ("YYYYMM");


--


-- TOC entry 8052 (class 1259 OID 160607)
-- Name: lceg_penalties_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX lceg_penalties_user_master_i_d ON public."lcegPenalties" USING btree ("userMasterID");


--


-- TOC entry 8053 (class 1259 OID 160608)
-- Name: lceg_penalties_user_master_i_d__y_y_y_y_m_m; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX lceg_penalties_user_master_i_d__y_y_y_y_m_m ON public."lcegPenalties" USING btree ("userMasterID", "YYYYMM");


--


-- TOC entry 8060 (class 1259 OID 160609)
-- Name: leave_encashments__leave_tran_id; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX leave_encashments__leave_tran_id ON public."leaveEncashments" USING btree ("LeaveTranId");


--


-- TOC entry 8061 (class 1259 OID 160610)
-- Name: leave_encashments__y_y_y_y_m_m; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX leave_encashments__y_y_y_y_m_m ON public."leaveEncashments" USING btree ("YYYYMM");


--


-- TOC entry 8062 (class 1259 OID 160611)
-- Name: leave_encashments_reference_id; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX leave_encashments_reference_id ON public."leaveEncashments" USING btree ("referenceId");


--


-- TOC entry 8063 (class 1259 OID 160612)
-- Name: leave_encashments_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX leave_encashments_user_master_i_d ON public."leaveEncashments" USING btree ("userMasterID");


--


-- TOC entry 8064 (class 1259 OID 160613)
-- Name: leave_encashments_user_master_i_d__y_y_y_y_m_m; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX leave_encashments_user_master_i_d__y_y_y_y_m_m ON public."leaveEncashments" USING btree ("userMasterID", "YYYYMM");


--


-- TOC entry 8067 (class 1259 OID 160614)
-- Name: letter_fields_letter_fieldsname; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX letter_fields_letter_fieldsname ON public."letterFields" USING btree ("letterFieldsname");


--


-- TOC entry 8070 (class 1259 OID 160615)
-- Name: letter_head_setups_company_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX letter_head_setups_company_master_i_d ON public."letterHeadSetups" USING btree ("companyMasterID");


--


-- TOC entry 8075 (class 1259 OID 160616)
-- Name: letter_template_types_letter_typename; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX letter_template_types_letter_typename ON public."letterTemplateTypes" USING btree ("letterTypename");


--


-- TOC entry 8078 (class 1259 OID 160617)
-- Name: loan_advances__loan_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX loan_advances__loan_i_d ON public."loanAdvances" USING btree ("LoanID");


--


-- TOC entry 8081 (class 1259 OID 160618)
-- Name: loan_masters_company_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX loan_masters_company_master_i_d ON public."loanMasters" USING btree ("companyMasterID");


--


-- TOC entry 8082 (class 1259 OID 160619)
-- Name: loan_masters_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX loan_masters_user_master_i_d ON public."loanMasters" USING btree ("userMasterID");


--


-- TOC entry 8085 (class 1259 OID 160620)
-- Name: loan_transactions__loan_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX loan_transactions__loan_i_d ON public."loanTransactions" USING btree ("LoanID");


--


-- TOC entry 8094 (class 1259 OID 160621)
-- Name: mail_template_types_mail_typename; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX mail_template_types_mail_typename ON public."mailTemplateTypes" USING btree ("mailTypename");


--


-- TOC entry 8099 (class 1259 OID 160622)
-- Name: manual_old_attendances__attendance_date; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX manual_old_attendances__attendance_date ON public."manualOldAttendances" USING btree ("AttendanceDate");


--


-- TOC entry 8100 (class 1259 OID 160623)
-- Name: manual_old_attendances_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX manual_old_attendances_user_master_i_d ON public."manualOldAttendances" USING btree ("userMasterID");


--


-- TOC entry 8125 (class 1259 OID 160624)
-- Name: office_expenses_branch_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX office_expenses_branch_master_i_d ON public."officeExpenses" USING btree ("branchMasterID");


--


-- TOC entry 8126 (class 1259 OID 160625)
-- Name: office_expenses_branch_master_i_d_expense_date; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX office_expenses_branch_master_i_d_expense_date ON public."officeExpenses" USING btree ("branchMasterID", expense_date);


--


-- TOC entry 8133 (class 1259 OID 160626)
-- Name: organization_authorizations__authorization_criteria_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX organization_authorizations__authorization_criteria_i_d ON public."organizationAuthorizations" USING btree ("AuthorizationCriteriaID");


--


-- TOC entry 8134 (class 1259 OID 160627)
-- Name: organization_authorizations_org_authorization_type_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX organization_authorizations_org_authorization_type_i_d ON public."organizationAuthorizations" USING btree ("orgAuthorizationTypeID");


--


-- TOC entry 8137 (class 1259 OID 160628)
-- Name: other_payment_details_company_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX other_payment_details_company_master_i_d ON public."otherPaymentDetails" USING btree ("companyMasterID");


--


-- TOC entry 8138 (class 1259 OID 160629)
-- Name: other_payment_details_salary_field_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX other_payment_details_salary_field_i_d ON public."otherPaymentDetails" USING btree ("salaryFieldID");


--


-- TOC entry 8139 (class 1259 OID 160630)
-- Name: other_payment_details_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX other_payment_details_user_master_i_d ON public."otherPaymentDetails" USING btree ("userMasterID");


--


-- TOC entry 8142 (class 1259 OID 160631)
-- Name: outside_notifications_user_master_i_d_date; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX outside_notifications_user_master_i_d_date ON public."outsideNotifications" USING btree ("userMasterID", date);


--


-- TOC entry 8149 (class 1259 OID 160632)
-- Name: pay_slips_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX pay_slips_user_master_i_d ON public."paySlips" USING btree ("userMasterID");


--


-- TOC entry 8150 (class 1259 OID 160633)
-- Name: penalties_company_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX penalties_company_master_i_d ON public.penalties USING btree ("companyMasterID");


--


-- TOC entry 8151 (class 1259 OID 160634)
-- Name: penalties_penalty_amount; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX penalties_penalty_amount ON public.penalties USING btree ("penaltyAmount");


--


-- TOC entry 8152 (class 1259 OID 160635)
-- Name: penalties_penalty_name; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX penalties_penalty_name ON public.penalties USING btree ("penaltyName");


--


-- TOC entry 8179 (class 1259 OID 160636)
-- Name: probation_policies_company_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX probation_policies_company_master_i_d ON public."probationPolicies" USING btree ("companyMasterID");


--


-- TOC entry 8180 (class 1259 OID 160637)
-- Name: probation_policies_period_duration; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX probation_policies_period_duration ON public."probationPolicies" USING btree ("periodDuration");


--


-- TOC entry 8181 (class 1259 OID 160638)
-- Name: probation_policies_policy_name; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX probation_policies_policy_name ON public."probationPolicies" USING btree ("policyName");


--


-- TOC entry 8184 (class 1259 OID 160639)
-- Name: product_masters_product_code; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX product_masters_product_code ON public."productMasters" USING btree ("productCode");


--


-- TOC entry 8185 (class 1259 OID 160640)
-- Name: product_masters_product_name; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX product_masters_product_name ON public."productMasters" USING btree ("productName");


--


-- TOC entry 8186 (class 1259 OID 160641)
-- Name: product_masters_product_price; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX product_masters_product_price ON public."productMasters" USING btree ("productPrice");


--


-- TOC entry 8189 (class 1259 OID 160642)
-- Name: products_company_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX products_company_master_i_d ON public.products USING btree ("companyMasterID");


--


-- TOC entry 8192 (class 1259 OID 160643)
-- Name: products_product_name; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX products_product_name ON public.products USING btree ("productName");


--


-- TOC entry 8197 (class 1259 OID 160644)
-- Name: professional_tax_slab_masters_from_amount; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX professional_tax_slab_masters_from_amount ON public."professionalTaxSlabMasters" USING btree ("fromAmount");


--


-- TOC entry 8198 (class 1259 OID 160645)
-- Name: professional_tax_slab_masters_state_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX professional_tax_slab_masters_state_master_i_d ON public."professionalTaxSlabMasters" USING btree ("stateMasterID");


--


-- TOC entry 8199 (class 1259 OID 160646)
-- Name: professional_tax_slab_masters_to_amount; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX professional_tax_slab_masters_to_amount ON public."professionalTaxSlabMasters" USING btree ("toAmount");


--


-- TOC entry 8230 (class 1259 OID 160647)
-- Name: role_permissions_role_master_i_d_form_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX role_permissions_role_master_i_d_form_master_i_d ON public."rolePermissions" USING btree ("roleMasterID", "formMasterID");


--


-- TOC entry 8245 (class 1259 OID 160648)
-- Name: service_charges_contractor_id_applicable_y_y_y_y_m_m; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE UNIQUE INDEX service_charges_contractor_id_applicable_y_y_y_y_m_m ON public."serviceCharges" USING btree ("contractorId", "applicableYYYYMM") WHERE ("deletedAt" IS NULL);


--


-- TOC entry 8250 (class 1259 OID 160649)
-- Name: shift_times_day; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX shift_times_day ON public."shiftTimes" USING btree (day);


--


-- TOC entry 8251 (class 1259 OID 160650)
-- Name: shift_times_shift_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX shift_times_shift_i_d ON public."shiftTimes" USING btree ("shiftID");


--


-- TOC entry 8252 (class 1259 OID 160651)
-- Name: shifts_company_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX shifts_company_master_i_d ON public.shifts USING btree ("companyMasterID");


--


-- TOC entry 8255 (class 1259 OID 160652)
-- Name: shifts_shift_code; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX shifts_shift_code ON public.shifts USING btree ("shiftCode");


--


-- TOC entry 8256 (class 1259 OID 160653)
-- Name: shifts_shift_name; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX shifts_shift_name ON public.shifts USING btree ("shiftName");


--


-- TOC entry 8281 (class 1259 OID 160654)
-- Name: tax_rebates_financial_year_regime; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE UNIQUE INDEX tax_rebates_financial_year_regime ON public."taxRebates" USING btree ("financialYear", regime) WHERE ("deletedAt" IS NULL);


--


-- TOC entry 8284 (class 1259 OID 160655)
-- Name: tax_standard_deductions_financial_year_regime; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE UNIQUE INDEX tax_standard_deductions_financial_year_regime ON public."taxStandardDeductions" USING btree ("financialYear", regime) WHERE ("deletedAt" IS NULL);


--


-- TOC entry 8315 (class 1259 OID 160656)
-- Name: user_addresses_address_type; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX user_addresses_address_type ON public."userAddresses" USING btree ("addressType");


--


-- TOC entry 8324 (class 1259 OID 160657)
-- Name: user_documents_document_list_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX user_documents_document_list_i_d ON public."userDocuments" USING btree ("documentListID");


--


-- TOC entry 8325 (class 1259 OID 160658)
-- Name: user_documents_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX user_documents_user_master_i_d ON public."userDocuments" USING btree ("userMasterID");


--


-- TOC entry 8328 (class 1259 OID 160659)
-- Name: user_educations_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX user_educations_user_master_i_d ON public."userEducations" USING btree ("userMasterID");


--


-- TOC entry 8333 (class 1259 OID 160660)
-- Name: user_expense_transactions_user_expense_i_d_status_authorization; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX user_expense_transactions_user_expense_i_d_status_authorization ON public."userExpenseTransactions" USING btree ("userExpenseID", status, "authorizationStatus", "deletedAt");


--


-- TOC entry 8336 (class 1259 OID 160661)
-- Name: user_expenses_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX user_expenses_user_master_i_d ON public."userExpenses" USING btree ("userMasterID");


--


-- TOC entry 8337 (class 1259 OID 160662)
-- Name: user_expenses_user_master_i_d_expense_date; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX user_expenses_user_master_i_d_expense_date ON public."userExpenses" USING btree ("userMasterID", expense_date);


--


-- TOC entry 8340 (class 1259 OID 160663)
-- Name: user_experiences_designation; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX user_experiences_designation ON public."userExperiences" USING btree (designation);


--


-- TOC entry 8341 (class 1259 OID 160664)
-- Name: user_experiences_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX user_experiences_user_master_i_d ON public."userExperiences" USING btree ("userMasterID");


--


-- TOC entry 8344 (class 1259 OID 160665)
-- Name: user_families_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX user_families_user_master_i_d ON public."userFamilies" USING btree ("userMasterID");


--


-- TOC entry 8363 (class 1259 OID 160666)
-- Name: user_masters_display_name; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX user_masters_display_name ON public."userMasters" USING btree ("displayName");


--


-- TOC entry 8364 (class 1259 OID 160667)
-- Name: user_masters_first_name; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX user_masters_first_name ON public."userMasters" USING btree ("firstName");


--


-- TOC entry 8365 (class 1259 OID 160668)
-- Name: user_masters_last_name; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX user_masters_last_name ON public."userMasters" USING btree ("lastName");


--


-- TOC entry 8366 (class 1259 OID 160669)
-- Name: user_masters_user_number; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX user_masters_user_number ON public."userMasters" USING btree ("userNumber");


--


-- TOC entry 8371 (class 1259 OID 160670)
-- Name: user_rights_masters_form_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX user_rights_masters_form_master_i_d ON public."userRightsMasters" USING btree ("formMasterID");


--


-- TOC entry 8372 (class 1259 OID 160671)
-- Name: user_rights_masters_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX user_rights_masters_user_master_i_d ON public."userRightsMasters" USING btree ("userMasterID");


--


-- TOC entry 8375 (class 1259 OID 160672)
-- Name: user_roles_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX user_roles_user_master_i_d ON public."userRoles" USING btree ("userMasterID");


--


-- TOC entry 8380 (class 1259 OID 160673)
-- Name: user_skills_type; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX user_skills_type ON public."userSkills" USING btree (type);


--


-- TOC entry 8381 (class 1259 OID 160674)
-- Name: user_skills_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX user_skills_user_master_i_d ON public."userSkills" USING btree ("userMasterID");


--


-- TOC entry 8386 (class 1259 OID 160675)
-- Name: user_trackings_company_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX user_trackings_company_master_i_d ON public."userTrackings" USING btree ("companyMasterID");


--


-- TOC entry 8387 (class 1259 OID 160676)
-- Name: user_trackings_track_status; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX user_trackings_track_status ON public."userTrackings" USING btree ("trackStatus");


--


-- TOC entry 8388 (class 1259 OID 160677)
-- Name: user_trackings_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX user_trackings_user_master_i_d ON public."userTrackings" USING btree ("userMasterID");


--


-- TOC entry 8391 (class 1259 OID 160678)
-- Name: vehicle_usages_user_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX vehicle_usages_user_master_i_d ON public."vehicleUsages" USING btree ("userMasterID");


--


-- TOC entry 8398 (class 1259 OID 160679)
-- Name: visit_purposes_company_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX visit_purposes_company_master_i_d ON public."visitPurposes" USING btree ("companyMasterID");


--


-- TOC entry 8399 (class 1259 OID 160680)
-- Name: visit_purposes_visit_purpose; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX visit_purposes_visit_purpose ON public."visitPurposes" USING btree ("visitPurpose");


--


-- TOC entry 8406 (class 1259 OID 160681)
-- Name: visit_report_masters_visit_report_name; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX visit_report_masters_visit_report_name ON public."visitReportMasters" USING btree ("visitReportName");


--


-- TOC entry 8409 (class 1259 OID 160682)
-- Name: visits_assign_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX visits_assign_i_d ON public.visits USING btree ("assignID");


--


-- TOC entry 8410 (class 1259 OID 160683)
-- Name: visits_customer_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX visits_customer_i_d ON public.visits USING btree ("customerID");


--


-- TOC entry 8413 (class 1259 OID 160684)
-- Name: visits_product_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX visits_product_i_d ON public.visits USING btree ("productID");


--


-- TOC entry 8414 (class 1259 OID 160685)
-- Name: visits_visit_purpose_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX visits_visit_purpose_i_d ON public.visits USING btree ("visitPurposeID");


--


-- TOC entry 8415 (class 1259 OID 160686)
-- Name: visits_visit_status; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX visits_visit_status ON public.visits USING btree ("visitStatus");


--


-- TOC entry 8418 (class 1259 OID 160687)
-- Name: week_off_options_day; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX week_off_options_day ON public."weekOffOptions" USING btree (day);


--


-- TOC entry 8419 (class 1259 OID 160688)
-- Name: week_off_options_week_off_policy_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX week_off_options_week_off_policy_i_d ON public."weekOffOptions" USING btree ("weekOffPolicyID");


--


-- TOC entry 8422 (class 1259 OID 160689)
-- Name: week_off_policies_company_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX week_off_policies_company_master_i_d ON public."weekOffPolicies" USING btree ("companyMasterID");


--


-- TOC entry 8423 (class 1259 OID 160690)
-- Name: week_off_policies_week_off_policy_name; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX week_off_policies_week_off_policy_name ON public."weekOffPolicies" USING btree ("weekOffPolicyName");


--


-- TOC entry 8432 (class 1259 OID 160691)
-- Name: working_locations_company_master_i_d; Type: INDEX; Schema: public; Owner: musterbox_migrator
--

CREATE INDEX working_locations_company_master_i_d ON public."workingLocations" USING btree ("companyMasterID");


--


-- TOC entry 8433 (class 2606 OID 160692)
-- Name: AuthorizationRequests AuthorizationRequests_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."AuthorizationRequests"
    ADD CONSTRAINT "AuthorizationRequests_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8434 (class 2606 OID 160697)
-- Name: AuthorizationRequests AuthorizationRequests_formMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."AuthorizationRequests"
    ADD CONSTRAINT "AuthorizationRequests_formMasterID_fkey" FOREIGN KEY ("formMasterID") REFERENCES public."formMasters"("formMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8435 (class 2606 OID 160702)
-- Name: ESICSetups ESICSetups_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ESICSetups"
    ADD CONSTRAINT "ESICSetups_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8436 (class 2606 OID 160707)
-- Name: Mailfields Mailfields_mailTypeID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."Mailfields"
    ADD CONSTRAINT "Mailfields_mailTypeID_fkey" FOREIGN KEY ("mailTypeID") REFERENCES public."mailTemplateTypes"("mailTypeID") ON UPDATE CASCADE;


--


-- TOC entry 8437 (class 2606 OID 160712)
-- Name: ModuleDetails ModuleDetails_moduleId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ModuleDetails"
    ADD CONSTRAINT "ModuleDetails_moduleId_fkey" FOREIGN KEY ("moduleId") REFERENCES public."ModuleLists"("moduleId") ON UPDATE CASCADE;


--


-- TOC entry 8438 (class 2606 OID 160717)
-- Name: Ndacategories Ndacategories_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."Ndacategories"
    ADD CONSTRAINT "Ndacategories_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8439 (class 2606 OID 160722)
-- Name: NotificationPolicies NotificationPolicies_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."NotificationPolicies"
    ADD CONSTRAINT "NotificationPolicies_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8440 (class 2606 OID 160727)
-- Name: OverTimeCalculationMains OverTimeCalculationMains_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."OverTimeCalculationMains"
    ADD CONSTRAINT "OverTimeCalculationMains_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8441 (class 2606 OID 160732)
-- Name: OverTimeCalculations OverTimeCalculations_AttendancePolicyID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."OverTimeCalculations"
    ADD CONSTRAINT "OverTimeCalculations_AttendancePolicyID_fkey" FOREIGN KEY ("AttendancePolicyID") REFERENCES public."attendancePolicies"("attendancePolicyID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8442 (class 2606 OID 160737)
-- Name: OverTimeCalculations OverTimeCalculations_AttendanceTransID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."OverTimeCalculations"
    ADD CONSTRAINT "OverTimeCalculations_AttendanceTransID_fkey" FOREIGN KEY ("AttendanceTransID") REFERENCES public."attendanceTransactions"("AttendanceTransID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8443 (class 2606 OID 160742)
-- Name: OverTimeCalculations OverTimeCalculations_CompanyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."OverTimeCalculations"
    ADD CONSTRAINT "OverTimeCalculations_CompanyMasterID_fkey" FOREIGN KEY ("CompanyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8444 (class 2606 OID 160747)
-- Name: OverTimeCalculations OverTimeCalculations_UserMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."OverTimeCalculations"
    ADD CONSTRAINT "OverTimeCalculations_UserMasterID_fkey" FOREIGN KEY ("UserMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8445 (class 2606 OID 160752)
-- Name: OverTimePolicies OverTimePolicies_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."OverTimePolicies"
    ADD CONSTRAINT "OverTimePolicies_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8446 (class 2606 OID 160757)
-- Name: PFSetups PFSetups_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."PFSetups"
    ADD CONSTRAINT "PFSetups_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8447 (class 2606 OID 160762)
-- Name: ToursMasters ToursMasters_UserMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ToursMasters"
    ADD CONSTRAINT "ToursMasters_UserMasterID_fkey" FOREIGN KEY ("UserMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8448 (class 2606 OID 160767)
-- Name: ToursMasters ToursMasters_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ToursMasters"
    ADD CONSTRAINT "ToursMasters_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8449 (class 2606 OID 160772)
-- Name: ToursMasters ToursMasters_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ToursMasters"
    ADD CONSTRAINT "ToursMasters_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8450 (class 2606 OID 160777)
-- Name: TrackingKMs TrackingKMs_UserTrackingID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."TrackingKMs"
    ADD CONSTRAINT "TrackingKMs_UserTrackingID_fkey" FOREIGN KEY ("UserTrackingID") REFERENCES public."Trackings"("UserTrackingID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8451 (class 2606 OID 160782)
-- Name: TrackingKMs TrackingKMs_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."TrackingKMs"
    ADD CONSTRAINT "TrackingKMs_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8452 (class 2606 OID 160787)
-- Name: TrackingOutageCategories TrackingOutageCategories_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."TrackingOutageCategories"
    ADD CONSTRAINT "TrackingOutageCategories_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8453 (class 2606 OID 160792)
-- Name: TrackingOutageCategories TrackingOutageCategories_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."TrackingOutageCategories"
    ADD CONSTRAINT "TrackingOutageCategories_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8454 (class 2606 OID 160797)
-- Name: TrackingOutageCategoryDetails TrackingOutageCategoryDetails_trackingCategoryID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."TrackingOutageCategoryDetails"
    ADD CONSTRAINT "TrackingOutageCategoryDetails_trackingCategoryID_fkey" FOREIGN KEY ("trackingCategoryID") REFERENCES public."TrackingOutageCategories"("trackingCategoryID") ON UPDATE CASCADE ON DELETE CASCADE;


--


-- TOC entry 8455 (class 2606 OID 160802)
-- Name: Trackings Trackings_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."Trackings"
    ADD CONSTRAINT "Trackings_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8456 (class 2606 OID 160807)
-- Name: YTDIncomeTaxSlabs YTDIncomeTaxSlabs_incomeTaxSlabMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."YTDIncomeTaxSlabs"
    ADD CONSTRAINT "YTDIncomeTaxSlabs_incomeTaxSlabMasterID_fkey" FOREIGN KEY ("incomeTaxSlabMasterID") REFERENCES public."incomeTaxSlabMasters"("incomeTaxSlabMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8457 (class 2606 OID 160812)
-- Name: advancePayments advancePayments_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."advancePayments"
    ADD CONSTRAINT "advancePayments_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8458 (class 2606 OID 160817)
-- Name: advancePayments advancePayments_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."advancePayments"
    ADD CONSTRAINT "advancePayments_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8459 (class 2606 OID 160822)
-- Name: advancePayments advancePayments_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."advancePayments"
    ADD CONSTRAINT "advancePayments_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8460 (class 2606 OID 160827)
-- Name: advancePayments advancePayments_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."advancePayments"
    ADD CONSTRAINT "advancePayments_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8461 (class 2606 OID 160832)
-- Name: aiBiometrics aiBiometrics_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."aiBiometrics"
    ADD CONSTRAINT "aiBiometrics_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8462 (class 2606 OID 160837)
-- Name: allocateOfficeExpenseRights allocateOfficeExpenseRights_branchMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."allocateOfficeExpenseRights"
    ADD CONSTRAINT "allocateOfficeExpenseRights_branchMasterID_fkey" FOREIGN KEY ("branchMasterID") REFERENCES public."branchMasters"("branchMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8463 (class 2606 OID 160842)
-- Name: allocateOfficeExpenseRights allocateOfficeExpenseRights_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."allocateOfficeExpenseRights"
    ADD CONSTRAINT "allocateOfficeExpenseRights_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8464 (class 2606 OID 160847)
-- Name: allocateOfficeExpenseRights allocateOfficeExpenseRights_siteID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."allocateOfficeExpenseRights"
    ADD CONSTRAINT "allocateOfficeExpenseRights_siteID_fkey" FOREIGN KEY ("siteID") REFERENCES public.sites("siteID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8465 (class 2606 OID 160852)
-- Name: allocateOfficeExpenseRights allocateOfficeExpenseRights_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."allocateOfficeExpenseRights"
    ADD CONSTRAINT "allocateOfficeExpenseRights_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8466 (class 2606 OID 160857)
-- Name: allocateOfficeExpenseRights allocateOfficeExpenseRights_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."allocateOfficeExpenseRights"
    ADD CONSTRAINT "allocateOfficeExpenseRights_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8467 (class 2606 OID 160862)
-- Name: announcements announcements_branchMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.announcements
    ADD CONSTRAINT "announcements_branchMasterID_fkey" FOREIGN KEY ("branchMasterID") REFERENCES public."branchMasters"("branchMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8468 (class 2606 OID 160867)
-- Name: announcements announcements_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.announcements
    ADD CONSTRAINT "announcements_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8469 (class 2606 OID 160872)
-- Name: announcements announcements_departmentId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.announcements
    ADD CONSTRAINT "announcements_departmentId_fkey" FOREIGN KEY ("departmentId") REFERENCES public.departments("departmentId") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8470 (class 2606 OID 160877)
-- Name: announcements announcements_designationId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.announcements
    ADD CONSTRAINT "announcements_designationId_fkey" FOREIGN KEY ("designationId") REFERENCES public.designations("designationId") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8471 (class 2606 OID 160882)
-- Name: anonymousFeedbacks anonymousFeedbacks_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."anonymousFeedbacks"
    ADD CONSTRAINT "anonymousFeedbacks_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8472 (class 2606 OID 160887)
-- Name: appointmentLetters appointmentLetters_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."appointmentLetters"
    ADD CONSTRAINT "appointmentLetters_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8473 (class 2606 OID 160892)
-- Name: approvedLeaveAuthorizations approvedLeaveAuthorizations_AuthorizationRequestId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."approvedLeaveAuthorizations"
    ADD CONSTRAINT "approvedLeaveAuthorizations_AuthorizationRequestId_fkey" FOREIGN KEY ("AuthorizationRequestId") REFERENCES public."leaveAuthorizations"("AuthorizationRequestId") ON UPDATE CASCADE;


--


-- TOC entry 8474 (class 2606 OID 160897)
-- Name: approvedLeaveAuthorizations approvedLeaveAuthorizations_LeaveTranId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."approvedLeaveAuthorizations"
    ADD CONSTRAINT "approvedLeaveAuthorizations_LeaveTranId_fkey" FOREIGN KEY ("LeaveTranId") REFERENCES public."hrLeaveTypes"("LeaveTranId") ON UPDATE CASCADE;


--


-- TOC entry 8475 (class 2606 OID 160902)
-- Name: approvedLeaveAuthorizations approvedLeaveAuthorizations_UserLeaveApplicationID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."approvedLeaveAuthorizations"
    ADD CONSTRAINT "approvedLeaveAuthorizations_UserLeaveApplicationID_fkey" FOREIGN KEY ("UserLeaveApplicationID") REFERENCES public."userLeaves"("UserLeaveApplicationID") ON UPDATE CASCADE;


--


-- TOC entry 8476 (class 2606 OID 160907)
-- Name: approvedLeaveAuthorizations approvedLeaveAuthorizations_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."approvedLeaveAuthorizations"
    ADD CONSTRAINT "approvedLeaveAuthorizations_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8477 (class 2606 OID 160912)
-- Name: approvedLeaveAuthorizations approvedLeaveAuthorizations_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."approvedLeaveAuthorizations"
    ADD CONSTRAINT "approvedLeaveAuthorizations_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8478 (class 2606 OID 160917)
-- Name: assetCategories assetCategories_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."assetCategories"
    ADD CONSTRAINT "assetCategories_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8479 (class 2606 OID 160922)
-- Name: assetMasters assetMasters_assetCategoryID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."assetMasters"
    ADD CONSTRAINT "assetMasters_assetCategoryID_fkey" FOREIGN KEY ("assetCategoryID") REFERENCES public."assetCategories"("assetCategoryID") ON UPDATE CASCADE;


--


-- TOC entry 8480 (class 2606 OID 160927)
-- Name: assetMasters assetMasters_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."assetMasters"
    ADD CONSTRAINT "assetMasters_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8481 (class 2606 OID 160932)
-- Name: assignAssetToEmployees assignAssetToEmployees_assetCategoryID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."assignAssetToEmployees"
    ADD CONSTRAINT "assignAssetToEmployees_assetCategoryID_fkey" FOREIGN KEY ("assetCategoryID") REFERENCES public."assetCategories"("assetCategoryID") ON UPDATE CASCADE;


--


-- TOC entry 8482 (class 2606 OID 160937)
-- Name: assignAssetToEmployees assignAssetToEmployees_assetMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."assignAssetToEmployees"
    ADD CONSTRAINT "assignAssetToEmployees_assetMasterID_fkey" FOREIGN KEY ("assetMasterID") REFERENCES public."assetMasters"("assetMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8483 (class 2606 OID 160942)
-- Name: assignAssetToEmployees assignAssetToEmployees_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."assignAssetToEmployees"
    ADD CONSTRAINT "assignAssetToEmployees_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8484 (class 2606 OID 160947)
-- Name: attedanceCorrections attedanceCorrections_AttendanceTransID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attedanceCorrections"
    ADD CONSTRAINT "attedanceCorrections_AttendanceTransID_fkey" FOREIGN KEY ("AttendanceTransID") REFERENCES public."attendanceTransactions"("AttendanceTransID") ON UPDATE CASCADE ON DELETE CASCADE;


--


-- TOC entry 8485 (class 2606 OID 160952)
-- Name: attedanceCorrections attedanceCorrections_Shift_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attedanceCorrections"
    ADD CONSTRAINT "attedanceCorrections_Shift_fkey" FOREIGN KEY ("Shift") REFERENCES public.shifts("shiftID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8486 (class 2606 OID 160957)
-- Name: attedanceCorrections attedanceCorrections_branchID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attedanceCorrections"
    ADD CONSTRAINT "attedanceCorrections_branchID_fkey" FOREIGN KEY ("branchID") REFERENCES public."branchMasters"("branchMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8487 (class 2606 OID 160962)
-- Name: attedanceCorrections attedanceCorrections_departmentID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attedanceCorrections"
    ADD CONSTRAINT "attedanceCorrections_departmentID_fkey" FOREIGN KEY ("departmentID") REFERENCES public.departments("departmentId") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8488 (class 2606 OID 160967)
-- Name: attedanceCorrections attedanceCorrections_designationID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attedanceCorrections"
    ADD CONSTRAINT "attedanceCorrections_designationID_fkey" FOREIGN KEY ("designationID") REFERENCES public.designations("designationId") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8489 (class 2606 OID 160972)
-- Name: attedanceCorrections attedanceCorrections_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attedanceCorrections"
    ADD CONSTRAINT "attedanceCorrections_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8490 (class 2606 OID 160977)
-- Name: attendanceBonusPolicies attendanceBonusPolicies_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceBonusPolicies"
    ADD CONSTRAINT "attendanceBonusPolicies_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8491 (class 2606 OID 160982)
-- Name: attendanceCorrectionAuthorizations attendanceCorrectionAuthoriza_attendanceCorrectionRequestI_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceCorrectionAuthorizations"
    ADD CONSTRAINT "attendanceCorrectionAuthoriza_attendanceCorrectionRequestI_fkey" FOREIGN KEY ("attendanceCorrectionRequestId") REFERENCES public."attendanceCorrectionRequests"("attendanceCorrectionRequestId") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8492 (class 2606 OID 160987)
-- Name: attendanceCorrectionAuthorizations attendanceCorrectionAuthorizations_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceCorrectionAuthorizations"
    ADD CONSTRAINT "attendanceCorrectionAuthorizations_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8493 (class 2606 OID 160992)
-- Name: attendanceCorrectionAuthorizations attendanceCorrectionAuthorizations_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceCorrectionAuthorizations"
    ADD CONSTRAINT "attendanceCorrectionAuthorizations_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8494 (class 2606 OID 160997)
-- Name: attendanceCorrectionAuthorizations attendanceCorrectionAuthorizations_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceCorrectionAuthorizations"
    ADD CONSTRAINT "attendanceCorrectionAuthorizations_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8495 (class 2606 OID 161002)
-- Name: attendanceCorrectionAuthorizations attendanceCorrectionAuthorizations_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceCorrectionAuthorizations"
    ADD CONSTRAINT "attendanceCorrectionAuthorizations_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8496 (class 2606 OID 161007)
-- Name: attendanceCorrectionLogs attendanceCorrectionLogs_attendanceCorrectionRequestId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceCorrectionLogs"
    ADD CONSTRAINT "attendanceCorrectionLogs_attendanceCorrectionRequestId_fkey" FOREIGN KEY ("attendanceCorrectionRequestId") REFERENCES public."attendanceCorrectionRequests"("attendanceCorrectionRequestId") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8497 (class 2606 OID 161012)
-- Name: attendanceCorrectionReasons attendanceCorrectionReasons_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceCorrectionReasons"
    ADD CONSTRAINT "attendanceCorrectionReasons_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8498 (class 2606 OID 161017)
-- Name: attendanceCorrectionReasons attendanceCorrectionReasons_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceCorrectionReasons"
    ADD CONSTRAINT "attendanceCorrectionReasons_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8499 (class 2606 OID 161022)
-- Name: attendanceCorrectionReasons attendanceCorrectionReasons_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceCorrectionReasons"
    ADD CONSTRAINT "attendanceCorrectionReasons_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8500 (class 2606 OID 161027)
-- Name: attendanceCorrectionReasons attendanceCorrectionReasons_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceCorrectionReasons"
    ADD CONSTRAINT "attendanceCorrectionReasons_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8501 (class 2606 OID 161032)
-- Name: attendanceCorrectionRequests attendanceCorrectionRequests_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceCorrectionRequests"
    ADD CONSTRAINT "attendanceCorrectionRequests_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8502 (class 2606 OID 161037)
-- Name: attendanceCorrectionRequests attendanceCorrectionRequests_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceCorrectionRequests"
    ADD CONSTRAINT "attendanceCorrectionRequests_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8503 (class 2606 OID 161042)
-- Name: attendanceCorrectionRequests attendanceCorrectionRequests_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceCorrectionRequests"
    ADD CONSTRAINT "attendanceCorrectionRequests_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8504 (class 2606 OID 161047)
-- Name: attendanceCorrectionRequests attendanceCorrectionRequests_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceCorrectionRequests"
    ADD CONSTRAINT "attendanceCorrectionRequests_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8505 (class 2606 OID 161052)
-- Name: attendancePolicies attendancePolicies_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendancePolicies"
    ADD CONSTRAINT "attendancePolicies_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8506 (class 2606 OID 161057)
-- Name: attendancePolicies attendancePolicies_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendancePolicies"
    ADD CONSTRAINT "attendancePolicies_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8507 (class 2606 OID 161062)
-- Name: attendancePolicies attendancePolicies_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendancePolicies"
    ADD CONSTRAINT "attendancePolicies_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8508 (class 2606 OID 161067)
-- Name: attendanceTransactions attendanceTransactions_Shift_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceTransactions"
    ADD CONSTRAINT "attendanceTransactions_Shift_fkey" FOREIGN KEY ("Shift") REFERENCES public.shifts("shiftID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8509 (class 2606 OID 161072)
-- Name: attendanceTransactions attendanceTransactions_branchID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceTransactions"
    ADD CONSTRAINT "attendanceTransactions_branchID_fkey" FOREIGN KEY ("branchID") REFERENCES public."branchMasters"("branchMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8510 (class 2606 OID 161077)
-- Name: attendanceTransactions attendanceTransactions_departmentID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceTransactions"
    ADD CONSTRAINT "attendanceTransactions_departmentID_fkey" FOREIGN KEY ("departmentID") REFERENCES public.departments("departmentId") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8511 (class 2606 OID 161082)
-- Name: attendanceTransactions attendanceTransactions_designationID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceTransactions"
    ADD CONSTRAINT "attendanceTransactions_designationID_fkey" FOREIGN KEY ("designationID") REFERENCES public.designations("designationId") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8512 (class 2606 OID 161087)
-- Name: attendanceTransactions attendanceTransactions_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."attendanceTransactions"
    ADD CONSTRAINT "attendanceTransactions_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8513 (class 2606 OID 161092)
-- Name: attendancelogs attendancelogs_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.attendancelogs
    ADD CONSTRAINT "attendancelogs_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8514 (class 2606 OID 161097)
-- Name: auditLogs auditLogs_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."auditLogs"
    ADD CONSTRAINT "auditLogs_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8515 (class 2606 OID 161102)
-- Name: authorizationDetails authorizationDetails_AuthorizationCriteriaID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."authorizationDetails"
    ADD CONSTRAINT "authorizationDetails_AuthorizationCriteriaID_fkey" FOREIGN KEY ("AuthorizationCriteriaID") REFERENCES public."AuthorizationCriteriaMasters"("AuthorizationCriteriaID") ON UPDATE CASCADE;


--


-- TOC entry 8516 (class 2606 OID 161107)
-- Name: authorizationDetails authorizationDetails_AuthorizationMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."authorizationDetails"
    ADD CONSTRAINT "authorizationDetails_AuthorizationMasterID_fkey" FOREIGN KEY ("AuthorizationMasterID") REFERENCES public."authorizationMasters"("authorizationMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8517 (class 2606 OID 161112)
-- Name: authorizationDetails authorizationDetails_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."authorizationDetails"
    ADD CONSTRAINT "authorizationDetails_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8518 (class 2606 OID 161117)
-- Name: authorizationDetails authorizationDetails_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."authorizationDetails"
    ADD CONSTRAINT "authorizationDetails_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8519 (class 2606 OID 161122)
-- Name: authorizationDetails authorizationDetails_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."authorizationDetails"
    ADD CONSTRAINT "authorizationDetails_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8520 (class 2606 OID 161127)
-- Name: authorizationDetails authorizationDetails_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."authorizationDetails"
    ADD CONSTRAINT "authorizationDetails_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8521 (class 2606 OID 161132)
-- Name: autoMailSetups autoMailSetups_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."autoMailSetups"
    ADD CONSTRAINT "autoMailSetups_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8522 (class 2606 OID 161137)
-- Name: bankBranches bankBranches_bankMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."bankBranches"
    ADD CONSTRAINT "bankBranches_bankMasterID_fkey" FOREIGN KEY ("bankMasterID") REFERENCES public."bankMasters"("bankMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8523 (class 2606 OID 161142)
-- Name: bankStatementFormats bankStatementFormats_bankMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."bankStatementFormats"
    ADD CONSTRAINT "bankStatementFormats_bankMasterID_fkey" FOREIGN KEY ("bankMasterID") REFERENCES public."bankMasters"("bankMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8524 (class 2606 OID 161147)
-- Name: bankStatementFormats bankStatementFormats_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."bankStatementFormats"
    ADD CONSTRAINT "bankStatementFormats_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8525 (class 2606 OID 161152)
-- Name: biometric_integrations biometric_integrations_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.biometric_integrations
    ADD CONSTRAINT "biometric_integrations_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8526 (class 2606 OID 161157)
-- Name: bonusPolicies bonusPolicies_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."bonusPolicies"
    ADD CONSTRAINT "bonusPolicies_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8527 (class 2606 OID 161162)
-- Name: bonusPolicies bonusPolicies_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."bonusPolicies"
    ADD CONSTRAINT "bonusPolicies_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8528 (class 2606 OID 161167)
-- Name: bonusPolicies bonusPolicies_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."bonusPolicies"
    ADD CONSTRAINT "bonusPolicies_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8529 (class 2606 OID 161172)
-- Name: bonusPolicies bonusPolicies_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."bonusPolicies"
    ADD CONSTRAINT "bonusPolicies_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8530 (class 2606 OID 161177)
-- Name: branchMasters branchMasters_cityMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."branchMasters"
    ADD CONSTRAINT "branchMasters_cityMasterID_fkey" FOREIGN KEY ("cityMasterID") REFERENCES public."cityMasters"("cityMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8531 (class 2606 OID 161182)
-- Name: branchMasters branchMasters_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."branchMasters"
    ADD CONSTRAINT "branchMasters_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8532 (class 2606 OID 161187)
-- Name: callFollowups callFollowups_customerCompanyID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."callFollowups"
    ADD CONSTRAINT "callFollowups_customerCompanyID_fkey" FOREIGN KEY ("customerCompanyID") REFERENCES public.customers("customerID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8533 (class 2606 OID 161192)
-- Name: callFollowups callFollowups_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."callFollowups"
    ADD CONSTRAINT "callFollowups_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8534 (class 2606 OID 161197)
-- Name: canteenLogs canteenLogs_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."canteenLogs"
    ADD CONSTRAINT "canteenLogs_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8535 (class 2606 OID 161202)
-- Name: checklistQuestions checklistQuestions_checkListID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."checklistQuestions"
    ADD CONSTRAINT "checklistQuestions_checkListID_fkey" FOREIGN KEY ("checkListID") REFERENCES public.checklists("checkListID") ON UPDATE CASCADE;


--


-- TOC entry 8536 (class 2606 OID 161207)
-- Name: checklists checklists_designationId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.checklists
    ADD CONSTRAINT "checklists_designationId_fkey" FOREIGN KEY ("designationId") REFERENCES public.designations("designationId") ON UPDATE CASCADE;


--


-- TOC entry 8537 (class 2606 OID 161212)
-- Name: cityMasters cityMasters_stateMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."cityMasters"
    ADD CONSTRAINT "cityMasters_stateMasterID_fkey" FOREIGN KEY ("stateMasterID") REFERENCES public."stateMasters"("stateMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8538 (class 2606 OID 161217)
-- Name: coffMasters coffMasters_LeaveBalTranId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."coffMasters"
    ADD CONSTRAINT "coffMasters_LeaveBalTranId_fkey" FOREIGN KEY ("LeaveBalTranId") REFERENCES public."hrLeaveBalances"("LeaveBalTranId") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8539 (class 2606 OID 161222)
-- Name: coffMasters coffMasters_LeaveTranId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."coffMasters"
    ADD CONSTRAINT "coffMasters_LeaveTranId_fkey" FOREIGN KEY ("LeaveTranId") REFERENCES public."hrLeaveTypes"("LeaveTranId") ON UPDATE CASCADE;


--


-- TOC entry 8540 (class 2606 OID 161227)
-- Name: coffMasters coffMasters_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."coffMasters"
    ADD CONSTRAINT "coffMasters_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8541 (class 2606 OID 161232)
-- Name: coffMasters coffMasters_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."coffMasters"
    ADD CONSTRAINT "coffMasters_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8542 (class 2606 OID 161237)
-- Name: companyDocuments companyDocuments_companyDocumentTypeID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyDocuments"
    ADD CONSTRAINT "companyDocuments_companyDocumentTypeID_fkey" FOREIGN KEY ("companyDocumentTypeID") REFERENCES public."companyDocumentTypes"("companyDocumentTypeID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8543 (class 2606 OID 161242)
-- Name: companyDocuments companyDocuments_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyDocuments"
    ADD CONSTRAINT "companyDocuments_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8544 (class 2606 OID 161247)
-- Name: companyLetterFormats companyLetterFormats_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyLetterFormats"
    ADD CONSTRAINT "companyLetterFormats_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8545 (class 2606 OID 161252)
-- Name: companyLetterheads companyLetterheads_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyLetterheads"
    ADD CONSTRAINT "companyLetterheads_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8546 (class 2606 OID 161257)
-- Name: companyMasters companyMasters_cityMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyMasters"
    ADD CONSTRAINT "companyMasters_cityMasterID_fkey" FOREIGN KEY ("cityMasterID") REFERENCES public."cityMasters"("cityMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8547 (class 2606 OID 161262)
-- Name: companyMasters companyMasters_companyTypeid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyMasters"
    ADD CONSTRAINT "companyMasters_companyTypeid_fkey" FOREIGN KEY ("companyTypeid") REFERENCES public."companyTypes"("companyTypeID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8548 (class 2606 OID 161267)
-- Name: companyMasters companyMasters_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyMasters"
    ADD CONSTRAINT "companyMasters_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID");


--


-- TOC entry 8549 (class 2606 OID 161272)
-- Name: companyMasters companyMasters_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyMasters"
    ADD CONSTRAINT "companyMasters_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID");


--


-- TOC entry 8550 (class 2606 OID 161277)
-- Name: companyNotificationSetups companyNotificationSetups_companyMasterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyNotificationSetups"
    ADD CONSTRAINT "companyNotificationSetups_companyMasterId_fkey" FOREIGN KEY ("companyMasterId") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8551 (class 2606 OID 161282)
-- Name: companyNotificationSetups companyNotificationSetups_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyNotificationSetups"
    ADD CONSTRAINT "companyNotificationSetups_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8552 (class 2606 OID 161287)
-- Name: companyNotificationSetups companyNotificationSetups_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyNotificationSetups"
    ADD CONSTRAINT "companyNotificationSetups_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8553 (class 2606 OID 161292)
-- Name: companyNotificationSetups companyNotificationSetups_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyNotificationSetups"
    ADD CONSTRAINT "companyNotificationSetups_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8554 (class 2606 OID 161297)
-- Name: companyProgresses companyProgresses_CompanyServiceStatusID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyProgresses"
    ADD CONSTRAINT "companyProgresses_CompanyServiceStatusID_fkey" FOREIGN KEY ("CompanyServiceStatusID") REFERENCES public."companyServiceStatuses"("CompanyServiceStatusID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8555 (class 2606 OID 161302)
-- Name: companyProgresses companyProgresses_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyProgresses"
    ADD CONSTRAINT "companyProgresses_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8556 (class 2606 OID 161307)
-- Name: companyProgresses companyProgresses_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyProgresses"
    ADD CONSTRAINT "companyProgresses_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8557 (class 2606 OID 161312)
-- Name: companySubscriptions companySubscriptions_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companySubscriptions"
    ADD CONSTRAINT "companySubscriptions_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8558 (class 2606 OID 161317)
-- Name: companySubscriptions companySubscriptions_productMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companySubscriptions"
    ADD CONSTRAINT "companySubscriptions_productMasterID_fkey" FOREIGN KEY ("productMasterID") REFERENCES public."productMasters"("productMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8559 (class 2606 OID 161322)
-- Name: companyTrainings companyTrainings_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyTrainings"
    ADD CONSTRAINT "companyTrainings_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8560 (class 2606 OID 161327)
-- Name: companyTrainings companyTrainings_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyTrainings"
    ADD CONSTRAINT "companyTrainings_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8561 (class 2606 OID 161332)
-- Name: companyTrainings companyTrainings_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companyTrainings"
    ADD CONSTRAINT "companyTrainings_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8562 (class 2606 OID 161337)
-- Name: companywiseReports companywiseReports_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."companywiseReports"
    ADD CONSTRAINT "companywiseReports_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8563 (class 2606 OID 161342)
-- Name: compensatoryOffAuthorizations compensatoryOffAuthorizations_coffMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."compensatoryOffAuthorizations"
    ADD CONSTRAINT "compensatoryOffAuthorizations_coffMasterID_fkey" FOREIGN KEY ("coffMasterID") REFERENCES public."coffMasters"("coffMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8564 (class 2606 OID 161347)
-- Name: compensatoryOffAuthorizations compensatoryOffAuthorizations_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."compensatoryOffAuthorizations"
    ADD CONSTRAINT "compensatoryOffAuthorizations_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8565 (class 2606 OID 161352)
-- Name: compensatoryOffAuthorizations compensatoryOffAuthorizations_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."compensatoryOffAuthorizations"
    ADD CONSTRAINT "compensatoryOffAuthorizations_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8566 (class 2606 OID 161357)
-- Name: compensatoryOffAuthorizations compensatoryOffAuthorizations_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."compensatoryOffAuthorizations"
    ADD CONSTRAINT "compensatoryOffAuthorizations_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8567 (class 2606 OID 161362)
-- Name: contractors contractors_bankMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.contractors
    ADD CONSTRAINT "contractors_bankMasterID_fkey" FOREIGN KEY ("bankMasterID") REFERENCES public."bankMasters"("bankMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8568 (class 2606 OID 161367)
-- Name: contractors contractors_cityMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.contractors
    ADD CONSTRAINT "contractors_cityMasterID_fkey" FOREIGN KEY ("cityMasterID") REFERENCES public."cityMasters"("cityMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8569 (class 2606 OID 161372)
-- Name: contractors contractors_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.contractors
    ADD CONSTRAINT "contractors_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8570 (class 2606 OID 161377)
-- Name: corporations corporations_stateMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.corporations
    ADD CONSTRAINT "corporations_stateMasterID_fkey" FOREIGN KEY ("stateMasterID") REFERENCES public."stateMasters"("stateMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8571 (class 2606 OID 161382)
-- Name: customers customers_cityMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.customers
    ADD CONSTRAINT "customers_cityMasterID_fkey" FOREIGN KEY ("cityMasterID") REFERENCES public."cityMasters"("cityMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8572 (class 2606 OID 161387)
-- Name: customers customers_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.customers
    ADD CONSTRAINT "customers_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8573 (class 2606 OID 161392)
-- Name: customizeProfiles customizeProfiles_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."customizeProfiles"
    ADD CONSTRAINT "customizeProfiles_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8574 (class 2606 OID 161397)
-- Name: dailyTasks dailyTasks_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."dailyTasks"
    ADD CONSTRAINT "dailyTasks_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8575 (class 2606 OID 161402)
-- Name: datewiseAttendancepolicies datewiseAttendancepolicies_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."datewiseAttendancepolicies"
    ADD CONSTRAINT "datewiseAttendancepolicies_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8576 (class 2606 OID 161407)
-- Name: datewiseAttendancepolicies datewiseAttendancepolicies_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."datewiseAttendancepolicies"
    ADD CONSTRAINT "datewiseAttendancepolicies_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8577 (class 2606 OID 161412)
-- Name: datewiseAttendancepolicies datewiseAttendancepolicies_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."datewiseAttendancepolicies"
    ADD CONSTRAINT "datewiseAttendancepolicies_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8578 (class 2606 OID 161417)
-- Name: datewiseAttendancepolicies datewiseAttendancepolicies_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."datewiseAttendancepolicies"
    ADD CONSTRAINT "datewiseAttendancepolicies_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8579 (class 2606 OID 161422)
-- Name: dealerSubscriptions dealerSubscriptions_dealerPlanID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."dealerSubscriptions"
    ADD CONSTRAINT "dealerSubscriptions_dealerPlanID_fkey" FOREIGN KEY ("dealerPlanID") REFERENCES public."dealerPlans"("dealerPlanID") ON UPDATE CASCADE;


--


-- TOC entry 8580 (class 2606 OID 161427)
-- Name: dealerSubscriptions dealerSubscriptions_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."dealerSubscriptions"
    ADD CONSTRAINT "dealerSubscriptions_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8581 (class 2606 OID 161432)
-- Name: departments departments_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.departments
    ADD CONSTRAINT "departments_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8582 (class 2606 OID 161437)
-- Name: departments departments_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.departments
    ADD CONSTRAINT "departments_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8583 (class 2606 OID 161442)
-- Name: departments departments_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.departments
    ADD CONSTRAINT "departments_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8584 (class 2606 OID 161447)
-- Name: depositcategories depositcategories_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.depositcategories
    ADD CONSTRAINT "depositcategories_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8585 (class 2606 OID 161452)
-- Name: deposits deposits_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.deposits
    ADD CONSTRAINT "deposits_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8586 (class 2606 OID 161457)
-- Name: deposits deposits_depositCategoryID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.deposits
    ADD CONSTRAINT "deposits_depositCategoryID_fkey" FOREIGN KEY ("depositCategoryID") REFERENCES public.depositcategories(depositcategoryid) ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8587 (class 2606 OID 161462)
-- Name: deposits deposits_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.deposits
    ADD CONSTRAINT "deposits_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8588 (class 2606 OID 161467)
-- Name: designationWiseDocuments designationWiseDocuments_designationId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."designationWiseDocuments"
    ADD CONSTRAINT "designationWiseDocuments_designationId_fkey" FOREIGN KEY ("designationId") REFERENCES public.designations("designationId") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8589 (class 2606 OID 161472)
-- Name: designationWiseDocuments designationWiseDocuments_joiningDocumentMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."designationWiseDocuments"
    ADD CONSTRAINT "designationWiseDocuments_joiningDocumentMasterID_fkey" FOREIGN KEY ("joiningDocumentMasterID") REFERENCES public."joiningDocumentTypes"("joiningDocumentMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8590 (class 2606 OID 161477)
-- Name: designations designations_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.designations
    ADD CONSTRAINT "designations_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8591 (class 2606 OID 161482)
-- Name: discrepancyLetters discrepancyLetters_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."discrepancyLetters"
    ADD CONSTRAINT "discrepancyLetters_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8592 (class 2606 OID 161487)
-- Name: districtMasters districtMasters_stateMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."districtMasters"
    ADD CONSTRAINT "districtMasters_stateMasterID_fkey" FOREIGN KEY ("stateMasterID") REFERENCES public."stateMasters"("stateMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8593 (class 2606 OID 161492)
-- Name: divisions divisions_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.divisions
    ADD CONSTRAINT "divisions_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8594 (class 2606 OID 161497)
-- Name: divisions divisions_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.divisions
    ADD CONSTRAINT "divisions_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8595 (class 2606 OID 161502)
-- Name: divisions divisions_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.divisions
    ADD CONSTRAINT "divisions_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8596 (class 2606 OID 161507)
-- Name: divisions divisions_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.divisions
    ADD CONSTRAINT "divisions_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8597 (class 2606 OID 161512)
-- Name: empLeavePolicies empLeavePolicies_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."empLeavePolicies"
    ADD CONSTRAINT "empLeavePolicies_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8598 (class 2606 OID 161517)
-- Name: empLeavePolicies empLeavePolicies_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."empLeavePolicies"
    ADD CONSTRAINT "empLeavePolicies_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8599 (class 2606 OID 161522)
-- Name: empLetterHeads empLetterHeads_letterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."empLetterHeads"
    ADD CONSTRAINT "empLetterHeads_letterID_fkey" FOREIGN KEY ("letterID") REFERENCES public."letterHeadSetups"("letterID") ON UPDATE CASCADE;


--


-- TOC entry 8600 (class 2606 OID 161527)
-- Name: empLetterHeads empLetterHeads_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."empLetterHeads"
    ADD CONSTRAINT "empLetterHeads_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8601 (class 2606 OID 161532)
-- Name: empNCSLDeductions empNCSLDeductions_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."empNCSLDeductions"
    ADD CONSTRAINT "empNCSLDeductions_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8602 (class 2606 OID 161537)
-- Name: empNCSLDeductions empNCSLDeductions_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."empNCSLDeductions"
    ADD CONSTRAINT "empNCSLDeductions_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8603 (class 2606 OID 161542)
-- Name: empNCSLDeductions empNCSLDeductions_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."empNCSLDeductions"
    ADD CONSTRAINT "empNCSLDeductions_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8604 (class 2606 OID 161547)
-- Name: employeeAccidents employeeAccidents_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeAccidents"
    ADD CONSTRAINT "employeeAccidents_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8605 (class 2606 OID 161552)
-- Name: employeeAttendanceBonusPolicies employeeAttendanceBonusPolicies_attendanceBonusPolicyId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeAttendanceBonusPolicies"
    ADD CONSTRAINT "employeeAttendanceBonusPolicies_attendanceBonusPolicyId_fkey" FOREIGN KEY ("attendanceBonusPolicyId") REFERENCES public."attendanceBonusPolicies"("attendanceBonusPolicyId") ON UPDATE CASCADE;


--


-- TOC entry 8606 (class 2606 OID 161557)
-- Name: employeeAttendanceBonusPolicies employeeAttendanceBonusPolicies_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeAttendanceBonusPolicies"
    ADD CONSTRAINT "employeeAttendanceBonusPolicies_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8607 (class 2606 OID 161562)
-- Name: employeeAttendanceBonusPolicies employeeAttendanceBonusPolicies_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeAttendanceBonusPolicies"
    ADD CONSTRAINT "employeeAttendanceBonusPolicies_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8608 (class 2606 OID 161567)
-- Name: employeeAttendanceBonusPolicies employeeAttendanceBonusPolicies_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeAttendanceBonusPolicies"
    ADD CONSTRAINT "employeeAttendanceBonusPolicies_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8609 (class 2606 OID 161572)
-- Name: employeeAttendanceBonusPolicies employeeAttendanceBonusPolicies_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeAttendanceBonusPolicies"
    ADD CONSTRAINT "employeeAttendanceBonusPolicies_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8610 (class 2606 OID 161577)
-- Name: employeeAttendancePolicies employeeAttendancePolicies_attendancePolicyID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeAttendancePolicies"
    ADD CONSTRAINT "employeeAttendancePolicies_attendancePolicyID_fkey" FOREIGN KEY ("attendancePolicyID") REFERENCES public."attendancePolicies"("attendancePolicyID") ON UPDATE CASCADE;


--


-- TOC entry 8611 (class 2606 OID 161582)
-- Name: employeeAttendancePolicies employeeAttendancePolicies_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeAttendancePolicies"
    ADD CONSTRAINT "employeeAttendancePolicies_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8612 (class 2606 OID 161587)
-- Name: employeeAttendancePolicies employeeAttendancePolicies_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeAttendancePolicies"
    ADD CONSTRAINT "employeeAttendancePolicies_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8613 (class 2606 OID 161592)
-- Name: employeeAttendancePolicies employeeAttendancePolicies_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeAttendancePolicies"
    ADD CONSTRAINT "employeeAttendancePolicies_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8620 (class 2606 OID 161597)
-- Name: employeeBonusPolicies employeeBonusPolicies_bonusPolicyId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeBonusPolicies"
    ADD CONSTRAINT "employeeBonusPolicies_bonusPolicyId_fkey" FOREIGN KEY ("bonusPolicyId") REFERENCES public."bonusPolicies"("bonusPolicyId") ON UPDATE CASCADE;


--


-- TOC entry 8621 (class 2606 OID 161602)
-- Name: employeeBonusPolicies employeeBonusPolicies_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeBonusPolicies"
    ADD CONSTRAINT "employeeBonusPolicies_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8622 (class 2606 OID 161607)
-- Name: employeeBonusPolicies employeeBonusPolicies_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeBonusPolicies"
    ADD CONSTRAINT "employeeBonusPolicies_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8623 (class 2606 OID 161612)
-- Name: employeeBonusPolicies employeeBonusPolicies_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeBonusPolicies"
    ADD CONSTRAINT "employeeBonusPolicies_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8624 (class 2606 OID 161617)
-- Name: employeeBonusPolicies employeeBonusPolicies_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeBonusPolicies"
    ADD CONSTRAINT "employeeBonusPolicies_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8614 (class 2606 OID 161622)
-- Name: employeeBonus employeeBonus_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeBonus"
    ADD CONSTRAINT "employeeBonus_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8615 (class 2606 OID 161627)
-- Name: employeeBonus employeeBonus_employeePaymentId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeBonus"
    ADD CONSTRAINT "employeeBonus_employeePaymentId_fkey" FOREIGN KEY ("employeePaymentId") REFERENCES public."employeePayments"("employeePaymentId") ON UPDATE CASCADE;


--


-- TOC entry 8616 (class 2606 OID 161632)
-- Name: employeeBonus employeeBonus_payReferenceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeBonus"
    ADD CONSTRAINT "employeeBonus_payReferenceId_fkey" FOREIGN KEY ("payReferenceId") REFERENCES public."hrSalaryTrasactions"("userSalaryTranID") ON UPDATE CASCADE;


--


-- TOC entry 8617 (class 2606 OID 161637)
-- Name: employeeBonus employeeBonus_referenceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeBonus"
    ADD CONSTRAINT "employeeBonus_referenceId_fkey" FOREIGN KEY ("referenceId") REFERENCES public."hrSalaryTrasactions"("userSalaryTranID") ON UPDATE CASCADE;


--


-- TOC entry 8618 (class 2606 OID 161642)
-- Name: employeeBonus employeeBonus_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeBonus"
    ADD CONSTRAINT "employeeBonus_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8619 (class 2606 OID 161647)
-- Name: employeeBonus employeeBonus_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeBonus"
    ADD CONSTRAINT "employeeBonus_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8625 (class 2606 OID 161652)
-- Name: employeeBranches employeeBranches_branchID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeBranches"
    ADD CONSTRAINT "employeeBranches_branchID_fkey" FOREIGN KEY ("branchID") REFERENCES public."branchMasters"("branchMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8626 (class 2606 OID 161657)
-- Name: employeeBranches employeeBranches_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeBranches"
    ADD CONSTRAINT "employeeBranches_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8627 (class 2606 OID 161662)
-- Name: employeeBranches employeeBranches_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeBranches"
    ADD CONSTRAINT "employeeBranches_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8628 (class 2606 OID 161667)
-- Name: employeeBranches employeeBranches_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeBranches"
    ADD CONSTRAINT "employeeBranches_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8629 (class 2606 OID 161672)
-- Name: employeeDeclarations employeeDeclarations_tdsSubSectionID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeDeclarations"
    ADD CONSTRAINT "employeeDeclarations_tdsSubSectionID_fkey" FOREIGN KEY ("tdsSubSectionID") REFERENCES public."tdsSubSections"("tdsSubSectionID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8630 (class 2606 OID 161677)
-- Name: employeeDeclarations employeeDeclarations_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeDeclarations"
    ADD CONSTRAINT "employeeDeclarations_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8631 (class 2606 OID 161682)
-- Name: employeeDepartments employeeDepartments_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeDepartments"
    ADD CONSTRAINT "employeeDepartments_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8632 (class 2606 OID 161687)
-- Name: employeeDepartments employeeDepartments_departmentID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeDepartments"
    ADD CONSTRAINT "employeeDepartments_departmentID_fkey" FOREIGN KEY ("departmentID") REFERENCES public.departments("departmentId") ON UPDATE CASCADE;


--


-- TOC entry 8633 (class 2606 OID 161692)
-- Name: employeeDepartments employeeDepartments_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeDepartments"
    ADD CONSTRAINT "employeeDepartments_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8634 (class 2606 OID 161697)
-- Name: employeeDepartments employeeDepartments_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeDepartments"
    ADD CONSTRAINT "employeeDepartments_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8635 (class 2606 OID 161702)
-- Name: employeeDesignations employeeDesignations_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeDesignations"
    ADD CONSTRAINT "employeeDesignations_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8636 (class 2606 OID 161707)
-- Name: employeeDesignations employeeDesignations_designationID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeDesignations"
    ADD CONSTRAINT "employeeDesignations_designationID_fkey" FOREIGN KEY ("designationID") REFERENCES public.designations("designationId") ON UPDATE CASCADE;


--


-- TOC entry 8637 (class 2606 OID 161712)
-- Name: employeeDesignations employeeDesignations_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeDesignations"
    ADD CONSTRAINT "employeeDesignations_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8638 (class 2606 OID 161717)
-- Name: employeeDesignations employeeDesignations_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeDesignations"
    ADD CONSTRAINT "employeeDesignations_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8639 (class 2606 OID 161722)
-- Name: employeeDigitalSignatures employeeDigitalSignatures_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeDigitalSignatures"
    ADD CONSTRAINT "employeeDigitalSignatures_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8640 (class 2606 OID 161727)
-- Name: employeeDiscrepancyLetters employeeDiscrepancyLetters_discrepancyLetterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeDiscrepancyLetters"
    ADD CONSTRAINT "employeeDiscrepancyLetters_discrepancyLetterID_fkey" FOREIGN KEY ("discrepancyLetterID") REFERENCES public."discrepancyLetters"("discrepancyLetterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8641 (class 2606 OID 161732)
-- Name: employeeDiscrepancyLetters employeeDiscrepancyLetters_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeDiscrepancyLetters"
    ADD CONSTRAINT "employeeDiscrepancyLetters_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8642 (class 2606 OID 161737)
-- Name: employeeDivisions employeeDivisions_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeDivisions"
    ADD CONSTRAINT "employeeDivisions_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8643 (class 2606 OID 161742)
-- Name: employeeDivisions employeeDivisions_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeDivisions"
    ADD CONSTRAINT "employeeDivisions_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8644 (class 2606 OID 161747)
-- Name: employeeDivisions employeeDivisions_divisionId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeDivisions"
    ADD CONSTRAINT "employeeDivisions_divisionId_fkey" FOREIGN KEY ("divisionId") REFERENCES public.divisions(id) ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8645 (class 2606 OID 161752)
-- Name: employeeDivisions employeeDivisions_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeDivisions"
    ADD CONSTRAINT "employeeDivisions_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8646 (class 2606 OID 161757)
-- Name: employeeDivisions employeeDivisions_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeDivisions"
    ADD CONSTRAINT "employeeDivisions_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8647 (class 2606 OID 161762)
-- Name: employeeEmployeements employeeEmployeements_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeEmployeements"
    ADD CONSTRAINT "employeeEmployeements_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8648 (class 2606 OID 161767)
-- Name: employeeFoodAllowancePolicies employeeFoodAllowancePolicies_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeFoodAllowancePolicies"
    ADD CONSTRAINT "employeeFoodAllowancePolicies_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8649 (class 2606 OID 161772)
-- Name: employeeFoodAllowancePolicies employeeFoodAllowancePolicies_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeFoodAllowancePolicies"
    ADD CONSTRAINT "employeeFoodAllowancePolicies_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8650 (class 2606 OID 161777)
-- Name: employeeFoodAllowancePolicies employeeFoodAllowancePolicies_foodAllowancePolicyId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeFoodAllowancePolicies"
    ADD CONSTRAINT "employeeFoodAllowancePolicies_foodAllowancePolicyId_fkey" FOREIGN KEY ("foodAllowancePolicyId") REFERENCES public."foodAllowancePolicies"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8651 (class 2606 OID 161782)
-- Name: employeeFoodAllowancePolicies employeeFoodAllowancePolicies_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeFoodAllowancePolicies"
    ADD CONSTRAINT "employeeFoodAllowancePolicies_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8652 (class 2606 OID 161787)
-- Name: employeeFoodAllowancePolicies employeeFoodAllowancePolicies_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeFoodAllowancePolicies"
    ADD CONSTRAINT "employeeFoodAllowancePolicies_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8653 (class 2606 OID 161792)
-- Name: employeeGatepassCheckInOuts employeeGatepassCheckInOuts_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGatepassCheckInOuts"
    ADD CONSTRAINT "employeeGatepassCheckInOuts_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8654 (class 2606 OID 161797)
-- Name: employeeGatepassCheckInOuts employeeGatepassCheckInOuts_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGatepassCheckInOuts"
    ADD CONSTRAINT "employeeGatepassCheckInOuts_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8655 (class 2606 OID 161802)
-- Name: employeeGatepassCheckInOuts employeeGatepassCheckInOuts_employeeGatepassId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGatepassCheckInOuts"
    ADD CONSTRAINT "employeeGatepassCheckInOuts_employeeGatepassId_fkey" FOREIGN KEY ("employeeGatepassId") REFERENCES public."employeeGatepasses"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8656 (class 2606 OID 161807)
-- Name: employeeGatepassCheckInOuts employeeGatepassCheckInOuts_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGatepassCheckInOuts"
    ADD CONSTRAINT "employeeGatepassCheckInOuts_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8657 (class 2606 OID 161812)
-- Name: employeeGatepasses employeeGatepasses_companyMasterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGatepasses"
    ADD CONSTRAINT "employeeGatepasses_companyMasterId_fkey" FOREIGN KEY ("companyMasterId") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8658 (class 2606 OID 161817)
-- Name: employeeGatepasses employeeGatepasses_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGatepasses"
    ADD CONSTRAINT "employeeGatepasses_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8659 (class 2606 OID 161822)
-- Name: employeeGatepasses employeeGatepasses_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGatepasses"
    ADD CONSTRAINT "employeeGatepasses_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8660 (class 2606 OID 161827)
-- Name: employeeGatepasses employeeGatepasses_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGatepasses"
    ADD CONSTRAINT "employeeGatepasses_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8661 (class 2606 OID 161832)
-- Name: employeeGatepasses employeeGatepasses_userMasterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGatepasses"
    ADD CONSTRAINT "employeeGatepasses_userMasterId_fkey" FOREIGN KEY ("userMasterId") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8662 (class 2606 OID 161837)
-- Name: employeeGoalReviewFeedbacks employeeGoalReviewFeedbacks_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoalReviewFeedbacks"
    ADD CONSTRAINT "employeeGoalReviewFeedbacks_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8663 (class 2606 OID 161842)
-- Name: employeeGoalReviewFeedbacks employeeGoalReviewFeedbacks_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoalReviewFeedbacks"
    ADD CONSTRAINT "employeeGoalReviewFeedbacks_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8664 (class 2606 OID 161847)
-- Name: employeeGoalReviewFeedbacks employeeGoalReviewFeedbacks_employeeGoalReviewId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoalReviewFeedbacks"
    ADD CONSTRAINT "employeeGoalReviewFeedbacks_employeeGoalReviewId_fkey" FOREIGN KEY ("employeeGoalReviewId") REFERENCES public."employeeGoalReviews"(id) ON UPDATE CASCADE;


--


-- TOC entry 8665 (class 2606 OID 161852)
-- Name: employeeGoalReviewFeedbacks employeeGoalReviewFeedbacks_kpiMasterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoalReviewFeedbacks"
    ADD CONSTRAINT "employeeGoalReviewFeedbacks_kpiMasterId_fkey" FOREIGN KEY ("kpiMasterId") REFERENCES public."kpiMasters"(id) ON UPDATE CASCADE;


--


-- TOC entry 8666 (class 2606 OID 161857)
-- Name: employeeGoalReviewFeedbacks employeeGoalReviewFeedbacks_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoalReviewFeedbacks"
    ADD CONSTRAINT "employeeGoalReviewFeedbacks_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8667 (class 2606 OID 161862)
-- Name: employeeGoalReviewers employeeGoalReviewers_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoalReviewers"
    ADD CONSTRAINT "employeeGoalReviewers_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8668 (class 2606 OID 161867)
-- Name: employeeGoalReviewers employeeGoalReviewers_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoalReviewers"
    ADD CONSTRAINT "employeeGoalReviewers_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8669 (class 2606 OID 161872)
-- Name: employeeGoalReviewers employeeGoalReviewers_employeeGoalId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoalReviewers"
    ADD CONSTRAINT "employeeGoalReviewers_employeeGoalId_fkey" FOREIGN KEY ("employeeGoalId") REFERENCES public."employeeGoals"(id) ON UPDATE CASCADE;


--


-- TOC entry 8670 (class 2606 OID 161877)
-- Name: employeeGoalReviewers employeeGoalReviewers_reviewerId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoalReviewers"
    ADD CONSTRAINT "employeeGoalReviewers_reviewerId_fkey" FOREIGN KEY ("reviewerId") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8671 (class 2606 OID 161882)
-- Name: employeeGoalReviewers employeeGoalReviewers_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoalReviewers"
    ADD CONSTRAINT "employeeGoalReviewers_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8672 (class 2606 OID 161887)
-- Name: employeeGoalReviews employeeGoalReviews_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoalReviews"
    ADD CONSTRAINT "employeeGoalReviews_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8673 (class 2606 OID 161892)
-- Name: employeeGoalReviews employeeGoalReviews_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoalReviews"
    ADD CONSTRAINT "employeeGoalReviews_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8674 (class 2606 OID 161897)
-- Name: employeeGoalReviews employeeGoalReviews_employeeGoalId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoalReviews"
    ADD CONSTRAINT "employeeGoalReviews_employeeGoalId_fkey" FOREIGN KEY ("employeeGoalId") REFERENCES public."employeeGoals"(id) ON UPDATE CASCADE;


--


-- TOC entry 8675 (class 2606 OID 161902)
-- Name: employeeGoalReviews employeeGoalReviews_reviewerId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoalReviews"
    ADD CONSTRAINT "employeeGoalReviews_reviewerId_fkey" FOREIGN KEY ("reviewerId") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8676 (class 2606 OID 161907)
-- Name: employeeGoalReviews employeeGoalReviews_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoalReviews"
    ADD CONSTRAINT "employeeGoalReviews_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8677 (class 2606 OID 161912)
-- Name: employeeGoalUpdates employeeGoalUpdates_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoalUpdates"
    ADD CONSTRAINT "employeeGoalUpdates_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8678 (class 2606 OID 161917)
-- Name: employeeGoalUpdates employeeGoalUpdates_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoalUpdates"
    ADD CONSTRAINT "employeeGoalUpdates_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8679 (class 2606 OID 161922)
-- Name: employeeGoalUpdates employeeGoalUpdates_employeeGoalId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoalUpdates"
    ADD CONSTRAINT "employeeGoalUpdates_employeeGoalId_fkey" FOREIGN KEY ("employeeGoalId") REFERENCES public."employeeGoals"(id) ON UPDATE CASCADE;


--


-- TOC entry 8680 (class 2606 OID 161927)
-- Name: employeeGoalUpdates employeeGoalUpdates_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoalUpdates"
    ADD CONSTRAINT "employeeGoalUpdates_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8681 (class 2606 OID 161932)
-- Name: employeeGoals employeeGoals_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoals"
    ADD CONSTRAINT "employeeGoals_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8682 (class 2606 OID 161937)
-- Name: employeeGoals employeeGoals_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoals"
    ADD CONSTRAINT "employeeGoals_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8683 (class 2606 OID 161942)
-- Name: employeeGoals employeeGoals_goalMasterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoals"
    ADD CONSTRAINT "employeeGoals_goalMasterId_fkey" FOREIGN KEY ("goalMasterId") REFERENCES public."goalMasters"(id) ON UPDATE CASCADE;


--


-- TOC entry 8684 (class 2606 OID 161947)
-- Name: employeeGoals employeeGoals_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoals"
    ADD CONSTRAINT "employeeGoals_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8685 (class 2606 OID 161952)
-- Name: employeeGoals employeeGoals_userMasterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeGoals"
    ADD CONSTRAINT "employeeGoals_userMasterId_fkey" FOREIGN KEY ("userMasterId") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8686 (class 2606 OID 161957)
-- Name: employeeHolidayPolicies employeeHolidayPolicies_holidayPolicyID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeHolidayPolicies"
    ADD CONSTRAINT "employeeHolidayPolicies_holidayPolicyID_fkey" FOREIGN KEY ("holidayPolicyID") REFERENCES public."holidayPolicies"("holidayPolicyID") ON UPDATE CASCADE;


--


-- TOC entry 8687 (class 2606 OID 161962)
-- Name: employeeHolidayPolicies employeeHolidayPolicies_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeHolidayPolicies"
    ADD CONSTRAINT "employeeHolidayPolicies_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8693 (class 2606 OID 161967)
-- Name: employeeJoiningDetailsChanges employeeJoiningDetailsChanges_bankMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeJoiningDetailsChanges"
    ADD CONSTRAINT "employeeJoiningDetailsChanges_bankMasterID_fkey" FOREIGN KEY ("bankMasterID") REFERENCES public."bankMasters"("bankMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8694 (class 2606 OID 161972)
-- Name: employeeJoiningDetailsChanges employeeJoiningDetailsChanges_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeJoiningDetailsChanges"
    ADD CONSTRAINT "employeeJoiningDetailsChanges_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8688 (class 2606 OID 161977)
-- Name: employeeJoiningDetails employeeJoiningDetails_bankBranchID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeJoiningDetails"
    ADD CONSTRAINT "employeeJoiningDetails_bankBranchID_fkey" FOREIGN KEY ("bankBranchID") REFERENCES public."bankBranches"("bankBranchID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8689 (class 2606 OID 161982)
-- Name: employeeJoiningDetails employeeJoiningDetails_bankMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeJoiningDetails"
    ADD CONSTRAINT "employeeJoiningDetails_bankMasterID_fkey" FOREIGN KEY ("bankMasterID") REFERENCES public."bankMasters"("bankMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8690 (class 2606 OID 161987)
-- Name: employeeJoiningDetails employeeJoiningDetails_contractorId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeJoiningDetails"
    ADD CONSTRAINT "employeeJoiningDetails_contractorId_fkey" FOREIGN KEY ("contractorId") REFERENCES public.contractors("contractorId") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8691 (class 2606 OID 161992)
-- Name: employeeJoiningDetails employeeJoiningDetails_pfbankMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeJoiningDetails"
    ADD CONSTRAINT "employeeJoiningDetails_pfbankMasterID_fkey" FOREIGN KEY ("pfbankMasterID") REFERENCES public."bankMasters"("bankMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8692 (class 2606 OID 161997)
-- Name: employeeJoiningDetails employeeJoiningDetails_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeJoiningDetails"
    ADD CONSTRAINT "employeeJoiningDetails_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8695 (class 2606 OID 162002)
-- Name: employeeJoiningRequests employeeJoiningRequests_bankMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeJoiningRequests"
    ADD CONSTRAINT "employeeJoiningRequests_bankMasterID_fkey" FOREIGN KEY ("bankMasterID") REFERENCES public."bankMasters"("bankMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8696 (class 2606 OID 162007)
-- Name: employeeJoiningRequests employeeJoiningRequests_branchMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeJoiningRequests"
    ADD CONSTRAINT "employeeJoiningRequests_branchMasterID_fkey" FOREIGN KEY ("branchMasterID") REFERENCES public."branchMasters"("branchMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8697 (class 2606 OID 162012)
-- Name: employeeJoiningRequests employeeJoiningRequests_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeJoiningRequests"
    ADD CONSTRAINT "employeeJoiningRequests_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8698 (class 2606 OID 162017)
-- Name: employeeJoiningRequests employeeJoiningRequests_departmentId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeJoiningRequests"
    ADD CONSTRAINT "employeeJoiningRequests_departmentId_fkey" FOREIGN KEY ("departmentId") REFERENCES public.departments("departmentId") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8699 (class 2606 OID 162022)
-- Name: employeeJoiningRequests employeeJoiningRequests_designationId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeJoiningRequests"
    ADD CONSTRAINT "employeeJoiningRequests_designationId_fkey" FOREIGN KEY ("designationId") REFERENCES public.designations("designationId") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8700 (class 2606 OID 162027)
-- Name: employeeJoiningRequests employeeJoiningRequests_permenetAddressCityID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeJoiningRequests"
    ADD CONSTRAINT "employeeJoiningRequests_permenetAddressCityID_fkey" FOREIGN KEY ("permenetAddressCityID") REFERENCES public."cityMasters"("cityMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8701 (class 2606 OID 162032)
-- Name: employeeJoiningRequests employeeJoiningRequests_presentAddressCityID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeJoiningRequests"
    ADD CONSTRAINT "employeeJoiningRequests_presentAddressCityID_fkey" FOREIGN KEY ("presentAddressCityID") REFERENCES public."cityMasters"("cityMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8702 (class 2606 OID 162037)
-- Name: employeeJoiningRequests employeeJoiningRequests_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeJoiningRequests"
    ADD CONSTRAINT "employeeJoiningRequests_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8703 (class 2606 OID 162042)
-- Name: employeeLateEarlyPolicies employeeLateEarlyPolicies_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeLateEarlyPolicies"
    ADD CONSTRAINT "employeeLateEarlyPolicies_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8704 (class 2606 OID 162047)
-- Name: employeeLateEarlyPolicies employeeLateEarlyPolicies_lateEarlyPolicyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeLateEarlyPolicies"
    ADD CONSTRAINT "employeeLateEarlyPolicies_lateEarlyPolicyMasterID_fkey" FOREIGN KEY ("lateEarlyPolicyMasterID") REFERENCES public."lateEarlyPolicies"("lateEarlyPolicyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8705 (class 2606 OID 162052)
-- Name: employeeLateEarlyPolicies employeeLateEarlyPolicies_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeLateEarlyPolicies"
    ADD CONSTRAINT "employeeLateEarlyPolicies_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8706 (class 2606 OID 162057)
-- Name: employeeLateEarlyPolicies employeeLateEarlyPolicies_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeLateEarlyPolicies"
    ADD CONSTRAINT "employeeLateEarlyPolicies_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8707 (class 2606 OID 162062)
-- Name: employeeLeavePolicies employeeLeavePolicies_companyMasterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeLeavePolicies"
    ADD CONSTRAINT "employeeLeavePolicies_companyMasterId_fkey" FOREIGN KEY ("companyMasterId") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8708 (class 2606 OID 162067)
-- Name: employeeLeavePolicies employeeLeavePolicies_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeLeavePolicies"
    ADD CONSTRAINT "employeeLeavePolicies_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8709 (class 2606 OID 162072)
-- Name: employeeLeavePolicies employeeLeavePolicies_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeLeavePolicies"
    ADD CONSTRAINT "employeeLeavePolicies_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8710 (class 2606 OID 162077)
-- Name: employeeLeavePolicies employeeLeavePolicies_leaveId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeLeavePolicies"
    ADD CONSTRAINT "employeeLeavePolicies_leaveId_fkey" FOREIGN KEY ("leaveId") REFERENCES public."hrLeaveMasters"("LeaveID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8711 (class 2606 OID 162082)
-- Name: employeeLeavePolicies employeeLeavePolicies_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeLeavePolicies"
    ADD CONSTRAINT "employeeLeavePolicies_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8712 (class 2606 OID 162087)
-- Name: employeeNdas employeeNdas_Ndacategoryid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeNdas"
    ADD CONSTRAINT "employeeNdas_Ndacategoryid_fkey" FOREIGN KEY ("Ndacategoryid") REFERENCES public."Ndacategories"("Ndacategoryid") ON UPDATE CASCADE;


--


-- TOC entry 8713 (class 2606 OID 162092)
-- Name: employeeNdas employeeNdas_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeNdas"
    ADD CONSTRAINT "employeeNdas_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8714 (class 2606 OID 162097)
-- Name: employeeNdas employeeNdas_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeNdas"
    ADD CONSTRAINT "employeeNdas_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8715 (class 2606 OID 162102)
-- Name: employeePayments employeePayments_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeePayments"
    ADD CONSTRAINT "employeePayments_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8716 (class 2606 OID 162107)
-- Name: employeePayments employeePayments_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeePayments"
    ADD CONSTRAINT "employeePayments_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8717 (class 2606 OID 162112)
-- Name: employeePenalties employeePenalties_RefrenceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeePenalties"
    ADD CONSTRAINT "employeePenalties_RefrenceId_fkey" FOREIGN KEY ("RefrenceId") REFERENCES public."hrSalaryTrasactions"("userSalaryTranID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8718 (class 2606 OID 162117)
-- Name: employeePenalties employeePenalties_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeePenalties"
    ADD CONSTRAINT "employeePenalties_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8719 (class 2606 OID 162122)
-- Name: employeePenalties employeePenalties_penaltyID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeePenalties"
    ADD CONSTRAINT "employeePenalties_penaltyID_fkey" FOREIGN KEY ("penaltyID") REFERENCES public.penalties("penaltyID") ON UPDATE CASCADE;


--


-- TOC entry 8720 (class 2606 OID 162127)
-- Name: employeePenalties employeePenalties_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeePenalties"
    ADD CONSTRAINT "employeePenalties_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8721 (class 2606 OID 162132)
-- Name: employeePerformanceReviews employeePerformanceReviews_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeePerformanceReviews"
    ADD CONSTRAINT "employeePerformanceReviews_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8722 (class 2606 OID 162137)
-- Name: employeePerformanceReviews employeePerformanceReviews_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeePerformanceReviews"
    ADD CONSTRAINT "employeePerformanceReviews_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8723 (class 2606 OID 162142)
-- Name: employeePerformanceReviews employeePerformanceReviews_performanceReviewId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeePerformanceReviews"
    ADD CONSTRAINT "employeePerformanceReviews_performanceReviewId_fkey" FOREIGN KEY ("performanceReviewId") REFERENCES public."performanceReviews"(id) ON UPDATE CASCADE;


--


-- TOC entry 8724 (class 2606 OID 162147)
-- Name: employeePerformanceReviews employeePerformanceReviews_revieweeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeePerformanceReviews"
    ADD CONSTRAINT "employeePerformanceReviews_revieweeId_fkey" FOREIGN KEY ("revieweeId") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8725 (class 2606 OID 162152)
-- Name: employeePerformanceReviews employeePerformanceReviews_reviewerId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeePerformanceReviews"
    ADD CONSTRAINT "employeePerformanceReviews_reviewerId_fkey" FOREIGN KEY ("reviewerId") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8726 (class 2606 OID 162157)
-- Name: employeePerformanceReviews employeePerformanceReviews_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeePerformanceReviews"
    ADD CONSTRAINT "employeePerformanceReviews_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8727 (class 2606 OID 162162)
-- Name: employeeProjects employeeProjects_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeProjects"
    ADD CONSTRAINT "employeeProjects_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8728 (class 2606 OID 162167)
-- Name: employeeProjects employeeProjects_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeProjects"
    ADD CONSTRAINT "employeeProjects_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8729 (class 2606 OID 162172)
-- Name: employeeProjects employeeProjects_projectID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeProjects"
    ADD CONSTRAINT "employeeProjects_projectID_fkey" FOREIGN KEY ("projectID") REFERENCES public.projects("projectID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8730 (class 2606 OID 162177)
-- Name: employeeProjects employeeProjects_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeProjects"
    ADD CONSTRAINT "employeeProjects_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8731 (class 2606 OID 162182)
-- Name: employeeProjects employeeProjects_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeProjects"
    ADD CONSTRAINT "employeeProjects_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8732 (class 2606 OID 162187)
-- Name: employeeRentedResidences employeeRentedResidences_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeRentedResidences"
    ADD CONSTRAINT "employeeRentedResidences_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8733 (class 2606 OID 162192)
-- Name: employeeRepayments employeeRepayments_advancePaymentID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeRepayments"
    ADD CONSTRAINT "employeeRepayments_advancePaymentID_fkey" FOREIGN KEY ("advancePaymentID") REFERENCES public."advancePayments"("advancePaymentID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8734 (class 2606 OID 162197)
-- Name: employeeRepayments employeeRepayments_employeePenaltyID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeRepayments"
    ADD CONSTRAINT "employeeRepayments_employeePenaltyID_fkey" FOREIGN KEY ("employeePenaltyID") REFERENCES public."employeePenalties"("employeePenaltyID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8735 (class 2606 OID 162202)
-- Name: employeeReportTos employeeReportTos_reportToID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeReportTos"
    ADD CONSTRAINT "employeeReportTos_reportToID_fkey" FOREIGN KEY ("reportToID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8736 (class 2606 OID 162207)
-- Name: employeeReportTos employeeReportTos_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeReportTos"
    ADD CONSTRAINT "employeeReportTos_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8737 (class 2606 OID 162212)
-- Name: employeeSalaryPolicies employeeSalaryPolicies_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeSalaryPolicies"
    ADD CONSTRAINT "employeeSalaryPolicies_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8738 (class 2606 OID 162217)
-- Name: employeeSalaryPolicies employeeSalaryPolicies_salaryPolicyID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeSalaryPolicies"
    ADD CONSTRAINT "employeeSalaryPolicies_salaryPolicyID_fkey" FOREIGN KEY ("salaryPolicyID") REFERENCES public."salaryPolicies"("salaryPolicyID") ON UPDATE CASCADE;


--


-- TOC entry 8739 (class 2606 OID 162222)
-- Name: employeeSalaryPolicies employeeSalaryPolicies_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeSalaryPolicies"
    ADD CONSTRAINT "employeeSalaryPolicies_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8740 (class 2606 OID 162227)
-- Name: employeeSalaryPolicies employeeSalaryPolicies_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeSalaryPolicies"
    ADD CONSTRAINT "employeeSalaryPolicies_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8741 (class 2606 OID 162232)
-- Name: employeeShifts employeeShifts_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeShifts"
    ADD CONSTRAINT "employeeShifts_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8742 (class 2606 OID 162237)
-- Name: employeeShifts employeeShifts_shiftID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeShifts"
    ADD CONSTRAINT "employeeShifts_shiftID_fkey" FOREIGN KEY ("shiftID") REFERENCES public.shifts("shiftID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8743 (class 2606 OID 162242)
-- Name: employeeShifts employeeShifts_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeShifts"
    ADD CONSTRAINT "employeeShifts_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8744 (class 2606 OID 162247)
-- Name: employeeShifts employeeShifts_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeShifts"
    ADD CONSTRAINT "employeeShifts_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8745 (class 2606 OID 162252)
-- Name: employeeShortLeavePolicies employeeShortLeavePolicies_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeShortLeavePolicies"
    ADD CONSTRAINT "employeeShortLeavePolicies_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8746 (class 2606 OID 162257)
-- Name: employeeShortLeavePolicies employeeShortLeavePolicies_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeShortLeavePolicies"
    ADD CONSTRAINT "employeeShortLeavePolicies_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8747 (class 2606 OID 162262)
-- Name: employeeShortLeavePolicies employeeShortLeavePolicies_shortLeavePolicyID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeShortLeavePolicies"
    ADD CONSTRAINT "employeeShortLeavePolicies_shortLeavePolicyID_fkey" FOREIGN KEY ("shortLeavePolicyID") REFERENCES public."shortLeaves"(id) ON UPDATE CASCADE;


--


-- TOC entry 8748 (class 2606 OID 162267)
-- Name: employeeShortLeavePolicies employeeShortLeavePolicies_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeShortLeavePolicies"
    ADD CONSTRAINT "employeeShortLeavePolicies_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8749 (class 2606 OID 162272)
-- Name: employeeShortLeavePolicies employeeShortLeavePolicies_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeShortLeavePolicies"
    ADD CONSTRAINT "employeeShortLeavePolicies_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8750 (class 2606 OID 162277)
-- Name: employeeSkillCategories employeeSkillCategories_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeSkillCategories"
    ADD CONSTRAINT "employeeSkillCategories_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8751 (class 2606 OID 162282)
-- Name: employeeSkillCategories employeeSkillCategories_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeSkillCategories"
    ADD CONSTRAINT "employeeSkillCategories_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8752 (class 2606 OID 162287)
-- Name: employeeSkillCategories employeeSkillCategories_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeSkillCategories"
    ADD CONSTRAINT "employeeSkillCategories_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8753 (class 2606 OID 162292)
-- Name: employeeSkillCategories employeeSkillCategories_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeSkillCategories"
    ADD CONSTRAINT "employeeSkillCategories_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8754 (class 2606 OID 162297)
-- Name: employeeTaxRegimes employeeTaxRegimes_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeTaxRegimes"
    ADD CONSTRAINT "employeeTaxRegimes_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8755 (class 2606 OID 162302)
-- Name: employeeWeekOffs employeeWeekOffs_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeWeekOffs"
    ADD CONSTRAINT "employeeWeekOffs_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8756 (class 2606 OID 162307)
-- Name: employeeWeekOffs employeeWeekOffs_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeWeekOffs"
    ADD CONSTRAINT "employeeWeekOffs_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8757 (class 2606 OID 162312)
-- Name: employeeWeekOffs employeeWeekOffs_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeWeekOffs"
    ADD CONSTRAINT "employeeWeekOffs_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8758 (class 2606 OID 162317)
-- Name: employeeWeekOffs employeeWeekOffs_weekOffPolicyID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeWeekOffs"
    ADD CONSTRAINT "employeeWeekOffs_weekOffPolicyID_fkey" FOREIGN KEY ("weekOffPolicyID") REFERENCES public."weekOffPolicies"("weekOffPolicyID") ON UPDATE CASCADE;


--


-- TOC entry 8759 (class 2606 OID 162322)
-- Name: employeeWorkingAreas employeeWorkingAreas_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeWorkingAreas"
    ADD CONSTRAINT "employeeWorkingAreas_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8760 (class 2606 OID 162327)
-- Name: employeeWorkingAreas employeeWorkingAreas_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeWorkingAreas"
    ADD CONSTRAINT "employeeWorkingAreas_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8761 (class 2606 OID 162332)
-- Name: employeeWorkingAreas employeeWorkingAreas_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeWorkingAreas"
    ADD CONSTRAINT "employeeWorkingAreas_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8762 (class 2606 OID 162337)
-- Name: employeeWorkingAreas employeeWorkingAreas_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeWorkingAreas"
    ADD CONSTRAINT "employeeWorkingAreas_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8763 (class 2606 OID 162342)
-- Name: employeeWorkingAreas employeeWorkingAreas_workingAreaId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeWorkingAreas"
    ADD CONSTRAINT "employeeWorkingAreas_workingAreaId_fkey" FOREIGN KEY ("workingAreaId") REFERENCES public."workingAreas"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8764 (class 2606 OID 162347)
-- Name: employeeWorkingLocations employeeWorkingLocations_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeWorkingLocations"
    ADD CONSTRAINT "employeeWorkingLocations_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8765 (class 2606 OID 162352)
-- Name: employeeWorkingLocations employeeWorkingLocations_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeWorkingLocations"
    ADD CONSTRAINT "employeeWorkingLocations_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8766 (class 2606 OID 162357)
-- Name: employeeWorkingLocations employeeWorkingLocations_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."employeeWorkingLocations"
    ADD CONSTRAINT "employeeWorkingLocations_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8767 (class 2606 OID 162362)
-- Name: employeeincentives employeeincentives_IncentivetypeID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.employeeincentives
    ADD CONSTRAINT "employeeincentives_IncentivetypeID_fkey" FOREIGN KEY ("IncentivetypeID") REFERENCES public.incentivetypes("IncentivetypeID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8768 (class 2606 OID 162367)
-- Name: employeeincentives employeeincentives_ReferenceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.employeeincentives
    ADD CONSTRAINT "employeeincentives_ReferenceId_fkey" FOREIGN KEY ("ReferenceId") REFERENCES public."hrSalaryTrasactions"("userSalaryTranID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8769 (class 2606 OID 162372)
-- Name: employeeincentives employeeincentives_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.employeeincentives
    ADD CONSTRAINT "employeeincentives_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8770 (class 2606 OID 162377)
-- Name: employeements employeements_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.employeements
    ADD CONSTRAINT "employeements_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8771 (class 2606 OID 162382)
-- Name: erpAcountMasters erpAcountMasters_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."erpAcountMasters"
    ADD CONSTRAINT "erpAcountMasters_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8772 (class 2606 OID 162387)
-- Name: erpAcountMasters erpAcountMasters_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."erpAcountMasters"
    ADD CONSTRAINT "erpAcountMasters_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8773 (class 2606 OID 162392)
-- Name: erpIntegrations erpIntegrations_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."erpIntegrations"
    ADD CONSTRAINT "erpIntegrations_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8774 (class 2606 OID 162397)
-- Name: esicFamilyDetails esicFamilyDetails_employeeJoiningRequestID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."esicFamilyDetails"
    ADD CONSTRAINT "esicFamilyDetails_employeeJoiningRequestID_fkey" FOREIGN KEY ("employeeJoiningRequestID") REFERENCES public."employeeJoiningRequests"("employeeJoiningRequestID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8775 (class 2606 OID 162402)
-- Name: executionStatuses executionStatuses_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."executionStatuses"
    ADD CONSTRAINT "executionStatuses_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8776 (class 2606 OID 162407)
-- Name: executionStatuses executionStatuses_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."executionStatuses"
    ADD CONSTRAINT "executionStatuses_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8777 (class 2606 OID 162412)
-- Name: expenseAuthorizationDeletes expenseAuthorizationDeletes_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."expenseAuthorizationDeletes"
    ADD CONSTRAINT "expenseAuthorizationDeletes_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8778 (class 2606 OID 162417)
-- Name: expenseAuthorizations expenseAuthorizations_ReferenceID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."expenseAuthorizations"
    ADD CONSTRAINT "expenseAuthorizations_ReferenceID_fkey" FOREIGN KEY ("ReferenceID") REFERENCES public."userExpenseTransactions"("userExpenseTransactionID") ON UPDATE CASCADE;


--


-- TOC entry 8779 (class 2606 OID 162422)
-- Name: expenseAuthorizations expenseAuthorizations_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."expenseAuthorizations"
    ADD CONSTRAINT "expenseAuthorizations_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8780 (class 2606 OID 162427)
-- Name: expenseAuthorizations expenseAuthorizations_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."expenseAuthorizations"
    ADD CONSTRAINT "expenseAuthorizations_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8781 (class 2606 OID 162432)
-- Name: expenseCategories expenseCategories_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."expenseCategories"
    ADD CONSTRAINT "expenseCategories_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8782 (class 2606 OID 162437)
-- Name: expenseHeads expenseHeads_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."expenseHeads"
    ADD CONSTRAINT "expenseHeads_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8783 (class 2606 OID 162442)
-- Name: expenseHeads expenseHeads_expenseCategoryId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."expenseHeads"
    ADD CONSTRAINT "expenseHeads_expenseCategoryId_fkey" FOREIGN KEY ("expenseCategoryId") REFERENCES public."expenseCategories"("expenseCategoryId") ON UPDATE CASCADE;


--


-- TOC entry 8784 (class 2606 OID 162447)
-- Name: expensePayments expensePayments_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."expensePayments"
    ADD CONSTRAINT "expensePayments_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8785 (class 2606 OID 162452)
-- Name: expensePriceRules expensePriceRules_expenseHeadId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."expensePriceRules"
    ADD CONSTRAINT "expensePriceRules_expenseHeadId_fkey" FOREIGN KEY ("expenseHeadId") REFERENCES public."expenseHeads"("expenseHeadId") ON UPDATE CASCADE;


--


-- TOC entry 8786 (class 2606 OID 162457)
-- Name: experienceLetters experienceLetters_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."experienceLetters"
    ADD CONSTRAINT "experienceLetters_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8792 (class 2606 OID 162462)
-- Name: extraDaysAuthorizations extraDaysAuthorizations_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."extraDaysAuthorizations"
    ADD CONSTRAINT "extraDaysAuthorizations_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8793 (class 2606 OID 162467)
-- Name: extraDaysAuthorizations extraDaysAuthorizations_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."extraDaysAuthorizations"
    ADD CONSTRAINT "extraDaysAuthorizations_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8794 (class 2606 OID 162472)
-- Name: extraDaysAuthorizations extraDaysAuthorizations_extraDaysID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."extraDaysAuthorizations"
    ADD CONSTRAINT "extraDaysAuthorizations_extraDaysID_fkey" FOREIGN KEY ("extraDaysID") REFERENCES public."extraDays"("extraDaysID") ON UPDATE CASCADE;


--


-- TOC entry 8795 (class 2606 OID 162477)
-- Name: extraDaysAuthorizations extraDaysAuthorizations_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."extraDaysAuthorizations"
    ADD CONSTRAINT "extraDaysAuthorizations_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8796 (class 2606 OID 162482)
-- Name: extraDaysAuthorizations extraDaysAuthorizations_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."extraDaysAuthorizations"
    ADD CONSTRAINT "extraDaysAuthorizations_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8787 (class 2606 OID 162487)
-- Name: extraDays extraDays_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."extraDays"
    ADD CONSTRAINT "extraDays_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8788 (class 2606 OID 162492)
-- Name: extraDays extraDays_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."extraDays"
    ADD CONSTRAINT "extraDays_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8789 (class 2606 OID 162497)
-- Name: extraDays extraDays_employeeincentiveID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."extraDays"
    ADD CONSTRAINT "extraDays_employeeincentiveID_fkey" FOREIGN KEY ("employeeincentiveID") REFERENCES public.employeeincentives("employeeincentiveID") ON UPDATE CASCADE;


--


-- TOC entry 8790 (class 2606 OID 162502)
-- Name: extraDays extraDays_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."extraDays"
    ADD CONSTRAINT "extraDays_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8791 (class 2606 OID 162507)
-- Name: extraDays extraDays_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."extraDays"
    ADD CONSTRAINT "extraDays_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8797 (class 2606 OID 162512)
-- Name: foodAllowancePolicies foodAllowancePolicies_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."foodAllowancePolicies"
    ADD CONSTRAINT "foodAllowancePolicies_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8798 (class 2606 OID 162517)
-- Name: foodAllowancePolicies foodAllowancePolicies_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."foodAllowancePolicies"
    ADD CONSTRAINT "foodAllowancePolicies_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8799 (class 2606 OID 162522)
-- Name: foodAllowancePolicies foodAllowancePolicies_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."foodAllowancePolicies"
    ADD CONSTRAINT "foodAllowancePolicies_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8800 (class 2606 OID 162527)
-- Name: foodAllowancePolicies foodAllowancePolicies_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."foodAllowancePolicies"
    ADD CONSTRAINT "foodAllowancePolicies_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8801 (class 2606 OID 162532)
-- Name: foodAllowancePolicyDetails foodAllowancePolicyDetails_foodAllowancePolicyId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."foodAllowancePolicyDetails"
    ADD CONSTRAINT "foodAllowancePolicyDetails_foodAllowancePolicyId_fkey" FOREIGN KEY ("foodAllowancePolicyId") REFERENCES public."foodAllowancePolicies"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8802 (class 2606 OID 162537)
-- Name: foodAllowancePolicyDetails foodAllowancePolicyDetails_shiftID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."foodAllowancePolicyDetails"
    ADD CONSTRAINT "foodAllowancePolicyDetails_shiftID_fkey" FOREIGN KEY ("shiftID") REFERENCES public.shifts("shiftID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8803 (class 2606 OID 162542)
-- Name: form16children form16children_Form16ID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.form16children
    ADD CONSTRAINT "form16children_Form16ID_fkey" FOREIGN KEY ("Form16ID") REFERENCES public.form16s("Form16ID") ON UPDATE CASCADE;


--


-- TOC entry 8804 (class 2606 OID 162547)
-- Name: formAuthorizationDetails formAuthorizationDetails_AuthorizationCriteriaID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."formAuthorizationDetails"
    ADD CONSTRAINT "formAuthorizationDetails_AuthorizationCriteriaID_fkey" FOREIGN KEY ("AuthorizationCriteriaID") REFERENCES public."AuthorizationCriteriaMasters"("AuthorizationCriteriaID") ON UPDATE CASCADE;


--


-- TOC entry 8805 (class 2606 OID 162552)
-- Name: formAuthorizationDetails formAuthorizationDetails_FormMasterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."formAuthorizationDetails"
    ADD CONSTRAINT "formAuthorizationDetails_FormMasterId_fkey" FOREIGN KEY ("FormMasterId") REFERENCES public."formMasters"("formMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8806 (class 2606 OID 162557)
-- Name: formAuthorizationDetails formAuthorizationDetails_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."formAuthorizationDetails"
    ADD CONSTRAINT "formAuthorizationDetails_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8807 (class 2606 OID 162562)
-- Name: formMasters formMasters_parentFormMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."formMasters"
    ADD CONSTRAINT "formMasters_parentFormMasterID_fkey" FOREIGN KEY ("parentFormMasterID") REFERENCES public."formMasters"("formMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8808 (class 2606 OID 162567)
-- Name: gatePassAuthorizations gatePassAuthorizations_ReferenceID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."gatePassAuthorizations"
    ADD CONSTRAINT "gatePassAuthorizations_ReferenceID_fkey" FOREIGN KEY ("ReferenceID") REFERENCES public."employeeGatepasses"(id) ON UPDATE CASCADE;


--


-- TOC entry 8809 (class 2606 OID 162572)
-- Name: gatePassAuthorizations gatePassAuthorizations_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."gatePassAuthorizations"
    ADD CONSTRAINT "gatePassAuthorizations_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8810 (class 2606 OID 162577)
-- Name: gatePasses gatePasses_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."gatePasses"
    ADD CONSTRAINT "gatePasses_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8811 (class 2606 OID 162582)
-- Name: gatePasses gatePasses_meetingPlaceID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."gatePasses"
    ADD CONSTRAINT "gatePasses_meetingPlaceID_fkey" FOREIGN KEY ("meetingPlaceID") REFERENCES public."meetingPlaces"("meetingPlaceid") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8812 (class 2606 OID 162587)
-- Name: gatePasses gatePasses_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."gatePasses"
    ADD CONSTRAINT "gatePasses_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8813 (class 2606 OID 162592)
-- Name: goalMasters goalMasters_companyMasterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."goalMasters"
    ADD CONSTRAINT "goalMasters_companyMasterId_fkey" FOREIGN KEY ("companyMasterId") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8814 (class 2606 OID 162597)
-- Name: goalMasters goalMasters_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."goalMasters"
    ADD CONSTRAINT "goalMasters_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8815 (class 2606 OID 162602)
-- Name: goalMasters goalMasters_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."goalMasters"
    ADD CONSTRAINT "goalMasters_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8816 (class 2606 OID 162607)
-- Name: goalMasters goalMasters_goalSettingId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."goalMasters"
    ADD CONSTRAINT "goalMasters_goalSettingId_fkey" FOREIGN KEY ("goalSettingId") REFERENCES public."goalSettings"(id) ON UPDATE CASCADE;


--


-- TOC entry 8817 (class 2606 OID 162612)
-- Name: goalMasters goalMasters_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."goalMasters"
    ADD CONSTRAINT "goalMasters_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8818 (class 2606 OID 162617)
-- Name: goalSettings goalSettings_companyMasterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."goalSettings"
    ADD CONSTRAINT "goalSettings_companyMasterId_fkey" FOREIGN KEY ("companyMasterId") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8819 (class 2606 OID 162622)
-- Name: goalSettings goalSettings_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."goalSettings"
    ADD CONSTRAINT "goalSettings_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8820 (class 2606 OID 162627)
-- Name: goalSettings goalSettings_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."goalSettings"
    ADD CONSTRAINT "goalSettings_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8821 (class 2606 OID 162632)
-- Name: goalSettings goalSettings_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."goalSettings"
    ADD CONSTRAINT "goalSettings_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8822 (class 2606 OID 162637)
-- Name: gradeSalaryStructures gradeSalaryStructures_gradeStructureID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."gradeSalaryStructures"
    ADD CONSTRAINT "gradeSalaryStructures_gradeStructureID_fkey" FOREIGN KEY ("gradeStructureID") REFERENCES public."gradeStructures"("gradeStructureID") ON UPDATE CASCADE;


--


-- TOC entry 8823 (class 2606 OID 162642)
-- Name: gradeSalaryStructures gradeSalaryStructures_salaryFieldID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."gradeSalaryStructures"
    ADD CONSTRAINT "gradeSalaryStructures_salaryFieldID_fkey" FOREIGN KEY ("salaryFieldID") REFERENCES public."hrSalaryFields"("salaryFieldID") ON UPDATE CASCADE;


--


-- TOC entry 8824 (class 2606 OID 162647)
-- Name: gradeStructures gradeStructures_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."gradeStructures"
    ADD CONSTRAINT "gradeStructures_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8825 (class 2606 OID 162652)
-- Name: gradeStructures gradeStructures_contractorId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."gradeStructures"
    ADD CONSTRAINT "gradeStructures_contractorId_fkey" FOREIGN KEY ("contractorId") REFERENCES public.contractors("contractorId") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8826 (class 2606 OID 162657)
-- Name: holidayLists holidayLists_holidayPolicyID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."holidayLists"
    ADD CONSTRAINT "holidayLists_holidayPolicyID_fkey" FOREIGN KEY ("holidayPolicyID") REFERENCES public."holidayPolicies"("holidayPolicyID") ON UPDATE CASCADE;


--


-- TOC entry 8827 (class 2606 OID 162662)
-- Name: holidayPolicies holidayPolicies_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."holidayPolicies"
    ADD CONSTRAINT "holidayPolicies_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8828 (class 2606 OID 162667)
-- Name: hrLeaveBalances hrLeaveBalances_LeaveTranId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrLeaveBalances"
    ADD CONSTRAINT "hrLeaveBalances_LeaveTranId_fkey" FOREIGN KEY ("LeaveTranId") REFERENCES public."hrLeaveTypes"("LeaveTranId") ON UPDATE CASCADE;


--


-- TOC entry 8829 (class 2606 OID 162672)
-- Name: hrLeaveBalances hrLeaveBalances_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrLeaveBalances"
    ADD CONSTRAINT "hrLeaveBalances_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8830 (class 2606 OID 162677)
-- Name: hrLeaveBalances hrLeaveBalances_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrLeaveBalances"
    ADD CONSTRAINT "hrLeaveBalances_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8831 (class 2606 OID 162682)
-- Name: hrLeaveBalances hrLeaveBalances_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrLeaveBalances"
    ADD CONSTRAINT "hrLeaveBalances_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8832 (class 2606 OID 162687)
-- Name: hrLeaveMonthlyTrans hrLeaveMonthlyTrans_LeaveTranId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrLeaveMonthlyTrans"
    ADD CONSTRAINT "hrLeaveMonthlyTrans_LeaveTranId_fkey" FOREIGN KEY ("LeaveTranId") REFERENCES public."hrLeaveTypes"("LeaveTranId") ON UPDATE CASCADE;


--


-- TOC entry 8833 (class 2606 OID 162692)
-- Name: hrLeaveMonthlyTrans hrLeaveMonthlyTrans_branchId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrLeaveMonthlyTrans"
    ADD CONSTRAINT "hrLeaveMonthlyTrans_branchId_fkey" FOREIGN KEY ("branchId") REFERENCES public."branchMasters"("branchMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8834 (class 2606 OID 162697)
-- Name: hrLeaveMonthlyTrans hrLeaveMonthlyTrans_departmentId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrLeaveMonthlyTrans"
    ADD CONSTRAINT "hrLeaveMonthlyTrans_departmentId_fkey" FOREIGN KEY ("departmentId") REFERENCES public.departments("departmentId") ON UPDATE CASCADE;


--


-- TOC entry 8835 (class 2606 OID 162702)
-- Name: hrLeaveMonthlyTrans hrLeaveMonthlyTrans_designationId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrLeaveMonthlyTrans"
    ADD CONSTRAINT "hrLeaveMonthlyTrans_designationId_fkey" FOREIGN KEY ("designationId") REFERENCES public.designations("designationId") ON UPDATE CASCADE;


--


-- TOC entry 8836 (class 2606 OID 162707)
-- Name: hrLeaveMonthlyTrans hrLeaveMonthlyTrans_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrLeaveMonthlyTrans"
    ADD CONSTRAINT "hrLeaveMonthlyTrans_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8837 (class 2606 OID 162712)
-- Name: hrLeaveTypes hrLeaveTypes_LeaveID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrLeaveTypes"
    ADD CONSTRAINT "hrLeaveTypes_LeaveID_fkey" FOREIGN KEY ("LeaveID") REFERENCES public."hrLeaveMasters"("LeaveID") ON UPDATE CASCADE;


--


-- TOC entry 8838 (class 2606 OID 162717)
-- Name: hrLeaveTypes hrLeaveTypes_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrLeaveTypes"
    ADD CONSTRAINT "hrLeaveTypes_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8839 (class 2606 OID 162722)
-- Name: hrSalaryFieldChildren hrSalaryFieldChildren_salaryFieldsEffect_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrSalaryFieldChildren"
    ADD CONSTRAINT "hrSalaryFieldChildren_salaryFieldsEffect_fkey" FOREIGN KEY ("salaryFieldsEffect") REFERENCES public."hrSalaryFields"("salaryFieldID") ON UPDATE CASCADE;


--


-- TOC entry 8840 (class 2606 OID 162727)
-- Name: hrSalaryFields hrSalaryFields_Form16ID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrSalaryFields"
    ADD CONSTRAINT "hrSalaryFields_Form16ID_fkey" FOREIGN KEY ("Form16ID") REFERENCES public.form16s("Form16ID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8841 (class 2606 OID 162732)
-- Name: hrSalaryFields hrSalaryFields_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrSalaryFields"
    ADD CONSTRAINT "hrSalaryFields_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8842 (class 2606 OID 162737)
-- Name: hrSalaryFields hrSalaryFields_payheadMasterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrSalaryFields"
    ADD CONSTRAINT "hrSalaryFields_payheadMasterId_fkey" FOREIGN KEY ("payheadMasterId") REFERENCES public."Payheadmasters"("payheadMasterId") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8843 (class 2606 OID 162742)
-- Name: hrSalaryMasters hrSalaryMasters_corporationId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrSalaryMasters"
    ADD CONSTRAINT "hrSalaryMasters_corporationId_fkey" FOREIGN KEY ("corporationId") REFERENCES public.corporations(id) ON UPDATE CASCADE;


--


-- TOC entry 8844 (class 2606 OID 162747)
-- Name: hrSalaryMasters hrSalaryMasters_gradeSalaryStructureID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrSalaryMasters"
    ADD CONSTRAINT "hrSalaryMasters_gradeSalaryStructureID_fkey" FOREIGN KEY ("gradeSalaryStructureID") REFERENCES public."gradeSalaryStructures"("gradeSalaryStructureID") ON UPDATE CASCADE;


--


-- TOC entry 8845 (class 2606 OID 162752)
-- Name: hrSalaryMasters hrSalaryMasters_minWagesMasterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrSalaryMasters"
    ADD CONSTRAINT "hrSalaryMasters_minWagesMasterId_fkey" FOREIGN KEY ("minWagesMasterId") REFERENCES public."minWagesMasters"(id) ON UPDATE CASCADE;


--


-- TOC entry 8846 (class 2606 OID 162757)
-- Name: hrSalaryMasters hrSalaryMasters_stateid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrSalaryMasters"
    ADD CONSTRAINT "hrSalaryMasters_stateid_fkey" FOREIGN KEY (stateid) REFERENCES public."stateMasters"("stateMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8847 (class 2606 OID 162762)
-- Name: hrSalaryMasters hrSalaryMasters_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrSalaryMasters"
    ADD CONSTRAINT "hrSalaryMasters_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8848 (class 2606 OID 162767)
-- Name: hrSalarySlips hrSalarySlips_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrSalarySlips"
    ADD CONSTRAINT "hrSalarySlips_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8849 (class 2606 OID 162772)
-- Name: hrSalaryTrasactions hrSalaryTrasactions_branchId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrSalaryTrasactions"
    ADD CONSTRAINT "hrSalaryTrasactions_branchId_fkey" FOREIGN KEY ("branchId") REFERENCES public."branchMasters"("branchMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8850 (class 2606 OID 162777)
-- Name: hrSalaryTrasactions hrSalaryTrasactions_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrSalaryTrasactions"
    ADD CONSTRAINT "hrSalaryTrasactions_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8851 (class 2606 OID 162782)
-- Name: hrSalaryTrasactions hrSalaryTrasactions_departmentId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrSalaryTrasactions"
    ADD CONSTRAINT "hrSalaryTrasactions_departmentId_fkey" FOREIGN KEY ("departmentId") REFERENCES public.departments("departmentId") ON UPDATE CASCADE;


--


-- TOC entry 8852 (class 2606 OID 162787)
-- Name: hrSalaryTrasactions hrSalaryTrasactions_designationId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrSalaryTrasactions"
    ADD CONSTRAINT "hrSalaryTrasactions_designationId_fkey" FOREIGN KEY ("designationId") REFERENCES public.designations("designationId") ON UPDATE CASCADE;


--


-- TOC entry 8853 (class 2606 OID 162792)
-- Name: hrSalaryTrasactions hrSalaryTrasactions_salaryMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrSalaryTrasactions"
    ADD CONSTRAINT "hrSalaryTrasactions_salaryMasterID_fkey" FOREIGN KEY ("salaryMasterID") REFERENCES public."hrSalaryMasters"("salaryMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8854 (class 2606 OID 162797)
-- Name: hrSalaryTrasactions hrSalaryTrasactions_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."hrSalaryTrasactions"
    ADD CONSTRAINT "hrSalaryTrasactions_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8855 (class 2606 OID 162802)
-- Name: incentivetypes incentivetypes_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.incentivetypes
    ADD CONSTRAINT "incentivetypes_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8856 (class 2606 OID 162807)
-- Name: incomeTaxSlabs incomeTaxSlabs_incomeTaxSlabMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."incomeTaxSlabs"
    ADD CONSTRAINT "incomeTaxSlabs_incomeTaxSlabMasterID_fkey" FOREIGN KEY ("incomeTaxSlabMasterID") REFERENCES public."incomeTaxSlabMasters"("incomeTaxSlabMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8857 (class 2606 OID 162812)
-- Name: incrementAuthorizations incrementAuthorizations_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."incrementAuthorizations"
    ADD CONSTRAINT "incrementAuthorizations_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8858 (class 2606 OID 162817)
-- Name: incrementLetters incrementLetters_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."incrementLetters"
    ADD CONSTRAINT "incrementLetters_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8859 (class 2606 OID 162822)
-- Name: investmentdetails investmentdetails_Form16ChildID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.investmentdetails
    ADD CONSTRAINT "investmentdetails_Form16ChildID_fkey" FOREIGN KEY ("Form16ChildID") REFERENCES public.form16children("Form16ChildID") ON UPDATE CASCADE;


--


-- TOC entry 8860 (class 2606 OID 162827)
-- Name: investmentdetails investmentdetails_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.investmentdetails
    ADD CONSTRAINT "investmentdetails_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8861 (class 2606 OID 162832)
-- Name: jobApplications jobApplications_branchMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."jobApplications"
    ADD CONSTRAINT "jobApplications_branchMasterID_fkey" FOREIGN KEY ("branchMasterID") REFERENCES public."branchMasters"("branchMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8862 (class 2606 OID 162837)
-- Name: jobApplications jobApplications_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."jobApplications"
    ADD CONSTRAINT "jobApplications_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8863 (class 2606 OID 162842)
-- Name: jobApplications jobApplications_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."jobApplications"
    ADD CONSTRAINT "jobApplications_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8864 (class 2606 OID 162847)
-- Name: jobApplications jobApplications_departmentId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."jobApplications"
    ADD CONSTRAINT "jobApplications_departmentId_fkey" FOREIGN KEY ("departmentId") REFERENCES public.departments("departmentId") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8865 (class 2606 OID 162852)
-- Name: jobApplications jobApplications_designationId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."jobApplications"
    ADD CONSTRAINT "jobApplications_designationId_fkey" FOREIGN KEY ("designationId") REFERENCES public.designations("designationId") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8866 (class 2606 OID 162857)
-- Name: jobApplications jobApplications_interViewBranchMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."jobApplications"
    ADD CONSTRAINT "jobApplications_interViewBranchMasterID_fkey" FOREIGN KEY ("interViewBranchMasterID") REFERENCES public."branchMasters"("branchMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8867 (class 2606 OID 162862)
-- Name: jobApplications jobApplications_jobPostingID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."jobApplications"
    ADD CONSTRAINT "jobApplications_jobPostingID_fkey" FOREIGN KEY ("jobPostingID") REFERENCES public."jobPostings"("jobPostingID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8868 (class 2606 OID 162867)
-- Name: jobApplications jobApplications_preboardingMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."jobApplications"
    ADD CONSTRAINT "jobApplications_preboardingMasterID_fkey" FOREIGN KEY ("preboardingMasterID") REFERENCES public."preboardingMasters"("preboardingMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8869 (class 2606 OID 162872)
-- Name: jobApplications jobApplications_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."jobApplications"
    ADD CONSTRAINT "jobApplications_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8870 (class 2606 OID 162877)
-- Name: jobApplications jobApplications_userNumberCountryMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."jobApplications"
    ADD CONSTRAINT "jobApplications_userNumberCountryMasterID_fkey" FOREIGN KEY ("userNumberCountryMasterID") REFERENCES public."countryMasters"("countryMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8871 (class 2606 OID 162882)
-- Name: jobPostings jobPostings_branchMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."jobPostings"
    ADD CONSTRAINT "jobPostings_branchMasterID_fkey" FOREIGN KEY ("branchMasterID") REFERENCES public."branchMasters"("branchMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8872 (class 2606 OID 162887)
-- Name: jobPostings jobPostings_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."jobPostings"
    ADD CONSTRAINT "jobPostings_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8873 (class 2606 OID 162892)
-- Name: jobPostings jobPostings_departmentId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."jobPostings"
    ADD CONSTRAINT "jobPostings_departmentId_fkey" FOREIGN KEY ("departmentId") REFERENCES public.departments("departmentId") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8874 (class 2606 OID 162897)
-- Name: jobPostings jobPostings_designationId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."jobPostings"
    ADD CONSTRAINT "jobPostings_designationId_fkey" FOREIGN KEY ("designationId") REFERENCES public.designations("designationId") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8875 (class 2606 OID 162902)
-- Name: jobPostings jobPostings_jobRoleClassificationID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."jobPostings"
    ADD CONSTRAINT "jobPostings_jobRoleClassificationID_fkey" FOREIGN KEY ("jobRoleClassificationID") REFERENCES public."jobRoleClassifications"("jobRoleClassificationID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8876 (class 2606 OID 162907)
-- Name: jobRoleClassifications jobRoleClassifications_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."jobRoleClassifications"
    ADD CONSTRAINT "jobRoleClassifications_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8877 (class 2606 OID 162912)
-- Name: joiningDocumentTypes joiningDocumentTypes_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."joiningDocumentTypes"
    ADD CONSTRAINT "joiningDocumentTypes_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8878 (class 2606 OID 162917)
-- Name: joiningDocuments joiningDocuments_joiningDocumentMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."joiningDocuments"
    ADD CONSTRAINT "joiningDocuments_joiningDocumentMasterID_fkey" FOREIGN KEY ("joiningDocumentMasterID") REFERENCES public."joiningDocumentTypes"("joiningDocumentMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8879 (class 2606 OID 162922)
-- Name: joiningDocuments joiningDocuments_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."joiningDocuments"
    ADD CONSTRAINT "joiningDocuments_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8880 (class 2606 OID 162927)
-- Name: joiningLetters joiningLetters_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."joiningLetters"
    ADD CONSTRAINT "joiningLetters_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8881 (class 2606 OID 162932)
-- Name: kpiMasters kpiMasters_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."kpiMasters"
    ADD CONSTRAINT "kpiMasters_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8882 (class 2606 OID 162937)
-- Name: kpiMasters kpiMasters_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."kpiMasters"
    ADD CONSTRAINT "kpiMasters_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8883 (class 2606 OID 162942)
-- Name: kpiMasters kpiMasters_kraMasterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."kpiMasters"
    ADD CONSTRAINT "kpiMasters_kraMasterId_fkey" FOREIGN KEY ("kraMasterId") REFERENCES public."kraMasters"(id) ON UPDATE CASCADE;


--


-- TOC entry 8884 (class 2606 OID 162947)
-- Name: kpiMasters kpiMasters_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."kpiMasters"
    ADD CONSTRAINT "kpiMasters_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8885 (class 2606 OID 162952)
-- Name: kraMasters kraMasters_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."kraMasters"
    ADD CONSTRAINT "kraMasters_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8886 (class 2606 OID 162957)
-- Name: kraMasters kraMasters_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."kraMasters"
    ADD CONSTRAINT "kraMasters_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8887 (class 2606 OID 162962)
-- Name: kraMasters kraMasters_goalMasterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."kraMasters"
    ADD CONSTRAINT "kraMasters_goalMasterId_fkey" FOREIGN KEY ("goalMasterId") REFERENCES public."goalMasters"(id) ON UPDATE CASCADE;


--


-- TOC entry 8888 (class 2606 OID 162967)
-- Name: kraMasters kraMasters_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."kraMasters"
    ADD CONSTRAINT "kraMasters_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8889 (class 2606 OID 162972)
-- Name: lateEarlyPolicies lateEarlyPolicies_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."lateEarlyPolicies"
    ADD CONSTRAINT "lateEarlyPolicies_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8890 (class 2606 OID 162977)
-- Name: lateEarlyPolicies lateEarlyPolicies_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."lateEarlyPolicies"
    ADD CONSTRAINT "lateEarlyPolicies_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8891 (class 2606 OID 162982)
-- Name: lateEarlyPolicies lateEarlyPolicies_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."lateEarlyPolicies"
    ADD CONSTRAINT "lateEarlyPolicies_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8892 (class 2606 OID 162987)
-- Name: lateEarlyPolicies lateEarlyPolicies_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."lateEarlyPolicies"
    ADD CONSTRAINT "lateEarlyPolicies_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8893 (class 2606 OID 162992)
-- Name: lcegPenalties lcegPenalties_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."lcegPenalties"
    ADD CONSTRAINT "lcegPenalties_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8894 (class 2606 OID 162997)
-- Name: lcegPenalties lcegPenalties_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."lcegPenalties"
    ADD CONSTRAINT "lcegPenalties_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8895 (class 2606 OID 163002)
-- Name: lcegPenalties lcegPenalties_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."lcegPenalties"
    ADD CONSTRAINT "lcegPenalties_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8896 (class 2606 OID 163007)
-- Name: leadMasters leadMasters_cityMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."leadMasters"
    ADD CONSTRAINT "leadMasters_cityMasterID_fkey" FOREIGN KEY ("cityMasterID") REFERENCES public."cityMasters"("cityMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8897 (class 2606 OID 163012)
-- Name: leaveAuthorizations leaveAuthorizations_ReferenceID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."leaveAuthorizations"
    ADD CONSTRAINT "leaveAuthorizations_ReferenceID_fkey" FOREIGN KEY ("ReferenceID") REFERENCES public."userLeaves"("UserLeaveApplicationID") ON UPDATE CASCADE;


--


-- TOC entry 8898 (class 2606 OID 163017)
-- Name: leaveAuthorizations leaveAuthorizations_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."leaveAuthorizations"
    ADD CONSTRAINT "leaveAuthorizations_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8899 (class 2606 OID 163022)
-- Name: leaveAuthorizations leaveAuthorizations_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."leaveAuthorizations"
    ADD CONSTRAINT "leaveAuthorizations_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8900 (class 2606 OID 163027)
-- Name: leaveAuthorizations leaveAuthorizations_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."leaveAuthorizations"
    ADD CONSTRAINT "leaveAuthorizations_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8901 (class 2606 OID 163032)
-- Name: leaveEncashments leaveEncashments_LeaveTranId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."leaveEncashments"
    ADD CONSTRAINT "leaveEncashments_LeaveTranId_fkey" FOREIGN KEY ("LeaveTranId") REFERENCES public."hrLeaveTypes"("LeaveTranId") ON UPDATE CASCADE;


--


-- TOC entry 8902 (class 2606 OID 163037)
-- Name: leaveEncashments leaveEncashments_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."leaveEncashments"
    ADD CONSTRAINT "leaveEncashments_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8903 (class 2606 OID 163042)
-- Name: leaveEncashments leaveEncashments_referenceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."leaveEncashments"
    ADD CONSTRAINT "leaveEncashments_referenceId_fkey" FOREIGN KEY ("referenceId") REFERENCES public."hrSalaryTrasactions"("userSalaryTranID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8904 (class 2606 OID 163047)
-- Name: leaveEncashments leaveEncashments_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."leaveEncashments"
    ADD CONSTRAINT "leaveEncashments_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8905 (class 2606 OID 163052)
-- Name: leaveEncashments leaveEncashments_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."leaveEncashments"
    ADD CONSTRAINT "leaveEncashments_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8906 (class 2606 OID 163057)
-- Name: letterFields letterFields_letterTypeID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."letterFields"
    ADD CONSTRAINT "letterFields_letterTypeID_fkey" FOREIGN KEY ("letterTypeID") REFERENCES public."letterTemplateTypes"("letterTypeID") ON UPDATE CASCADE;


--


-- TOC entry 8907 (class 2606 OID 163062)
-- Name: letterHeadSetups letterHeadSetups_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."letterHeadSetups"
    ADD CONSTRAINT "letterHeadSetups_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8908 (class 2606 OID 163067)
-- Name: letterTemplateEditors letterTemplateEditors_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."letterTemplateEditors"
    ADD CONSTRAINT "letterTemplateEditors_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8909 (class 2606 OID 163072)
-- Name: letterTemplateEditors letterTemplateEditors_letterTypeID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."letterTemplateEditors"
    ADD CONSTRAINT "letterTemplateEditors_letterTypeID_fkey" FOREIGN KEY ("letterTypeID") REFERENCES public."letterTemplateTypes"("letterTypeID") ON UPDATE CASCADE;


--


-- TOC entry 8910 (class 2606 OID 163077)
-- Name: loanAdvances loanAdvances_LoanID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."loanAdvances"
    ADD CONSTRAINT "loanAdvances_LoanID_fkey" FOREIGN KEY ("LoanID") REFERENCES public."loanMasters"("LoanID") ON UPDATE CASCADE;


--


-- TOC entry 8911 (class 2606 OID 163082)
-- Name: loanMasters loanMasters_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."loanMasters"
    ADD CONSTRAINT "loanMasters_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8912 (class 2606 OID 163087)
-- Name: loanMasters loanMasters_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."loanMasters"
    ADD CONSTRAINT "loanMasters_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8913 (class 2606 OID 163092)
-- Name: loanTransactions loanTransactions_LoanID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."loanTransactions"
    ADD CONSTRAINT "loanTransactions_LoanID_fkey" FOREIGN KEY ("LoanID") REFERENCES public."loanMasters"("LoanID") ON UPDATE CASCADE;


--


-- TOC entry 8914 (class 2606 OID 163097)
-- Name: mailConfigurations mailConfigurations_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."mailConfigurations"
    ADD CONSTRAINT "mailConfigurations_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8915 (class 2606 OID 163102)
-- Name: mailTemplateEditors mailTemplateEditors_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."mailTemplateEditors"
    ADD CONSTRAINT "mailTemplateEditors_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8916 (class 2606 OID 163107)
-- Name: mailTemplateEditors mailTemplateEditors_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."mailTemplateEditors"
    ADD CONSTRAINT "mailTemplateEditors_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8917 (class 2606 OID 163112)
-- Name: mailTemplateEditors mailTemplateEditors_mailTypeID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."mailTemplateEditors"
    ADD CONSTRAINT "mailTemplateEditors_mailTypeID_fkey" FOREIGN KEY ("mailTypeID") REFERENCES public."mailTemplateTypes"("mailTypeID") ON UPDATE CASCADE;


--


-- TOC entry 8918 (class 2606 OID 163117)
-- Name: mailTemplateEditors mailTemplateEditors_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."mailTemplateEditors"
    ADD CONSTRAINT "mailTemplateEditors_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8919 (class 2606 OID 163122)
-- Name: manualIncomeTaxdeductions manualIncomeTaxdeductions_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."manualIncomeTaxdeductions"
    ADD CONSTRAINT "manualIncomeTaxdeductions_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8920 (class 2606 OID 163127)
-- Name: manualIncomeTaxdeductions manualIncomeTaxdeductions_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."manualIncomeTaxdeductions"
    ADD CONSTRAINT "manualIncomeTaxdeductions_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8921 (class 2606 OID 163132)
-- Name: manualOldAttendances manualOldAttendances_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."manualOldAttendances"
    ADD CONSTRAINT "manualOldAttendances_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8922 (class 2606 OID 163137)
-- Name: meetingPlaces meetingPlaces_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."meetingPlaces"
    ADD CONSTRAINT "meetingPlaces_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8923 (class 2606 OID 163142)
-- Name: menuClicks menuClicks_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."menuClicks"
    ADD CONSTRAINT "menuClicks_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8924 (class 2606 OID 163147)
-- Name: menuClicks menuClicks_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."menuClicks"
    ADD CONSTRAINT "menuClicks_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8925 (class 2606 OID 163152)
-- Name: menuClicks menuClicks_formMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."menuClicks"
    ADD CONSTRAINT "menuClicks_formMasterID_fkey" FOREIGN KEY ("formMasterID") REFERENCES public."formMasters"("formMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8926 (class 2606 OID 163157)
-- Name: menuClicks menuClicks_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."menuClicks"
    ADD CONSTRAINT "menuClicks_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8927 (class 2606 OID 163162)
-- Name: menuClicks menuClicks_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."menuClicks"
    ADD CONSTRAINT "menuClicks_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8928 (class 2606 OID 163167)
-- Name: minWagesMasters minWagesMasters_companyMasterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."minWagesMasters"
    ADD CONSTRAINT "minWagesMasters_companyMasterId_fkey" FOREIGN KEY ("companyMasterId") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8929 (class 2606 OID 163172)
-- Name: minWagesMasters minWagesMasters_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."minWagesMasters"
    ADD CONSTRAINT "minWagesMasters_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8930 (class 2606 OID 163177)
-- Name: minWagesMasters minWagesMasters_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."minWagesMasters"
    ADD CONSTRAINT "minWagesMasters_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8931 (class 2606 OID 163182)
-- Name: minWagesMasters minWagesMasters_stateMasterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."minWagesMasters"
    ADD CONSTRAINT "minWagesMasters_stateMasterId_fkey" FOREIGN KEY ("stateMasterId") REFERENCES public."stateMasters"("stateMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8932 (class 2606 OID 163187)
-- Name: minWagesMasters minWagesMasters_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."minWagesMasters"
    ADD CONSTRAINT "minWagesMasters_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8933 (class 2606 OID 163192)
-- Name: monthlySkillsetsforms monthlySkillsetsforms_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."monthlySkillsetsforms"
    ADD CONSTRAINT "monthlySkillsetsforms_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8934 (class 2606 OID 163197)
-- Name: monthlySkillsetsforms monthlySkillsetsforms_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."monthlySkillsetsforms"
    ADD CONSTRAINT "monthlySkillsetsforms_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8935 (class 2606 OID 163202)
-- Name: offerLetters offerLetters_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."offerLetters"
    ADD CONSTRAINT "offerLetters_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8936 (class 2606 OID 163207)
-- Name: officeExpenseAdvances officeExpenseAdvances_branchMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."officeExpenseAdvances"
    ADD CONSTRAINT "officeExpenseAdvances_branchMasterID_fkey" FOREIGN KEY ("branchMasterID") REFERENCES public."branchMasters"("branchMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8937 (class 2606 OID 163212)
-- Name: officeExpenseAdvances officeExpenseAdvances_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."officeExpenseAdvances"
    ADD CONSTRAINT "officeExpenseAdvances_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8938 (class 2606 OID 163217)
-- Name: officeExpenseAdvances officeExpenseAdvances_siteID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."officeExpenseAdvances"
    ADD CONSTRAINT "officeExpenseAdvances_siteID_fkey" FOREIGN KEY ("siteID") REFERENCES public.sites("siteID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8939 (class 2606 OID 163222)
-- Name: officeExpenseAdvances officeExpenseAdvances_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."officeExpenseAdvances"
    ADD CONSTRAINT "officeExpenseAdvances_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8940 (class 2606 OID 163227)
-- Name: officeExpenseAuths officeExpenseAuths_ReferenceID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."officeExpenseAuths"
    ADD CONSTRAINT "officeExpenseAuths_ReferenceID_fkey" FOREIGN KEY ("ReferenceID") REFERENCES public."officeExpenseTransactions"("officeExpenseTransactionID") ON UPDATE CASCADE;


--


-- TOC entry 8941 (class 2606 OID 163232)
-- Name: officeExpenseAuths officeExpenseAuths_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."officeExpenseAuths"
    ADD CONSTRAINT "officeExpenseAuths_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8942 (class 2606 OID 163237)
-- Name: officeExpenseAuths officeExpenseAuths_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."officeExpenseAuths"
    ADD CONSTRAINT "officeExpenseAuths_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8943 (class 2606 OID 163242)
-- Name: officeExpenseCategories officeExpenseCategories_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."officeExpenseCategories"
    ADD CONSTRAINT "officeExpenseCategories_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8944 (class 2606 OID 163247)
-- Name: officeExpenseHeads officeExpenseHeads_officeExpenseCategoryID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."officeExpenseHeads"
    ADD CONSTRAINT "officeExpenseHeads_officeExpenseCategoryID_fkey" FOREIGN KEY ("officeExpenseCategoryID") REFERENCES public."officeExpenseCategories"("officeExpenseCategoryID") ON UPDATE CASCADE;


--


-- TOC entry 8945 (class 2606 OID 163252)
-- Name: officeExpenseTransactions officeExpenseTransactions_AuthorizationCriteriaID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."officeExpenseTransactions"
    ADD CONSTRAINT "officeExpenseTransactions_AuthorizationCriteriaID_fkey" FOREIGN KEY ("AuthorizationCriteriaID") REFERENCES public."AuthorizationCriteriaMasters"("AuthorizationCriteriaID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8946 (class 2606 OID 163257)
-- Name: officeExpenseTransactions officeExpenseTransactions_officeExpenseHeadID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."officeExpenseTransactions"
    ADD CONSTRAINT "officeExpenseTransactions_officeExpenseHeadID_fkey" FOREIGN KEY ("officeExpenseHeadID") REFERENCES public."officeExpenseHeads"("officeExpenseHeadID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8947 (class 2606 OID 163262)
-- Name: officeExpenseTransactions officeExpenseTransactions_officeExpenseID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."officeExpenseTransactions"
    ADD CONSTRAINT "officeExpenseTransactions_officeExpenseID_fkey" FOREIGN KEY ("officeExpenseID") REFERENCES public."officeExpenses"("officeExpenseID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8948 (class 2606 OID 163267)
-- Name: officeExpenses officeExpenses_branchMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."officeExpenses"
    ADD CONSTRAINT "officeExpenses_branchMasterID_fkey" FOREIGN KEY ("branchMasterID") REFERENCES public."branchMasters"("branchMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8949 (class 2606 OID 163272)
-- Name: officeExpenses officeExpenses_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."officeExpenses"
    ADD CONSTRAINT "officeExpenses_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8950 (class 2606 OID 163277)
-- Name: officeExpenses officeExpenses_siteID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."officeExpenses"
    ADD CONSTRAINT "officeExpenses_siteID_fkey" FOREIGN KEY ("siteID") REFERENCES public.sites("siteID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8951 (class 2606 OID 163282)
-- Name: organizationAuthorizations organizationAuthorizations_AuthorizationCriteriaID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."organizationAuthorizations"
    ADD CONSTRAINT "organizationAuthorizations_AuthorizationCriteriaID_fkey" FOREIGN KEY ("AuthorizationCriteriaID") REFERENCES public."AuthorizationCriteriaMasters"("AuthorizationCriteriaID") ON UPDATE CASCADE;


--


-- TOC entry 8952 (class 2606 OID 163287)
-- Name: organizationAuthorizations organizationAuthorizations_branchMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."organizationAuthorizations"
    ADD CONSTRAINT "organizationAuthorizations_branchMasterID_fkey" FOREIGN KEY ("branchMasterID") REFERENCES public."branchMasters"("branchMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8953 (class 2606 OID 163292)
-- Name: organizationAuthorizations organizationAuthorizations_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."organizationAuthorizations"
    ADD CONSTRAINT "organizationAuthorizations_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8954 (class 2606 OID 163297)
-- Name: organizationAuthorizations organizationAuthorizations_orgAuthorizationTypeID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."organizationAuthorizations"
    ADD CONSTRAINT "organizationAuthorizations_orgAuthorizationTypeID_fkey" FOREIGN KEY ("orgAuthorizationTypeID") REFERENCES public."orgAuthorizationTypes"("orgAuthorizationTypeID") ON UPDATE CASCADE;


--


-- TOC entry 8955 (class 2606 OID 163302)
-- Name: organizationAuthorizations organizationAuthorizations_siteID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."organizationAuthorizations"
    ADD CONSTRAINT "organizationAuthorizations_siteID_fkey" FOREIGN KEY ("siteID") REFERENCES public.sites("siteID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8956 (class 2606 OID 163307)
-- Name: organizationAuthorizations organizationAuthorizations_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."organizationAuthorizations"
    ADD CONSTRAINT "organizationAuthorizations_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8957 (class 2606 OID 163312)
-- Name: otherPaymentDetails otherPaymentDetails_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."otherPaymentDetails"
    ADD CONSTRAINT "otherPaymentDetails_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8958 (class 2606 OID 163317)
-- Name: otherPaymentDetails otherPaymentDetails_salaryFieldID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."otherPaymentDetails"
    ADD CONSTRAINT "otherPaymentDetails_salaryFieldID_fkey" FOREIGN KEY ("salaryFieldID") REFERENCES public."hrSalaryFields"("salaryFieldID") ON UPDATE CASCADE;


--


-- TOC entry 8959 (class 2606 OID 163322)
-- Name: otherPaymentDetails otherPaymentDetails_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."otherPaymentDetails"
    ADD CONSTRAINT "otherPaymentDetails_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8960 (class 2606 OID 163327)
-- Name: outsideNotifications outsideNotifications_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."outsideNotifications"
    ADD CONSTRAINT "outsideNotifications_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8961 (class 2606 OID 163332)
-- Name: outsideNotifications outsideNotifications_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."outsideNotifications"
    ADD CONSTRAINT "outsideNotifications_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8962 (class 2606 OID 163337)
-- Name: outsideNotifications outsideNotifications_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."outsideNotifications"
    ADD CONSTRAINT "outsideNotifications_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8963 (class 2606 OID 163342)
-- Name: outsideNotifications outsideNotifications_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."outsideNotifications"
    ADD CONSTRAINT "outsideNotifications_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8964 (class 2606 OID 163347)
-- Name: overtimeAuthorizations overtimeAuthorizations_ReferenceID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."overtimeAuthorizations"
    ADD CONSTRAINT "overtimeAuthorizations_ReferenceID_fkey" FOREIGN KEY ("ReferenceID") REFERENCES public."OverTimeCalculations"("OverTimeID") ON UPDATE CASCADE;


--


-- TOC entry 8965 (class 2606 OID 163352)
-- Name: overtimeAuthorizations overtimeAuthorizations_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."overtimeAuthorizations"
    ADD CONSTRAINT "overtimeAuthorizations_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8966 (class 2606 OID 163357)
-- Name: overtimeAuthorizations overtimeAuthorizations_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."overtimeAuthorizations"
    ADD CONSTRAINT "overtimeAuthorizations_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8967 (class 2606 OID 163362)
-- Name: paySlipGenerators paySlipGenerators_salaryFieldID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."paySlipGenerators"
    ADD CONSTRAINT "paySlipGenerators_salaryFieldID_fkey" FOREIGN KEY ("salaryFieldID") REFERENCES public."hrSalaryFields"("salaryFieldID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8968 (class 2606 OID 163367)
-- Name: paySlipGenerators paySlipGenerators_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."paySlipGenerators"
    ADD CONSTRAINT "paySlipGenerators_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8969 (class 2606 OID 163372)
-- Name: paySlips paySlips_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."paySlips"
    ADD CONSTRAINT "paySlips_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8970 (class 2606 OID 163377)
-- Name: penalties penalties_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.penalties
    ADD CONSTRAINT "penalties_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8971 (class 2606 OID 163382)
-- Name: performanceReviews performanceReviews_companyMasterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."performanceReviews"
    ADD CONSTRAINT "performanceReviews_companyMasterId_fkey" FOREIGN KEY ("companyMasterId") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8972 (class 2606 OID 163387)
-- Name: performanceReviews performanceReviews_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."performanceReviews"
    ADD CONSTRAINT "performanceReviews_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8973 (class 2606 OID 163392)
-- Name: performanceReviews performanceReviews_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."performanceReviews"
    ADD CONSTRAINT "performanceReviews_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8974 (class 2606 OID 163397)
-- Name: performanceReviews performanceReviews_reviewFormId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."performanceReviews"
    ADD CONSTRAINT "performanceReviews_reviewFormId_fkey" FOREIGN KEY ("reviewFormId") REFERENCES public."reviewForms"(id) ON UPDATE CASCADE;


--


-- TOC entry 8975 (class 2606 OID 163402)
-- Name: performanceReviews performanceReviews_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."performanceReviews"
    ADD CONSTRAINT "performanceReviews_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8976 (class 2606 OID 163407)
-- Name: pmsPolicies pmsPolicies_companyMasterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."pmsPolicies"
    ADD CONSTRAINT "pmsPolicies_companyMasterId_fkey" FOREIGN KEY ("companyMasterId") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8977 (class 2606 OID 163412)
-- Name: pmsPolicies pmsPolicies_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."pmsPolicies"
    ADD CONSTRAINT "pmsPolicies_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8978 (class 2606 OID 163417)
-- Name: pmsPolicies pmsPolicies_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."pmsPolicies"
    ADD CONSTRAINT "pmsPolicies_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8979 (class 2606 OID 163422)
-- Name: pmsPolicies pmsPolicies_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."pmsPolicies"
    ADD CONSTRAINT "pmsPolicies_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8980 (class 2606 OID 163427)
-- Name: policyDocuments policyDocuments_companyMasterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."policyDocuments"
    ADD CONSTRAINT "policyDocuments_companyMasterId_fkey" FOREIGN KEY ("companyMasterId") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8981 (class 2606 OID 163432)
-- Name: preboardingFormCustomizeValues preboardingFormCustomizeValues_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."preboardingFormCustomizeValues"
    ADD CONSTRAINT "preboardingFormCustomizeValues_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8982 (class 2606 OID 163437)
-- Name: preboardingFormCustomizeValues preboardingFormCustomizeValues_preboardingFormCustomizeID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."preboardingFormCustomizeValues"
    ADD CONSTRAINT "preboardingFormCustomizeValues_preboardingFormCustomizeID_fkey" FOREIGN KEY ("preboardingFormCustomizeID") REFERENCES public."preboardingFormCustomizes"("preboardingFormCustomizeID") ON UPDATE CASCADE;


--


-- TOC entry 8983 (class 2606 OID 163442)
-- Name: preboardingFormCustomizeValues preboardingFormCustomizeValues_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."preboardingFormCustomizeValues"
    ADD CONSTRAINT "preboardingFormCustomizeValues_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8984 (class 2606 OID 163447)
-- Name: preboardingFormCustomizes preboardingFormCustomizes_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."preboardingFormCustomizes"
    ADD CONSTRAINT "preboardingFormCustomizes_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8985 (class 2606 OID 163452)
-- Name: preboardingFormCustomizes preboardingFormCustomizes_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."preboardingFormCustomizes"
    ADD CONSTRAINT "preboardingFormCustomizes_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8986 (class 2606 OID 163457)
-- Name: preboardingFormCustomizes preboardingFormCustomizes_preboardingMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."preboardingFormCustomizes"
    ADD CONSTRAINT "preboardingFormCustomizes_preboardingMasterID_fkey" FOREIGN KEY ("preboardingMasterID") REFERENCES public."preboardingMasters"("preboardingMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8987 (class 2606 OID 163462)
-- Name: preboardingFormCustomizes preboardingFormCustomizes_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."preboardingFormCustomizes"
    ADD CONSTRAINT "preboardingFormCustomizes_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8988 (class 2606 OID 163467)
-- Name: preboardingMasters preboardingMasters_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."preboardingMasters"
    ADD CONSTRAINT "preboardingMasters_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8989 (class 2606 OID 163472)
-- Name: preboardingMasters preboardingMasters_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."preboardingMasters"
    ADD CONSTRAINT "preboardingMasters_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8990 (class 2606 OID 163477)
-- Name: preboardingMasters preboardingMasters_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."preboardingMasters"
    ADD CONSTRAINT "preboardingMasters_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8991 (class 2606 OID 163482)
-- Name: preboardingRequests preboardingRequests_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."preboardingRequests"
    ADD CONSTRAINT "preboardingRequests_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8992 (class 2606 OID 163487)
-- Name: preboardingRequests preboardingRequests_preboardingID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."preboardingRequests"
    ADD CONSTRAINT "preboardingRequests_preboardingID_fkey" FOREIGN KEY ("preboardingID") REFERENCES public.preboardings("preboardingID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8993 (class 2606 OID 163492)
-- Name: preboardingRequests preboardingRequests_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."preboardingRequests"
    ADD CONSTRAINT "preboardingRequests_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8994 (class 2606 OID 163497)
-- Name: preboardingRequests preboardingRequests_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."preboardingRequests"
    ADD CONSTRAINT "preboardingRequests_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8995 (class 2606 OID 163502)
-- Name: preboardings preboardings_branchMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.preboardings
    ADD CONSTRAINT "preboardings_branchMasterID_fkey" FOREIGN KEY ("branchMasterID") REFERENCES public."branchMasters"("branchMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8996 (class 2606 OID 163507)
-- Name: preboardings preboardings_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.preboardings
    ADD CONSTRAINT "preboardings_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8997 (class 2606 OID 163512)
-- Name: preboardings preboardings_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.preboardings
    ADD CONSTRAINT "preboardings_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 8998 (class 2606 OID 163517)
-- Name: preboardings preboardings_designationID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.preboardings
    ADD CONSTRAINT "preboardings_designationID_fkey" FOREIGN KEY ("designationID") REFERENCES public.designations("designationId") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 8999 (class 2606 OID 163522)
-- Name: preboardings preboardings_jobApplicationID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.preboardings
    ADD CONSTRAINT "preboardings_jobApplicationID_fkey" FOREIGN KEY ("jobApplicationID") REFERENCES public."jobApplications"("jobApplicationID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9000 (class 2606 OID 163527)
-- Name: preboardings preboardings_offerLetterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.preboardings
    ADD CONSTRAINT "preboardings_offerLetterID_fkey" FOREIGN KEY ("offerLetterID") REFERENCES public."offerLetters"("offerLetterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9001 (class 2606 OID 163532)
-- Name: preboardings preboardings_preboardingMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.preboardings
    ADD CONSTRAINT "preboardings_preboardingMasterID_fkey" FOREIGN KEY ("preboardingMasterID") REFERENCES public."preboardingMasters"("preboardingMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9002 (class 2606 OID 163537)
-- Name: preboardings preboardings_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.preboardings
    ADD CONSTRAINT "preboardings_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9003 (class 2606 OID 163542)
-- Name: preboardings preboardings_userNumberCountryMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.preboardings
    ADD CONSTRAINT "preboardings_userNumberCountryMasterID_fkey" FOREIGN KEY ("userNumberCountryMasterID") REFERENCES public."countryMasters"("countryMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9004 (class 2606 OID 163547)
-- Name: prebordingDocuments prebordingDocuments_designationWiseDocumentID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."prebordingDocuments"
    ADD CONSTRAINT "prebordingDocuments_designationWiseDocumentID_fkey" FOREIGN KEY ("designationWiseDocumentID") REFERENCES public."designationWiseDocuments"("designationWiseDocumentID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9005 (class 2606 OID 163552)
-- Name: prebordingDocuments prebordingDocuments_joiningDocumentMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."prebordingDocuments"
    ADD CONSTRAINT "prebordingDocuments_joiningDocumentMasterID_fkey" FOREIGN KEY ("joiningDocumentMasterID") REFERENCES public."joiningDocumentTypes"("joiningDocumentMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9006 (class 2606 OID 163557)
-- Name: prebordingDocuments prebordingDocuments_preboardingID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."prebordingDocuments"
    ADD CONSTRAINT "prebordingDocuments_preboardingID_fkey" FOREIGN KEY ("preboardingID") REFERENCES public.preboardings("preboardingID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9007 (class 2606 OID 163562)
-- Name: previousSalaries previousSalaries_payheadMasterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."previousSalaries"
    ADD CONSTRAINT "previousSalaries_payheadMasterId_fkey" FOREIGN KEY ("payheadMasterId") REFERENCES public."Payheadmasters"("payheadMasterId") ON UPDATE CASCADE;


--


-- TOC entry 9008 (class 2606 OID 163567)
-- Name: previousSalaries previousSalaries_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."previousSalaries"
    ADD CONSTRAINT "previousSalaries_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9009 (class 2606 OID 163572)
-- Name: probationPolicies probationPolicies_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."probationPolicies"
    ADD CONSTRAINT "probationPolicies_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9010 (class 2606 OID 163577)
-- Name: productPermissions productPermissions_formMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."productPermissions"
    ADD CONSTRAINT "productPermissions_formMasterID_fkey" FOREIGN KEY ("formMasterID") REFERENCES public."formMasters"("formMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9011 (class 2606 OID 163582)
-- Name: productPermissions productPermissions_operationID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."productPermissions"
    ADD CONSTRAINT "productPermissions_operationID_fkey" FOREIGN KEY ("operationID") REFERENCES public.operations("operationID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9012 (class 2606 OID 163587)
-- Name: productPermissions productPermissions_productMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."productPermissions"
    ADD CONSTRAINT "productPermissions_productMasterID_fkey" FOREIGN KEY ("productMasterID") REFERENCES public."productMasters"("productMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9013 (class 2606 OID 163592)
-- Name: products products_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT "products_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9014 (class 2606 OID 163597)
-- Name: professionalTaxSetups professionalTaxSetups_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."professionalTaxSetups"
    ADD CONSTRAINT "professionalTaxSetups_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9015 (class 2606 OID 163602)
-- Name: professionalTaxSlabMasters professionalTaxSlabMasters_corporationId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."professionalTaxSlabMasters"
    ADD CONSTRAINT "professionalTaxSlabMasters_corporationId_fkey" FOREIGN KEY ("corporationId") REFERENCES public.corporations(id) ON UPDATE CASCADE;


--


-- TOC entry 9016 (class 2606 OID 163607)
-- Name: professionalTaxSlabMasters professionalTaxSlabMasters_stateMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."professionalTaxSlabMasters"
    ADD CONSTRAINT "professionalTaxSlabMasters_stateMasterID_fkey" FOREIGN KEY ("stateMasterID") REFERENCES public."stateMasters"("stateMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9017 (class 2606 OID 163612)
-- Name: projects projects_branchMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.projects
    ADD CONSTRAINT "projects_branchMasterID_fkey" FOREIGN KEY ("branchMasterID") REFERENCES public."branchMasters"("branchMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9018 (class 2606 OID 163617)
-- Name: projects projects_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.projects
    ADD CONSTRAINT "projects_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9019 (class 2606 OID 163622)
-- Name: projects projects_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.projects
    ADD CONSTRAINT "projects_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9020 (class 2606 OID 163627)
-- Name: projects projects_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.projects
    ADD CONSTRAINT "projects_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9021 (class 2606 OID 163632)
-- Name: projects projects_siteID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.projects
    ADD CONSTRAINT "projects_siteID_fkey" FOREIGN KEY ("siteID") REFERENCES public.sites("siteID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9022 (class 2606 OID 163637)
-- Name: projects projects_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.projects
    ADD CONSTRAINT "projects_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9023 (class 2606 OID 163642)
-- Name: quartertaxchallans quartertaxchallans_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.quartertaxchallans
    ADD CONSTRAINT "quartertaxchallans_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9024 (class 2606 OID 163647)
-- Name: resignProcesses resignProcesses_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."resignProcesses"
    ADD CONSTRAINT "resignProcesses_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9025 (class 2606 OID 163652)
-- Name: resignProcesses resignProcesses_departmentID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."resignProcesses"
    ADD CONSTRAINT "resignProcesses_departmentID_fkey" FOREIGN KEY ("departmentID") REFERENCES public.departments("departmentId") ON UPDATE CASCADE;


--


-- TOC entry 9026 (class 2606 OID 163657)
-- Name: resignTaskAssigns resignTaskAssigns_resignTaskID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."resignTaskAssigns"
    ADD CONSTRAINT "resignTaskAssigns_resignTaskID_fkey" FOREIGN KEY ("resignTaskID") REFERENCES public."resignTasks"("resignTaskID") ON UPDATE CASCADE;


--


-- TOC entry 9027 (class 2606 OID 163662)
-- Name: resignTaskAssigns resignTaskAssigns_resignationID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."resignTaskAssigns"
    ADD CONSTRAINT "resignTaskAssigns_resignationID_fkey" FOREIGN KEY ("resignationID") REFERENCES public.resignations("resignationID") ON UPDATE CASCADE;


--


-- TOC entry 9028 (class 2606 OID 163667)
-- Name: resignTaskAssigns resignTaskAssigns_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."resignTaskAssigns"
    ADD CONSTRAINT "resignTaskAssigns_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9029 (class 2606 OID 163672)
-- Name: resignTasks resignTasks_resignProcessID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."resignTasks"
    ADD CONSTRAINT "resignTasks_resignProcessID_fkey" FOREIGN KEY ("resignProcessID") REFERENCES public."resignProcesses"("resignProcessID") ON UPDATE CASCADE;


--


-- TOC entry 9030 (class 2606 OID 163677)
-- Name: resignTasks resignTasks_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."resignTasks"
    ADD CONSTRAINT "resignTasks_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9031 (class 2606 OID 163682)
-- Name: resignationAuthorizations resignationAuthorizations_ReferenceID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."resignationAuthorizations"
    ADD CONSTRAINT "resignationAuthorizations_ReferenceID_fkey" FOREIGN KEY ("ReferenceID") REFERENCES public.resignations("resignationID") ON UPDATE CASCADE;


--


-- TOC entry 9032 (class 2606 OID 163687)
-- Name: resignationAuthorizations resignationAuthorizations_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."resignationAuthorizations"
    ADD CONSTRAINT "resignationAuthorizations_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9033 (class 2606 OID 163692)
-- Name: resignations resignations_resigantionReasonID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.resignations
    ADD CONSTRAINT "resignations_resigantionReasonID_fkey" FOREIGN KEY ("resigantionReasonID") REFERENCES public."resigantionReasons"("resigantionReasonID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9034 (class 2606 OID 163697)
-- Name: resignations resignations_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.resignations
    ADD CONSTRAINT "resignations_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9035 (class 2606 OID 163702)
-- Name: reviewFormAnswers reviewFormAnswers_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."reviewFormAnswers"
    ADD CONSTRAINT "reviewFormAnswers_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9036 (class 2606 OID 163707)
-- Name: reviewFormAnswers reviewFormAnswers_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."reviewFormAnswers"
    ADD CONSTRAINT "reviewFormAnswers_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9037 (class 2606 OID 163712)
-- Name: reviewFormAnswers reviewFormAnswers_employeePerformanceReviewId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."reviewFormAnswers"
    ADD CONSTRAINT "reviewFormAnswers_employeePerformanceReviewId_fkey" FOREIGN KEY ("employeePerformanceReviewId") REFERENCES public."employeePerformanceReviews"(id) ON UPDATE CASCADE;


--


-- TOC entry 9038 (class 2606 OID 163717)
-- Name: reviewFormAnswers reviewFormAnswers_reviewFormQuestionId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."reviewFormAnswers"
    ADD CONSTRAINT "reviewFormAnswers_reviewFormQuestionId_fkey" FOREIGN KEY ("reviewFormQuestionId") REFERENCES public."reviewFormQuestions"(id) ON UPDATE CASCADE;


--


-- TOC entry 9039 (class 2606 OID 163722)
-- Name: reviewFormAnswers reviewFormAnswers_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."reviewFormAnswers"
    ADD CONSTRAINT "reviewFormAnswers_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9040 (class 2606 OID 163727)
-- Name: reviewFormQuestionCategories reviewFormQuestionCategories_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."reviewFormQuestionCategories"
    ADD CONSTRAINT "reviewFormQuestionCategories_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9041 (class 2606 OID 163732)
-- Name: reviewFormQuestionCategories reviewFormQuestionCategories_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."reviewFormQuestionCategories"
    ADD CONSTRAINT "reviewFormQuestionCategories_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9042 (class 2606 OID 163737)
-- Name: reviewFormQuestionCategories reviewFormQuestionCategories_reviewFormId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."reviewFormQuestionCategories"
    ADD CONSTRAINT "reviewFormQuestionCategories_reviewFormId_fkey" FOREIGN KEY ("reviewFormId") REFERENCES public."reviewForms"(id) ON UPDATE CASCADE;


--


-- TOC entry 9043 (class 2606 OID 163742)
-- Name: reviewFormQuestionCategories reviewFormQuestionCategories_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."reviewFormQuestionCategories"
    ADD CONSTRAINT "reviewFormQuestionCategories_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9044 (class 2606 OID 163747)
-- Name: reviewFormQuestions reviewFormQuestions_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."reviewFormQuestions"
    ADD CONSTRAINT "reviewFormQuestions_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9045 (class 2606 OID 163752)
-- Name: reviewFormQuestions reviewFormQuestions_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."reviewFormQuestions"
    ADD CONSTRAINT "reviewFormQuestions_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9046 (class 2606 OID 163757)
-- Name: reviewFormQuestions reviewFormQuestions_reviewFormQuestionCategoryId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."reviewFormQuestions"
    ADD CONSTRAINT "reviewFormQuestions_reviewFormQuestionCategoryId_fkey" FOREIGN KEY ("reviewFormQuestionCategoryId") REFERENCES public."reviewFormQuestionCategories"(id) ON UPDATE CASCADE;


--


-- TOC entry 9047 (class 2606 OID 163762)
-- Name: reviewFormQuestions reviewFormQuestions_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."reviewFormQuestions"
    ADD CONSTRAINT "reviewFormQuestions_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9048 (class 2606 OID 163767)
-- Name: reviewForms reviewForms_companyMasterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."reviewForms"
    ADD CONSTRAINT "reviewForms_companyMasterId_fkey" FOREIGN KEY ("companyMasterId") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9049 (class 2606 OID 163772)
-- Name: reviewForms reviewForms_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."reviewForms"
    ADD CONSTRAINT "reviewForms_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9050 (class 2606 OID 163777)
-- Name: reviewForms reviewForms_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."reviewForms"
    ADD CONSTRAINT "reviewForms_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9051 (class 2606 OID 163782)
-- Name: reviewForms reviewForms_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."reviewForms"
    ADD CONSTRAINT "reviewForms_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9052 (class 2606 OID 163787)
-- Name: roleMasterBranchWises roleMasterBranchWises_branchMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."roleMasterBranchWises"
    ADD CONSTRAINT "roleMasterBranchWises_branchMasterID_fkey" FOREIGN KEY ("branchMasterID") REFERENCES public."branchMasters"("branchMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9053 (class 2606 OID 163792)
-- Name: roleMasterBranchWises roleMasterBranchWises_roleMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."roleMasterBranchWises"
    ADD CONSTRAINT "roleMasterBranchWises_roleMasterID_fkey" FOREIGN KEY ("roleMasterID") REFERENCES public."roleMasters"("roleMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9054 (class 2606 OID 163797)
-- Name: roleMasters roleMasters_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."roleMasters"
    ADD CONSTRAINT "roleMasters_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9055 (class 2606 OID 163802)
-- Name: rolePermissions rolePermissions_formMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."rolePermissions"
    ADD CONSTRAINT "rolePermissions_formMasterID_fkey" FOREIGN KEY ("formMasterID") REFERENCES public."formMasters"("formMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9056 (class 2606 OID 163807)
-- Name: rolePermissions rolePermissions_operationID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."rolePermissions"
    ADD CONSTRAINT "rolePermissions_operationID_fkey" FOREIGN KEY ("operationID") REFERENCES public.operations("operationID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9057 (class 2606 OID 163812)
-- Name: rolePermissions rolePermissions_roleMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."rolePermissions"
    ADD CONSTRAINT "rolePermissions_roleMasterID_fkey" FOREIGN KEY ("roleMasterID") REFERENCES public."roleMasters"("roleMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9058 (class 2606 OID 163817)
-- Name: salaryIncrementChildren salaryIncrementChildren_gradeSalaryStructureID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."salaryIncrementChildren"
    ADD CONSTRAINT "salaryIncrementChildren_gradeSalaryStructureID_fkey" FOREIGN KEY ("gradeSalaryStructureID") REFERENCES public."gradeSalaryStructures"("gradeSalaryStructureID") ON UPDATE CASCADE;


--


-- TOC entry 9059 (class 2606 OID 163822)
-- Name: salaryIncrementChildren salaryIncrementChildren_salaryIncrementID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."salaryIncrementChildren"
    ADD CONSTRAINT "salaryIncrementChildren_salaryIncrementID_fkey" FOREIGN KEY ("salaryIncrementID") REFERENCES public."salaryIncrements"("salaryIncrementID") ON UPDATE CASCADE;


--


-- TOC entry 9060 (class 2606 OID 163827)
-- Name: salaryIncrements salaryIncrements_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."salaryIncrements"
    ADD CONSTRAINT "salaryIncrements_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9061 (class 2606 OID 163832)
-- Name: salaryPolicies salaryPolicies_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."salaryPolicies"
    ADD CONSTRAINT "salaryPolicies_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9062 (class 2606 OID 163837)
-- Name: salaryPolicies salaryPolicies_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."salaryPolicies"
    ADD CONSTRAINT "salaryPolicies_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9063 (class 2606 OID 163842)
-- Name: salaryPolicies salaryPolicies_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."salaryPolicies"
    ADD CONSTRAINT "salaryPolicies_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9064 (class 2606 OID 163847)
-- Name: salaryRegisterFormats salaryRegisterFormats_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."salaryRegisterFormats"
    ADD CONSTRAINT "salaryRegisterFormats_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9065 (class 2606 OID 163852)
-- Name: sentimentPunchIns sentimentPunchIns_userMasterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."sentimentPunchIns"
    ADD CONSTRAINT "sentimentPunchIns_userMasterId_fkey" FOREIGN KEY ("userMasterId") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--

ALTER TABLE ONLY public."platformBootstrapCompletions"
    ADD CONSTRAINT "platformBootstrapCompletions_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE RESTRICT;


ALTER TABLE ONLY public."platformBootstrapCompletions"
    ADD CONSTRAINT "platformBootstrapCompletions_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE RESTRICT;


ALTER TABLE ONLY public."platformBootstrapCompletions"
    ADD CONSTRAINT "platformBootstrapCompletions_user_company_fkey" FOREIGN KEY ("userMasterID", "companyMasterID") REFERENCES public."userMasters"("userMasterID", "companyMasterId") ON UPDATE CASCADE ON DELETE RESTRICT;


--

-- TOC entry 9066 (class 2606 OID 163857)
-- Name: serviceChargeSlabs serviceChargeSlabs_serviceChargeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."serviceChargeSlabs"
    ADD CONSTRAINT "serviceChargeSlabs_serviceChargeId_fkey" FOREIGN KEY ("serviceChargeId") REFERENCES public."serviceCharges"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9067 (class 2606 OID 163862)
-- Name: serviceCharges serviceCharges_contractorId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."serviceCharges"
    ADD CONSTRAINT "serviceCharges_contractorId_fkey" FOREIGN KEY ("contractorId") REFERENCES public.contractors("contractorId") ON UPDATE CASCADE;


--


-- TOC entry 9068 (class 2606 OID 163867)
-- Name: serviceCharges serviceCharges_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."serviceCharges"
    ADD CONSTRAINT "serviceCharges_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9069 (class 2606 OID 163872)
-- Name: serviceCharges serviceCharges_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."serviceCharges"
    ADD CONSTRAINT "serviceCharges_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9070 (class 2606 OID 163877)
-- Name: serviceCharges serviceCharges_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."serviceCharges"
    ADD CONSTRAINT "serviceCharges_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9071 (class 2606 OID 163882)
-- Name: shiftRosters shiftRosters_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."shiftRosters"
    ADD CONSTRAINT "shiftRosters_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9072 (class 2606 OID 163887)
-- Name: shiftRosters shiftRosters_shiftID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."shiftRosters"
    ADD CONSTRAINT "shiftRosters_shiftID_fkey" FOREIGN KEY ("shiftID") REFERENCES public.shifts("shiftID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9073 (class 2606 OID 163892)
-- Name: shiftRosters shiftRosters_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."shiftRosters"
    ADD CONSTRAINT "shiftRosters_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9074 (class 2606 OID 163897)
-- Name: shiftTimes shiftTimes_shiftID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."shiftTimes"
    ADD CONSTRAINT "shiftTimes_shiftID_fkey" FOREIGN KEY ("shiftID") REFERENCES public.shifts("shiftID") ON UPDATE CASCADE;


--


-- TOC entry 9075 (class 2606 OID 163902)
-- Name: shifts shifts_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.shifts
    ADD CONSTRAINT "shifts_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9076 (class 2606 OID 163907)
-- Name: shortLeaveAuthorizations shortLeaveAuthorizations_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."shortLeaveAuthorizations"
    ADD CONSTRAINT "shortLeaveAuthorizations_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9077 (class 2606 OID 163912)
-- Name: shortLeaveAuthorizations shortLeaveAuthorizations_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."shortLeaveAuthorizations"
    ADD CONSTRAINT "shortLeaveAuthorizations_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9078 (class 2606 OID 163917)
-- Name: shortLeaveAuthorizations shortLeaveAuthorizations_referenceId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."shortLeaveAuthorizations"
    ADD CONSTRAINT "shortLeaveAuthorizations_referenceId_fkey" FOREIGN KEY ("referenceId") REFERENCES public."userShortLeaves"("userShortLeaveId") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9079 (class 2606 OID 163922)
-- Name: shortLeaveAuthorizations shortLeaveAuthorizations_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."shortLeaveAuthorizations"
    ADD CONSTRAINT "shortLeaveAuthorizations_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9080 (class 2606 OID 163927)
-- Name: shortLeaveAuthorizations shortLeaveAuthorizations_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."shortLeaveAuthorizations"
    ADD CONSTRAINT "shortLeaveAuthorizations_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9081 (class 2606 OID 163932)
-- Name: shortLeaves shortLeaves_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."shortLeaves"
    ADD CONSTRAINT "shortLeaves_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9082 (class 2606 OID 163937)
-- Name: shortLeaves shortLeaves_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."shortLeaves"
    ADD CONSTRAINT "shortLeaves_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9083 (class 2606 OID 163942)
-- Name: shortLeaves shortLeaves_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."shortLeaves"
    ADD CONSTRAINT "shortLeaves_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9084 (class 2606 OID 163947)
-- Name: shortLeaves shortLeaves_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."shortLeaves"
    ADD CONSTRAINT "shortLeaves_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9085 (class 2606 OID 163952)
-- Name: sites sites_branchMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.sites
    ADD CONSTRAINT "sites_branchMasterID_fkey" FOREIGN KEY ("branchMasterID") REFERENCES public."branchMasters"("branchMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9086 (class 2606 OID 163957)
-- Name: sites sites_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.sites
    ADD CONSTRAINT "sites_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9087 (class 2606 OID 163962)
-- Name: sites sites_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.sites
    ADD CONSTRAINT "sites_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9088 (class 2606 OID 163967)
-- Name: sites sites_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.sites
    ADD CONSTRAINT "sites_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9089 (class 2606 OID 163972)
-- Name: sites sites_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.sites
    ADD CONSTRAINT "sites_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9090 (class 2606 OID 163977)
-- Name: skillSets skillSets_companyMasterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."skillSets"
    ADD CONSTRAINT "skillSets_companyMasterId_fkey" FOREIGN KEY ("companyMasterId") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9091 (class 2606 OID 163982)
-- Name: skillsetsforms skillsetsforms_companyMasterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.skillsetsforms
    ADD CONSTRAINT "skillsetsforms_companyMasterId_fkey" FOREIGN KEY ("companyMasterId") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9092 (class 2606 OID 163987)
-- Name: skillsetsforms skillsetsforms_designationID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.skillsetsforms
    ADD CONSTRAINT "skillsetsforms_designationID_fkey" FOREIGN KEY ("designationID") REFERENCES public.designations("designationId") ON UPDATE CASCADE;


--


-- TOC entry 9093 (class 2606 OID 163992)
-- Name: skipEmpNCSLDeductions skipEmpNCSLDeductions_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."skipEmpNCSLDeductions"
    ADD CONSTRAINT "skipEmpNCSLDeductions_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9094 (class 2606 OID 163997)
-- Name: skipEmpNCSLDeductions skipEmpNCSLDeductions_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."skipEmpNCSLDeductions"
    ADD CONSTRAINT "skipEmpNCSLDeductions_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9095 (class 2606 OID 164002)
-- Name: skipEmpNCSLDeductions skipEmpNCSLDeductions_empNCSLDeductionId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."skipEmpNCSLDeductions"
    ADD CONSTRAINT "skipEmpNCSLDeductions_empNCSLDeductionId_fkey" FOREIGN KEY ("empNCSLDeductionId") REFERENCES public."empNCSLDeductions"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9096 (class 2606 OID 164007)
-- Name: skipEmpNCSLDeductions skipEmpNCSLDeductions_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."skipEmpNCSLDeductions"
    ADD CONSTRAINT "skipEmpNCSLDeductions_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9097 (class 2606 OID 164012)
-- Name: sn_codes sn_codes_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.sn_codes
    ADD CONSTRAINT "sn_codes_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9098 (class 2606 OID 164017)
-- Name: stateMasters stateMasters_countryMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."stateMasters"
    ADD CONSTRAINT "stateMasters_countryMasterID_fkey" FOREIGN KEY ("countryMasterID") REFERENCES public."countryMasters"("countryMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9099 (class 2606 OID 164022)
-- Name: task_reminders task_reminders_receiverId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.task_reminders
    ADD CONSTRAINT "task_reminders_receiverId_fkey" FOREIGN KEY ("receiverId") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9100 (class 2606 OID 164027)
-- Name: task_reminders task_reminders_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.task_reminders
    ADD CONSTRAINT "task_reminders_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9101 (class 2606 OID 164032)
-- Name: task_reminders task_reminders_user_TasksID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.task_reminders
    ADD CONSTRAINT "task_reminders_user_TasksID_fkey" FOREIGN KEY ("user_TasksID") REFERENCES public."userTasks"("user_TasksID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9102 (class 2606 OID 164037)
-- Name: taskremarks taskremarks_tasks_stagesID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.taskremarks
    ADD CONSTRAINT "taskremarks_tasks_stagesID_fkey" FOREIGN KEY ("tasks_stagesID") REFERENCES public.tasks_stages("tasks_stagesID") ON UPDATE CASCADE;


--


-- TOC entry 9103 (class 2606 OID 164042)
-- Name: taskremarks taskremarks_user_TasksID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.taskremarks
    ADD CONSTRAINT "taskremarks_user_TasksID_fkey" FOREIGN KEY ("user_TasksID") REFERENCES public."userTasks"("user_TasksID") ON UPDATE CASCADE;


--


-- TOC entry 9104 (class 2606 OID 164047)
-- Name: tasks_stages tasks_stages_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.tasks_stages
    ADD CONSTRAINT "tasks_stages_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9105 (class 2606 OID 164052)
-- Name: taxchallanmasters taxchallanmasters_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.taxchallanmasters
    ADD CONSTRAINT "taxchallanmasters_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9106 (class 2606 OID 164057)
-- Name: tdsSubSectionLimits tdsSubSectionLimits_tdsSubSectionID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."tdsSubSectionLimits"
    ADD CONSTRAINT "tdsSubSectionLimits_tdsSubSectionID_fkey" FOREIGN KEY ("tdsSubSectionID") REFERENCES public."tdsSubSections"("tdsSubSectionID") ON UPDATE CASCADE;


--


-- TOC entry 9107 (class 2606 OID 164062)
-- Name: tdsSubSections tdsSubSections_tdsSectionID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."tdsSubSections"
    ADD CONSTRAINT "tdsSubSections_tdsSectionID_fkey" FOREIGN KEY ("tdsSectionID") REFERENCES public."tdsSections"("tdsSectionID") ON UPDATE CASCADE;


--


-- TOC entry 9108 (class 2606 OID 164067)
-- Name: tdsSubSections tdsSubSections_tdsSubSectionCategoryID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."tdsSubSections"
    ADD CONSTRAINT "tdsSubSections_tdsSubSectionCategoryID_fkey" FOREIGN KEY ("tdsSubSectionCategoryID") REFERENCES public."tdsSubSectionCategories"("tdsSubSectionCategoryID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9109 (class 2606 OID 164072)
-- Name: terminationLetters terminationLetters_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."terminationLetters"
    ADD CONSTRAINT "terminationLetters_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9110 (class 2606 OID 164077)
-- Name: ticketCategories ticketCategories_companyMasterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ticketCategories"
    ADD CONSTRAINT "ticketCategories_companyMasterId_fkey" FOREIGN KEY ("companyMasterId") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9111 (class 2606 OID 164082)
-- Name: ticketCategories ticketCategories_createdBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ticketCategories"
    ADD CONSTRAINT "ticketCategories_createdBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9112 (class 2606 OID 164087)
-- Name: ticketCategories ticketCategories_defaultAssignee_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ticketCategories"
    ADD CONSTRAINT "ticketCategories_defaultAssignee_fkey" FOREIGN KEY ("defaultAssignee") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9113 (class 2606 OID 164092)
-- Name: ticketCategories ticketCategories_deletedBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ticketCategories"
    ADD CONSTRAINT "ticketCategories_deletedBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9114 (class 2606 OID 164097)
-- Name: ticketCategories ticketCategories_updatedBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ticketCategories"
    ADD CONSTRAINT "ticketCategories_updatedBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9115 (class 2606 OID 164102)
-- Name: ticketSubCategories ticketSubCategories_createdBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ticketSubCategories"
    ADD CONSTRAINT "ticketSubCategories_createdBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9116 (class 2606 OID 164107)
-- Name: ticketSubCategories ticketSubCategories_defaultAssignee_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ticketSubCategories"
    ADD CONSTRAINT "ticketSubCategories_defaultAssignee_fkey" FOREIGN KEY ("defaultAssignee") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9117 (class 2606 OID 164112)
-- Name: ticketSubCategories ticketSubCategories_deletedBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ticketSubCategories"
    ADD CONSTRAINT "ticketSubCategories_deletedBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9118 (class 2606 OID 164117)
-- Name: ticketSubCategories ticketSubCategories_ticketCategoryId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ticketSubCategories"
    ADD CONSTRAINT "ticketSubCategories_ticketCategoryId_fkey" FOREIGN KEY ("ticketCategoryId") REFERENCES public."ticketCategories"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9119 (class 2606 OID 164122)
-- Name: ticketSubCategories ticketSubCategories_updatedBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ticketSubCategories"
    ADD CONSTRAINT "ticketSubCategories_updatedBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9120 (class 2606 OID 164127)
-- Name: ticketUpdates ticketUpdates_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ticketUpdates"
    ADD CONSTRAINT "ticketUpdates_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9121 (class 2606 OID 164132)
-- Name: ticketUpdates ticketUpdates_ticketId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."ticketUpdates"
    ADD CONSTRAINT "ticketUpdates_ticketId_fkey" FOREIGN KEY ("ticketId") REFERENCES public.tickets(id) ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9122 (class 2606 OID 164137)
-- Name: tickets tickets_assignee_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.tickets
    ADD CONSTRAINT tickets_assignee_fkey FOREIGN KEY (assignee) REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9123 (class 2606 OID 164142)
-- Name: tickets tickets_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.tickets
    ADD CONSTRAINT "tickets_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9124 (class 2606 OID 164147)
-- Name: tickets tickets_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.tickets
    ADD CONSTRAINT "tickets_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9125 (class 2606 OID 164152)
-- Name: tickets tickets_ticketCategoryId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.tickets
    ADD CONSTRAINT "tickets_ticketCategoryId_fkey" FOREIGN KEY ("ticketCategoryId") REFERENCES public."ticketCategories"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9126 (class 2606 OID 164157)
-- Name: tickets tickets_ticketSubCategoryId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.tickets
    ADD CONSTRAINT "tickets_ticketSubCategoryId_fkey" FOREIGN KEY ("ticketSubCategoryId") REFERENCES public."ticketSubCategories"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9127 (class 2606 OID 164162)
-- Name: tickets tickets_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.tickets
    ADD CONSTRAINT "tickets_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9128 (class 2606 OID 164167)
-- Name: uniformDetails uniformDetails_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."uniformDetails"
    ADD CONSTRAINT "uniformDetails_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9129 (class 2606 OID 164172)
-- Name: uniformDetails uniformDetails_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."uniformDetails"
    ADD CONSTRAINT "uniformDetails_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9130 (class 2606 OID 164177)
-- Name: uniformDetails uniformDetails_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."uniformDetails"
    ADD CONSTRAINT "uniformDetails_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9131 (class 2606 OID 164182)
-- Name: uniformDetails uniformDetails_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."uniformDetails"
    ADD CONSTRAINT "uniformDetails_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9132 (class 2606 OID 164187)
-- Name: userActivities userActivities_userMasterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userActivities"
    ADD CONSTRAINT "userActivities_userMasterId_fkey" FOREIGN KEY ("userMasterId") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9133 (class 2606 OID 164192)
-- Name: userAddresses userAddresses_cityMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userAddresses"
    ADD CONSTRAINT "userAddresses_cityMasterID_fkey" FOREIGN KEY ("cityMasterID") REFERENCES public."cityMasters"("cityMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9134 (class 2606 OID 164197)
-- Name: userAddresses userAddresses_districtID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userAddresses"
    ADD CONSTRAINT "userAddresses_districtID_fkey" FOREIGN KEY ("districtID") REFERENCES public."districtMasters"("districtID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9135 (class 2606 OID 164202)
-- Name: userAddresses userAddresses_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userAddresses"
    ADD CONSTRAINT "userAddresses_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9136 (class 2606 OID 164207)
-- Name: userAnnouncements userAnnouncements_announcementID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userAnnouncements"
    ADD CONSTRAINT "userAnnouncements_announcementID_fkey" FOREIGN KEY ("announcementID") REFERENCES public.announcements("announcementID") ON UPDATE CASCADE;


--


-- TOC entry 9137 (class 2606 OID 164212)
-- Name: userAnnouncements userAnnouncements_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userAnnouncements"
    ADD CONSTRAINT "userAnnouncements_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9138 (class 2606 OID 164217)
-- Name: userChats userChats_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userChats"
    ADD CONSTRAINT "userChats_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9139 (class 2606 OID 164222)
-- Name: userChecklists userChecklists_checkListID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userChecklists"
    ADD CONSTRAINT "userChecklists_checkListID_fkey" FOREIGN KEY ("checkListID") REFERENCES public.checklists("checkListID") ON UPDATE CASCADE;


--


-- TOC entry 9140 (class 2606 OID 164227)
-- Name: userChecklists userChecklists_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userChecklists"
    ADD CONSTRAINT "userChecklists_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9141 (class 2606 OID 164232)
-- Name: userDocuments userDocuments_documentListID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userDocuments"
    ADD CONSTRAINT "userDocuments_documentListID_fkey" FOREIGN KEY ("documentListID") REFERENCES public."documentLists"("documentListID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9142 (class 2606 OID 164237)
-- Name: userDocuments userDocuments_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userDocuments"
    ADD CONSTRAINT "userDocuments_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9143 (class 2606 OID 164242)
-- Name: userEducations userEducations_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userEducations"
    ADD CONSTRAINT "userEducations_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9144 (class 2606 OID 164247)
-- Name: userExpenseTransactions userExpenseTransactions_AuthorizationCriteriaID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userExpenseTransactions"
    ADD CONSTRAINT "userExpenseTransactions_AuthorizationCriteriaID_fkey" FOREIGN KEY ("AuthorizationCriteriaID") REFERENCES public."AuthorizationCriteriaMasters"("AuthorizationCriteriaID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9145 (class 2606 OID 164252)
-- Name: userExpenseTransactions userExpenseTransactions_expenseHeadId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userExpenseTransactions"
    ADD CONSTRAINT "userExpenseTransactions_expenseHeadId_fkey" FOREIGN KEY ("expenseHeadId") REFERENCES public."expenseHeads"("expenseHeadId") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9146 (class 2606 OID 164257)
-- Name: userExpenseTransactions userExpenseTransactions_payment_Id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userExpenseTransactions"
    ADD CONSTRAINT "userExpenseTransactions_payment_Id_fkey" FOREIGN KEY ("payment_Id") REFERENCES public."expensePayments"("ExpensePaymentID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9147 (class 2606 OID 164262)
-- Name: userExpenseTransactions userExpenseTransactions_userExpenseID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userExpenseTransactions"
    ADD CONSTRAINT "userExpenseTransactions_userExpenseID_fkey" FOREIGN KEY ("userExpenseID") REFERENCES public."userExpenses"("userExpenseID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9148 (class 2606 OID 164267)
-- Name: userExpenses userExpenses_ToursMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userExpenses"
    ADD CONSTRAINT "userExpenses_ToursMasterID_fkey" FOREIGN KEY ("ToursMasterID") REFERENCES public."ToursMasters"("ToursMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9149 (class 2606 OID 164272)
-- Name: userExpenses userExpenses_projectID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userExpenses"
    ADD CONSTRAINT "userExpenses_projectID_fkey" FOREIGN KEY ("projectID") REFERENCES public.projects("projectID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9150 (class 2606 OID 164277)
-- Name: userExpenses userExpenses_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userExpenses"
    ADD CONSTRAINT "userExpenses_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9151 (class 2606 OID 164282)
-- Name: userExpenses userExpenses_visitID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userExpenses"
    ADD CONSTRAINT "userExpenses_visitID_fkey" FOREIGN KEY ("visitID") REFERENCES public.visits("visitID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9152 (class 2606 OID 164287)
-- Name: userExperiences userExperiences_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userExperiences"
    ADD CONSTRAINT "userExperiences_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9153 (class 2606 OID 164292)
-- Name: userFamilies userFamilies_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userFamilies"
    ADD CONSTRAINT "userFamilies_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9154 (class 2606 OID 164297)
-- Name: userIPs userIPs_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userIPs"
    ADD CONSTRAINT "userIPs_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9155 (class 2606 OID 164302)
-- Name: userInboxes userInboxes_assignedBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userInboxes"
    ADD CONSTRAINT "userInboxes_assignedBy_fkey" FOREIGN KEY ("assignedBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9156 (class 2606 OID 164307)
-- Name: userInboxes userInboxes_assignedTo_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userInboxes"
    ADD CONSTRAINT "userInboxes_assignedTo_fkey" FOREIGN KEY ("assignedTo") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9157 (class 2606 OID 164312)
-- Name: userInboxes userInboxes_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userInboxes"
    ADD CONSTRAINT "userInboxes_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9158 (class 2606 OID 164317)
-- Name: userIncrementLetters userIncrementLetters_incrementLetterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userIncrementLetters"
    ADD CONSTRAINT "userIncrementLetters_incrementLetterID_fkey" FOREIGN KEY ("incrementLetterID") REFERENCES public."incrementLetters"("incrementLetterID") ON UPDATE CASCADE;


--


-- TOC entry 9159 (class 2606 OID 164322)
-- Name: userIncrementLetters userIncrementLetters_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userIncrementLetters"
    ADD CONSTRAINT "userIncrementLetters_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9160 (class 2606 OID 164327)
-- Name: userLeaveLapses userLeaveLapses_LeaveTranId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLeaveLapses"
    ADD CONSTRAINT "userLeaveLapses_LeaveTranId_fkey" FOREIGN KEY ("LeaveTranId") REFERENCES public."hrLeaveTypes"("LeaveTranId") ON UPDATE CASCADE;


--


-- TOC entry 9161 (class 2606 OID 164332)
-- Name: userLeaveLapses userLeaveLapses_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLeaveLapses"
    ADD CONSTRAINT "userLeaveLapses_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9162 (class 2606 OID 164337)
-- Name: userLeaveLapses userLeaveLapses_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLeaveLapses"
    ADD CONSTRAINT "userLeaveLapses_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9163 (class 2606 OID 164342)
-- Name: userLeaveLapses userLeaveLapses_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLeaveLapses"
    ADD CONSTRAINT "userLeaveLapses_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9164 (class 2606 OID 164347)
-- Name: userLeaveTransactions userLeaveTransactions_LeaveTranId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLeaveTransactions"
    ADD CONSTRAINT "userLeaveTransactions_LeaveTranId_fkey" FOREIGN KEY ("LeaveTranId") REFERENCES public."hrLeaveTypes"("LeaveTranId") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9165 (class 2606 OID 164352)
-- Name: userLeaveTransactions userLeaveTransactions_ReferenceID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLeaveTransactions"
    ADD CONSTRAINT "userLeaveTransactions_ReferenceID_fkey" FOREIGN KEY ("ReferenceID") REFERENCES public."userLeaves"("UserLeaveApplicationID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9166 (class 2606 OID 164357)
-- Name: userLeaveTransactions userLeaveTransactions_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLeaveTransactions"
    ADD CONSTRAINT "userLeaveTransactions_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9167 (class 2606 OID 164362)
-- Name: userLeaveTransactions userLeaveTransactions_leaveAuthID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLeaveTransactions"
    ADD CONSTRAINT "userLeaveTransactions_leaveAuthID_fkey" FOREIGN KEY ("leaveAuthID") REFERENCES public."leaveAuthorizations"("AuthorizationRequestId") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9168 (class 2606 OID 164367)
-- Name: userLeaveTransactions userLeaveTransactions_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLeaveTransactions"
    ADD CONSTRAINT "userLeaveTransactions_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9169 (class 2606 OID 164372)
-- Name: userLeaves userLeaves_LeaveTranId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLeaves"
    ADD CONSTRAINT "userLeaves_LeaveTranId_fkey" FOREIGN KEY ("LeaveTranId") REFERENCES public."hrLeaveTypes"("LeaveTranId") ON UPDATE CASCADE;


--


-- TOC entry 9170 (class 2606 OID 164377)
-- Name: userLeaves userLeaves_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLeaves"
    ADD CONSTRAINT "userLeaves_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9171 (class 2606 OID 164382)
-- Name: userLeaves userLeaves_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLeaves"
    ADD CONSTRAINT "userLeaves_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9172 (class 2606 OID 164387)
-- Name: userLeaves userLeaves_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLeaves"
    ADD CONSTRAINT "userLeaves_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9173 (class 2606 OID 164392)
-- Name: userLeaves userLeaves_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLeaves"
    ADD CONSTRAINT "userLeaves_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9174 (class 2606 OID 164397)
-- Name: userLetters userLetters_appointmentLetterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLetters"
    ADD CONSTRAINT "userLetters_appointmentLetterID_fkey" FOREIGN KEY ("appointmentLetterID") REFERENCES public."appointmentLetters"("appointmentLetterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9175 (class 2606 OID 164402)
-- Name: userLetters userLetters_experienceLetterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLetters"
    ADD CONSTRAINT "userLetters_experienceLetterID_fkey" FOREIGN KEY ("experienceLetterID") REFERENCES public."experienceLetters"("experienceLetterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9176 (class 2606 OID 164407)
-- Name: userLetters userLetters_joiningLetterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLetters"
    ADD CONSTRAINT "userLetters_joiningLetterID_fkey" FOREIGN KEY ("joiningLetterID") REFERENCES public."joiningLetters"("joiningLetterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9177 (class 2606 OID 164412)
-- Name: userLetters userLetters_offerLetterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLetters"
    ADD CONSTRAINT "userLetters_offerLetterID_fkey" FOREIGN KEY ("offerLetterID") REFERENCES public."offerLetters"("offerLetterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9178 (class 2606 OID 164417)
-- Name: userLetters userLetters_terminationLetterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLetters"
    ADD CONSTRAINT "userLetters_terminationLetterID_fkey" FOREIGN KEY ("terminationLetterID") REFERENCES public."terminationLetters"("terminationLetterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9179 (class 2606 OID 164422)
-- Name: userLetters userLetters_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLetters"
    ADD CONSTRAINT "userLetters_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9180 (class 2606 OID 164427)
-- Name: userLogs userLogs_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLogs"
    ADD CONSTRAINT "userLogs_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9181 (class 2606 OID 164432)
-- Name: userLogs userLogs_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userLogs"
    ADD CONSTRAINT "userLogs_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9182 (class 2606 OID 164437)
-- Name: userMasters userMasters_companyMasterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userMasters"
    ADD CONSTRAINT "userMasters_companyMasterId_fkey" FOREIGN KEY ("companyMasterId") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9183 (class 2606 OID 164442)
-- Name: userMasters userMasters_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userMasters"
    ADD CONSTRAINT "userMasters_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID");


--


-- TOC entry 9184 (class 2606 OID 164447)
-- Name: userMasters userMasters_preboardingID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userMasters"
    ADD CONSTRAINT "userMasters_preboardingID_fkey" FOREIGN KEY ("preboardingID") REFERENCES public.preboardings("preboardingID");


--


-- TOC entry 9185 (class 2606 OID 164452)
-- Name: userMasters userMasters_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userMasters"
    ADD CONSTRAINT "userMasters_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID");


--


-- TOC entry 9186 (class 2606 OID 164457)
-- Name: userMasters userMasters_userNumberCountryMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userMasters"
    ADD CONSTRAINT "userMasters_userNumberCountryMasterID_fkey" FOREIGN KEY ("userNumberCountryMasterID") REFERENCES public."countryMasters"("countryMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9187 (class 2606 OID 164462)
-- Name: userOverTimePolicyAssigns userOverTimePolicyAssigns_overTimePolicyID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userOverTimePolicyAssigns"
    ADD CONSTRAINT "userOverTimePolicyAssigns_overTimePolicyID_fkey" FOREIGN KEY ("overTimePolicyID") REFERENCES public."OverTimePolicies"("overTimePolicyID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9188 (class 2606 OID 164467)
-- Name: userOverTimePolicyAssigns userOverTimePolicyAssigns_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userOverTimePolicyAssigns"
    ADD CONSTRAINT "userOverTimePolicyAssigns_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9189 (class 2606 OID 164472)
-- Name: userRightsMasters userRightsMasters_formMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userRightsMasters"
    ADD CONSTRAINT "userRightsMasters_formMasterID_fkey" FOREIGN KEY ("formMasterID") REFERENCES public."formMasters"("formMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9190 (class 2606 OID 164477)
-- Name: userRightsMasters userRightsMasters_operationID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userRightsMasters"
    ADD CONSTRAINT "userRightsMasters_operationID_fkey" FOREIGN KEY ("operationID") REFERENCES public.operations("operationID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9191 (class 2606 OID 164482)
-- Name: userRightsMasters userRightsMasters_roleMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userRightsMasters"
    ADD CONSTRAINT "userRightsMasters_roleMasterID_fkey" FOREIGN KEY ("roleMasterID") REFERENCES public."roleMasters"("roleMasterID");


--


-- TOC entry 9192 (class 2606 OID 164487)
-- Name: userRightsMasters userRightsMasters_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userRightsMasters"
    ADD CONSTRAINT "userRightsMasters_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9193 (class 2606 OID 164492)
-- Name: userRoles userRoles_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userRoles"
    ADD CONSTRAINT "userRoles_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9194 (class 2606 OID 164497)
-- Name: userRoles userRoles_roleMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userRoles"
    ADD CONSTRAINT "userRoles_roleMasterID_fkey" FOREIGN KEY ("roleMasterID") REFERENCES public."roleMasters"("roleMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9195 (class 2606 OID 164502)
-- Name: userRoles userRoles_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userRoles"
    ADD CONSTRAINT "userRoles_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9196 (class 2606 OID 164507)
-- Name: userShortLeaves userShortLeaves_AttendanceTransID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userShortLeaves"
    ADD CONSTRAINT "userShortLeaves_AttendanceTransID_fkey" FOREIGN KEY ("AttendanceTransID") REFERENCES public."attendanceTransactions"("AttendanceTransID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9197 (class 2606 OID 164512)
-- Name: userShortLeaves userShortLeaves_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userShortLeaves"
    ADD CONSTRAINT "userShortLeaves_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9198 (class 2606 OID 164517)
-- Name: userShortLeaves userShortLeaves_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userShortLeaves"
    ADD CONSTRAINT "userShortLeaves_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9199 (class 2606 OID 164522)
-- Name: userShortLeaves userShortLeaves_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userShortLeaves"
    ADD CONSTRAINT "userShortLeaves_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9200 (class 2606 OID 164527)
-- Name: userShortLeaves userShortLeaves_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userShortLeaves"
    ADD CONSTRAINT "userShortLeaves_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9201 (class 2606 OID 164532)
-- Name: userSkills userSkills_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userSkills"
    ADD CONSTRAINT "userSkills_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9202 (class 2606 OID 164537)
-- Name: userSkills userSkills_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userSkills"
    ADD CONSTRAINT "userSkills_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9203 (class 2606 OID 164542)
-- Name: userSkills userSkills_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userSkills"
    ADD CONSTRAINT "userSkills_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9204 (class 2606 OID 164547)
-- Name: userTasks userTasks_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userTasks"
    ADD CONSTRAINT "userTasks_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9205 (class 2606 OID 164552)
-- Name: userTasks userTasks_tasks_stagesID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userTasks"
    ADD CONSTRAINT "userTasks_tasks_stagesID_fkey" FOREIGN KEY ("tasks_stagesID") REFERENCES public.tasks_stages("tasks_stagesID") ON UPDATE CASCADE;


--


-- TOC entry 9206 (class 2606 OID 164557)
-- Name: userTasks userTasks_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userTasks"
    ADD CONSTRAINT "userTasks_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9207 (class 2606 OID 164562)
-- Name: userTasks userTasks_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userTasks"
    ADD CONSTRAINT "userTasks_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9208 (class 2606 OID 164567)
-- Name: userTrackings userTrackings_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userTrackings"
    ADD CONSTRAINT "userTrackings_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9209 (class 2606 OID 164572)
-- Name: userTrackings userTrackings_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."userTrackings"
    ADD CONSTRAINT "userTrackings_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9210 (class 2606 OID 164577)
-- Name: vehicleUsages vehicleUsages_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."vehicleUsages"
    ADD CONSTRAINT "vehicleUsages_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9211 (class 2606 OID 164582)
-- Name: visitFormCustomizeValues visitFormCustomizeValues_visitFormCustomizeID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."visitFormCustomizeValues"
    ADD CONSTRAINT "visitFormCustomizeValues_visitFormCustomizeID_fkey" FOREIGN KEY ("visitFormCustomizeID") REFERENCES public."visitFormCustomizes"("visitFormCustomizeID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9212 (class 2606 OID 164587)
-- Name: visitFormCustomizes visitFormCustomizes_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."visitFormCustomizes"
    ADD CONSTRAINT "visitFormCustomizes_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9213 (class 2606 OID 164592)
-- Name: visitPurposes visitPurposes_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."visitPurposes"
    ADD CONSTRAINT "visitPurposes_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9214 (class 2606 OID 164597)
-- Name: visitReportCustomizeValues visitReportCustomizeValues_visitID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."visitReportCustomizeValues"
    ADD CONSTRAINT "visitReportCustomizeValues_visitID_fkey" FOREIGN KEY ("visitID") REFERENCES public.visits("visitID") ON UPDATE CASCADE;


--


-- TOC entry 9215 (class 2606 OID 164602)
-- Name: visitReportCustomizeValues visitReportCustomizeValues_visitReportCustomizeID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."visitReportCustomizeValues"
    ADD CONSTRAINT "visitReportCustomizeValues_visitReportCustomizeID_fkey" FOREIGN KEY ("visitReportCustomizeID") REFERENCES public."visitReportCustomizes"("visitReportCustomizeID") ON UPDATE CASCADE;


--


-- TOC entry 9216 (class 2606 OID 164607)
-- Name: visitReportCustomizes visitReportCustomizes_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."visitReportCustomizes"
    ADD CONSTRAINT "visitReportCustomizes_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9217 (class 2606 OID 164612)
-- Name: visitReportCustomizes visitReportCustomizes_visitReportMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."visitReportCustomizes"
    ADD CONSTRAINT "visitReportCustomizes_visitReportMasterID_fkey" FOREIGN KEY ("visitReportMasterID") REFERENCES public."visitReportMasters"("visitReportMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9218 (class 2606 OID 164617)
-- Name: visitReportMasters visitReportMasters_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."visitReportMasters"
    ADD CONSTRAINT "visitReportMasters_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9219 (class 2606 OID 164622)
-- Name: visitors visitors_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.visitors
    ADD CONSTRAINT "visitors_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9220 (class 2606 OID 164627)
-- Name: visits visits_assignID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.visits
    ADD CONSTRAINT "visits_assignID_fkey" FOREIGN KEY ("assignID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9221 (class 2606 OID 164632)
-- Name: visits visits_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.visits
    ADD CONSTRAINT "visits_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9222 (class 2606 OID 164637)
-- Name: visits visits_customerID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.visits
    ADD CONSTRAINT "visits_customerID_fkey" FOREIGN KEY ("customerID") REFERENCES public.customers("customerID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9223 (class 2606 OID 164642)
-- Name: visits visits_productID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.visits
    ADD CONSTRAINT "visits_productID_fkey" FOREIGN KEY ("productID") REFERENCES public.products("productID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9224 (class 2606 OID 164647)
-- Name: visits visits_visitPurposeID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public.visits
    ADD CONSTRAINT "visits_visitPurposeID_fkey" FOREIGN KEY ("visitPurposeID") REFERENCES public."visitPurposes"("visitPurposeID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9225 (class 2606 OID 164652)
-- Name: weekOffOptions weekOffOptions_weekOffPolicyID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."weekOffOptions"
    ADD CONSTRAINT "weekOffOptions_weekOffPolicyID_fkey" FOREIGN KEY ("weekOffPolicyID") REFERENCES public."weekOffPolicies"("weekOffPolicyID") ON UPDATE CASCADE;


--


-- TOC entry 9226 (class 2606 OID 164657)
-- Name: weekOffPolicies weekOffPolicies_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."weekOffPolicies"
    ADD CONSTRAINT "weekOffPolicies_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9227 (class 2606 OID 164662)
-- Name: weekOffShuffles weekOffShuffles_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."weekOffShuffles"
    ADD CONSTRAINT "weekOffShuffles_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9228 (class 2606 OID 164667)
-- Name: weekoffHolidayTrans weekoffHolidayTrans_userMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."weekoffHolidayTrans"
    ADD CONSTRAINT "weekoffHolidayTrans_userMasterID_fkey" FOREIGN KEY ("userMasterID") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9229 (class 2606 OID 164672)
-- Name: workingAreas workingAreas_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."workingAreas"
    ADD CONSTRAINT "workingAreas_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9230 (class 2606 OID 164677)
-- Name: workingAreas workingAreas_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."workingAreas"
    ADD CONSTRAINT "workingAreas_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9231 (class 2606 OID 164682)
-- Name: workingAreas workingAreas_deleteBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."workingAreas"
    ADD CONSTRAINT "workingAreas_deleteBy_fkey" FOREIGN KEY ("deleteBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9232 (class 2606 OID 164687)
-- Name: workingAreas workingAreas_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."workingAreas"
    ADD CONSTRAINT "workingAreas_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9233 (class 2606 OID 164692)
-- Name: workingLocations workingLocations_cityMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."workingLocations"
    ADD CONSTRAINT "workingLocations_cityMasterID_fkey" FOREIGN KEY ("cityMasterID") REFERENCES public."cityMasters"("cityMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9234 (class 2606 OID 164697)
-- Name: workingLocations workingLocations_companyMasterID_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."workingLocations"
    ADD CONSTRAINT "workingLocations_companyMasterID_fkey" FOREIGN KEY ("companyMasterID") REFERENCES public."companyMasters"("companyMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


--


-- TOC entry 9235 (class 2606 OID 164702)
-- Name: workingLocations workingLocations_createBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."workingLocations"
    ADD CONSTRAINT "workingLocations_createBy_fkey" FOREIGN KEY ("createBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE;


--


-- TOC entry 9236 (class 2606 OID 164707)
-- Name: workingLocations workingLocations_updateBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: musterbox_migrator
--

ALTER TABLE ONLY public."workingLocations"
    ADD CONSTRAINT "workingLocations_updateBy_fkey" FOREIGN KEY ("updateBy") REFERENCES public."userMasters"("userMasterID") ON UPDATE CASCADE ON DELETE SET NULL;


-- Completed on 2026-12-04 17:41:59

--
-- PostgreSQL database dump complete
--




