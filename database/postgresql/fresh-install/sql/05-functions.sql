-- Exact 45 PostgreSQL function DDL definitions extracted from the schema-only dump.

ALTER DEFAULT PRIVILEGES FOR ROLE musterbox_migrator
    REVOKE EXECUTE ON FUNCTIONS FROM PUBLIC;

-- Name: getcompanycount(); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.getcompanycount() RETURNS integer
    LANGUAGE plpgsql
    AS $$
            declare
                total integer;
            BEGIN
            SELECT count(*) into total FROM public."companyMasters";
            RETURN total;
            END;
            $$;



-- Name: ms_fun_addleavebalancecompanywise(integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_addleavebalancecompanywise(companyid integer) RETURNS TABLE(leavetranid integer, leaveid integer, leave_max_days integer, leave_per_days double precision, add_per_month_leave numeric)
    LANGUAGE plpgsql
    AS $$
                    BEGIN
                          RETURN QUERY
                            select "LeaveTranId","LeaveID","Leave_Max_Days","Leave_per_Days" 
                            ,(("Leave_Max_Days")::decimal/12) as Add_per_month_Leave
                            from public."hrLeaveTypes"
                            where "Leave_Allow"='Y' and "status"=1 and "Leave_Max_Days"<>0 and "companyMasterID"=companyID;
                    END;
                    $$;



-- Name: ms_fun_branchwiseattendance(integer, date, date); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_branchwiseattendance(cmid integer, fromdate date, todate date) RETURNS TABLE(companyname character varying, employeename character varying, cmpid integer, usermasterid integer, attendancedate date, inhrs character varying, outhrs character varying, lateby character varying, earlyby character varying, fulldayhalfday double precision, punchintime_varchar character varying, punchouttime_varchar character varying, shiftid integer, shiftname character varying, starttime character varying, endtime character varying, totalhours double precision, workinghours character varying)
    LANGUAGE plpgsql
    AS $$
            DECLARE 
                var_r record;  
				var_r2 record;
				var_r3 record;
				intime varchar;
				outtime varchar;
				lateby varchar;
				earlyby varchar;
				attday float;
				punchintime timestamp without time zone ;
				punchouttime timestamp without time zone ;
				punchintime_varchar varchar;
				punchouttime_varchar varchar;
				Shiftid int;
				shiftName varchar;
				starttime varchar;
				endtime varchar;
				totalhours float;
				workingHours varchar ;
                BEGIN
                  drop table if exists temp_structure;
				 
                  create temp table temp_structure (
					  		companyName varchar, 
				 			 EmployeeName varchar,cmpid integer, usermasterid integer,
				 			  AttendanceDate date,InHrs varchar,OutHrs varchar,
				  			 LateBy varchar,EarlyBy varchar,fulldayhalfday float,punchintime_varchar varchar,punchouttime_varchar varchar
					  		 ,Shiftid int,shiftName varchar,starttime varchar,endtime varchar ,totalhours float,workingHours varchar
                             );                
               
                FOR var_r IN(
                               
								select 
								CM."companyName" as companyName,
								UM."displayName" as EmployeeName,UM."userNumber" as userNumber,
								UM."userMasterID" as userMasterID,CM."companyMasterID" as companyMasterID
								from  public."userMasters" as UM 
								Left outer join public."companyMasters" as CM on UM."companyMasterId"=CM."companyMasterID"
								where UM."status"=1 and  UM."userMasterID" in
								(
									select "userMasterID" from public."userMasters" where "companyMasterId" in (select "companyMasterID" from public."companyMasters" where "companyMasterID"=cmid
									union all
									select "companyMasterID" from public."companyMasters" where "parentCompanyMasterID"=cmid
								) and "status"=1

								)
								
														
					
                            )  
                LOOP
						FOR var_r3 IN(
              					select generate_series(fromdate, todate, '1 day'::interval)::date AS CalcDate
							)
					
						LOOP
						
								
						select "InHrs" into intime from "attendanceTransactions" 	where "userMasterID"=var_r.userMasterID and "AttendanceDate" = var_r3.CalcDate;
						
						select "OutHrs" into outtime from "attendanceTransactions" 	where "userMasterID"=var_r.userMasterID and "AttendanceDate" = var_r3.CalcDate;
							
						select "LateBy" into lateby from "attendanceTransactions" 	where "userMasterID"=var_r.userMasterID and "AttendanceDate" = var_r3.CalcDate;
								
						select "EarlyBy" into earlyby from "attendanceTransactions" 	where "userMasterID"=var_r.userMasterID and "AttendanceDate" = var_r3.CalcDate;
								
						select coalesce("attendanceTransactions"."fulldayhalfday",0) into attday from "attendanceTransactions" 	where "userMasterID"=var_r.userMasterID and "AttendanceDate" = var_r3.CalcDate;
						
						select "InDatetime" into punchintime from "attendanceTransactions" 	where "userMasterID"=var_r.userMasterID and "AttendanceDate" = var_r3.CalcDate;
						select "OutDateTime" into punchouttime from "attendanceTransactions" 	where "userMasterID"=var_r.userMasterID and "AttendanceDate" = var_r3.CalcDate;
						
						punchintime_varchar :=TO_CHAR( punchintime,'DD-MM-YYYY HH12:MIPM');
						punchouttime_varchar :=TO_CHAR( punchouttime,'DD-MM-YYYY HH12:MIPM');
						
						select cast("Shift" AS int) into Shiftid from "attendanceTransactions" 	where "userMasterID"=var_r.userMasterID and "AttendanceDate" = var_r3.CalcDate;
						
						select Sf."shiftName" into shiftName from "shifts" as Sf inner join "shiftTimes" as SfT
						on Sf."shiftID"=SfT."shiftID"
						where Sf."shiftID"=Shiftid;
						
						
						
						select SfT."statTime" into starttime from "shifts" as Sf inner join "shiftTimes" as SfT
						on Sf."shiftID"=SfT."shiftID"
						where Sf."shiftID"=Shiftid;
						
						
						select SfT."endtime" into endtime from "shifts" as Sf inner join "shiftTimes" as SfT
						on Sf."shiftID"=SfT."shiftID"
						where Sf."shiftID"=Shiftid;
						
						
						select Sft."totalhours" into totalhours from "shifts" as Sf inner join "shiftTimes" as SfT
						on Sf."shiftID"=SfT."shiftID"
						where Sf."shiftID"=Shiftid;
						
						
						select "OutDateTime"-"InDatetime" into workingHours from "attendanceTransactions" 	where "userMasterID"=var_r.userMasterID and "AttendanceDate" = var_r3.CalcDate;
						

						
				  		INSERT INTO temp_structure VALUES (
							var_r.companyName,							
				  			var_r.EmployeeName,							
							var_r.companyMasterID,
							var_r.userMasterID,				  			
							var_r3.CalcDate,
							intime,
							outtime,
							lateby,
							earlyby,
					 		attday,
							punchintime_varchar,
							punchouttime_varchar,
							Shiftid,
							shiftName,
							starttime,
							endtime,
							totalhours,
							workingHours
							);
							
						
						
						
						
				  END LOOP;	
				  
                END LOOP;
                 RETURN QUERY select * from temp_structure order by attendanceDate;
                END; 
        
$$;



-- Name: ms_fun_branchwiseattendance(integer, date, date, integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_branchwiseattendance(cmid integer, fromdate date, todate date, branchid integer) RETURNS TABLE(companyname character varying, branchname character varying, branchcode character varying, branchaddress character varying, displayname character varying, applicabledate date, enddate date, cmpid integer, usermasterid integer, attendancedate date, inhrs character varying, outhrs character varying, lateby character varying, earlyby character varying, fulldayhalfday double precision, punchintime_varchar character varying, punchouttime_varchar character varying, shiftid integer, shiftname character varying, starttime character varying, endtime character varying, totalhours double precision, otdata character varying)
    LANGUAGE plpgsql
    AS $$
            DECLARE 
                var_r record;  
				--var_r2 record;
				--var_r3 record;
				intime varchar;
				outtime varchar;
				lateby varchar;
				earlyby varchar;
				attday float;
				punchintime timestamp without time zone ;
				punchouttime timestamp without time zone ;
				punchintime_varchar varchar;
				punchouttime_varchar varchar;
				Shiftid int;
				shiftName varchar;
				starttime varchar;
				endtime varchar;
				totalhours float;				
				Overtimequery int;
                BEGIN
                  drop table if exists temp_structure;
				 
                  create temp table temp_structure (
					  		companyName varchar, branchName varchar, branchCode varchar,branchAddress varchar,
				 			 displayName varchar,applicableDate date,endDate date,cmpid integer, usermasterid integer,
				 			  AttendanceDate date,InHrs varchar,OutHrs varchar,
				  			 LateBy varchar,EarlyBy varchar,fulldayhalfday float,punchintime_varchar varchar,punchouttime_varchar varchar
					  		 ,Shiftid int,shiftName varchar,starttime varchar,endtime varchar ,totalhours float,OTData varchar
                             );                
               
                FOR var_r IN(
                               
							/*	select 
								CM."companyName" as companyName,BM."branchName" as branchName,BM."branchCode" as branchCode,
								BM."branchAddress" as branchAddress,UM."displayName" as displayName,UM."userNumber" as userNumber,
								EB."applicableDate" as applicableDate,coalesce(EB."endDate",todate) endDate,UM."userMasterID" as userMasterID,CM."companyMasterID" as companyMasterID
								from public."employeeBranches" as EB 
								left outer join public."branchMasters" as BM on EB."branchID"=BM."branchMasterID"
								Left outer join public."userMasters" as UM on EB."userMasterID"=UM."userMasterID"
								Left outer join public."companyMasters" as CM on UM."companyMasterId"=CM."companyMasterID"
								where EB."status"=1 and EB."userMasterID" in
								(
									select "userMasterID" from public."userMasters" where "companyMasterId" in (select "companyMasterID" from public."companyMasters" where "companyMasterID"=cmid
									union all
									select "companyMasterID" from public."companyMasters" where "parentCompanyMasterID"=cmid
								) and "status"=1

								)
								--and EB."applicableDate" between fromdate and todate	
								and EB."status"=1
								and EB."applicableDate" <= todate	
								and BM."branchMasterID"=branchID*/
					
					
								select  CM."companyName" as companyName,BM."branchName" as branchName,BM."branchCode" as branchCode,
								BM."branchAddress" as branchAddress,UM."displayName" as displayName,UM."userNumber" as userNumber,
								att."AttendanceDate" as AttendanceDate,att."AttendanceDate" as endDate,UM."userMasterID" as userMasterID,CM."companyMasterID" as companyMasterID,
								att."InHrs" as InHrs,att."OutHrs" as OutHrs,att."LateBy" as LateBy,att."EarlyBy" as EarlyBy,coalesce(att."fulldayhalfday",0) as fulldayhalfday,
					            att."InDatetime" as InDatetime,att."OutDateTime" as OutDateTime,cast(att."Shift" AS int) as Shiftid ,
								att."AttendanceTransID" as AttendanceTransID
								--,case when coalesce((select Count(*) from "OverTimeCalculations" where "AttendanceTransID"=att."AttendanceTransID"),0)>=1 Then 'OverTime' else 'Not OverTime' end as OTData,
								--att."branchID" as branchID
								 from "attendanceTransactions" as att Inner join public."userMasters" as UM on
								att."userMasterID"=UM."userMasterID" Inner join public."companyMasters" as CM on UM."companyMasterId"=CM."companyMasterID"
								inner join public."employeeBranches" as EB on att."branchID"=EB."branchID" and EB."userMasterID"=att."userMasterID"
								inner join public."branchMasters" as BM on EB."branchID"=BM."branchMasterID" 
								where 					
							--and att."userMasterID" in
									--(
										--select "userMasterID" from public."userMasters" where "companyMasterId" in (select "companyMasterID" from public."companyMasters" where "companyMasterID"=cmid
										--union all
										--select "companyMasterID" from public."companyMasters" where "parentCompanyMasterID"=cmid)
									--)
									CM."companyMasterID"=cmid
								and att."AttendanceDate" between fromdate and todate 
								and BM."branchMasterID"=branchID
					
                            )  
                LOOP
						--FOR var_r3 IN(
              				--	select generate_series(fromdate, todate, '1 day'::interval)::date AS CalcDate
						--	)
					
						--LOOP
						
						/*		
						select "InHrs" into intime from "attendanceTransactions" 	where "userMasterID"=var_r.userMasterID and "AttendanceDate" = var_r3.CalcDate;
						
						select "OutHrs" into outtime from "attendanceTransactions" 	where "userMasterID"=var_r.userMasterID and "AttendanceDate" = var_r3.CalcDate;
							
						select "LateBy" into lateby from "attendanceTransactions" 	where "userMasterID"=var_r.userMasterID and "AttendanceDate" = var_r3.CalcDate;
								
						select "EarlyBy" into earlyby from "attendanceTransactions" 	where "userMasterID"=var_r.userMasterID and "AttendanceDate" = var_r3.CalcDate;
								
						select coalesce("attendanceTransactions"."fulldayhalfday",0) into attday from "attendanceTransactions" 	where "userMasterID"=var_r.userMasterID and "AttendanceDate" = var_r3.CalcDate;
						
						select "InDatetime" into punchintime from "attendanceTransactions" 	where "userMasterID"=var_r.userMasterID and "AttendanceDate" = var_r3.CalcDate;
						select "OutDateTime" into punchouttime from "attendanceTransactions" 	where "userMasterID"=var_r.userMasterID and "AttendanceDate" = var_r3.CalcDate;
						
						punchintime_varchar :=TO_CHAR( punchintime,'DD-MM-YYYY HH12:MIPM');
						punchouttime_varchar :=TO_CHAR( punchouttime,'DD-MM-YYYY HH12:MIPM');
						
						select cast("Shift" AS int) into Shiftid from "attendanceTransactions" 	where "userMasterID"=var_r.userMasterID and "AttendanceDate" = var_r3.CalcDate;
						*/
						
						
						intime:=var_r.InHrs;
						outtime:=var_r.OutHrs;
						lateby:=var_r.LateBy;
						earlyby:=var_r.EarlyBy;
						attday:=var_r.fulldayhalfday;
						punchintime:=var_r.InDatetime;
						punchouttime:=var_r.OutDateTime;
						Shiftid:=var_r.Shiftid;
						
						punchintime_varchar :=TO_CHAR( punchintime,'DD-MM-YYYY HH12:MIPM');
						punchouttime_varchar :=TO_CHAR( punchouttime,'DD-MM-YYYY HH12:MIPM');
						
						select Count(*) into Overtimequery from "OverTimeCalculations" where "AttendanceTransID"=var_r.AttendanceTransID;
						
						if (Overtimequery>=1) then
							OTData:='OverTime';
						else
							OTData:= 'Not OverTime';
						end if;
						
						select Sf."shiftName" into shiftName from "shifts" as Sf inner join "shiftTimes" as SfT
						on Sf."shiftID"=SfT."shiftID"
						where Sf."shiftID"=Shiftid;
						
						
						
						select SfT."statTime" into starttime from "shifts" as Sf inner join "shiftTimes" as SfT
						on Sf."shiftID"=SfT."shiftID"
						where Sf."shiftID"=Shiftid;
						
						
						select SfT."endtime" into endtime from "shifts" as Sf inner join "shiftTimes" as SfT
						on Sf."shiftID"=SfT."shiftID"
						where Sf."shiftID"=Shiftid;
						
						
						select Sft."totalhours" into totalhours from "shifts" as Sf inner join "shiftTimes" as SfT
						on Sf."shiftID"=SfT."shiftID"
						where Sf."shiftID"=Shiftid;
						
						

						
				  		INSERT INTO temp_structure VALUES (
							var_r.companyName,
							var_r.branchName, 
							var_r.branchCode,
							var_r.branchAddress,
				  			var_r.displayName,
							var_r.AttendanceDate,
							var_r.endDate,
							var_r.companyMasterID,
							var_r.userMasterID,				  			
							var_r.AttendanceDate,
							intime,
							outtime,
							lateby,
							earlyby,
					 		attday,
							punchintime_varchar,
							punchouttime_varchar,
							Shiftid,
							shiftName,
							starttime,
							endtime,
							totalhours,
							OTData
							);
							
						
						
						
						
				  --END LOOP;	
				  
                END LOOP;
                 RETURN QUERY select * from temp_structure order by attendanceDate;
                END; 
        
$$;



-- Name: ms_fun_branchwiseattendance(integer, date, date, character varying); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_branchwiseattendance(cmid integer, fromdate date, todate date, branch character varying) RETURNS TABLE(companyname character varying, branchname character varying, branchcode character varying, branchaddress character varying, displayname character varying, applicabledate date, enddate date, cmpid integer, usermasterid integer, indatetime timestamp with time zone, outdatetime timestamp with time zone, attendancedate date, inhrs character varying, outhrs character varying, lateby character varying, earlyby character varying, fulldayhalfday double precision, punchintime_varchar character varying, punchouttime_varchar character varying, shiftid integer, shiftname character varying, starttime character varying, endtime character varying, totalhours double precision)
    LANGUAGE plpgsql
    AS $$
            DECLARE 
                var_r record;  
				var_r2 record;
				var_r3 record;
				intime varchar;
				outtime varchar;
				lateby varchar;
				earlyby varchar;
				attday float;
				punchintime timestamp with time zone ;
				punchouttime timestamp with time zone ;
				punchintime_varchar varchar;
				punchouttime_varchar varchar;
				Shiftid int;
				shiftName varchar;
				starttime varchar;
				endtime varchar;
				totalhours float;
                BEGIN
                  drop table if exists temp_structure;
				 
                  create temp table temp_structure (
					  		companyName varchar, branchName varchar, branchCode varchar,branchAddress varchar,
				 			 displayName varchar,applicableDate date,endDate date,cmpid integer, usermasterid integer,
				 			 InDatetime timestamp with time zone ,OutDateTime timestamp with time zone ,AttendanceDate date,InHrs varchar,OutHrs varchar,
				  			 LateBy varchar,EarlyBy varchar,fulldayhalfday float,punchintime_varchar varchar,punchouttime_varchar varchar
					  		 ,Shiftid int,shiftName varchar,starttime varchar,endtime varchar ,totalhours float
                             );                
               
                FOR var_r IN(
                               
								select 
								CM."companyName" as companyName,BM."branchName" as branchName,BM."branchCode" as branchCode,
								BM."branchAddress" as branchAddress,UM."displayName" as displayName,UM."userNumber" as userNumber,
								EB."applicableDate" as applicableDate,coalesce(EB."endDate",todate) endDate,UM."userMasterID" as userMasterID,CM."companyMasterID" as companyMasterID
								from public."employeeBranches" as EB 
								left outer join public."branchMasters" as BM on EB."branchID"=BM."branchMasterID"
								Left outer join public."userMasters" as UM on EB."userMasterID"=UM."userMasterID"
								Left outer join public."companyMasters" as CM on UM."companyMasterId"=CM."companyMasterID"
								where EB."status"=1 and EB."userMasterID" in
								(
									select "userMasterID" from public."userMasters" where "companyMasterId" in (select "companyMasterID" from public."companyMasters" where "companyMasterID"=cmid
									union all
									select "companyMasterID" from public."companyMasters" where "parentCompanyMasterID"=cmid
								) and "status"=1

								)
								--and EB."applicableDate" between fromdate and todate	
								and EB."status"=1
								and EB."applicableDate" <= todate	
								and BM."branchName"=branch
					
                            )  
                LOOP
						FOR var_r3 IN(
              					select generate_series(fromdate, todate, '1 day'::interval)::date AS CalcDate
							)
					
						LOOP
						
								
						select "InHrs" into intime from "attendanceTransactions" 	where "userMasterID"=var_r.userMasterID and "AttendanceDate" = var_r3.CalcDate;
						
						select "OutHrs" into outtime from "attendanceTransactions" 	where "userMasterID"=var_r.userMasterID and "AttendanceDate" = var_r3.CalcDate;
							
						select "LateBy" into lateby from "attendanceTransactions" 	where "userMasterID"=var_r.userMasterID and "AttendanceDate" = var_r3.CalcDate;
								
						select "EarlyBy" into earlyby from "attendanceTransactions" 	where "userMasterID"=var_r.userMasterID and "AttendanceDate" = var_r3.CalcDate;
								
						select coalesce("attendanceTransactions"."fulldayhalfday",0) into attday from "attendanceTransactions" 	where "userMasterID"=var_r.userMasterID and "AttendanceDate" = var_r3.CalcDate;
						
						select "InDatetime" into punchintime from "attendanceTransactions" 	where "userMasterID"=var_r.userMasterID and "AttendanceDate" = var_r3.CalcDate;
						select "OutDateTime" into punchouttime from "attendanceTransactions" 	where "userMasterID"=var_r.userMasterID and "AttendanceDate" = var_r3.CalcDate;
						
						punchintime_varchar :=TO_CHAR( punchintime,'DD-MM-YYYY HH12:MIPM');
						punchouttime_varchar :=TO_CHAR( punchouttime,'DD-MM-YYYY HH12:MIPM');
						
						select cast("Shift" AS int) into Shiftid from "attendanceTransactions" 	where "userMasterID"=var_r.userMasterID and "AttendanceDate" = var_r3.CalcDate;
						
						select Sf."shiftName" into shiftName from "shifts" as Sf inner join "shiftTimes" as SfT
						on Sf."shiftID"=SfT."shiftID"
						where Sf."shiftID"=Shiftid;
						
						
						
						select SfT."statTime" into starttime from "shifts" as Sf inner join "shiftTimes" as SfT
						on Sf."shiftID"=SfT."shiftID"
						where Sf."shiftID"=Shiftid;
						
						
						select SfT."endtime" into endtime from "shifts" as Sf inner join "shiftTimes" as SfT
						on Sf."shiftID"=SfT."shiftID"
						where Sf."shiftID"=Shiftid;
						
						
						select Sft."totalhours" into totalhours from "shifts" as Sf inner join "shiftTimes" as SfT
						on Sf."shiftID"=SfT."shiftID"
						where Sf."shiftID"=Shiftid;
						
						

						
				  		INSERT INTO temp_structure VALUES (
							var_r.companyName,
							var_r.branchName, 
							var_r.branchCode,
							var_r.branchAddress,
				  			var_r.displayName,
							var_r.applicableDate,
							var_r.endDate,
							var_r.companyMasterID,
							var_r.userMasterID,
				  			punchintime,
							punchouttime,
							var_r3.CalcDate,
							intime,
							outtime,
							lateby,
							earlyby,
					 		attday,
							punchintime_varchar,
							punchouttime_varchar,
							Shiftid,
							shiftName,
							starttime,
							endtime,
							totalhours
							);
							
						
						
						
						
				  END LOOP;	
				  
                END LOOP;
                 RETURN QUERY select * from temp_structure order by attendanceDate;
                END; 
        
$$;



-- Name: ms_fun_expense_auth_data(integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_expense_auth_data(authuserid integer) RETURNS TABLE(authname character varying, expensename character varying, userexpenseid integer, visitid integer, authusermasterid bigint, toursmasterid integer, expense_date date, expensecategoryid integer, createby bigint, authorizationstatus integer, userexpensetransactionid integer, expenseheadid integer, expenseamount double precision, expensehead character varying, description text, version integer, authmobilenumber character varying, usermobilenumber character varying, attachfile text, authstatus integer, remarks text, authorizationrequestid integer, productname character varying, productid integer, companymasterid integer, companyname character varying)
    LANGUAGE sql STABLE PARALLEL SAFE
    AS $$

      		/*select AuthEmp."displayName" as AuthName,vEmp."displayName",ExpCreate."userExpenseID",
				ExpCreate."visitID",ExpAuth."userMasterID" authUsermasterid,ExpCreate."ToursMasterID",ExpCreate."expense_date",
				ExpCreate."expenseCategoryId",ExpCreate."createBy",ExpCreate."authorizationStatus",
				ExpTran."userExpenseTransactionID",ExpTran."expenseHeadId",ExpTran."expenseAmount",ExpHead."expenseHead",
				ExpTran."description",ExpTran."version",AuthEmp."userNumber" as AuthMobileNumber
				,vEmp."userNumber" as UserMobileNumber,dept."departmentName",desig."designationName"
				,BM."branchMasterID",BM."branchName",ExpTran."attachFile",ExpAuth."authstatus",ExpAuth."remarks" ,ExpAuth."AuthorizationRequestId",coalesce(ps."productName", 'N/A') as productName
				,coalesce(ps."productID",0) as productID,CM."companyMasterID",CM."companyName" 
				from "userExpenses" as ExpCreate inner join "userExpenseTransactions" as ExpTran
				on ExpCreate."userExpenseID"=ExpTran."userExpenseID" inner join "expenseAuthorizations" as ExpAuth
				on ExpTran."userExpenseTransactionID"=ExpAuth."ReferenceID" Inner join  public."userMasters" AS vEmp
				on vEmp."userMasterID"=ExpCreate."createBy"
				LEFT JOIN "employeeDesignations" empdesig ON vEmp."userMasterID" = empdesig."userMasterID" AND empdesig."endDate" IS NULL and empdesig."status" = 1 
				LEFT JOIN "employeeDepartments" empdept ON vEmp."userMasterID" = empdept."userMasterID" AND empdept."endDate" IS NULL  AND empdept."status" = 1
				LEFT JOIN "employeeJoiningDetails" empdetails ON vEmp."userMasterID" = empdetails."userMasterID"		 
				LEFT JOIN "departments" dept ON empdept."departmentID" = dept."departmentId"
				LEFT JOIN "designations" desig ON empdesig."designationID" = desig."designationId"
				Left Join public."companyMasters" as CM on vEmp."companyMasterId"=CM."companyMasterID" 
				Left join  public."userMasters" AS AuthEmp on ExpAuth."userMasterID"=AuthEmp."userMasterID"
				inner join "expenseHeads" as ExpHead on  ExpTran."expenseHeadId"=ExpHead."expenseHeadId"
				Left Join public."employeeBranches" as EB on vEmp."userMasterID" = EB."userMasterID" and EB."endDate" IS NULL AND EB."status" = 1
				left outer join public."branchMasters" as BM on EB."branchID"=BM."branchMasterID"
				left OUTER join visits as vs on ExpCreate."visitID"=vs."visitID"
				left outer join products as ps on vs."productID"=ps."productID"*/
				
				
						select AuthEmp."displayName" as AuthName,vEmp."displayName",ExpCreate."userExpenseID",
						ExpCreate."visitID",ExpAuth."userMasterID" authUsermasterid,ExpCreate."ToursMasterID",ExpCreate."expense_date",
						ExpHead."expenseCategoryId",ExpCreate."createBy",ExpTran."authorizationStatus",
						ExpTran."userExpenseTransactionID",ExpTran."expenseHeadId",ExpTran."expenseAmount",ExpHead."expenseHead",
						ExpTran."description",ExpTran."version",AuthEmp."userNumber" as AuthMobileNumber
						,vEmp."userNumber" as UserMobileNumber,ExpTran."attachFile",ExpAuth."authstatus",ExpAuth."remarks" ,ExpAuth."AuthorizationRequestId",coalesce(ps."productName", 'N/A') as productName
						,coalesce(ps."productID",0) as productID,CM."companyMasterID",CM."companyName" 
						from "userExpenses" as ExpCreate inner join "userExpenseTransactions" as ExpTran
						on ExpCreate."userExpenseID"=ExpTran."userExpenseID" inner join "expenseAuthorizations" as ExpAuth
						on ExpTran."userExpenseTransactionID"=ExpAuth."ReferenceID" Inner join  public."userMasters" AS vEmp
						on vEmp."userMasterID"=ExpCreate."createBy"
						LEFT JOIN "employeeJoiningDetails" empdetails ON vEmp."userMasterID" = empdetails."userMasterID"		 
					   Left Join public."companyMasters" as CM on vEmp."companyMasterId"=CM."companyMasterID" 
						Left join  public."userMasters" AS AuthEmp on ExpAuth."userMasterID"=AuthEmp."userMasterID"
						inner join "expenseHeads" as ExpHead on  ExpTran."expenseHeadId"=ExpHead."expenseHeadId"	
						left OUTER join visits as vs on ExpCreate."visitID"=vs."visitID"
						left outer join products as ps on vs."productID"=ps."productID"

				where   ExpTran."authorizationStatus" not in(0,3,4) and ExpAuth."authstatus"=2 and ExpAuth."userMasterID"=AuthUserID; 	
		
	
$$;



-- Name: ms_fun_fulldayhalfdaycalculation(integer, character varying, numeric); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_fulldayhalfdaycalculation(shiftid integer, dayname character varying, totalworkmin numeric) RETURNS TABLE(fulldayhalfday numeric)
    LANGUAGE plpgsql
    AS $$
                DECLARE 
                                                                    
                            attcalculation numeric;
                            shittothr numeric;
                            secondhalfday numeric;
                            Mindif numeric;
                            TotalHrs numeric;
                            TEMPNUM numeric;
                BEGIN
                    drop table if exists temp_structure;
                    create temp table temp_structure (					  		
                                        AttCalc numeric                      
                                        );
                                        
                            select  cast(coalesce("totalhours",0) as numeric) from public."shiftTimes" where "shiftID"=shiftID and trim("day")=trim(Dayname) into shittothr;
                            
                            select * from public.ms_fun_min_to_hrs(CAST(TotalWorkMin  as integer)) Into TotalHrs;
                            
                            select "totalhourshalfday" from "shiftTimes" where "shiftID"=shiftID and "day"=trim(Dayname) Into TEMPNUM;
                            
							RAISE NOTICE 'Value: % % % ', shittothr,TotalHrs,TEMPNUM;
                            IF TotalHrs !=0 THEN
                                IF TotalHrs>=shittothr THEN
                                    attcalculation:=1;
                                ELSIF TotalHrs>=TEMPNUM THEN
                                        attcalculation:=0.5;
                                    ELSE
                                        attcalculation:=0;
                                END IF;
                            END IF;
                            
                            
                            INSERT INTO temp_structure VALUES (							
                                        attcalculation	
                                        );
                                        
                        RETURN QUERY select * from temp_structure ;
                end
                            
            
$$;



-- Name: ms_fun_getattendancecalc(integer, date, date); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_getattendancecalc(cmid integer, fromdate date, todate date) RETURNS TABLE(attendancedate date, attcalc numeric, cmpid integer, usermasterid integer, totalhr numeric, attday character varying, shiftid integer, mincalc numeric, shifthr numeric)
    LANGUAGE plpgsql
    AS $$
            DECLARE 
                var_r record;
                                             
               	attcalculation numeric;

				shittothr numeric;

				secondhalfday numeric;

				Mindif numeric;

				TEMPNUM numeric;

                BEGIN
                  drop table if exists temp_structure;
                  create temp table temp_structure (
					  		AttendanceDate date,
							AttCalc numeric,
							cmpid int,
							userMasterId int,
							TotalHr numeric,
							AttDay varchar,
					  		shiftID int,
                            Mincalc numeric,
					  		shiftHr numeric
                      
                             );
                
                attcalculation:=0;
				Mindif:=0;
                FOR var_r IN(
                               
							select coalesce((select * from public.ms_fun_min_to_hrs(CAST(att."InHrs" as integer))),0) as TotalHrs,
							to_char(att."AttendanceDate", 'Day') AS Dayname,
							att."AttendanceDate" as AttendanceDate,att."Shifthrs" as Shifthrs,att."ShiftIntime" as ShiftIntime,att."ShiftoutTime" as ShiftoutTime,
							att."userMasterID" as userMasterID,att."Panalty",att."PanaltyDeduction",
							sh."shiftID" as shiftID,sh."allowDays" as allowDays,sh."companyMasterID" as companyMasterID,sh."recuring",sh."shiftDesc"
							,coalesce((select *  from Ms_fun_shiftTimes_min(sh."shiftID",to_char(att."AttendanceDate", 'Day'))),0) as Mindiff
							from public."attendanceTransactions" as att inner join public."shifts" as sh
							on CAST(att."Shift" AS integer )=sh."shiftID"
							where  att."AttendanceDate" between  FromDate and Todate and  sh."companyMasterID"=cmid 
                            )  
                LOOP
              
				attcalculation:=0;
				Mindif:=0;
				select  coalesce("totalhours",0) from public."shiftTimes" where "shiftID"=var_r.shiftID and trim("day")=trim(var_r.Dayname) into shittothr;
				
				--select "secondhalfstarttime" from public."shiftTimes" where "shiftID"=var_r.shiftID and "day"=var_r.Dayname into secondhalfday;
				
				
				--select *  from Ms_fun_shiftTimes_min(var_r.shiftID,var_r.Dayname) Into Mindif;
				
				select * from public.ms_fun_min_to_hrs(CAST(var_r.Mindiff  as integer)) Into TEMPNUM;
				
				IF var_r.TotalHrs !=0 THEN
					IF var_r.TotalHrs>=shittothr THEN
						attcalculation:=1;
					ELSE
						IF var_r.TotalHrs<=TEMPNUM THEN
							attcalculation:=0.5;
						ELSE
					 		attcalculation:=0;
						END IF;
					END IF;
				END IF;
				
				--IF shittothr>=var_r.TotalHrs THEN
				--	attcalculation:=1;
			--	ELSE 
				--	IF Mindif<=var_r.TotalHrs THEN
				--		attcalculation:=0.5;
				--	ELSE
				--	 	attcalculation:=0;
				--	END IF;
				--END IF;
				
				
                INSERT INTO temp_structure VALUES (
							var_r.AttendanceDate,
							attcalculation,
							cmid,
							var_r.userMasterID,
							var_r.TotalHrs,
							var_r.Dayname,
							var_r.shiftID,
							TEMPNUM,
							shittothr
					
							);
                
                END LOOP;
                 RETURN QUERY select * from temp_structure ;
                END; 
           
                           
        
        $$;



-- Name: ms_fun_getdaywise_attendancecalc(integer, date, date); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_getdaywise_attendancecalc(uid integer, fromdate date, todate date) RETURNS TABLE(attcalc numeric)
    LANGUAGE plpgsql
    AS $$
             DECLARE 
                       
                        attcalculation numeric;

                        BEGIN
                          drop table if exists temp_structure;
                          create temp table temp_structure (					  		
                                    AttCalc numeric
                                     );
        
                            select sum(coalesce(att."fulldayhalfday",0)) DayAtt from public."attendanceTransactions" as att
                            where att."AttendanceDate" between  fromdate and todate and att."userMasterID"=uid into attcalculation;
        
          
                                    INSERT INTO temp_structure VALUES (							
                                                attcalculation	
                                                );
                                                
                                RETURN QUERY select * from temp_structure ;
                        end;
                                    
           $$;



-- Name: ms_fun_getfinyears(); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_getfinyears() RETURNS TABLE(fin double precision)
    LANGUAGE plpgsql
    AS $$
				DECLARE 
				loop_var INT;

            BEGIN
      			
                FOR loop_var IN 1..12 LOOP             
				RETURN QUERY	SELECT (date_part('year', now()))*100+loop_var;
   				 END LOOP;
	
            END;
            $$;



-- Name: ms_fun_gethremployeesalarymasters(integer, integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_gethremployeesalarymasters(cmpid integer, finyear integer) RETURNS TABLE(employeename character varying, salaryfieldname character varying, gradename character varying, baseoncalculation character varying, salaryfieldattanchk integer, salaryfieldside character varying, salaryfieldindex integer, salaryfieldshow character varying, salaryfieldsrno character varying, salarymasterid bigint, usermasterid integer, gradesalarystructureid bigint, employeesalaryamount double precision, employeesalaryper double precision, salaryfromyyyymm integer, payheadmasterid integer, salaryfieldround character varying, salaryfieldroundno integer, attnval integer, calcuationmonth integer, empcalcusalaryamount integer)
    LANGUAGE plpgsql
    AS $$
        BEGIN
              RETURN QUERY
            
             select SMst."employeename" as EmployeeName, PH."payheadName" as SALARYFIELDNAME,GS."gradeName" as gradeName,GS."baseOnCalculation" as  baseOnCalculation,SF."salaryFieldAttanChk" as salaryFieldAttanChk,SF."salaryFieldSide" as salaryFieldSide ,SF."salaryFieldIndex" as salaryFieldIndex, 
                                                    SF."salaryFieldShow" as salaryFieldShow,SF."salaryFieldSrNo" as salaryFieldSrNo,
                                                    SMst."salaryMasterID" as salaryMasterID,SMst."userMasterID" as userMasterID,SMst."gradeSalaryStructureID" as gradeSalaryStructureID,SMst."EmployeeSalaryAmount" as EmployeeSalaryAmount,SMst."EmployeeSalaryPer" as EmployeeSalaryPer
                                                    ,SMst."salaryFromYYYYMM" as salaryFromYYYYMM,PH."payheadMasterId" as payheadMasterId,SF."salaryFieldRound" as salaryFieldRound,SF."salaryFieldRoundNo"  as salaryFieldRoundNo, 0 as attnval
                                                    ,case when SMst."salaryCalculationAct"='S' then 30 else 26 end  as calcuationMonth,0 as EmpCalcuSalaryAmount
                                                    from public."gradeStructures" as GS 
                                                    inner join public."gradeSalaryStructures" as GSS on GS."gradeStructureID"=GSS."gradeStructureID"
                                                    inner join public."hrSalaryFields" as SF on GSS."salaryFieldID" = SF."salaryFieldID"
                                                    Inner Join public."Payheadmasters" as PH on SF."payheadMasterId" = PH."payheadMasterId"
                                                    Inner Join
                                                    (SELECT   HSM."salaryMasterID", HSM."EmployeeSalaryAmount",HSM."EmployeeSalaryPer", HSM."gradeSalaryStructureID", B.*
                                                                FROM    public."hrSalaryMasters" as HSM JOIN
                                                            (SELECT     A."salaryFromYYYYMM", vEmp."userMasterID",vEmp."displayName" as EmployeeName,vEmp."userNumber" as MobileNumber,dept."departmentName",desig."designationName",empdetails."employeeCode",empdetails."biometricCode",empdetails."dob" as DateofBirth,empdetails."joiningDate" as JoiningDate,empdetails."leavingDate",empdetails."adharCard",
																empdetails."esicNumber",empdetails."pfNumber",empdetails."pancard",bank."bankName",empdetails."bankIFSC",empdetails."bankAccountNo",case when empdetails."salaryCalculationAct"='S' then 'Shop Act' else 'Factory Act' end SalaryCalcAct,
																empdetails."employment",case when empdetails."overtime"=0 then 'No Over Time Applicable' else 'Over Time Applicable' end OverTime,empdetails."salaryCalculationAct"
																, ROW_NUMBER() OVER (partition BY A."userMasterID"
                                                             		ORDER BY "salaryFromYYYYMM" DESC) AS VN_Id	FROM        
                                                             (select distinct SM."userMasterID",SM."salaryFromYYYYMM" 
                                                                from public."gradeStructures" as GS 
                                                                inner join public."gradeSalaryStructures" as GSS on GS."gradeStructureID"=GSS."gradeStructureID"
                                                                inner join public."hrSalaryFields" as SF on GSS."salaryFieldID" = SF."salaryFieldID"
                                                                Inner Join public."Payheadmasters" as PH on SF."payheadMasterId" = PH."payheadMasterId"
                                                                Inner Join public."hrSalaryMasters" as SM on GSS."gradeSalaryStructureID" = SM."gradeSalaryStructureID"
                                                                Inner join public."userMasters" as UM on SM."userMasterID"=UM."userMasterID"
                                                                Left Outer join public."employeeJoiningDetails" as UMJD on UM."userMasterID"=UMJD."userMasterID"
                                                                where  UM."status"=1 and "leavingDate" is null and SF."salaryFieldShow"='Y' and SF."companyMasterID"=cmpid and SM."salaryFromYYYYMM"<=finyear) AS A
                                                                INNER JOIN  public."userMasters" AS vEmp ON A."userMasterID" = vEmp."userMasterID"
		 														LEFT JOIN "employeeDesignations" empdesig ON vEmp."userMasterID" = empdesig."userMasterID" AND empdesig."endDate" IS NULL
     															 LEFT JOIN "employeeDepartments" empdept ON vEmp."userMasterID" = empdept."userMasterID" AND empdept."endDate" IS NULL
     															 LEFT JOIN "employeeJoiningDetails" empdetails ON vEmp."userMasterID" = empdetails."userMasterID"
		 														 LEFT JOIN "bankMasters" bank ON empdetails."bankMasterID" = bank."bankMasterID"
    															 LEFT JOIN "departments" dept ON empdept."departmentID" = dept."departmentId"
     															 LEFT JOIN "designations" desig ON empdesig."designationID" = desig."designationId"
																 Left Join public."companyMasters" as CM on vEmp."companyMasterId"=CM."companyMasterID") AS B 
                                                                ON  HSM."userMasterID" = B."userMasterID" AND HSM."salaryFromYYYYMM"  = B."salaryFromYYYYMM"  AND B.VN_Id = 1 	WHERE  HSM."status"=1) as SMst on GSS."gradeSalaryStructureID" = SMst."gradeSalaryStructureID" where SF."salaryFieldSrNo" <>'B';
        END;
        
$$;



-- Name: ms_fun_gethremployeesalarymasters(integer, integer, integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_gethremployeesalarymasters(cmpid integer, finyear integer, userid integer) RETURNS TABLE(employeename character varying, salaryfieldname character varying, gradename character varying, baseoncalculation character varying, salaryfieldattanchk integer, salaryfieldside character varying, salaryfieldindex integer, salaryfieldshow character varying, salaryfieldsrno character varying, salarymasterid bigint, usermasterid integer, gradesalarystructureid bigint, employeesalaryamount double precision, employeesalaryper double precision, salaryfromyyyymm integer, payheadmasterid integer, salaryfieldround character varying, salaryfieldroundno integer, attnval integer, calcuationmonth integer, empcalcusalaryamount integer)
    LANGUAGE plpgsql
    AS $$
        BEGIN
              RETURN QUERY
            
            select SMst."employeename" as EmployeeName, PH."payheadName" as SALARYFIELDNAME,GS."gradeName" as gradeName,GS."baseOnCalculation" as  baseOnCalculation,SF."salaryFieldAttanChk" as salaryFieldAttanChk,SF."salaryFieldSide" as salaryFieldSide ,SF."salaryFieldIndex" as salaryFieldIndex, 
                                                    SF."salaryFieldShow" as salaryFieldShow,SF."salaryFieldSrNo" as salaryFieldSrNo,
                                                    SMst."salaryMasterID" as salaryMasterID,SMst."userMasterID" as userMasterID,SMst."gradeSalaryStructureID" as gradeSalaryStructureID,SMst."EmployeeSalaryAmount" as EmployeeSalaryAmount,SMst."EmployeeSalaryPer" as EmployeeSalaryPer
                                                    ,SMst."salaryFromYYYYMM" as salaryFromYYYYMM,PH."payheadMasterId" as payheadMasterId,SF."salaryFieldRound" as salaryFieldRound,SF."salaryFieldRoundNo"  as salaryFieldRoundNo, 0 as attnval
                                                    ,case when SMst."salaryCalculationAct"='S' then 30 else 26 end  as calcuationMonth,0 as EmpCalcuSalaryAmount
                                                    from public."gradeStructures" as GS 
                                                    inner join public."gradeSalaryStructures" as GSS on GS."gradeStructureID"=GSS."gradeStructureID"
                                                    inner join public."hrSalaryFields" as SF on GSS."salaryFieldID" = SF."salaryFieldID"
                                                    Inner Join public."Payheadmasters" as PH on SF."payheadMasterId" = PH."payheadMasterId"
                                                    Inner Join
                                                    (SELECT   HSM."salaryMasterID", HSM."EmployeeSalaryAmount",HSM."EmployeeSalaryPer", HSM."gradeSalaryStructureID", B.*
                                                                FROM    public."hrSalaryMasters" as HSM JOIN
                                                            (SELECT     A."salaryFromYYYYMM", vEmp."userMasterID",vEmp."displayName" as EmployeeName,vEmp."userNumber" as MobileNumber,dept."departmentName",desig."designationName",empdetails."employeeCode",empdetails."biometricCode",empdetails."dob" as DateofBirth,empdetails."joiningDate" as JoiningDate,empdetails."leavingDate",empdetails."adharCard",
																empdetails."esicNumber",empdetails."pfNumber",empdetails."pancard",bank."bankName",empdetails."bankIFSC",empdetails."bankAccountNo",case when empdetails."salaryCalculationAct"='S' then 'Shop Act' else 'Factory Act' end SalaryCalcAct,
																empdetails."employment",case when empdetails."overtime"=0 then 'No Over Time Applicable' else 'Over Time Applicable' end OverTime,empdetails."salaryCalculationAct"
																, ROW_NUMBER() OVER (partition BY A."userMasterID"
                                                             		ORDER BY "salaryFromYYYYMM" DESC) AS VN_Id	FROM        
                                                             (select distinct SM."userMasterID",SM."salaryFromYYYYMM" 
                                                                from public."gradeStructures" as GS 
                                                                inner join public."gradeSalaryStructures" as GSS on GS."gradeStructureID"=GSS."gradeStructureID"
                                                                inner join public."hrSalaryFields" as SF on GSS."salaryFieldID" = SF."salaryFieldID"
                                                                Inner Join public."Payheadmasters" as PH on SF."payheadMasterId" = PH."payheadMasterId"
                                                                Inner Join public."hrSalaryMasters" as SM on GSS."gradeSalaryStructureID" = SM."gradeSalaryStructureID"
                                                                Inner join public."userMasters" as UM on SM."userMasterID"=UM."userMasterID"
                                                                Left Outer join public."employeeJoiningDetails" as UMJD on UM."userMasterID"=UMJD."userMasterID"
                                                                where  UM."status"=1 and "leavingDate" is null and SF."salaryFieldShow"='Y' and SF."companyMasterID"=cmpid and SM."salaryFromYYYYMM"<=finyear AND UM."userMasterID"=userid) AS A
                                                                INNER JOIN  public."userMasters" AS vEmp ON A."userMasterID" = vEmp."userMasterID"
		 														LEFT JOIN "employeeDesignations" empdesig ON vEmp."userMasterID" = empdesig."userMasterID" AND empdesig."endDate" IS NULL
     															 LEFT JOIN "employeeDepartments" empdept ON vEmp."userMasterID" = empdept."userMasterID" AND empdept."endDate" IS NULL
     															 LEFT JOIN "employeeJoiningDetails" empdetails ON vEmp."userMasterID" = empdetails."userMasterID"
		 														 LEFT JOIN "bankMasters" bank ON empdetails."bankMasterID" = bank."bankMasterID"
    															 LEFT JOIN "departments" dept ON empdept."departmentID" = dept."departmentId"
     															 LEFT JOIN "designations" desig ON empdesig."designationID" = desig."designationId"
																 Left Join public."companyMasters" as CM on vEmp."companyMasterId"=CM."companyMasterID") AS B 
                                                                ON  HSM."userMasterID" = B."userMasterID" AND HSM."salaryFromYYYYMM"  = B."salaryFromYYYYMM"  AND B.VN_Id = 1 	WHERE  HSM."status"=1) as SMst on GSS."gradeSalaryStructureID" = SMst."gradeSalaryStructureID" where SF."salaryFieldSrNo" <>'B';
        END;
        
$$;



-- Name: ms_fun_gethrleavemonthlytrans(integer, integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_gethrleavemonthlytrans(cmid integer, finyear integer) RETURNS TABLE(leavename character varying, leavedesc character varying, leaveid integer, companyid integer, allowonh character varying, leaveallow character varying, eff_total integer, allowfieldentry character varying, attntranid bigint, usermasterid bigint, leavetranid bigint, attnyearmon integer, monworkdays integer, attnval double precision, mondays integer, employeename character varying, totalleavedays double precision, fromdate date, todate date, salarycalcact character varying, attcalc double precision)
    LANGUAGE plpgsql
    AS $$
                                            DECLARE 
                                            var_r record;
                                            AttnTranID Bigint;
                                            UserIDd bigINT;
                                            LeaveTranID Bigint;
                                            attnyearmon INT;
                                            monworkdays INT;
                                            AttnVal float;
                                            MonDays int;
                                            EmployeeName varchar;
                                            fdate date;
                                            tdate date;
                                            fyear varchar;
                                            salaryCalcAct varchar;
                                            joinDate date;
                                            AttCalc float;
											totalMonth int;
											totalweekoff int;
                                        BEGIN
                                            drop table if exists temp_structure;
                                                create temp table temp_structure (
                                                    leavename VARCHAR,
                                                    leavedesc VARCHAR,
                                                    leaveid INT,
                                                    companyID int,
                                                    allowOnH varchar,
                                                    leaveallow varchar,
                                                    eff_total INT,
                                                    allowfieldentry varchar,
                                                    AttnTranID Bigint,
                                                    UserID bigINT,
                                                    LeaveTranID Bigint,
                                                    attnyearmon INT,
                                                    monworkdays INT,
                                                    AttnVal float,
                                                    MonDays int,
                                                    EmployeeName varchar,
                                                    TotalLeaveDays float,
                                                    fromdate date,
                                                    todate date,
                                                    salaryCalcAct varchar,
                                                    AttCalc float
                                            );
                                            
                                            fyear=CAST ( finyear AS varchar );
                                            SELECT (date_trunc('MONTH', (fyear||'01')::date) + INTERVAL '1 MONTH - 1 day')::DATE  INTO tdate;
                                
                                            SELECT (date_trunc('MONTH', (fyear||'01')::date) + INTERVAL '0 MONTH - 0 day')::DATE  INTO fdate;
                                                            
                                            FOR var_r IN(
                                                select  UM."displayName" as EmpName,UM."userMasterID" as userMasterID ,LM."LeaveName" as leavename,LM."LeaveDesc" as leavedesc,
                                                LT."LeaveTranId" as leavetranid, LT."SortIndex",LT."Allow_Field_Entry" as allow_field_entry,LT."Allow_On_H" as allow_on_h,
                                                LT."companyMasterID" as companymasterid,LT."Eff_Total" as eff_total,LT."Leave_Allow" as leave_allow,LT."Leave_CF",
                                                LT."Leave_Elegibility_Days",LT."Leave_Max_Days",LT."Leave_per_Days",LT."LeaveID" as leaveid 
                                                ,coalesce(EJD."salaryCalculationAct",'S') as salaryCalculationAct,coalesce(EJD."joiningDate",'1888-01-01') as joiningDate
                                                from "userMasters" as UM Inner Join 
                                                "hrLeaveTypes" as LT on UM."companyMasterId"=LT."companyMasterID" inner join "hrLeaveMasters" as LM on LT."LeaveID"=LM."LeaveID"
                                                Left Outer Join "employeeJoiningDetails" as EJD on UM."userMasterID"=EJD."userMasterID"
                                                where LT."status"=1 and  (EJD."leavingDate" is null or EJD."leavingDate" ='')  and UM."status"=1 and LT."companyMasterID"=cmid
                                                Order by LT."SortIndex"
                                                )  
                                            LOOP
                                            
                                            salaryCalcAct := upper(var_r.salaryCalculationAct);
                                            
                                            joinDate :=var_r.joiningDate;							
                                            
                                            
                                           select coalesce(ts."AttnTranId",0) as AttnTranId  from "hrLeaveMonthlyTrans" as ts WHERE ts."userMasterID"=var_r.userMasterID and ts."AttnYearMon"=Finyear and ts."LeaveTranId"=var_r.LeaveTranId  INTO AttnTranID;
                                            
                                           select coalesce(ts."AttnVal",0) as AttnVal  from "hrLeaveMonthlyTrans" as ts WHERE ts."userMasterID"=var_r.userMasterID and ts."AttnYearMon"=Finyear and ts."LeaveTranId"=var_r.LeaveTranId  INTO AttnVal;
                                            
                                          IF (AttnVal=0 or AttnVal is null) and (AttnTranID=0 or AttnTranID is null) THEN
                                                          
                                                  if var_r.leave_allow = 'Y' and var_r.leaveid NOT IN(1,4,7,9) THEN 						
                                                          select totday into AttnVal from ms_fun_leaves_AttnSum(fdate,tdate,var_r.leavetranid,var_r.userMasterID) ;                                                    
                                                    ELSIF var_r.leave_allow = 'N' and var_r.leaveid =1 THEN
															--select * into AttnVal from  public.ms_fun_getDayWise_attendancecalc(var_r.userMasterID,fdate,tdate); 
															select sum(coalesce(att."fulldayhalfday",0)) into AttnVal from public."attendanceTransactions" as att
                           									 where att."AttendanceDate" between  fdate and tdate and att."userMasterID"=var_r.userMasterID ;
                                                    ELSIF var_r.leaveid =7 THEN                                           
                                                           SELECT  coalesce(sum(value), 0) into AttnVal FROM public."weekoffHolidayTrans" WHERE "userMasterID"=var_r.userMasterID and "yearMonth"=finyear and "tableName"='weekoff' and date>joinDate;											
                                                   ELSIF var_r.leaveid =9 THEN
                                                        SELECT  coalesce(sum(value), 0) into AttnVal FROM public."weekoffHolidayTrans" WHERE "userMasterID"=var_r.userMasterID and "yearMonth"=finyear and "tableName"='holiday' and date>joinDate;							
                                                  ELSE
                                                      AttnVal=0;
                                                 end if;
                                            
                                           END IF;
                                            
                                            
                                            select ts."AttnYearMon"  from "hrLeaveMonthlyTrans" as ts WHERE ts."userMasterID"=var_r.userMasterID and ts."AttnYearMon"=Finyear and ts."LeaveTranId"=var_r.LeaveTranId  INTO attnyearmon;
                                            select ts."MonDays"  from "hrLeaveMonthlyTrans" as ts WHERE ts."userMasterID"=var_r.userMasterID and ts."AttnYearMon"=Finyear and ts."LeaveTranId"=var_r.LeaveTranId  INTO MonDays;
                                            select ts."MonWorkDays"  from "hrLeaveMonthlyTrans" as ts WHERE ts."userMasterID"=var_r.userMasterID and ts."AttnYearMon"=Finyear and ts."LeaveTranId"=var_r.LeaveTranId INTO monworkdays;
                                            leavename := upper(var_r.leavename) ;
                                            leavedesc := upper(var_r.leavedesc) ;
                                            EmployeeName:=upper(var_r.EmpName);
                                            leaveid:=var_r.leaveid;
                                            companyID:= var_r.companymasterid;
                                            allowOnH:=var_r.allow_on_h;
                                            leaveallow:= var_r.leave_allow;
                                            eff_total:= var_r.eff_total;
                                            allowfieldentry := var_r.allow_field_entry;
                                            LeaveTranID:= var_r.leavetranid;
                                            UserIDd:=var_r.userMasterID;
                                           select totday into TotalLeaveDays from ms_fun_leaves_AttnSum(fdate,tdate,var_r.leavetranid,UserIDd) ;
                                            select sDate into fromdate from ms_fun_leaves_AttnSum(fdate,tdate,var_r.leavetranid,UserIDd) ;
                                           select eDate into todate from ms_fun_leaves_AttnSum(fdate,tdate,var_r.leavetranid,UserIDd) ;
                                            
                                            IF MonDays IS NULL THEN							
                                            SELECT substring(to_char((date_trunc('MONTH', (fyear||'01')::date) + INTERVAL '1 MONTH - 1 day')::date,'YYYYmmDD'::text),7) INTO MonDays;
                                            END IF;  
                                            
                                            IF monworkdays IS NULL THEN							
                                            --monworkdays:=27;											
											 SELECT substring(to_char((date_trunc('MONTH', (fyear||'01')::date) + INTERVAL '1 MONTH - 1 day')::date,'YYYYmmDD'::text),7) into totalMonth;
											 SELECT  coalesce(sum(value), 0) FROM public."weekoffHolidayTrans" WHERE "userMasterID"=var_r.userMasterID and "yearMonth"=finyear and "tableName"='weekoff' into totalweekoff ;
                                            monworkdays:=totalMonth-totalweekoff;
											END IF;  
                                            
                                            select coalesce(SUM(tsrs."attnval"),0) into AttCalc from temp_structure as tsrs WHERE  tsrs.UserID=var_r.userMasterID and tsrs.leaveid NOT IN(5) ;
                                                     
                                            
                                            IF var_r.leaveid =5 AND salaryCalcAct='S' THEN
                                                AttnVal=(MonDays-AttCalc);	
                                            ELSIF var_r.leaveid =5 AND salaryCalcAct='F' THEN
                                                AttnVal=(monworkdays-AttCalc)+(SELECT  coalesce(sum(value), 0) FROM public."weekoffHolidayTrans" WHERE "userMasterID"=var_r.userMasterID and "yearMonth"=finyear and "tableName"='weekoff');
											    --AttnVal=(monworkdays-AttCalc);
                                            ELSE 
                                                
                                            end if; 

                                                INSERT INTO temp_structure VALUES (leavename,
                                                    leavedesc ,
                                                    leaveid ,
                                                    CMID ,
                                                    allowOnH ,
                                                    leaveallow ,
                                                    eff_total ,
                                                    allowfieldentry ,
                                                    AttnTranID ,
                                                    UserIDd ,
                                                    LeaveTranID ,
                                                    Finyear ,
                                                    monworkdays ,
                                                    AttnVal ,
                                                    MonDays,
                                                EmployeeName, 
                                                TotalLeaveDays,
                                                fromdate,todate,salaryCalcAct,AttCalc);
                                            END LOOP;
                                            RETURN QUERY select * from temp_structure Order by UserID, leaveid;
                                        END; 
                            
                
                
$$;



-- Name: ms_fun_gethrleavemonthlytrans(integer, integer, integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_gethrleavemonthlytrans(cmid integer, finyear integer, uid integer) RETURNS TABLE(leavename character varying, leavedesc character varying, leaveid integer, companyid integer, allowonh character varying, leaveallow character varying, eff_total integer, allowfieldentry character varying, attntranid bigint, usermasterid bigint, leavetranid bigint, attnyearmon integer, monworkdays integer, attnval double precision, mondays integer, employeename character varying, totalleavedays double precision, fromdate date, todate date, salarycalcact character varying, attcalc double precision)
    LANGUAGE plpgsql
    AS $$
                        DECLARE 
                                            var_r record;
                                            AttnTranID Bigint;
                                            UserIDd bigINT;
                                            LeaveTranID Bigint;
                                            attnyearmon INT;
                                            monworkdays INT;
                                            AttnVal float;
                                            MonDays int;
                                            EmployeeName varchar;
                                            fdate date;
                                            tdate date;
                                            fyear varchar;
                                            salaryCalcAct varchar;
                                            joinDate date;
                                            AttCalc float;
											totalMonth int;
											totalweekoff int;
                                        BEGIN
                                            drop table if exists temp_structure;
                                                create temp table temp_structure (
                                                    leavename VARCHAR,
                                                    leavedesc VARCHAR,
                                                    leaveid INT,
                                                    companyID int,
                                                    allowOnH varchar,
                                                    leaveallow varchar,
                                                    eff_total INT,
                                                    allowfieldentry varchar,
                                                    AttnTranID Bigint,
                                                    UserID bigINT,
                                                    LeaveTranID Bigint,
                                                    attnyearmon INT,
                                                    monworkdays INT,
                                                    AttnVal float,
                                                    MonDays int,
                                                    EmployeeName varchar,
                                                    TotalLeaveDays float,
                                                    fromdate date,
                                                    todate date,
                                                    salaryCalcAct varchar,
                                                    AttCalc float
                                            );
                                            
                                            fyear=CAST ( finyear AS varchar );
                                            SELECT (date_trunc('MONTH', (fyear||'01')::date) + INTERVAL '1 MONTH - 1 day')::DATE  INTO tdate;
                                
                                            SELECT (date_trunc('MONTH', (fyear||'01')::date) + INTERVAL '0 MONTH - 0 day')::DATE  INTO fdate;
                                                            
                                            FOR var_r IN(
                                                select  UM."displayName" as EmpName,UM."userMasterID" as userMasterID ,LM."LeaveName" as leavename,LM."LeaveDesc" as leavedesc,
                                                LT."LeaveTranId" as leavetranid, LT."SortIndex",LT."Allow_Field_Entry" as allow_field_entry,LT."Allow_On_H" as allow_on_h,
                                                LT."companyMasterID" as companymasterid,LT."Eff_Total" as eff_total,LT."Leave_Allow" as leave_allow,LT."Leave_CF",
                                                LT."Leave_Elegibility_Days",LT."Leave_Max_Days",LT."Leave_per_Days",LT."LeaveID" as leaveid 
                                                ,coalesce(EJD."salaryCalculationAct",'S') as salaryCalculationAct,coalesce(EJD."joiningDate",'1888-01-01') as joiningDate
                                                from "userMasters" as UM Inner Join 
                                                "hrLeaveTypes" as LT on UM."companyMasterId"=LT."companyMasterID" inner join "hrLeaveMasters" as LM on LT."LeaveID"=LM."LeaveID"
                                                Left Outer Join "employeeJoiningDetails" as EJD on UM."userMasterID"=EJD."userMasterID"
                                                where  LT."status"=1  and  (EJD."leavingDate" is null or EJD."leavingDate" ='') and UM."status"=1 and LT."companyMasterID"=cmid and UM."userMasterID"=uid
                                                Order by LT."SortIndex"
                                                )  
                                            LOOP
                                            
                                            salaryCalcAct := upper(var_r.salaryCalculationAct);
                                            
                                            joinDate :=var_r.joiningDate;							
                                            
                                            
                                           select coalesce(ts."AttnTranId",0) as AttnTranId  from "hrLeaveMonthlyTrans" as ts WHERE ts."userMasterID"=var_r.userMasterID and ts."AttnYearMon"=Finyear and ts."LeaveTranId"=var_r.LeaveTranId  INTO AttnTranID;
                                            
                                           select coalesce(ts."AttnVal",0) as AttnVal  from "hrLeaveMonthlyTrans" as ts WHERE ts."userMasterID"=var_r.userMasterID and ts."AttnYearMon"=Finyear and ts."LeaveTranId"=var_r.LeaveTranId  INTO AttnVal;
                                            
                                          IF (AttnVal=0 or AttnVal is null) and (AttnTranID=0 or AttnTranID is null) THEN
                                                          
                                                  if var_r.leave_allow = 'Y' and var_r.leaveid NOT IN(1,4,7,9) THEN 						
                                                          select totday into AttnVal from ms_fun_leaves_AttnSum(fdate,tdate,var_r.leavetranid,var_r.userMasterID) ;                                                    
                                                    ELSIF var_r.leave_allow = 'N' and var_r.leaveid =1 THEN
															--select * into AttnVal from  public.ms_fun_getDayWise_attendancecalc(var_r.userMasterID,fdate,tdate); 
														select sum(coalesce(att."fulldayhalfday",0)) into AttnVal from public."attendanceTransactions" as att
                            							where att."AttendanceDate" between  fdate and tdate and att."userMasterID"=var_r.userMasterID ;
                                                    ELSIF var_r.leaveid =7 THEN                                           
                                                           SELECT  coalesce(sum(value), 0) into AttnVal FROM public."weekoffHolidayTrans" WHERE "userMasterID"=var_r.userMasterID and "yearMonth"=finyear and "tableName"='weekoff' and date>joinDate;											
                                                   ELSIF var_r.leaveid =9 THEN
                                                        SELECT  coalesce(sum(value), 0) into AttnVal FROM public."weekoffHolidayTrans" WHERE "userMasterID"=var_r.userMasterID and "yearMonth"=finyear and "tableName"='holiday' and date>joinDate;							
                                                  ELSE
                                                      AttnVal=0;
                                                 end if;
                                            
                                           END IF;
                                            
                                            
                                            select ts."AttnYearMon"  from "hrLeaveMonthlyTrans" as ts WHERE ts."userMasterID"=var_r.userMasterID and ts."AttnYearMon"=Finyear and ts."LeaveTranId"=var_r.LeaveTranId  INTO attnyearmon;
                                            select ts."MonDays"  from "hrLeaveMonthlyTrans" as ts WHERE ts."userMasterID"=var_r.userMasterID and ts."AttnYearMon"=Finyear and ts."LeaveTranId"=var_r.LeaveTranId  INTO MonDays;
                                            select ts."MonWorkDays"  from "hrLeaveMonthlyTrans" as ts WHERE ts."userMasterID"=var_r.userMasterID and ts."AttnYearMon"=Finyear and ts."LeaveTranId"=var_r.LeaveTranId INTO monworkdays;
                                            leavename := upper(var_r.leavename) ;
                                            leavedesc := upper(var_r.leavedesc) ;
                                            EmployeeName:=upper(var_r.EmpName);
                                            leaveid:=var_r.leaveid;
                                            companyID:= var_r.companymasterid;
                                            allowOnH:=var_r.allow_on_h;
                                            leaveallow:= var_r.leave_allow;
                                            eff_total:= var_r.eff_total;
                                            allowfieldentry := var_r.allow_field_entry;
                                            LeaveTranID:= var_r.leavetranid;
                                            UserIDd:=var_r.userMasterID;
                                           select totday into TotalLeaveDays from ms_fun_leaves_AttnSum(fdate,tdate,var_r.leavetranid,UserIDd) ;
                                            select sDate into fromdate from ms_fun_leaves_AttnSum(fdate,tdate,var_r.leavetranid,UserIDd) ;
                                           select eDate into todate from ms_fun_leaves_AttnSum(fdate,tdate,var_r.leavetranid,UserIDd) ;
                                            
                                            IF MonDays IS NULL THEN							
                                            SELECT substring(to_char((date_trunc('MONTH', (fyear||'01')::date) + INTERVAL '1 MONTH - 1 day')::date,'YYYYmmDD'::text),7) INTO MonDays;
                                            END IF;  
                                            
                                            IF monworkdays IS NULL THEN							
                                            --monworkdays:=27;
											 SELECT substring(to_char((date_trunc('MONTH', (fyear||'01')::date) + INTERVAL '1 MONTH - 1 day')::date,'YYYYmmDD'::text),7) into totalMonth;
											 SELECT  coalesce(sum(value), 0) FROM public."weekoffHolidayTrans" WHERE "userMasterID"=var_r.userMasterID and "yearMonth"=finyear and "tableName"='weekoff' into totalweekoff ;
                                            monworkdays:=totalMonth-totalweekoff;
                                            END IF;  
                                            
                                            select coalesce(SUM(tsrs."attnval"),0) into AttCalc from temp_structure as tsrs WHERE  tsrs.UserID=var_r.userMasterID and tsrs.leaveid NOT IN(5) ;
                                                     
                                            
                                            IF var_r.leaveid =5 AND salaryCalcAct='S' THEN
                                                AttnVal=(MonDays-AttCalc);	
                                            ELSIF var_r.leaveid =5 AND salaryCalcAct='F' THEN
                                               AttnVal=(monworkdays-AttCalc)+(SELECT  coalesce(sum(value), 0) FROM public."weekoffHolidayTrans" WHERE "userMasterID"=var_r.userMasterID and "yearMonth"=finyear and "tableName"='weekoff');
											    --AttnVal=(monworkdays-AttCalc);
                                            ELSE 
                                                
                                            end if; 

                                                INSERT INTO temp_structure VALUES (leavename,
                                                    leavedesc ,
                                                    leaveid ,
                                                    CMID ,
                                                    allowOnH ,
                                                    leaveallow ,
                                                    eff_total ,
                                                    allowfieldentry ,
                                                    AttnTranID ,
                                                    UserIDd ,
                                                    LeaveTranID ,
                                                    Finyear ,
                                                    monworkdays ,
                                                    AttnVal ,
                                                    MonDays,
                                                EmployeeName, 
                                                TotalLeaveDays,
                                                fromdate,todate,salaryCalcAct,AttCalc);
                                            END LOOP;
                                            RETURN QUERY select * from temp_structure Order by UserID, leaveid;
                                        END; 
                            
                
                
$$;



-- Name: ms_fun_gethrsalarycalculation(integer, integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_gethrsalarycalculation(cmid integer, finyear integer) RETURNS TABLE(employeename character varying, salaryfieldname character varying, gradename character varying, baseoncalculation character varying, salaryfieldattanchk integer, salaryfieldside character varying, salaryfieldindex integer, salaryfieldshow character varying, salaryfieldsrno character varying, salarymasterid bigint, usermasterid integer, gradesalarystructureid bigint, employeesalaryamount double precision, employeesalaryper double precision, salaryfromyyyymm integer, payheadmasterid integer, salaryfieldround character varying, salaryfieldroundno integer, attnval double precision, calcuationmonth integer, empcalcusalaryamount double precision, referenceid integer, referencetable character varying, ptmonth character varying, pttax double precision, ptsum double precision)
    LANGUAGE plpgsql
    AS $$
            DECLARE 
                var_r record;                                             
                Tattnval float;
                TcalcuationMonth int;
                TEmpCalcuSalaryAmount float;
                TsalaryFromYYYYMM int;
                Tpayheadid int;
                TReferenceId int;
                TRefTableName varchar;
				usersalarytranid int;
				PTMonth varchar;
				PTTax float;
				PTSum float;
				tempmonth varchar;
			   tempptsum float;
				temppttax float;
				EffectiveMonth int;
				GetEffectiveMonth int;
				weekoffsum float;
				
                BEGIN
                  drop table if exists temp_structure;
                  create temp table temp_structure (
                                                    EmployeeName VARCHAR,
                                                    SALARYFIELDNAME VARCHAR, 
                                                    gradeName VARCHAR, 
                                                    baseOnCalculation VARCHAR,
                                                      salaryfieldattanchk integer, 
                                                      salaryfieldside varchar, 
                                                      salaryfieldindex integer,
                                                      salaryfieldshow varchar,
                                                      salaryfieldsrno varchar,
                                                      salarymasterid bigint,
                                                      usermasterid integer, 
                                                      gradesalarystructureid bigint,
                                                      employeesalaryamount double precision,
                                                      employeesalaryper double precision,
                                                      salaryfromyyyymm integer, 
                                                      payheadmasterid integer,
                                                      salaryfieldround character varying,
                                                      salaryfieldroundno integer,
                                                      attnval float,
                                                      calcuationmonth integer, 
                                                      empcalcusalaryamount double precision,
                                                      ReferenceID integer,
                                                      ReferenceTable varchar,
					  								  PTMonth varchar,
														PTTax float,
														PTSum float
                      
                                                      );
                
                --TcalcuationMonth:=30;
					         
                     SELECT substring(to_char((date_trunc('MONTH', (finyear||'01')::date) + INTERVAL '1 MONTH - 1 day')::date,'YYYYmmDD'::text),7) INTO TcalcuationMonth;
                                                                                  
                FOR var_r IN(
					 		--select * from MS_fun_GethrEmployeeSalaryMasters(cmid,finyear)
                    					
							select vEmp."displayName" as employeename,vEmp."displayName" as displayName,PH."payheadName" as salaryfieldname,PH."payheadName" as payheadName,GS."gradeName" as gradeName,GS."baseOnCalculation" as baseOnCalculation,
						HSF."salaryFieldAttanChk" as salaryFieldAttanChk,HSF."salaryFieldSide" as salaryFieldSide,HSF."salaryFieldIndex" as salaryFieldIndex, 
						HSF."salaryFieldShow" as salaryFieldShow,HSF."salaryFieldSrNo" as salaryFieldSrNo,HSM."salaryMasterID" as salaryMasterID,HSM."userMasterID" as userMasterID,
					   HSM."gradeSalaryStructureID" as gradeSalaryStructureID,HSM."EmployeeSalaryAmount" as EmployeeSalaryAmount,HSM."EmployeeSalaryPer" as EmployeeSalaryPer
							,HSM."salaryFromYYYYMM" as salaryFromYYYYMM,PH."payheadMasterId" as payheadmasterid,case when empdetails."salaryCalculationAct"='F' then 26 else 30 end as calcuationMonth,0 as EmpCalcuSalaryAmount,
					HSF."salaryFieldRound" as salaryfieldround,HSF."salaryFieldRoundNo" as salaryfieldroundno,HSF."salaryFieldID" as salaryFieldID

						FROM      	
  						(SELECT     HR_S_Master.*
                      							 FROM  (select max("salaryFromYYYYMM") as Salary_From_YYYYMM,"userMasterID" from public."hrSalaryMasters" 
														where  "userMasterID" in(select "userMasterID" from "userMasters" where "companyMasterId"=cmid)
							GROUP BY "userMasterID") AS A INNER JOIN
						public."hrSalaryMasters"  AS HR_S_Master ON A."userMasterID" = HR_S_Master."userMasterID" AND 
                                              A."salary_from_yyyymm" = HR_S_Master."salaryFromYYYYMM") AS HSM INNER JOIN
                      public."userMasters" AS vEmp ON HSM."userMasterID" = vEmp."userMasterID" INNER JOIN
					  public."gradeSalaryStructures" as GSS on HSM."gradeSalaryStructureID"=GSS."gradeSalaryStructureID" inner join
                      public."hrSalaryFields" AS HSF ON GSS."salaryFieldID"= HSF."salaryFieldID" INNER JOIN
					  public."Payheadmasters" as PH on HSF."payheadMasterId"=PH."payheadMasterId" 
					 -- LEFT JOIN "employeeDesignations" empdesig ON vEmp."userMasterID" = empdesig."userMasterID" AND empdesig."endDate" IS NULL and empdesig."status"=1
     				  LEFT JOIN "employeeJoiningDetails" empdetails ON vEmp."userMasterID" = empdetails."userMasterID"
     				 -- LEFT JOIN "employeeDepartments" empdept ON vEmp."userMasterID" = empdept."userMasterID" AND empdept."endDate" IS NULL and empdept."status"=1 
     				  LEFT JOIN "bankMasters" bank ON empdetails."bankMasterID" = bank."bankMasterID"
    				 -- LEFT JOIN departments dept ON empdept."departmentID" = dept."departmentId"
     				 -- LEFT JOIN designations desig ON empdesig."designationID" = desig."designationId"
					  Left Join public."companyMasters" as CM on vEmp."companyMasterId"=CM."companyMasterID"
					  --Left Join public."employeeJoiningDetails" as EJD on vEmp."userMasterID"=EJD."userMasterID"
					  Left Join public."gradeStructures" as GS  on GSS."gradeStructureID"=GS."gradeStructureID"
					  where   vEmp."status"=1  and  (empdetails."leavingDate" is null or empdetails."leavingDate" ='') and CM."companyMasterID"=cmid
					  order by CM."companyMasterID",vEmp."userMasterID",HSF."salaryFieldIndex",HSF."salaryFieldSide"		
							
                            )  
                LOOP
               
				
                TRefTableName:='';
                TReferenceId:=0;
				
				Tpayheadid:=var_r.payheadmasterid;
				
				
				select
                coalesce(sum(TS."AttnVal"),0) INTO Tattnval
                from "hrLeaveTypes" as LT inner join "hrLeaveMasters" as LM on LT."LeaveID"=LM."LeaveID"
                inner join "hrLeaveMonthlyTrans" as TS on TS."LeaveTranId"=LT."LeaveTranId"
                where TS."verified"=1 and (LM."status"=1 or LM."status"=0) and LM."LeaveID" not in(18) and  LT."status"=1 and LT."Eff_Total"=1 and LT."companyMasterID"=cmid and TS."userMasterID"=var_r.usermasterid and TS."AttnYearMon"=finyear
                group by LT."Eff_Total"=1,TS."userMasterID"; 
				
				
				
				weekoffsum:=(SELECT  coalesce(sum(value), 0) FROM public."weekoffHolidayTrans" WHERE "userMasterID"=var_r.usermasterid and "yearMonth"=finyear and "tableName"='weekoff');
				
				if var_r.calcuationmonth=30 then
					SELECT substring(to_char((date_trunc('MONTH', (finyear||'01')::date) + INTERVAL '1 MONTH - 1 day')::date,'YYYYmmDD'::text),7) INTO TcalcuationMonth;
					
				else
					--TcalcuationMonth:=var_r.calcuationmonth;
					 SELECT substring(to_char((date_trunc('MONTH', (finyear||'01')::date) + INTERVAL '1 MONTH - 1 day')::date,'YYYYmmDD'::text),7) into TcalcuationMonth;
											  
                     -- TcalcuationMonth:=  TcalcuationMonth-(SELECT  coalesce(sum(value), 0) FROM public."weekoffHolidayTrans" WHERE "userMasterID"=var_r.usermasterid and "yearMonth"=finyear and "tableName"='weekoff');
					 TcalcuationMonth:=  TcalcuationMonth-weekoffsum;
					 Tattnval:= Tattnval-weekoffsum;
				 END IF;
				
				
				select "userSalaryTranID" from public."hrSalaryTrasactions" where "userMasterID"=var_r.usermasterid and "salaryYYYYMM"=finyear and "salaryMasterID"=var_r.salarymasterid INTO usersalarytranid;
				
				
				 
				 IF usersalarytranid=0 or usersalarytranid is null THEN		
                
                 	IF Tpayheadid=16 THEN
                    	select "amount" from public."advancePayments" where "userMasterID"=var_r.usermasterid and "paymentYearMonth"=finyear into TEmpCalcuSalaryAmount;
                    
                    	select "advancePaymentID" from public."advancePayments"  where "userMasterID"=var_r.usermasterid and "paymentYearMonth"=finyear Into TReferenceId;
                    
                    	TRefTableName:='advancePayments';
                	ELSIF Tpayheadid=17 THEN
                    
                   		 select LT."EMIAmount" from public."loanMasters" as LM inner join public."loanTransactions" as LT on
                    		LM."LoanID"=LT."LoanID"
                   			 where LM."userMasterID"=var_r.usermasterid and LT."EMIMonth"=finyear into TEmpCalcuSalaryAmount;
                    
                    	select LT."LoanTrasactionId" from public."loanMasters" as LM inner join public."loanTransactions" as LT on
                    		LM."LoanID"=LT."LoanID"
                   		 where LM."userMasterID"=var_r.usermasterid and LT."EMIMonth"=finyear into TReferenceId;
                     
                    TRefTableName:='loanTransactions';
				 ELSIF Tpayheadid=34 THEN
                    if cmid=98 then
					select  sum(ep."penaltyAmount") as TotalPenalty  from public."penalties" as pm inner join public."employeePenalties" ep
					on pm."penaltyID"=ep."penaltyID" where pm."penaltyName"='Employee Penalty' and pm."deductionFromSalary"=true 
					and ep."userMasterID"=var_r.usermasterid and ( DATE_PART('YEAR',  ep."penaltyDate")*100+DATE_PART('MONTH', ep."penaltyDate"))=finyear
					group by  DATE_PART('MONTH', ep."penaltyDate"),DATE_PART('YEAR',  ep."penaltyDate") ,ep."userMasterID" into TEmpCalcuSalaryAmount;
                                        
					select  max(ep."employeePenaltyID")  from public."penalties" as pm inner join public."employeePenalties" ep
					on pm."penaltyID"=ep."penaltyID" where pm."penaltyName"='Employee Penalty' and pm."deductionFromSalary"=true 
					and ep."userMasterID"=var_r.usermasterid and ( DATE_PART('YEAR',ep."penaltyDate")*100+DATE_PART('MONTH', ep."penaltyDate"))=finyear into TReferenceId;

                    TRefTableName:='employeePenalties';
					end if;
					
				ELSIF Tpayheadid=24 THEN
                    if cmid=98 then
					select  sum(ep."penaltyAmount") as TotalPenalty  from public."penalties" as pm inner join public."employeePenalties" ep
					on pm."penaltyID"=ep."penaltyID" where pm."penaltyName"='Incentive' and pm."deductionFromSalary"=true 
					and ep."userMasterID"=var_r.usermasterid and ( DATE_PART('YEAR',  ep."penaltyDate")*100+DATE_PART('MONTH', ep."penaltyDate"))=finyear
					group by  DATE_PART('MONTH', ep."penaltyDate"),DATE_PART('YEAR',  ep."penaltyDate") ,ep."userMasterID" into TEmpCalcuSalaryAmount;
                                        
					select  max(ep."employeePenaltyID")  from public."penalties" as pm inner join public."employeePenalties" ep
					on pm."penaltyID"=ep."penaltyID" where pm."penaltyName"='Incentive' and pm."deductionFromSalary"=true 
					and ep."userMasterID"=var_r.usermasterid and ( DATE_PART('YEAR',ep."penaltyDate")*100+DATE_PART('MONTH', ep."penaltyDate"))=finyear into TReferenceId;

                    TRefTableName:='employeePenalties';
					end if;
					
				ELSIF Tpayheadid=43 THEN
                    if cmid=98 then
					select  sum(ep."penaltyAmount") as TotalPenalty  from public."penalties" as pm inner join public."employeePenalties" ep
					on pm."penaltyID"=ep."penaltyID" where pm."penaltyName"='OVERTIME' and pm."deductionFromSalary"=true 
					and ep."userMasterID"=var_r.usermasterid and ( DATE_PART('YEAR',  ep."penaltyDate")*100+DATE_PART('MONTH', ep."penaltyDate"))=finyear
					group by  DATE_PART('MONTH', ep."penaltyDate"),DATE_PART('YEAR',  ep."penaltyDate") ,ep."userMasterID" into TEmpCalcuSalaryAmount;
                                        
					select  max(ep."employeePenaltyID")  from public."penalties" as pm inner join public."employeePenalties" ep
					on pm."penaltyID"=ep."penaltyID" where pm."penaltyName"='OVERTIME' and pm."deductionFromSalary"=true 
					and ep."userMasterID"=var_r.usermasterid and ( DATE_PART('YEAR',ep."penaltyDate")*100+DATE_PART('MONTH', ep."penaltyDate"))=finyear into TReferenceId;

                    TRefTableName:='employeePenalties';
					end if;
					
				ELSIF Tpayheadid=48 THEN
                    if cmid=98 then
					select  sum(ep."penaltyAmount") as TotalPenalty  from public."penalties" as pm inner join public."employeePenalties" ep
					on pm."penaltyID"=ep."penaltyID" where pm."penaltyName"='Damages' and pm."deductionFromSalary"=true 
					and ep."userMasterID"=var_r.usermasterid and ( DATE_PART('YEAR',  ep."penaltyDate")*100+DATE_PART('MONTH', ep."penaltyDate"))=finyear
					group by  DATE_PART('MONTH', ep."penaltyDate"),DATE_PART('YEAR',  ep."penaltyDate") ,ep."userMasterID" into TEmpCalcuSalaryAmount;
                                        
					select  max(ep."employeePenaltyID")  from public."penalties" as pm inner join public."employeePenalties" ep
					on pm."penaltyID"=ep."penaltyID" where pm."penaltyName"='Damages' and pm."deductionFromSalary"=true 
					and ep."userMasterID"=var_r.usermasterid and ( DATE_PART('YEAR',ep."penaltyDate")*100+DATE_PART('MONTH', ep."penaltyDate"))=finyear into TReferenceId;

                    TRefTableName:='employeePenalties';
					end if;
				
				ELSIF Tpayheadid=49 THEN
                    if cmid=98 then
					select  sum(ep."penaltyAmount") as TotalPenalty  from public."penalties" as pm inner join public."employeePenalties" ep
					on pm."penaltyID"=ep."penaltyID" where pm."penaltyName"='Bad Rating' and pm."deductionFromSalary"=true 
					and ep."userMasterID"=var_r.usermasterid and ( DATE_PART('YEAR',  ep."penaltyDate")*100+DATE_PART('MONTH', ep."penaltyDate"))=finyear
					group by  DATE_PART('MONTH', ep."penaltyDate"),DATE_PART('YEAR',  ep."penaltyDate") ,ep."userMasterID" into TEmpCalcuSalaryAmount;
                                        
					select  max(ep."employeePenaltyID")  from public."penalties" as pm inner join public."employeePenalties" ep
					on pm."penaltyID"=ep."penaltyID" where pm."penaltyName"='Bad Rating' and pm."deductionFromSalary"=true 
					and ep."userMasterID"=var_r.usermasterid and ( DATE_PART('YEAR',ep."penaltyDate")*100+DATE_PART('MONTH', ep."penaltyDate"))=finyear into TReferenceId;

                    TRefTableName:='employeePenalties';
					end if;
				
         		 ELSIF Tpayheadid=18 THEN
				 	SELECT substring(to_char((date_trunc('MONTH', (finyear||'01')::date) + INTERVAL '1 MONTH - 1 day')::date,'YYYYDDmm'::text),7) INTO EffectiveMonth;
						select A.Monthlist  from
							(select unnest( "salaryFieldWhenMonth"::int[] ) as Monthlist from public."hrSalaryFields"	 where "salaryFieldID"=var_r.salaryFieldID) as A
							where A.Monthlist=EffectiveMonth into GetEffectiveMonth;
						if GetEffectiveMonth=EffectiveMonth then
							TEmpCalcuSalaryAmount:= (select  "salaryFieldMaxAmt" from public."hrSalaryFields"	 where "salaryFieldID"=var_r.salaryFieldID );
						end if;
					
                 ELSE
                  				 IF var_r.salaryfieldattanchk=0 then
									TEmpCalcuSalaryAmount:=var_r.employeesalaryamount;
								ELSE
									IF var_r.baseOnCalculation='D' then									
                              	  		TEmpCalcuSalaryAmount:=(var_r.employeesalaryamount)*Tattnval;
									ELSIF var_r.baseOnCalculation='H' then	
										TEmpCalcuSalaryAmount:=(var_r.employeesalaryamount*8)*Tattnval;
									ELSE
										TEmpCalcuSalaryAmount:=(var_r.employeesalaryamount/TcalcuationMonth)*Tattnval;
									END IF;
								END IF;
                 END IF;
                
                IF upper(var_r.salaryfieldround)='Y' THEN
                    TEmpCalcuSalaryAmount:= ROUND(TEmpCalcuSalaryAmount);
                ELSE
                    TEmpCalcuSalaryAmount:= ROUND(TEmpCalcuSalaryAmount,var_r.salaryfieldroundno);
                END IF;
                
                ELSE
				 	 TRefTableName:='hrSalaryTrasactions';
               		 TReferenceId:=usersalarytranid;
					 select "EmployeeSalaryAmount" from public."hrSalaryTrasactions" where "userMasterID"=var_r.usermasterid and "salaryYYYYMM"=finyear and "salaryMasterID"=var_r.salarymasterid INTO TEmpCalcuSalaryAmount;
	
				END IF;
                
                
                INSERT INTO temp_structure VALUES (upper(var_r.EmployeeName),
                                                   upper(var_r.SALARYFIELDNAME), 
                                                   upper(var_r.gradeName) , 
                                                   upper(var_r.baseOnCalculation),
                                                   var_r.salaryfieldattanchk,
                                                   var_r.salaryfieldside,
                                                   var_r.salaryfieldindex,
                                                   var_r.salaryfieldshow ,
                                                     var_r.salaryfieldsrno ,
                                                     var_r.salarymasterid,
                                                   var_r.usermasterid , 
                                                     var_r.gradesalarystructureid ,
                                                     var_r.employeesalaryamount,
                                                   var_r.employeesalaryper,
                                                      finyear, 
                                                      var_r.payheadmasterid,
                                                   var_r.salaryfieldround  ,
                                                     var_r.salaryfieldroundno ,
                                                      Tattnval,
                                                   TcalcuationMonth,
                                                   TEmpCalcuSalaryAmount,
                                                   TReferenceId,
                                                   TRefTableName,
												   '0',
												   0,
												   0
                                                  );
							
							
							
					
				select substring(CAST(finyear as CHAR(6)), 5, 2) into PTMonth;
				
				select SUM(ptts.empcalcusalaryamount) as totalsum from temp_structure as ptts where ptts.salaryfieldside='E' and ptts.payheadmasterid NOT IN(15) and ptts.usermasterid=var_r.usermasterid  into PTSum; 
			
					select A.PTTax from
					(
					--select case when UM."gender"='male' then "maleTax" else "femaleTax" end as PTTax,CAST(coalesce(PT."month", '0') AS varchar) as PTMonths
					--from public."userMasters" as UM inner join public."employeeJoiningDetails"
						--as EJD on UM."userMasterID"=EJD."userMasterID" Inner join  public."employeeBranches" as EBM
						--on UM."userMasterID"=EBM."userMasterID" inner join public."branchMasters" as BM on
						--EBM."branchID"=BM."branchMasterID" inner join public."cityMasters" as CM on 
						--BM."cityMasterID"=CM."cityMasterID" inner join  public."stateMasters" as SM on
						--CM."stateMasterID"=SM."stateMasterID" inner join public."professionalTaxSlabMasters" as PT
						--on SM."stateMasterID"=PT."stateMasterID"
						select case when UM."gender"='male' then "maleTax" else "femaleTax" end as PTTax,CAST(coalesce(PT."month", '0') AS varchar) as PTMonths
						from public."userMasters" as UM 					
						Inner join  public."employeeBranches" as EBM
						on UM."userMasterID"=EBM."userMasterID" and EBM."applicableDate"=(select max("applicableDate")
						from public."employeeBranches" as EBM  inner join public."branchMasters" as BM on
						EBM."branchID"=BM."branchMasterID" 
						where EBM."status"=1 and EBM."userMasterID"=var_r.usermasterid )
						
						inner join public."branchMasters" as BM on
						EBM."branchID"=BM."branchMasterID" inner join public."cityMasters" as CM on 
						BM."cityMasterID"=CM."cityMasterID" inner join  public."stateMasters" as SM on
						CM."stateMasterID"=SM."stateMasterID" inner join public."professionalTaxSlabMasters" as PT
						on SM."stateMasterID"=PT."stateMasterID"
						
						where UM."userMasterID"=var_r.usermasterid and PT."fromAmount"<PTSum and PT."toAmount">PTSum
						) as A where  LPAD(A.PTMonths, 2, '0')=PTMonth into PTTax;
						
						
						
						 tempmonth:=PTMonth;
						 tempptsum:=PTSum;
						 temppttax:=PTTax;
						 
						 
							update temp_structure as ss  set empcalcusalaryamount=temppttax, PTMonth=tempmonth,
														pttax=temppttax,
														PTSum=tempptsum  where ss.payheadMasterId=15 and ss.usermasterid=var_r.usermasterid;
			
				
                
                END LOOP;
				
				
				
				
				
                 RETURN QUERY select * from temp_structure  order by 1;
                END; 
           
                           
        
        
$$;



-- Name: ms_fun_gethrsalarycalculation(integer, integer, integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_gethrsalarycalculation(cmid integer, finyear integer, userid integer) RETURNS TABLE(employeename character varying, salaryfieldname character varying, gradename character varying, baseoncalculation character varying, salaryfieldattanchk integer, salaryfieldside character varying, salaryfieldindex integer, salaryfieldshow character varying, salaryfieldsrno character varying, salarymasterid bigint, usermasterid integer, gradesalarystructureid bigint, employeesalaryamount double precision, employeesalaryper double precision, salaryfromyyyymm integer, payheadmasterid integer, salaryfieldround character varying, salaryfieldroundno integer, attnval double precision, calcuationmonth integer, empcalcusalaryamount double precision, referenceid integer, referencetable character varying, ptmonth character varying, pttax double precision, ptsum double precision)
    LANGUAGE plpgsql
    AS $$
                        DECLARE 
                            var_r record;                                             
                            Tattnval float;
                            TcalcuationMonth int;
                            TEmpCalcuSalaryAmount float;
                            TsalaryFromYYYYMM int;
                            Tpayheadid int;
                            TReferenceId int;
                            TRefTableName varchar;
							usersalarytranid int;
							PTMonth varchar;
							PTTax float;
							PTSum float;
							tempmonth varchar;
			  				tempptsum float;
							temppttax float;
							EffectiveMonth int;
							GetEffectiveMonth int;
							weekoffsum float;
                            BEGIN
                            drop table if exists temp_structure;
                            create temp table temp_structure (
                                                                EmployeeName VARCHAR,
                                                                SALARYFIELDNAME VARCHAR, 
                                                                gradeName VARCHAR, 
                                                                baseOnCalculation VARCHAR,
                                                                salaryfieldattanchk integer, 
                                                                salaryfieldside varchar, 
                                                                salaryfieldindex integer,
                                                                salaryfieldshow varchar,
                                                                salaryfieldsrno varchar,
                                                                salarymasterid bigint,
                                                                usermasterid integer, 
                                                                gradesalarystructureid bigint,
                                                                employeesalaryamount double precision,
                                                                employeesalaryper double precision,
                                                                salaryfromyyyymm integer, 
                                                                payheadmasterid integer,
                                                                salaryfieldround character varying,
                                                                salaryfieldroundno integer,
                                                                attnval float,
                                                                calcuationmonth integer, 
                                                                empcalcusalaryamount double precision,
                                                                ReferenceID integer,
                                                                ReferenceTable varchar,
																PTMonth varchar,
																PTTax float,
																PTSum float
                                
                                                                );
                            
                            --TcalcuationMonth:=30;
                                SELECT substring(to_char((date_trunc('MONTH', (finyear||'01')::date) + INTERVAL '1 MONTH - 1 day')::date,'YYYYmmDD'::text),7) INTO TcalcuationMonth;
                                                                                            
                            FOR var_r IN(
                                            --select * from MS_fun_GethrEmployeeSalaryMasters(cmid,finyear,userid) 
								
									select vEmp."displayName" as employeename,vEmp."displayName" as displayName,PH."payheadName" as salaryfieldname,PH."payheadName" as payheadName,GS."gradeName" as gradeName,GS."baseOnCalculation" as baseOnCalculation,
						HSF."salaryFieldAttanChk" as salaryFieldAttanChk,HSF."salaryFieldSide" as salaryFieldSide,HSF."salaryFieldIndex" as salaryFieldIndex, 
						HSF."salaryFieldShow" as salaryFieldShow,HSF."salaryFieldSrNo" as salaryFieldSrNo,HSM."salaryMasterID" as salaryMasterID,HSM."userMasterID" as userMasterID,
					   HSM."gradeSalaryStructureID" as gradeSalaryStructureID,HSM."EmployeeSalaryAmount" as EmployeeSalaryAmount,HSM."EmployeeSalaryPer" as EmployeeSalaryPer
							,HSM."salaryFromYYYYMM" as salaryFromYYYYMM,PH."payheadMasterId" as payheadmasterid,case when empdetails."salaryCalculationAct"='F' then 26 else 30 end as calcuationMonth,0 as EmpCalcuSalaryAmount,
					HSF."salaryFieldRound" as salaryfieldround,HSF."salaryFieldRoundNo" as salaryfieldroundno,HSF."salaryFieldID" as salaryFieldID

						FROM      	
  						(SELECT     HR_S_Master.*
                      							 FROM  (select max("salaryFromYYYYMM") as Salary_From_YYYYMM,"userMasterID" from public."hrSalaryMasters"
														where  "userMasterID" in(select "userMasterID" from "userMasters" where "companyMasterId"=cmid)
							GROUP BY "userMasterID") AS A INNER JOIN
						public."hrSalaryMasters"  AS HR_S_Master ON A."userMasterID" = HR_S_Master."userMasterID" AND 
                                              A."salary_from_yyyymm" = HR_S_Master."salaryFromYYYYMM") AS HSM INNER JOIN
                      public."userMasters" AS vEmp ON HSM."userMasterID" = vEmp."userMasterID" INNER JOIN
					  public."gradeSalaryStructures" as GSS on HSM."gradeSalaryStructureID"=GSS."gradeSalaryStructureID" inner join
                      public."hrSalaryFields" AS HSF ON GSS."salaryFieldID"= HSF."salaryFieldID" INNER JOIN
					  public."Payheadmasters" as PH on HSF."payheadMasterId"=PH."payheadMasterId" 
					--  LEFT JOIN "employeeDesignations" empdesig ON vEmp."userMasterID" = empdesig."userMasterID" AND empdesig."endDate" IS NULL and empdesig."status"=1
     				  LEFT JOIN "employeeJoiningDetails" empdetails ON vEmp."userMasterID" = empdetails."userMasterID"
     				--  LEFT JOIN "employeeDepartments" empdept ON vEmp."userMasterID" = empdept."userMasterID" AND empdept."endDate" IS NULL and empdept."status"=1 
     				  LEFT JOIN "bankMasters" bank ON empdetails."bankMasterID" = bank."bankMasterID"
    				 -- LEFT JOIN departments dept ON empdept."departmentID" = dept."departmentId"
     				 -- LEFT JOIN designations desig ON empdesig."designationID" = desig."designationId"
					  Left Join public."companyMasters" as CM on vEmp."companyMasterId"=CM."companyMasterID"
					 -- Left Join public."employeeJoiningDetails" as EJD on vEmp."userMasterID"=EJD."userMasterID"
					  Left Join public."gradeStructures" as GS  on GSS."gradeStructureID"=GS."gradeStructureID"
					  where  vEmp."status"=1  and  (empdetails."leavingDate" is null or empdetails."leavingDate" ='') and CM."companyMasterID"=cmid
								and vEmp."userMasterID"=userid
					  order by CM."companyMasterID",vEmp."userMasterID",HSF."salaryFieldIndex",HSF."salaryFieldSide"		
							
                                        )  
                            LOOP
                            
                            TRefTableName:='';
                            TReferenceId:=0;
							Tpayheadid:=payheadmasterid;
							
							select
               				 coalesce(sum(TS."AttnVal"),0) INTO Tattnval
                			 from "hrLeaveTypes" as LT inner join "hrLeaveMasters" as LM on LT."LeaveID"=LM."LeaveID"
               				 inner join "hrLeaveMonthlyTrans" as TS on TS."LeaveTranId"=LT."LeaveTranId"
                			 where TS."verified"=1 and (LM."status"=1 or LM."status"=0) and LM."LeaveID" not in(18) and  LT."status"=1 and LT."Eff_Total"=1 and LT."companyMasterID"=cmid and TS."userMasterID"=var_r.usermasterid and TS."AttnYearMon"=finyear
               				 group by LT."Eff_Total"=1,TS."userMasterID"; 
							 
							 weekoffsum:=(SELECT  coalesce(sum(value), 0) FROM public."weekoffHolidayTrans" WHERE "userMasterID"=var_r.usermasterid and "yearMonth"=finyear and "tableName"='weekoff');
				
							
							if var_r.calcuationmonth=30 then
								SELECT substring(to_char((date_trunc('MONTH', (finyear||'01')::date) + INTERVAL '1 MONTH - 1 day')::date,'YYYYmmDD'::text),7) INTO TcalcuationMonth;
							else
								--TcalcuationMonth:=var_r.calcuationmonth;
									 SELECT substring(to_char((date_trunc('MONTH', (finyear||'01')::date) + INTERVAL '1 MONTH - 1 day')::date,'YYYYmmDD'::text),7) into TcalcuationMonth;
											  
                     				-- TcalcuationMonth:=  TcalcuationMonth-(SELECT  coalesce(sum(value), 0) FROM public."weekoffHolidayTrans" WHERE "userMasterID"=var_r.usermasterid and "yearMonth"=finyear and "tableName"='weekoff');
									
									 TcalcuationMonth:=  TcalcuationMonth-weekoffsum;
					 					Tattnval:= Tattnval-weekoffsum;
							 END IF;
							
							
							select "userSalaryTranID" from public."hrSalaryTrasactions" where "userMasterID"=var_r.usermasterid and "salaryYYYYMM"=finyear and "salaryMasterID"=var_r.salarymasterid INTO usersalarytranid;
				
				
							
				
				
				
                            IF usersalarytranid=0 or usersalarytranid is null THEN	
                            
                            
                            IF var_r.payheadmasterid=16 THEN
                                select "amount" from public."advancePayments" where "userMasterID"=var_r.usermasterid and "paymentYearMonth"=finyear into TEmpCalcuSalaryAmount;
                                
                                select "advancePaymentID" from public."advancePayments"  where "userMasterID"=var_r.usermasterid and "paymentYearMonth"=finyear Into TReferenceId;
                                
                                TRefTableName:='advancePayments';
                            ELSIF var_r.payheadmasterid=17 THEN
                                
                                select LT."EMIAmount" from public."loanMasters" as LM inner join public."loanTransactions" as LT on
                                LM."LoanID"=LT."LoanID"
                                where LM."userMasterID"=var_r.usermasterid and LT."EMIMonth"=finyear into TEmpCalcuSalaryAmount;
                                
                                select LT."LoanTrasactionId" from public."loanMasters" as LM inner join public."loanTransactions" as LT on
                                LM."LoanID"=LT."LoanID"
                                where LM."userMasterID"=var_r.usermasterid and LT."EMIMonth"=finyear into TReferenceId;
                                
                                TRefTableName:='loanTransactions';
								
								 ELSIF var_r.payheadmasterid=34 THEN
                    				
									if cmid=98 then
									select  sum(ep."penaltyAmount") as TotalPenalty  from public."penalties" as pm inner join public."employeePenalties" ep
									on pm."penaltyID"=ep."penaltyID" where pm."penaltyName"='Employee Penalty' and pm."deductionFromSalary"=true 
									and ep."userMasterID"=var_r.usermasterid and ( DATE_PART('YEAR',  ep."penaltyDate")*100+DATE_PART('MONTH', ep."penaltyDate"))=finyear
									group by  DATE_PART('MONTH', ep."penaltyDate"),DATE_PART('YEAR',  ep."penaltyDate") ,ep."userMasterID" into TEmpCalcuSalaryAmount;
                                        
									select  max(ep."employeePenaltyID")  from public."penalties" as pm inner join public."employeePenalties" ep
									on pm."penaltyID"=ep."penaltyID" where pm."penaltyName"='Employee Penalty' and pm."deductionFromSalary"=true 
									and ep."userMasterID"=var_r.usermasterid and ( DATE_PART('YEAR',ep."penaltyDate")*100+DATE_PART('MONTH', ep."penaltyDate"))=finyear into TReferenceId;

                   					 TRefTableName:='employeePenalties';
									 end if;
							 ELSIF var_r.payheadmasterid=24 THEN
                    				if cmid=98 then
									
									select  sum(ep."penaltyAmount") as TotalPenalty  from public."penalties" as pm inner join public."employeePenalties" ep
									on pm."penaltyID"=ep."penaltyID" where pm."penaltyName"='Incentive' and pm."deductionFromSalary"=true 
									and ep."userMasterID"=var_r.usermasterid and ( DATE_PART('YEAR',  ep."penaltyDate")*100+DATE_PART('MONTH', ep."penaltyDate"))=finyear
									group by  DATE_PART('MONTH', ep."penaltyDate"),DATE_PART('YEAR',  ep."penaltyDate") ,ep."userMasterID" into TEmpCalcuSalaryAmount;
                                        
									select  max(ep."employeePenaltyID")  from public."penalties" as pm inner join public."employeePenalties" ep
									on pm."penaltyID"=ep."penaltyID" where pm."penaltyName"='Incentive' and pm."deductionFromSalary"=true 
									and ep."userMasterID"=var_r.usermasterid and ( DATE_PART('YEAR',ep."penaltyDate")*100+DATE_PART('MONTH', ep."penaltyDate"))=finyear into TReferenceId;

                   					 TRefTableName:='employeePenalties';
									 end if;
									 
							 ELSIF var_r.payheadmasterid=43 THEN
							 
							 		if cmid=98 then
									
                    
									select  sum(ep."penaltyAmount") as TotalPenalty  from public."penalties" as pm inner join public."employeePenalties" ep
									on pm."penaltyID"=ep."penaltyID" where  pm."penaltyName"='OVERTIME' and pm."deductionFromSalary"=true 
									and ep."userMasterID"=var_r.usermasterid and ( DATE_PART('YEAR',  ep."penaltyDate")*100+DATE_PART('MONTH', ep."penaltyDate"))=finyear
									group by  DATE_PART('MONTH', ep."penaltyDate"),DATE_PART('YEAR',  ep."penaltyDate") ,ep."userMasterID" into TEmpCalcuSalaryAmount;
                                        
									select  max(ep."employeePenaltyID")  from public."penalties" as pm inner join public."employeePenalties" ep
									on pm."penaltyID"=ep."penaltyID" where pm."penaltyName"='OVERTIME'and pm."deductionFromSalary"=true 
									and ep."userMasterID"=var_r.usermasterid and ( DATE_PART('YEAR',ep."penaltyDate")*100+DATE_PART('MONTH', ep."penaltyDate"))=finyear into TReferenceId;

                   					 TRefTableName:='employeePenalties';
									 
									 end if;
							 ELSIF var_r.payheadmasterid=48 THEN
							 
							 		if cmid=98 then
									
                    
									select  sum(ep."penaltyAmount") as TotalPenalty  from public."penalties" as pm inner join public."employeePenalties" ep
									on pm."penaltyID"=ep."penaltyID" where  pm."penaltyName"='Damages' and pm."deductionFromSalary"=true 
									and ep."userMasterID"=var_r.usermasterid and ( DATE_PART('YEAR',  ep."penaltyDate")*100+DATE_PART('MONTH', ep."penaltyDate"))=finyear
									group by  DATE_PART('MONTH', ep."penaltyDate"),DATE_PART('YEAR',  ep."penaltyDate") ,ep."userMasterID" into TEmpCalcuSalaryAmount;
                                        
									select  max(ep."employeePenaltyID")  from public."penalties" as pm inner join public."employeePenalties" ep
									on pm."penaltyID"=ep."penaltyID" where pm."penaltyName"='Damages'and pm."deductionFromSalary"=true 
									and ep."userMasterID"=var_r.usermasterid and ( DATE_PART('YEAR',ep."penaltyDate")*100+DATE_PART('MONTH', ep."penaltyDate"))=finyear into TReferenceId;

                   					 TRefTableName:='employeePenalties';
									 
									 end if;
									 
							 ELSIF var_r.payheadmasterid=49 THEN
							 
							 		if cmid=98 then
									
                    
									select  sum(ep."penaltyAmount") as TotalPenalty  from public."penalties" as pm inner join public."employeePenalties" ep
									on pm."penaltyID"=ep."penaltyID" where  pm."penaltyName"='Bad Rating' and pm."deductionFromSalary"=true 
									and ep."userMasterID"=var_r.usermasterid and ( DATE_PART('YEAR',  ep."penaltyDate")*100+DATE_PART('MONTH', ep."penaltyDate"))=finyear
									group by  DATE_PART('MONTH', ep."penaltyDate"),DATE_PART('YEAR',  ep."penaltyDate") ,ep."userMasterID" into TEmpCalcuSalaryAmount;
                                        
									select  max(ep."employeePenaltyID")  from public."penalties" as pm inner join public."employeePenalties" ep
									on pm."penaltyID"=ep."penaltyID" where pm."penaltyName"='Bad Rating'and pm."deductionFromSalary"=true 
									and ep."userMasterID"=var_r.usermasterid and ( DATE_PART('YEAR',ep."penaltyDate")*100+DATE_PART('MONTH', ep."penaltyDate"))=finyear into TReferenceId;

                   					 TRefTableName:='employeePenalties';
									 
									 end if;
									 
							
									 
							 ELSIF var_r.payheadmasterid=18 THEN
				 					SELECT substring(to_char((date_trunc('MONTH', (finyear||'01')::date) + INTERVAL '1 MONTH - 1 day')::date,'YYYYDDmm'::text),7) INTO EffectiveMonth;
									select A.Monthlist  from
										(select unnest( "salaryFieldWhenMonth"::int[] ) as Monthlist from public."hrSalaryFields"	 where "salaryFieldID"=var_r.salaryFieldID) as A
											where A.Monthlist=EffectiveMonth into GetEffectiveMonth;
									if GetEffectiveMonth=EffectiveMonth then
									TEmpCalcuSalaryAmount:= (select  "salaryFieldMaxAmt" from public."hrSalaryFields"	 where "salaryFieldID"=var_r.salaryFieldID );
							
									end if;
                    
                            ELSE
								IF var_r.salaryfieldattanchk=0 then
									TEmpCalcuSalaryAmount:=var_r.employeesalaryamount;
								ELSE
									IF var_r.baseOnCalculation='D' then									
                              	  		TEmpCalcuSalaryAmount:=(var_r.employeesalaryamount)*Tattnval;
									ELSIF var_r.baseOnCalculation='H' then	
										TEmpCalcuSalaryAmount:=(var_r.employeesalaryamount*8)*Tattnval;
									ELSE
										TEmpCalcuSalaryAmount:=(var_r.employeesalaryamount/TcalcuationMonth)*Tattnval;
									END IF;							
								
                              	  
								END IF;
                            END IF;
                            
                            IF upper(var_r.salaryfieldround)='Y' THEN
                                TEmpCalcuSalaryAmount:= ROUND(TEmpCalcuSalaryAmount);
                            ELSE
                                TEmpCalcuSalaryAmount:= ROUND(TEmpCalcuSalaryAmount,var_r.salaryfieldroundno);
                            END IF;
                            
                            ELSE
                                TRefTableName:='hrSalaryTrasactions';
               		 			TReferenceId:=usersalarytranid;
					 			select "EmployeeSalaryAmount" from public."hrSalaryTrasactions" where "userMasterID"=var_r.usermasterid and "salaryYYYYMM"=finyear and "salaryMasterID"=var_r.salarymasterid INTO TEmpCalcuSalaryAmount;
	
                            END IF;
                            
                            
                            INSERT INTO temp_structure VALUES (upper(var_r.EmployeeName),
                                                            upper(var_r.SALARYFIELDNAME), 
                                                            upper(var_r.gradeName) , 
                                                            upper(var_r.baseOnCalculation),
                                                            var_r.salaryfieldattanchk,
                                                            var_r.salaryfieldside,
                                                            var_r.salaryfieldindex,
                                                            var_r.salaryfieldshow ,
                                                                var_r.salaryfieldsrno ,
                                                                var_r.salarymasterid,
                                                            var_r.usermasterid , 
                                                                var_r.gradesalarystructureid ,
                                                                var_r.employeesalaryamount,
                                                            var_r.employeesalaryper,
                                                                finyear, 
                                                                var_r.payheadmasterid,
                                                            var_r.salaryfieldround  ,
                                                                var_r.salaryfieldroundno ,
                                                                Tattnval,
                                                            TcalcuationMonth,
                                                            TEmpCalcuSalaryAmount,
                                                            TReferenceId,
                                                            TRefTableName
                                                            );
															
							
							select substring(CAST(finyear as CHAR(6)), 5, 2) into PTMonth;
				
				select SUM(ptts.empcalcusalaryamount) as totalsum from temp_structure as ptts where ptts.salaryfieldside='E' and ptts.payheadmasterid NOT IN(15) and ptts.usermasterid=var_r.usermasterid  into PTSum; 
			
					select A.PTTax from
					(
					--select case when UM."gender"='male' then "maleTax" else "femaleTax" end as PTTax,CAST(coalesce(PT."month", '0') AS varchar) as PTMonths
					--from public."userMasters" as UM inner join public."employeeJoiningDetails"
					--	as EJD on UM."userMasterID"=EJD."userMasterID" Inner join  public."employeeBranches" as EBM
					--	on UM."userMasterID"=EBM."userMasterID" inner join public."branchMasters" as BM on
					--	EBM."branchID"=BM."branchMasterID" inner join public."cityMasters" as CM on 
					--	BM."cityMasterID"=CM."cityMasterID" inner join  public."stateMasters" as SM on
					--	CM."stateMasterID"=SM."stateMasterID" inner join public."professionalTaxSlabMasters" as PT
					--	on SM."stateMasterID"=PT."stateMasterID"
						select case when UM."gender"='male' then "maleTax" else "femaleTax" end as PTTax,CAST(coalesce(PT."month", '0') AS varchar) as PTMonths
						from public."userMasters" as UM 					
						Inner join  public."employeeBranches" as EBM
						on UM."userMasterID"=EBM."userMasterID" and EBM."applicableDate"=(select max("applicableDate")
						from public."employeeBranches" as EBM  inner join public."branchMasters" as BM on
						EBM."branchID"=BM."branchMasterID" 
						where EBM."status"=1 and EBM."userMasterID"=var_r.usermasterid )
						
						inner join public."branchMasters" as BM on
						EBM."branchID"=BM."branchMasterID" inner join public."cityMasters" as CM on 
						BM."cityMasterID"=CM."cityMasterID" inner join  public."stateMasters" as SM on
						CM."stateMasterID"=SM."stateMasterID" inner join public."professionalTaxSlabMasters" as PT
						on SM."stateMasterID"=PT."stateMasterID"
						
						-- where UM."userMasterID"=var_r.usermasterid and PT."fromAmount"<PTSum and PT."toAmount">PTSum
						where UM."userMasterID"=var_r.usermasterid and  PT."toAmount">=PTSum
						) as A where  LPAD(A.PTMonths, 2, '0')=PTMonth into PTTax;
						
						
						
						 tempmonth:=PTMonth;
						 tempptsum:=PTSum;
						 temppttax:=PTTax;
						 
						 
							update temp_structure as ss  set empcalcusalaryamount=temppttax, PTMonth=tempmonth,
														pttax=temppttax,
														PTSum=tempptsum  where ss.payheadMasterId=15 and ss.usermasterid=var_r.usermasterid;
			
				
															
							
                            
                            END LOOP;
							
                            RETURN QUERY select * from temp_structure order by 1;
							
							
                            END; 
                    
                                    
                    
                        
$$;



-- Name: ms_fun_gethrsalarymasters(integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_gethrsalarymasters(company_master_id integer) RETURNS TABLE(yearmon integer, usermasterid bigint, sort_index integer, field_side character varying, employeename character varying, usernumber character varying, gender character varying, dob character varying, joiningdate character varying, payheadname character varying, salaryamount double precision, employeesalarper double precision, gradesalarystructureid bigint, salaryfieldshow character varying, salaryfieldshowinctc character varying, salaryfieldround character varying, salaryfieldroundno integer, companyname character varying, designationname character varying, departmentname character varying, effrowtot integer, companymasterid integer, effrowctc character varying, salaryfieldfixvariable character varying, departmentid integer, designationid integer, salaryfieldinctceff integer)
    LANGUAGE plpgsql
    AS $$
            BEGIN
      			RETURN QUERY
				
					SELECT      HSM."salaryFromYYYYMM" AS YearMon, HSM."userMasterID", HSF."salaryFieldIndex" AS SORT_INDEX, 
                      HSF."salaryFieldSide" AS FIELD_SIDE, vEmp."displayName" as EmployeeName,vEmp."userNumber",vEmp."gender",
					  EJD."dob",EJD."joiningDate",PH."payheadName",
                      HSM."EmployeeSalaryAmount" AS SalaryAmount, HSM."EmployeeSalaryPer", HSM."gradeSalaryStructureID", HSF."salaryFieldShow" 
                      ,HSF."salaryFieldShowInCTC",HSF."salaryFieldRound",HSF."salaryFieldRoundNo", 
					  CM."companyName", desig."designationName",dept."departmentName",				   
                      CASE WHEN HSF."salaryFieldSide" = 'E' THEN 1 WHEN HSF."salaryFieldSide" = 'D' THEN - 1 END AS EffRowTot,
					  CM."companyMasterID", 
                      HSF."salaryFieldShowInCTC" AS EffRowCTC,  HSF."salaryFieldFixVariable"
                      ,dept."departmentId",desig."designationId",HSF."salaryFieldInCTCEff"
						FROM      	
  						(SELECT     HR_S_Master.*
                      							 FROM  (select max("salaryFromYYYYMM") as Salary_From_YYYYMM,"userMasterID" from public."hrSalaryMasters" 
														where  "userMasterID" in(select "userMasterID" from "userMasters" where "companyMasterId"=company_master_id)
							GROUP BY "userMasterID") AS A INNER JOIN
						public."hrSalaryMasters"  AS HR_S_Master ON A."userMasterID" = HR_S_Master."userMasterID" AND 
                                              A."salary_from_yyyymm" = HR_S_Master."salaryFromYYYYMM") AS HSM INNER JOIN
                      public."userMasters" AS vEmp ON HSM."userMasterID" = vEmp."userMasterID" INNER JOIN
					  public."gradeSalaryStructures" as GSS on HSM."gradeSalaryStructureID"=GSS."gradeSalaryStructureID" inner join
                      public."hrSalaryFields" AS HSF ON GSS."salaryFieldID"= HSF."salaryFieldID" INNER JOIN
					  public."Payheadmasters" as PH on HSF."payheadMasterId"=PH."payheadMasterId" 
					  LEFT JOIN "employeeDesignations" empdesig ON vEmp."userMasterID" = empdesig."userMasterID" AND empdesig."endDate" IS NULL and empdesig."status"=1
     				  LEFT JOIN "employeeJoiningDetails" empdetails ON vEmp."userMasterID" = empdetails."userMasterID"
     				  LEFT JOIN "employeeDepartments" empdept ON vEmp."userMasterID" = empdept."userMasterID" AND empdept."endDate" IS NULL and empdept."status"=1 
     				  LEFT JOIN "bankMasters" bank ON empdetails."bankMasterID" = bank."bankMasterID"
    				  LEFT JOIN departments dept ON empdept."departmentID" = dept."departmentId"
     				  LEFT JOIN designations desig ON empdesig."designationID" = desig."designationId"
					  Left Join public."companyMasters" as CM on vEmp."companyMasterId"=CM."companyMasterID"
					  Left Join public."employeeJoiningDetails" as EJD on vEmp."userMasterID"=EJD."userMasterID"
					  where  vEmp."status"=1  and CM."companyMasterID"=company_master_id
					  order by CM."companyMasterID",vEmp."userMasterID",HSF."salaryFieldIndex",HSF."salaryFieldSide";
				 END;
            
$$;



-- Name: ms_fun_gethrsalarymasters(integer, integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_gethrsalarymasters(company_master_id integer, yyyymm integer) RETURNS TABLE(employeename character varying, salaryfieldname character varying, gradename character varying, baseoncalculation character varying, salaryfieldattanchk integer, salaryfieldside character varying, salaryfieldindex integer, salaryfieldshow character varying, salaryfieldsrno character varying, salarymasterid bigint, usermasterid bigint, gradesalarystructureid bigint, employeesalaryamount double precision, employeesalaryper double precision, salaryfromyyyymm integer, payheadmasterid bigint, salaryfieldinctceff integer)
    LANGUAGE plpgsql
    AS $$
            BEGIN
      			RETURN QUERY
                
			--	select UM."displayName", PH."payheadName",GS."gradeName",GS."baseOnCalculation",SF."salaryFieldAttanChk",SF."salaryFieldSide",SF."salaryFieldIndex", 
			--	SF."salaryFieldShow",SF."salaryFieldSrNo",
			--	SM."salaryMasterID",SM."userMasterID",SM."gradeSalaryStructureID",SM."EmployeeSalaryAmount",SM."EmployeeSalaryPer"
			--	,SM."salaryFromYYYYMM" 
			--	from public."gradeStructures" as GS 
			--	inner join public."gradeSalaryStructures" as GSS on GS."gradeStructureID"=GSS."gradeStructureID"
			--	inner join public."hrSalaryFields" as SF on GSS."salaryFieldID" = SF."salaryFieldID"
			--	Inner Join public."Payheadmasters" as PH on SF."payheadMasterId" = PH."payheadMasterId"
			--	Inner Join public."hrSalaryMasters" as SM on GSS."gradeSalaryStructureID" = SM."gradeSalaryStructureID"
			--	Inner join public."userMasters" as UM on SM."userMasterID"=UM."userMasterID"
			--	where  SF."companyMasterID"=COMPANY_MASTER_ID  and SM."salaryFromYYYYMM"=YYYYMM
			--	order by SF."salaryFieldIndex";
			
							
select vEmp."displayName",PH."payheadName",GS."gradeName",GS."baseOnCalculation",
HSF."salaryFieldAttanChk",HSF."salaryFieldSide",HSF."salaryFieldIndex", 
				HSF."salaryFieldShow",HSF."salaryFieldSrNo",HSM."salaryMasterID",HSM."userMasterID",HSM."gradeSalaryStructureID",HSM."EmployeeSalaryAmount",HSM."EmployeeSalaryPer"
				,HSM."salaryFromYYYYMM",PH."payheadMasterId",HSF."salaryFieldInCTCEff"

						FROM      	
  						(SELECT     HR_S_Master.*
                      							 FROM  (select max("salaryFromYYYYMM") as Salary_From_YYYYMM,"userMasterID" from public."hrSalaryMasters" 
														where  "userMasterID" in(select "userMasterID" from "userMasters" where "companyMasterId"=COMPANY_MASTER_ID)
							GROUP BY "userMasterID") AS A INNER JOIN
						public."hrSalaryMasters"  AS HR_S_Master ON A."userMasterID" = HR_S_Master."userMasterID" AND 
                                              A."salary_from_yyyymm" = HR_S_Master."salaryFromYYYYMM") AS HSM INNER JOIN
                      public."userMasters" AS vEmp ON HSM."userMasterID" = vEmp."userMasterID" INNER JOIN
					  public."gradeSalaryStructures" as GSS on HSM."gradeSalaryStructureID"=GSS."gradeSalaryStructureID" inner join
                      public."hrSalaryFields" AS HSF ON GSS."salaryFieldID"= HSF."salaryFieldID" INNER JOIN
					  public."Payheadmasters" as PH on HSF."payheadMasterId"=PH."payheadMasterId" 
					  LEFT JOIN "employeeDesignations" empdesig ON vEmp."userMasterID" = empdesig."userMasterID" AND empdesig."endDate" IS NULL and  empdesig."status"=1
     				  LEFT JOIN "employeeJoiningDetails" empdetails ON vEmp."userMasterID" = empdetails."userMasterID"
     				  LEFT JOIN "employeeDepartments" empdept ON vEmp."userMasterID" = empdept."userMasterID" AND empdept."endDate" IS NULL and empdept."status"=1 
     				  LEFT JOIN "bankMasters" bank ON empdetails."bankMasterID" = bank."bankMasterID"
    				  LEFT JOIN departments dept ON empdept."departmentID" = dept."departmentId"
     				  LEFT JOIN designations desig ON empdesig."designationID" = desig."designationId"
					  Left Join public."companyMasters" as CM on vEmp."companyMasterId"=CM."companyMasterID"
					  Left Join public."employeeJoiningDetails" as EJD on vEmp."userMasterID"=EJD."userMasterID"
					  Left Join public."gradeStructures" as GS  on GSS."gradeStructureID"=GS."gradeStructureID"
					  where  vEmp."status"=1  and (empdetails."leavingDate" is null or empdetails."leavingDate" ='') and CM."companyMasterID"=COMPANY_MASTER_ID
					  order by CM."companyMasterID",vEmp."userMasterID",HSF."salaryFieldIndex",HSF."salaryFieldSide";
			
            END;
            
$$;



-- Name: ms_fun_getleavetypes(integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_getleavetypes(cmdid integer) RETURNS TABLE(leavename character varying, leavedesc character varying, leavetranid integer, sortindex integer, allow_field_entry character varying, allow_on_h character varying, companymasterid integer, eff_total integer, leave_allow character varying, leave_cf character varying, leave_elegibility_days integer, leave_max_days integer, leave_per_days double precision, leaveid integer)
    LANGUAGE plpgsql
    AS $$
                  BEGIN
                    RETURN QUERY
                      
                  
                    select LM."LeaveName",LM."LeaveDesc",
                    LT."LeaveTranId", LT."SortIndex",LT."Allow_Field_Entry",LT."Allow_On_H",
                    LT."companyMasterID",LT."Eff_Total",LT."Leave_Allow",LT."Leave_CF",
                    LT."Leave_Elegibility_Days",LT."Leave_Max_Days",LT."Leave_per_Days",LT."LeaveID"
                    from "hrLeaveTypes" as LT inner join "hrLeaveMasters" as LM on LT."LeaveID"=LM."LeaveID"
                    
                    where LM."status"=1 and LT."status"=1 and LT."companyMasterID"=cmdid
                    Order by LT."SortIndex"; 
                    END;       
        $$;



-- Name: ms_fun_getsalarymaster(integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_getsalarymaster(uid integer) RETURNS TABLE(gradestructureid integer, gradename character varying, ptaxinctc smallint, payheadname character varying, salarymasterid bigint, usermasterid bigint, gradesalarystructureid bigint, fielddefaultper double precision, fieldfixamount double precision, salaryfromyyyymm integer, salaryfieldside character varying, salaryfieldindex integer, salaryfieldsrno character varying, salaryfieldinctceff integer)
    LANGUAGE plpgsql
    AS $$
                  BEGIN
                    RETURN QUERY
                      
                  SELECT  gs."gradeStructureID",gs."gradeName",HSM."ptaxinctc", PHM."payheadName",HSM."salaryMasterID",HSM."userMasterID",HSM."gradeSalaryStructureID",HSM."EmployeeSalaryPer" as per,HSM."EmployeeSalaryAmount" as amount,HSM."salaryFromYYYYMM",HSF."salaryFieldSide",HSF."salaryFieldIndex",HSF."salaryFieldSrNo",HSF."salaryFieldInCTCEff"
                  FROM    
                  (SELECT     HR_S_Master.*
                   
                                         FROM  
                                              (select max("salaryFromYYYYMM") as salaryFromYYYYMM,"userMasterID" from "hrSalaryMasters"
                                                  where "status"<>2 and  "userMasterID"=uid group by "userMasterID") AS A 
                                                   INNER JOIN "hrSalaryMasters" AS HR_S_Master ON 
                                                   A."userMasterID" = HR_S_Master."userMasterID" AND A.salaryFromYYYYMM = HR_S_Master."salaryFromYYYYMM") AS HSM 
                                                  INNER JOIN "gradeSalaryStructures" as gss on HSM."gradeSalaryStructureID"=gss."gradeSalaryStructureID"
                                                  INNER JOIN 	"hrSalaryFields"  AS HSF ON gss."salaryFieldID"=HSF."salaryFieldID" 
                                                  inner join	"Payheadmasters" as PHM on HSF."payheadMasterId"=PHM."payheadMasterId"
                                                  INNER JOIN    "gradeStructures" AS gs ON gss."gradeStructureID"=gs."gradeStructureID"
                                                  where HSM."userMasterID"=uid
                  ORDER BY HSM."salaryFromYYYYMM",HSM."userMasterID",HSF."salaryFieldSide" DESC,HSF."salaryFieldIndex";
                  END;      
        
$$;



-- Name: ms_fun_getsalarystructure(integer, integer, integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_getsalarystructure(grade_structure_id integer, company_master_id integer, ctc integer) RETURNS TABLE(payheadname character varying, fielddefaultper double precision, fieldfixamount double precision, gradename character varying, gradefrom integer, gradeto integer, gradesalarystructureid integer, salaryfieldid integer, gradestructureid integer, payheadmasterid integer, salaryfieldround character varying, salaryfieldroundno integer, salaryfieldindex integer, salaryfieldside character varying, salaryfieldsrno character varying, salaryfieldfixvariable character varying, sum_effective_value double precision, child_effective_amount double precision, baseoncalculation character varying)
    LANGUAGE plpgsql
    AS $$
            DECLARE 
                var_r record;
				sum_effective_value float;
				child_effective_amount float;
				payheadName VARCHAR;
                fieldDefaultPer float;
                fieldFixAmount float;
                gradeName VARCHAR;
                gradeFrom INT;
                gradeTo INT;
                gradeSalaryStructureID INT;
                salaryFieldID INT;
                gradeStructureID INT;
                payheadMasterId INT;
                salaryFieldRound VARCHAR;
                salaryFieldRoundNo INT;
                salaryFieldIndex INT;
                salaryFieldSide VARCHAR;
                salaryFieldSrNo VARCHAR;
                salaryFieldFixVariable VARCHAR;
				SpecialAllid int;
				specialallcalc float;
				ctcsum float;
				PTAMOUNT FLOAT;
				PTCTCSUM FLOAT;
				baseOnCalc VARCHAR;
				PerformationID int;
				PerformationAmount Float;
				PerformationCTC Float;
				Rountofnumber int;
				calcforCTC varchar;
            BEGIN
				drop table if exists temp_structure;
					create temp table temp_structure (
						payheadName VARCHAR,
						fieldDefaultPer float,
						fieldFixAmount float,
						gradeName VARCHAR,
						gradeFrom INT,
						gradeTo INT,
						gradeSalaryStructureID INT,
						salaryFieldID INT,
						gradeStructureID INT,
						payheadMasterId INT,
						salaryFieldRound VARCHAR,
						salaryFieldRoundNo INT,
                        salaryFieldIndex INT,
                        salaryFieldSide VARCHAR,
                        salaryFieldSrNo VARCHAR,
                        salaryFieldFixVariable VARCHAR,
                        sum_effective_value float,
				        child_effective_amount float,
						baseOnCalculation VARCHAR
				);
                FOR var_r IN(
                    Select Phm."payheadName" as payheadName,
                    coalesce(Gss."fieldDefaultPer", 0) as fieldDefaultPer,
                    coalesce(Gss."fieldFixAmount", 0) as fieldFixAmount,
                    Gs."gradeName" as gradeName,
                    Gs."gradeFrom" as gradeFrom,
                    Gs."gradeTo" as gradeTo,
                    Gss."gradeSalaryStructureID" as gradeSalaryStructureID,
                    Sf."salaryFieldID" as salaryFieldID,
                    Gs."gradeStructureID" as gradeStructureID,
                    Sf."payheadMasterId" as payheadMasterId,
                    Sf."salaryFieldRound" as salaryFieldRound,
                    coalesce(Sf."salaryFieldRoundNo", 0) as salaryFieldRoundNo,
					Sf."salaryFieldMaxRange" as salaryFieldMaxRange,
                    Sf."salaryFieldIndex" as salaryFieldIndex,
                    Sf."salaryFieldSide" as salaryFieldSide,
                    Sf."salaryFieldSrNo" as salaryFieldSrNo,
                    Sf."salaryFieldFixVariable" as salaryFieldFixVariable,
					Gs."baseOnCalculation" as baseOnCalculation
                From "gradeStructures" As Gs
                Inner join "gradeSalaryStructures" As Gss On Gs."gradeStructureID" = Gss."gradeStructureID"
                Inner join "hrSalaryFields" As Sf On Gss."salaryFieldID" = Sf."salaryFieldID"
                Inner join "Payheadmasters" As Phm On Sf."payheadMasterId" = Phm."payheadMasterId"
                Where Gs."status" = 1
                    And Sf."salaryFieldInactiveDate" Isnull
                    And Sf."salaryFieldShowInCTC" = 'Y'
                    And Gs."gradeStructureID" = grade_structure_id
                    And Gs."companyMasterID" = company_master_id
                Order by Sf."salaryFieldIndex",
                    Sf."salaryFieldSide"
                    )  
                LOOP
				
						
                    payheadName := upper(var_r.payheadName) ;
                    fieldDefaultPer := var_r.fieldDefaultPer ;
					IF var_r.payheadMasterId = 2 AND var_r.fieldDefaultPer != 0 THEN
	                    fieldFixAmount := (ctc*var_r.fieldDefaultPer)/100 ;
					--ELSIF var_r.payheadMasterId = 3 AND var_r.fieldDefaultPer != 0 THEN
	                 --   fieldFixAmount := (ctc*var_r.fieldDefaultPer)/100 ;
                    ELSIF var_r.salaryFieldFixVariable = 'F' THEN
                        fieldFixAmount := var_r.fieldFixAmount;
					ELSE
						SELECT salary_child_field from public.MS_fun_salaryFieldChildList(
							company_master_id, 
							var_r.salaryFieldID
						) into calcforCTC;
						if calcforCTC='CTC' and 1=(SELECT count(*) from public.MS_fun_salaryFieldChildList(company_master_id,var_r.salaryFieldID)) THEN
							sum_effective_value:=(ctc);
						ELSE
							select SUM(ts.fieldFixAmount) as sumAmount from temp_structure as ts WHERE ts.salaryFieldId IN (SELECT salaryFieldsEffect from public.MS_fun_salaryFieldChildList(
									company_master_id, 
									var_r.salaryFieldID
								)) INTO sum_effective_value;
						END IF;
						--select SUM(ts.fieldFixAmount) as sumAmount from temp_structure as ts WHERE ts.salaryFieldId IN (SELECT salaryFieldsEffect from public.MS_fun_salaryFieldChildList(
						--	company_master_id, 
						--	var_r.salaryFieldID
						--)) INTO sum_effective_value;
						IF var_r.salaryFieldRound = 'Y' THEN
 	                    	SELECT ROUND(sum_effective_value *  var_r.fieldDefaultPer / 100) INTO child_effective_amount;
						ELSE
							SELECT round(CAST(((sum_effective_value *  var_r.fieldDefaultPer) / 100) AS NUMERIC), var_r.salaryFieldRoundNo)  INTO child_effective_amount;
						END IF;
						
						IF var_r.payheadMasterId = 4 AND child_effective_amount > var_r.salaryFieldMaxRange THEN
  	                    	fieldFixAmount := var_r.salaryFieldMaxRange;
						ELSIF var_r.payheadMasterId in (13,14) AND sum_effective_value > var_r.salaryFieldMaxRange THEN
  	                    	fieldFixAmount := 0;												
						ELSE
							fieldFixAmount := child_effective_amount;
						END IF;
						
					END IF;
					
					IF var_r.payheadMasterId = 15 AND var_r.baseOnCalculation='H' THEN
							fieldFixAmount := 8.33;
						ELSIF var_r.payheadMasterId = 15 AND var_r.baseOnCalculation='D' THEN
							fieldFixAmount := 6.66;
						ELSIF var_r.payheadMasterId = 15 AND var_r.baseOnCalculation='M' THEN
							fieldFixAmount := 200;
					END IF;
					
					IF var_r.payheadMasterId = 33 then
						PerformationCTC:=ROUND((ctc-sum_effective_value));
						fieldFixAmount := PerformationCTC;
					end if;
					
                    gradeName := var_r.gradeName ;
                    gradeFrom := var_r.gradeFrom ;
                    gradeTo := var_r.gradeTo ;
                    gradeSalaryStructureID := var_r.gradeSalaryStructureID ;
                    salaryFieldID := var_r.salaryFieldID ;
                    gradeStructureID := var_r.gradeStructureID ;
                    payheadMasterId := var_r.payheadMasterId ;
                    salaryFieldRound := var_r.salaryFieldRound ;
                    salaryFieldRoundNo := var_r.salaryFieldRoundNo ;
                    salaryFieldIndex := var_r.salaryFieldIndex ;
                    salaryFieldSide := var_r.salaryFieldSide ;
                    salaryFieldSrNo := var_r.salaryFieldSrNo ;
                    salaryFieldFixVariable := var_r.salaryFieldFixVariable ;
					baseOnCalc :=var_r.baseOnCalculation;
                    INSERT INTO temp_structure VALUES (payheadName, fieldDefaultPer, fieldFixAmount,
													  gradeName, gradeFrom, gradeTo, gradeSalaryStructureID,
													  salaryFieldID, gradeStructureID, payheadMasterId,
													  salaryFieldRound, salaryFieldRoundNo,salaryFieldIndex,salaryFieldSide,salaryFieldSrNo,salaryFieldFixVariable,sum_effective_value
                                                      ,child_effective_amount,baseOnCalc);
                END LOOP;
				SpecialAllid:=32;
				
				
				select SUM(ptts.fieldFixAmount) as totalsum from temp_structure as ptts where var_r.salaryFieldSide='E' and ptts.payheadMasterId NOT IN(15) into PTCTCSUM; 
				if baseOnCalc='M' AND PTCTCSUM<=12000 THEN
					update temp_structure as ss  set fieldFixAmount=0 where ss.payheadMasterId=15;
				ELSIF baseOnCalc='D' AND PTCTCSUM<=400 THEN
					update temp_structure as ss  set fieldFixAmount=0 where ss.payheadMasterId=15;
				ELSIF baseOnCalc='H' AND PTCTCSUM<=50 THEN
					update temp_structure as ss  set fieldFixAmount=0 where ss.payheadMasterId=15;
				END IF;

				
				
				--select SUM(ts.fieldFixAmount) as sumAmount from temp_structure as ts WHERE ts.salaryFieldSrNo in('A','B') into PerformationAmount;
				
				
				
				select SUM(ts.fieldFixAmount) as sumAmount from temp_structure as ts WHERE ts.salaryFieldSide='E' into specialallcalc;
				
				ctcsum:=(ctc-specialallcalc);
				
				--update temp_structure as ss  set fieldFixAmount=ctcsum where ss.payheadName='SPECIAL ALL';
				update temp_structure as ss  set fieldFixAmount=ctcsum where ss.payheadMasterId=SpecialAllid;
				--update temp_structure as ss  set fieldFixAmount=PerformationCTC where ss.payheadMasterId=PerformationID;
				
								
				
				RETURN QUERY select * from temp_structure Order by salaryFieldIndex,
                salaryFieldSide;
            END; 
$$;



-- Name: ms_fun_getsalarystructure(integer, integer, integer, integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_getsalarystructure(grade_structure_id integer, company_master_id integer, ctc integer, userid integer) RETURNS TABLE(payheadname character varying, fielddefaultper double precision, fieldfixamount double precision, gradename character varying, gradefrom integer, gradeto integer, gradesalarystructureid integer, salaryfieldid integer, gradestructureid integer, payheadmasterid integer, salaryfieldround character varying, salaryfieldroundno integer, salaryfieldindex integer, salaryfieldside character varying, salaryfieldsrno character varying, salaryfieldfixvariable character varying, sum_effective_value double precision, child_effective_amount double precision, baseoncalculation character varying)
    LANGUAGE plpgsql
    AS $$
            DECLARE 
                var_r record;
				sum_effective_value float;
				child_effective_amount float;
				payheadName VARCHAR;
                fieldDefaultPer float;
                fieldFixAmount float;
                gradeName VARCHAR;
                gradeFrom INT;
                gradeTo INT;
                gradeSalaryStructureID INT;
                salaryFieldID INT;
                gradeStructureID INT;
                payheadMasterId INT;
                salaryFieldRound VARCHAR;
                salaryFieldRoundNo INT;
                salaryFieldIndex INT;
                salaryFieldSide VARCHAR;
                salaryFieldSrNo VARCHAR;
                salaryFieldFixVariable VARCHAR;
				SpecialAllid int;
				specialallcalc float;
				ctcsum float;
				PTAMOUNT FLOAT;
				PTCTCSUM FLOAT;
				baseOnCalc VARCHAR;
				PerformationID int;
				PerformationAmount Float;
				PerformationCTC Float;
				Rountofnumber int;
				calcforCTC varchar;
				PTMonth varchar;
				PTTax float;
				PTSum float;
				tempmonth varchar;
			   tempptsum float;
				temppttax float;
				finyear varchar;
            BEGIN
				drop table if exists temp_structure;
					create temp table temp_structure (
						payheadName VARCHAR,
						fieldDefaultPer float,
						fieldFixAmount float,
						gradeName VARCHAR,
						gradeFrom INT,
						gradeTo INT,
						gradeSalaryStructureID INT,
						salaryFieldID INT,
						gradeStructureID INT,
						payheadMasterId INT,
						salaryFieldRound VARCHAR,
						salaryFieldRoundNo INT,
                        salaryFieldIndex INT,
                        salaryFieldSide VARCHAR,
                        salaryFieldSrNo VARCHAR,
                        salaryFieldFixVariable VARCHAR,
                        sum_effective_value float,
				        child_effective_amount float,
						baseOnCalculation VARCHAR
				);
                FOR var_r IN(
                    Select Phm."payheadName" as payheadName,
                    coalesce(Gss."fieldDefaultPer", 0) as fieldDefaultPer,
                    coalesce(Gss."fieldFixAmount", 0) as fieldFixAmount,
                    Gs."gradeName" as gradeName,
                    Gs."gradeFrom" as gradeFrom,
                    Gs."gradeTo" as gradeTo,
                    Gss."gradeSalaryStructureID" as gradeSalaryStructureID,
                    Sf."salaryFieldID" as salaryFieldID,
                    Gs."gradeStructureID" as gradeStructureID,
                    Sf."payheadMasterId" as payheadMasterId,
                    Sf."salaryFieldRound" as salaryFieldRound,
                    coalesce(Sf."salaryFieldRoundNo", 0) as salaryFieldRoundNo,
					Sf."salaryFieldMaxRange" as salaryFieldMaxRange,
                    Sf."salaryFieldIndex" as salaryFieldIndex,
                    Sf."salaryFieldSide" as salaryFieldSide,
                    Sf."salaryFieldSrNo" as salaryFieldSrNo,
                    Sf."salaryFieldFixVariable" as salaryFieldFixVariable,
					Gs."baseOnCalculation" as baseOnCalculation
                From "gradeStructures" As Gs
                Inner join "gradeSalaryStructures" As Gss On Gs."gradeStructureID" = Gss."gradeStructureID"
                Inner join "hrSalaryFields" As Sf On Gss."salaryFieldID" = Sf."salaryFieldID"
                Inner join "Payheadmasters" As Phm On Sf."payheadMasterId" = Phm."payheadMasterId"
                Where Gs."status" = 1
                    And Sf."salaryFieldInactiveDate" Isnull
                    And Sf."salaryFieldShowInCTC" = 'Y'
                    And Gs."gradeStructureID" = grade_structure_id
                    And Gs."companyMasterID" = company_master_id
                Order by Sf."salaryFieldIndex",
                    Sf."salaryFieldSide"
                    )  
                LOOP
				
						
                    payheadName := upper(var_r.payheadName) ;
                    fieldDefaultPer := var_r.fieldDefaultPer ;
					IF var_r.payheadMasterId = 2 AND var_r.fieldDefaultPer != 0 THEN
						
							IF var_r.salaryFieldRound = 'Y' THEN
 	                    	fieldFixAmount :=  round((ctc*var_r.fieldDefaultPer)/100) ;
						ELSE
							fieldFixAmount :=  round(CAST( ((ctc*var_r.fieldDefaultPer)/100) AS NUMERIC), var_r.salaryFieldRoundNo);
							
						END IF;
					
	                    
					--ELSIF var_r.payheadMasterId = 3 AND var_r.fieldDefaultPer != 0 THEN
	                 --   fieldFixAmount := (ctc*var_r.fieldDefaultPer)/100 ;
                    ELSIF var_r.salaryFieldFixVariable = 'F' THEN
                        fieldFixAmount := var_r.fieldFixAmount;
					ELSE
						SELECT salary_child_field from public.MS_fun_salaryFieldChildList(
							company_master_id, 
							var_r.salaryFieldID
						) into calcforCTC;
						if calcforCTC='CTC' and 1=(SELECT count(*) from public.MS_fun_salaryFieldChildList(company_master_id,var_r.salaryFieldID)) THEN
							sum_effective_value:=(ctc);
						ELSE
							select SUM(ts.fieldFixAmount) as sumAmount from temp_structure as ts WHERE ts.salaryFieldId IN (SELECT salaryFieldsEffect from public.MS_fun_salaryFieldChildList(
									company_master_id, 
									var_r.salaryFieldID
								)) INTO sum_effective_value;
						END IF;
						--select SUM(ts.fieldFixAmount) as sumAmount from temp_structure as ts WHERE ts.salaryFieldId IN (SELECT salaryFieldsEffect from public.MS_fun_salaryFieldChildList(
						--	company_master_id, 
						--	var_r.salaryFieldID
						--)) INTO sum_effective_value;
						IF var_r.salaryFieldRound = 'Y' THEN
 	                    	SELECT round(sum_effective_value *  var_r.fieldDefaultPer / 100) INTO child_effective_amount;
						ELSE
							SELECT round(CAST(((sum_effective_value *  var_r.fieldDefaultPer) / 100) AS NUMERIC), var_r.salaryFieldRoundNo)  INTO child_effective_amount;
						END IF;
						
						IF var_r.payheadMasterId = 4 AND child_effective_amount > var_r.salaryFieldMaxRange THEN
  	                    	fieldFixAmount := var_r.salaryFieldMaxRange;
						ELSIF var_r.payheadMasterId in (13,14) AND sum_effective_value > var_r.salaryFieldMaxRange THEN
  	                    	fieldFixAmount := 0;												
						ELSE
							
								fieldFixAmount := child_effective_amount ;							
								
						END IF;
						
					END IF;
					
					IF var_r.payheadMasterId = 15 AND var_r.baseOnCalculation='H' THEN
							fieldFixAmount := 8.33;
						ELSIF var_r.payheadMasterId = 15 AND var_r.baseOnCalculation='D' THEN
							fieldFixAmount := 6.66;
						ELSIF var_r.payheadMasterId = 15 AND var_r.baseOnCalculation='M' THEN
							fieldFixAmount := 200;
					END IF;
					
					IF var_r.payheadMasterId = 33 then
						PerformationCTC:=ROUND((ctc-sum_effective_value));
						fieldFixAmount := PerformationCTC;
					end if;
					
                    gradeName := var_r.gradeName ;
                    gradeFrom := var_r.gradeFrom ;
                    gradeTo := var_r.gradeTo ;
                    gradeSalaryStructureID := var_r.gradeSalaryStructureID ;
                    salaryFieldID := var_r.salaryFieldID ;
                    gradeStructureID := var_r.gradeStructureID ;
                    payheadMasterId := var_r.payheadMasterId ;
                    salaryFieldRound := var_r.salaryFieldRound ;
                    salaryFieldRoundNo := var_r.salaryFieldRoundNo ;
                    salaryFieldIndex := var_r.salaryFieldIndex ;
                    salaryFieldSide := var_r.salaryFieldSide ;
                    salaryFieldSrNo := var_r.salaryFieldSrNo ;
                    salaryFieldFixVariable := var_r.salaryFieldFixVariable ;
					baseOnCalc :=var_r.baseOnCalculation;
                    INSERT INTO temp_structure VALUES (payheadName, fieldDefaultPer, fieldFixAmount,
													  gradeName, gradeFrom, gradeTo, gradeSalaryStructureID,
													  salaryFieldID, gradeStructureID, payheadMasterId,
													  salaryFieldRound, salaryFieldRoundNo,salaryFieldIndex,salaryFieldSide,salaryFieldSrNo,salaryFieldFixVariable,sum_effective_value
                                                      ,child_effective_amount,baseOnCalc);
                END LOOP;
				SpecialAllid:=32;
				
				
				--select SUM(ptts.fieldFixAmount) as totalsum from temp_structure as ptts where var_r.salaryFieldSide='E' and ptts.payheadMasterId NOT IN(15) into PTCTCSUM; 
				--if baseOnCalc='M' AND PTCTCSUM<=12000 THEN
					--update temp_structure as ss  set fieldFixAmount=0 where ss.payheadMasterId=15;
				--ELSIF baseOnCalc='D' AND PTCTCSUM<=400 THEN
					--update temp_structure as ss  set fieldFixAmount=0 where ss.payheadMasterId=15;
				--ELSIF baseOnCalc='H' AND PTCTCSUM<=50 THEN
					--update temp_structure as ss  set fieldFixAmount=0 where ss.payheadMasterId=15;
				--END IF;

				
				
				--select SUM(ts.fieldFixAmount) as sumAmount from temp_structure as ts WHERE ts.salaryFieldSrNo in('A','B') into PerformationAmount;
				
				
					SELECT date_part('year', (SELECT current_timestamp))*100+01 into finyear;
				
					select substring(CAST(finyear as CHAR(6)), 5, 2) into PTMonth;
				
					select SUM(ptts.fieldFixAmount) as totalsum from temp_structure as ptts where ptts.salaryfieldside='E' and ptts.payheadmasterid NOT IN(15) into PTSum; 
			
					select A.PTTax from
					(
					select case when UM."gender"='male' then "maleTax" else "femaleTax" end as PTTax,CAST(coalesce(PT."month", '0') AS varchar) as PTMonths
					from public."userMasters" as UM inner join public."employeeJoiningDetails"
						as EJD on UM."userMasterID"=EJD."userMasterID" Inner join  public."employeeBranches" as EBM
						on UM."userMasterID"=EBM."userMasterID" inner join public."branchMasters" as BM on
						EBM."branchID"=BM."branchMasterID" inner join public."cityMasters" as CM on 
						BM."cityMasterID"=CM."cityMasterID" inner join  public."stateMasters" as SM on
						CM."stateMasterID"=SM."stateMasterID" inner join public."professionalTaxSlabMasters" as PT
						on SM."stateMasterID"=PT."stateMasterID"
						where UM."userMasterID"=userid and PT."fromAmount"<PTSum and PT."toAmount">PTSum
						) as A where  LPAD(A.PTMonths, 2, '0')=PTMonth into PTTax;
						
						
						
						 tempmonth:=PTMonth;
						 tempptsum:=PTSum;
						 temppttax:=PTTax;
						 
						 
					 update temp_structure as ss  set fieldFixAmount=temppttax where ss.payheadMasterId=15;
			
				
				
				
				
				
				
				select SUM(ts.fieldFixAmount) as sumAmount from temp_structure as ts WHERE ts.salaryFieldSide='E' into specialallcalc;
				
				ctcsum:=(ctc-specialallcalc);
				
				--update temp_structure as ss  set fieldFixAmount=ctcsum where ss.payheadName='SPECIAL ALL';
				update temp_structure as ss  set fieldFixAmount=ctcsum where ss.payheadMasterId=SpecialAllid;
				--update temp_structure as ss  set fieldFixAmount=PerformationCTC where ss.payheadMasterId=PerformationID;
				
								
				
				RETURN QUERY select * from temp_structure Order by salaryFieldIndex,
                salaryFieldSide;
            END; 
$$;



-- Name: ms_fun_getsalarystructure(integer, integer, integer, integer, integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_getsalarystructure(grade_structure_id integer, company_master_id integer, ctcamount integer, basic integer, userid integer) RETURNS TABLE(payheadname character varying, fielddefaultper double precision, fieldfixamount double precision, gradename character varying, gradefrom integer, gradeto integer, gradesalarystructureid integer, salaryfieldid integer, gradestructureid integer, payheadmasterid integer, salaryfieldround character varying, salaryfieldroundno integer, salaryfieldindex integer, salaryfieldside character varying, salaryfieldsrno character varying, salaryfieldfixvariable character varying, sum_effective_value double precision, child_effective_amount double precision, baseoncalculation character varying)
    LANGUAGE plpgsql
    AS $$
            DECLARE 
                var_r record;
				sum_effective_value float;
				child_effective_amount float;
				payheadName VARCHAR;
                fieldDefaultPer float;
                fieldFixAmount float;
                gradeName VARCHAR;
                gradeFrom INT;
                gradeTo INT;
                gradeSalaryStructureID INT;
                salaryFieldID INT;
                gradeStructureID INT;
                payheadMasterId INT;
                salaryFieldRound VARCHAR;
                salaryFieldRoundNo INT;
                salaryFieldIndex INT;
                salaryFieldSide VARCHAR;
                salaryFieldSrNo VARCHAR;
                salaryFieldFixVariable VARCHAR;
				calcforCTC varchar;
				PTCTCSUM FLOAT;
				baseOnCalc VARCHAR;
				PTMonth varchar;
				PTTax float;
				PTSum float;
				tempmonth varchar;
			   tempptsum float;
				temppttax float;
				finyear varchar;
				SpecialAllid int;
				specialallcalc float;
				ctcsum float;
            BEGIN
				drop table if exists temp_structure;
					create temp table temp_structure (
						payheadName VARCHAR,
						fieldDefaultPer float,
						fieldFixAmount float,
						gradeName VARCHAR,
						gradeFrom INT,
						gradeTo INT,
						gradeSalaryStructureID INT,
						salaryFieldID INT,
						gradeStructureID INT,
						payheadMasterId INT,
						salaryFieldRound VARCHAR,
						salaryFieldRoundNo INT,
                        salaryFieldIndex INT,
                        salaryFieldSide VARCHAR,
                        salaryFieldSrNo VARCHAR,
                        salaryFieldFixVariable VARCHAR,
                        sum_effective_value float,
				        child_effective_amount float,
						baseOnCalculation VARCHAR
				);
                FOR var_r IN(
                    Select Phm."payheadName" as payheadName,
                    Gss."fieldDefaultPer" as fieldDefaultPer,
                    Gss."fieldFixAmount" as fieldFixAmount,
                    Gs."gradeName" as gradeName,
                    Gs."gradeFrom" as gradeFrom,
                    Gs."gradeTo" as gradeTo,
                    Gss."gradeSalaryStructureID" as gradeSalaryStructureID,
                    Sf."salaryFieldID" as salaryFieldID,
                    Gs."gradeStructureID" as gradeStructureID,
                    Sf."payheadMasterId" as payheadMasterId,
                    Sf."salaryFieldRound" as salaryFieldRound,
                    Sf."salaryFieldRoundNo" as salaryFieldRoundNo,
					Sf."salaryFieldMaxRange" as salaryFieldMaxRange,
                    Sf."salaryFieldIndex" as salaryFieldIndex,
                    Sf."salaryFieldSide" as salaryFieldSide,
                    Sf."salaryFieldSrNo" as salaryFieldSrNo,
                    Sf."salaryFieldFixVariable" as salaryFieldFixVariable,
					Gs."baseOnCalculation" as baseOnCalculation
                From "gradeStructures" As Gs
                Inner join "gradeSalaryStructures" As Gss On Gs."gradeStructureID" = Gss."gradeStructureID"
                Inner join "hrSalaryFields" As Sf On Gss."salaryFieldID" = Sf."salaryFieldID"
                Inner join "Payheadmasters" As Phm On Sf."payheadMasterId" = Phm."payheadMasterId"
                Where Gs."status" = 1
                    And Sf."salaryFieldInactiveDate" Isnull
                    --And Sf."salaryFieldShowInCTC" = 'Y'
                    And Gs."gradeStructureID" = grade_structure_id
                    And Gs."companyMasterID" = company_master_id
					--And Sf."salaryFieldSrNo" in('A','B')
                Order by Sf."salaryFieldIndex",
                    Sf."salaryFieldSide"
                    )  
                LOOP
                    payheadName := upper(var_r.payheadName) ;
                    fieldDefaultPer := var_r.fieldDefaultPer ;
					IF var_r.payheadMasterId = 2 THEN
	                    fieldFixAmount := basic ;
					--ELSIF var_r.payheadMasterId = 3 THEN
	                --    fieldFixAmount := hra ;
                    ELSIF var_r.salaryFieldFixVariable = 'F' THEN
                        fieldFixAmount := var_r.fieldFixAmount;
					ELSE
						SELECT salary_child_field from public.MS_fun_salaryFieldChildList(
							company_master_id, 
							var_r.salaryFieldID
						) into calcforCTC;
						
						if calcforCTC='CTC' and 1=(SELECT count(*) from public.MS_fun_salaryFieldChildList(company_master_id,var_r.salaryFieldID)) THEN
							sum_effective_value:=(CTCAmount-basic);
						ELSE
							select SUM(ts.fieldFixAmount) as sumAmount from temp_structure as ts WHERE ts.salaryFieldId IN (SELECT salaryFieldsEffect from public.MS_fun_salaryFieldChildList(
									company_master_id, 
									var_r.salaryFieldID
								)) INTO sum_effective_value;
						END IF;
						IF var_r.salaryFieldRound = 'Y' THEN
 	                    	SELECT ROUND(sum_effective_value *  var_r.fieldDefaultPer / 100) INTO child_effective_amount;
						ELSE
 	                    	SELECT ROUND(sum_effective_value *  var_r.fieldDefaultPer / 100, var_r.salaryFieldRoundNo) INTO child_effective_amount;
						END IF;
						
						IF var_r.payheadMasterId = 4 AND child_effective_amount > var_r.salaryFieldMaxRange THEN
  	                    	fieldFixAmount := var_r.salaryFieldMaxRange;
						ELSIF var_r.payheadMasterId in (13,14) AND sum_effective_value > var_r.salaryFieldMaxRange THEN
  	                    	fieldFixAmount := 0;
						ELSE
							fieldFixAmount := child_effective_amount;
						END IF;
						
					END IF;
					
					IF var_r.payheadMasterId = 15 AND var_r.baseOnCalculation='H' THEN
							fieldFixAmount := 8.33;
						ELSIF var_r.payheadMasterId = 15 AND var_r.baseOnCalculation='D' THEN
							fieldFixAmount := 6.66;
						ELSIF var_r.payheadMasterId = 15 AND var_r.baseOnCalculation='M' THEN
							fieldFixAmount := 200;
					END IF;
					
					
                    gradeName := var_r.gradeName ;
                    gradeFrom := var_r.gradeFrom ;
                    gradeTo := var_r.gradeTo ;
                    gradeSalaryStructureID := var_r.gradeSalaryStructureID ;
                    salaryFieldID := var_r.salaryFieldID ;
                    gradeStructureID := var_r.gradeStructureID ;
                    payheadMasterId := var_r.payheadMasterId ;
                    salaryFieldRound := var_r.salaryFieldRound ;
                    salaryFieldRoundNo := var_r.salaryFieldRoundNo ;
                    salaryFieldIndex := var_r.salaryFieldIndex ;
                    salaryFieldSide := var_r.salaryFieldSide ;
                    salaryFieldSrNo := var_r.salaryFieldSrNo ;
                    salaryFieldFixVariable := var_r.salaryFieldFixVariable ;
					baseOnCalc :=var_r.baseOnCalculation;
                    INSERT INTO temp_structure VALUES (payheadName, fieldDefaultPer, fieldFixAmount,
													  gradeName, gradeFrom, gradeTo, gradeSalaryStructureID,
													  salaryFieldID, gradeStructureID, payheadMasterId,
													  salaryFieldRound, salaryFieldRoundNo,salaryFieldIndex,salaryFieldSide,salaryFieldSrNo,salaryFieldFixVariable,sum_effective_value
                                                      ,child_effective_amount,baseOnCalc);
													  
				
				
				
                END LOOP;
				
				
				SELECT date_part('year', (SELECT current_timestamp))*100+01 into finyear;
				
				select substring(CAST(finyear as CHAR(6)), 5, 2) into PTMonth;
				
				select SUM(ptts.fieldFixAmount) as totalsum from temp_structure as ptts where ptts.salaryfieldside='E' and ptts.payheadmasterid NOT IN(15) into PTSum; 
			
					select A.PTTax from
					(
					select case when UM."gender"='male' then "maleTax" else "femaleTax" end as PTTax,CAST(coalesce(PT."month", '0') AS varchar) as PTMonths
					from public."userMasters" as UM inner join public."employeeJoiningDetails"
						as EJD on UM."userMasterID"=EJD."userMasterID" Inner join  public."employeeBranches" as EBM
						on UM."userMasterID"=EBM."userMasterID" inner join public."branchMasters" as BM on
						EBM."branchID"=BM."branchMasterID" inner join public."cityMasters" as CM on 
						BM."cityMasterID"=CM."cityMasterID" inner join  public."stateMasters" as SM on
						CM."stateMasterID"=SM."stateMasterID" inner join public."professionalTaxSlabMasters" as PT
						on SM."stateMasterID"=PT."stateMasterID"
						where UM."userMasterID"=userid and PT."fromAmount"<PTSum and PT."toAmount">PTSum
						) as A where  LPAD(A.PTMonths, 2, '0')=PTMonth into PTTax;
						
						
						
						 tempmonth:=PTMonth;
						 tempptsum:=PTSum;
						 temppttax:=PTTax;
						 
						 
					 update temp_structure as ss  set fieldFixAmount=temppttax where ss.payheadMasterId=15;
			
				
				
				IF company_master_id=54 then
				
					SpecialAllid:=32;				
					select SUM(ts.fieldFixAmount) as sumAmount from temp_structure as ts where ts.salaryfieldside='E' into specialallcalc;
					ctcsum:=(ctcamount-specialallcalc);	
					update temp_structure as ss  set fieldFixAmount=ctcsum where ss.payheadMasterId=SpecialAllid;
					
				END IF;

				
				RETURN QUERY select * from temp_structure Order by salaryFieldIndex,
                salaryFieldSide;
            END; 
$$;



-- Name: ms_fun_getsalarystructure(integer, integer, integer, integer, integer, integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_getsalarystructure(grade_structure_id integer, company_master_id integer, ctcamount integer, basic integer, hra integer, userid integer) RETURNS TABLE(payheadname character varying, fielddefaultper double precision, fieldfixamount double precision, gradename character varying, gradefrom integer, gradeto integer, gradesalarystructureid integer, salaryfieldid integer, gradestructureid integer, payheadmasterid integer, salaryfieldround character varying, salaryfieldroundno integer, salaryfieldindex integer, salaryfieldside character varying, salaryfieldsrno character varying, salaryfieldfixvariable character varying, sum_effective_value double precision, child_effective_amount double precision, baseoncalculation character varying)
    LANGUAGE plpgsql
    AS $$
            DECLARE 
                var_r record;
				sum_effective_value float;
				child_effective_amount float;
				payheadName VARCHAR;
                fieldDefaultPer float;
                fieldFixAmount float;
                gradeName VARCHAR;
                gradeFrom INT;
                gradeTo INT;
                gradeSalaryStructureID INT;
                salaryFieldID INT;
                gradeStructureID INT;
                payheadMasterId INT;
                salaryFieldRound VARCHAR;
                salaryFieldRoundNo INT;
                salaryFieldIndex INT;
                salaryFieldSide VARCHAR;
                salaryFieldSrNo VARCHAR;
                salaryFieldFixVariable VARCHAR;
				calcforCTC varchar;
				PTCTCSUM FLOAT;
				baseOnCalc VARCHAR;
				PTMonth varchar;
				PTTax float;
				PTSum float;
				tempmonth varchar;
			   tempptsum float;
				temppttax float;
				finyear varchar;
            BEGIN
				drop table if exists temp_structure;
					create temp table temp_structure (
						payheadName VARCHAR,
						fieldDefaultPer float,
						fieldFixAmount float,
						gradeName VARCHAR,
						gradeFrom INT,
						gradeTo INT,
						gradeSalaryStructureID INT,
						salaryFieldID INT,
						gradeStructureID INT,
						payheadMasterId INT,
						salaryFieldRound VARCHAR,
						salaryFieldRoundNo INT,
                        salaryFieldIndex INT,
                        salaryFieldSide VARCHAR,
                        salaryFieldSrNo VARCHAR,
                        salaryFieldFixVariable VARCHAR,
                        sum_effective_value float,
				        child_effective_amount float,
						baseOnCalculation VARCHAR
				);
                FOR var_r IN(
                    Select Phm."payheadName" as payheadName,
                    Gss."fieldDefaultPer" as fieldDefaultPer,
                    Gss."fieldFixAmount" as fieldFixAmount,
                    Gs."gradeName" as gradeName,
                    Gs."gradeFrom" as gradeFrom,
                    Gs."gradeTo" as gradeTo,
                    Gss."gradeSalaryStructureID" as gradeSalaryStructureID,
                    Sf."salaryFieldID" as salaryFieldID,
                    Gs."gradeStructureID" as gradeStructureID,
                    Sf."payheadMasterId" as payheadMasterId,
                    Sf."salaryFieldRound" as salaryFieldRound,
                    Sf."salaryFieldRoundNo" as salaryFieldRoundNo,
					Sf."salaryFieldMaxRange" as salaryFieldMaxRange,
                    Sf."salaryFieldIndex" as salaryFieldIndex,
                    Sf."salaryFieldSide" as salaryFieldSide,
                    Sf."salaryFieldSrNo" as salaryFieldSrNo,
                    Sf."salaryFieldFixVariable" as salaryFieldFixVariable,
					Gs."baseOnCalculation" as baseOnCalculation
                From "gradeStructures" As Gs
                Inner join "gradeSalaryStructures" As Gss On Gs."gradeStructureID" = Gss."gradeStructureID"
                Inner join "hrSalaryFields" As Sf On Gss."salaryFieldID" = Sf."salaryFieldID"
                Inner join "Payheadmasters" As Phm On Sf."payheadMasterId" = Phm."payheadMasterId"
                Where Gs."status" = 1
                    And Sf."salaryFieldInactiveDate" Isnull
                    And Sf."salaryFieldShowInCTC" = 'Y'
                    And Gs."gradeStructureID" = grade_structure_id
                    And Gs."companyMasterID" = company_master_id
                Order by Sf."salaryFieldIndex",
                    Sf."salaryFieldSide"
                    )  
                LOOP
                    payheadName := upper(var_r.payheadName) ;
                    fieldDefaultPer := var_r.fieldDefaultPer ;
					IF var_r.payheadMasterId = 2 THEN
	                    fieldFixAmount := basic ;
					ELSIF var_r.payheadMasterId = 3 THEN
	                    fieldFixAmount := hra ;
                    ELSIF var_r.salaryFieldFixVariable = 'F' THEN
                        fieldFixAmount := var_r.fieldFixAmount;
					ELSE
						SELECT salary_child_field from public.MS_fun_salaryFieldChildList(
							company_master_id, 
							var_r.salaryFieldID
						) into calcforCTC;
						
						if calcforCTC='CTC' and 1=(SELECT count(*) from public.MS_fun_salaryFieldChildList(company_master_id,var_r.salaryFieldID)) THEN
							sum_effective_value:=(CTCAmount-basic);
						ELSE
							select SUM(ts.fieldFixAmount) as sumAmount from temp_structure as ts WHERE ts.salaryFieldId IN (SELECT salaryFieldsEffect from public.MS_fun_salaryFieldChildList(
									company_master_id, 
									var_r.salaryFieldID
								)) INTO sum_effective_value;
						END IF;
						IF var_r.salaryFieldRound = 'Y' THEN
 	                    	SELECT ROUND(sum_effective_value *  var_r.fieldDefaultPer / 100) INTO child_effective_amount;
						ELSE
 	                    	SELECT ROUND(sum_effective_value *  var_r.fieldDefaultPer / 100, var_r.salaryFieldRoundNo) INTO child_effective_amount;
						END IF;
						
						IF var_r.payheadMasterId = 4 AND child_effective_amount > var_r.salaryFieldMaxRange THEN
  	                    	fieldFixAmount := var_r.salaryFieldMaxRange;
						ELSIF var_r.payheadMasterId in (13,14) AND sum_effective_value > var_r.salaryFieldMaxRange THEN
  	                    	fieldFixAmount := 0;
						ELSE
							fieldFixAmount := child_effective_amount;
						END IF;
						
					END IF;
					
					IF var_r.payheadMasterId = 15 AND var_r.baseOnCalculation='H' THEN
							fieldFixAmount := 8.33;
						ELSIF var_r.payheadMasterId = 15 AND var_r.baseOnCalculation='D' THEN
							fieldFixAmount := 6.66;
						ELSIF var_r.payheadMasterId = 15 AND var_r.baseOnCalculation='M' THEN
							fieldFixAmount := 200;
					END IF;
					
					
                    gradeName := var_r.gradeName ;
                    gradeFrom := var_r.gradeFrom ;
                    gradeTo := var_r.gradeTo ;
                    gradeSalaryStructureID := var_r.gradeSalaryStructureID ;
                    salaryFieldID := var_r.salaryFieldID ;
                    gradeStructureID := var_r.gradeStructureID ;
                    payheadMasterId := var_r.payheadMasterId ;
                    salaryFieldRound := var_r.salaryFieldRound ;
                    salaryFieldRoundNo := var_r.salaryFieldRoundNo ;
                    salaryFieldIndex := var_r.salaryFieldIndex ;
                    salaryFieldSide := var_r.salaryFieldSide ;
                    salaryFieldSrNo := var_r.salaryFieldSrNo ;
                    salaryFieldFixVariable := var_r.salaryFieldFixVariable ;
					baseOnCalc :=var_r.baseOnCalculation;
                    INSERT INTO temp_structure VALUES (payheadName, fieldDefaultPer, fieldFixAmount,
													  gradeName, gradeFrom, gradeTo, gradeSalaryStructureID,
													  salaryFieldID, gradeStructureID, payheadMasterId,
													  salaryFieldRound, salaryFieldRoundNo,salaryFieldIndex,salaryFieldSide,salaryFieldSrNo,salaryFieldFixVariable,sum_effective_value
                                                      ,child_effective_amount,baseOnCalc);
													  
				
				
				
                END LOOP;
				
				
				SELECT date_part('year', (SELECT current_timestamp))*100+01 into finyear;
				
				select substring(CAST(finyear as CHAR(6)), 5, 2) into PTMonth;
				
				select SUM(ptts.fieldFixAmount) as totalsum from temp_structure as ptts where ptts.salaryfieldside='E' and ptts.payheadmasterid NOT IN(15) into PTSum; 
			
					select A.PTTax from
					(
					select case when UM."gender"='male' then "maleTax" else "femaleTax" end as PTTax,CAST(coalesce(PT."month", '0') AS varchar) as PTMonths
					from public."userMasters" as UM inner join public."employeeJoiningDetails"
						as EJD on UM."userMasterID"=EJD."userMasterID" Inner join  public."employeeBranches" as EBM
						on UM."userMasterID"=EBM."userMasterID" inner join public."branchMasters" as BM on
						EBM."branchID"=BM."branchMasterID" inner join public."cityMasters" as CM on 
						BM."cityMasterID"=CM."cityMasterID" inner join  public."stateMasters" as SM on
						CM."stateMasterID"=SM."stateMasterID" inner join public."professionalTaxSlabMasters" as PT
						on SM."stateMasterID"=PT."stateMasterID"
						where UM."userMasterID"=userid and PT."fromAmount"<PTSum and PT."toAmount">PTSum
						) as A where  LPAD(A.PTMonths, 2, '0')=PTMonth into PTTax;
						
						
						
						 tempmonth:=PTMonth;
						 tempptsum:=PTSum;
						 temppttax:=PTTax;
						 
						 
					 update temp_structure as ss  set fieldFixAmount=temppttax where ss.payheadMasterId=15;
			
				
				
				
				
				
				--select SUM(ptts.fieldFixAmount) as totalsum from temp_structure as ptts where ptts.salaryFieldSide='E' and ptts.payheadMasterId NOT IN(15) into PTCTCSUM; 
			--	if baseOnCalc='M' AND PTCTCSUM<=12000 THEN
				--	update temp_structure as ss  set fieldFixAmount=0 where ss.payheadMasterId=15;
			--	ELSIF baseOnCalc='D' AND PTCTCSUM<=400 THEN
				--	update temp_structure as ss  set fieldFixAmount=0 where ss.payheadMasterId=15;
				--ELSIF baseOnCalc='H' AND PTCTCSUM<=50 THEN
				--	update temp_structure as ss  set fieldFixAmount=0 where ss.payheadMasterId=15;
				--END IF;

				
				RETURN QUERY select * from temp_structure Order by salaryFieldIndex,
                salaryFieldSide;
            END; 
$$;



-- Name: ms_fun_gradelist(integer, double precision); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_gradelist(cmpid integer, ctc double precision) RETURNS TABLE(gsid integer, gsname character varying, calcon character varying, gstatus integer)
    LANGUAGE plpgsql
    AS $$

            BEGIN

            RETURN QUERY

            select "gradeStructureID","gradeName","baseOnCalculation","status" 

            from "gradeStructures" 

            WHERE "status" in(0, 1) AND "companyMasterID"= CmpId AND "gradeFrom" <= CTC and "gradeTo" >= CTC;

            END;

            $$;



-- Name: ms_fun_rpt_hr_salary_tran(integer, integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_rpt_hr_salary_tran(company_master_id integer, yyyymm integer) RETURNS TABLE(yearmon integer, usermasterid bigint, employeesalaryper double precision, employeesalaryamount double precision, salarycalcondays double precision, salarymasteramount double precision, salarymasterid bigint, salaryfieldid integer, vn_sort_index integer, vv_field_side character varying, salaryfieldshow character varying, salaryfieldshowinctc character varying, salaryfieldinctceff integer, salaryfieldround character varying, salaryfieldroundno integer, effrowtot integer, salaryfieldwhen character varying, masteryearmon integer, usermasteridd bigint, employeename character varying, username character varying, gender character varying, dob character varying, joiningdate character varying, companyname character varying, designationname character varying, departmentname character varying, companymasterid integer, vn_id bigint, departmentid integer, designationid integer, adharcard character varying, esicnumber character varying, pfnumber character varying, pancard character varying, branchname character varying, branchid integer, uannumber character varying, payheadname character varying, payheadmasterid integer)
    LANGUAGE plpgsql
    AS $$
            BEGIN
      			RETURN QUERY
				
					
SELECT      HST."salaryYYYYMM" AS YearMon,HST."userMasterID",HST."EmployeeSalaryPer",HST."EmployeeSalaryAmount",HST."SalaryCalcOnDays",SMst.*
FROM         public."hrSalaryTrasactions" AS HST INNER JOIN   
(SELECT     HSM."EmployeeSalaryAmount",HSM."salaryMasterID", HSF."salaryFieldID" , 
 
		  HSF."salaryFieldIndex" AS VN_SORT_INDEX, HSF."salaryFieldSide" AS VV_FIELD_SIDE, HSF."salaryFieldShow", HSF."salaryFieldShowInCTC", HSF."salaryFieldInCTCEff", HSF."salaryFieldRound", 
                      HSF."salaryFieldRoundNo",  CASE WHEN HSF."salaryFieldSide" = 'E' THEN 1 WHEN HSF."salaryFieldSide" = 'D' THEN - 1 END AS EffRowTot, HSF."salaryFieldWhen", 
 B.*,PH."payheadName",PH."payheadMasterId"
                            FROM          public."hrSalaryMasters" AS HSM JOIN
                                                       (SELECT      A."salaryFromYYYYMM" AS YearMon, A."userMasterID", 
                       vEmp."displayName" as EmployeeName,vEmp."userNumber",vEmp."gender",
					  empdetails."dob",empdetails."joiningDate",CM."companyName", desig."designationName",dept."departmentName",
					  CM."companyMasterID", ROW_NUMBER() OVER (partition BY A."userMasterID"
                                                         ORDER BY A."salaryFromYYYYMM"  DESC) AS VN_Id,dept."departmentId",desig."designationId"
						,empdetails."adharCard",empdetails."esicNumber",empdetails."pfNumber",empdetails."pancard",BM."branchName",eb."branchID",empdetails."uanNumber"
	from (select DISTINCT SM."salaryFromYYYYMM",SM."userMasterID"
		from public."hrSalaryMasters" as SM 
		INNER JOIN public."userMasters" AS UM ON SM."userMasterID"=UM."userMasterID"
		INNER JOIN public."employeeJoiningDetails" AS EJD ON UM."userMasterID"=SM."userMasterID"
		where EJD."leavingDate" is null and SM."salaryFromYYYYMM"<=YYYYMM and UM."companyMasterId"=company_master_id ) AS A
		inner join public."userMasters" AS vEmp ON A."userMasterID" = vEmp."userMasterID"
		 LEFT JOIN "employeeDesignations" empdesig ON vEmp."userMasterID" = empdesig."userMasterID" AND empdesig."endDate" IS NULL and empdesig."status"=1
     	 LEFT JOIN "employeeJoiningDetails" empdetails ON vEmp."userMasterID" = empdetails."userMasterID"
     	 LEFT JOIN "employeeDepartments" empdept ON vEmp."userMasterID" = empdept."userMasterID" AND empdept."endDate" IS NULL and empdept."status"=1
     	 LEFT JOIN "bankMasters" bank ON empdetails."bankMasterID" = bank."bankMasterID"
    	 LEFT JOIN departments dept ON empdept."departmentID" = dept."departmentId"
     	 LEFT JOIN designations desig ON empdesig."designationID" = desig."designationId"
		 Left Join public."companyMasters" as CM on vEmp."companyMasterId"=CM."companyMasterID"
		 left join public."employeeBranches" as eb on vEmp."userMasterID" = eb."userMasterID" AND eb."endDate" IS NULL and eb."status"=1
         Left Join public."branchMasters" as BM on eb."branchID"=BM."branchMasterID"
													   ) AS B ON 
         HSM."userMasterID" = B."userMasterID" AND HSM."salaryFromYYYYMM" =B."yearmon" AND B."vn_id" = 1 
 INNER JOIN  public."gradeSalaryStructures" as GSS on HSM."gradeSalaryStructureID"=GSS."gradeSalaryStructureID" 
 inner join public."hrSalaryFields" AS HSF ON GSS."salaryFieldID"= HSF."salaryFieldID" 
 INNER JOIN  public."Payheadmasters" as PH on HSF."payheadMasterId"=PH."payheadMasterId" ) AS SMst 
 ON HST."userMasterID" = SMst."userMasterID" AND HST."salaryMasterID" = SMst."salaryMasterID" and HST."salaryYYYYMM"=YYYYMM;
				 END;
            
$$;



-- Name: ms_fun_hr_salary_tran_summary(integer, integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_hr_salary_tran_summary(companyid integer, yyyymm integer) RETURNS TABLE(companymasterid integer, yearmon integer, usermsterid bigint, employeename character varying, companyname character varying, designationname character varying, departmentname character varying, grosssal double precision, totaldedn double precision, netsal double precision)
    LANGUAGE sql STABLE PARALLEL SAFE
    AS $$

      			
				SELECT     companymasterid, yearmon, usermasterid,employeename,companyname,designationname,departmentname, GrossSal, TotalDedn,   GrossSal - TotalDedn AS NetSal
				FROM  (select companymasterid,  yearmon,usermasterid,employeename,companyname,designationname,departmentname,
				(SELECT     SUM(salarymasteramount) AS amount
                                                    FROM          public.ms_fun_rpt_hr_salary_tran(companyid, yyyymm) AS T1
                                                    WHERE      (vv_field_side = 'E') AND (salaryfieldshow = 'Y') AND (A.companymasterid = companymasterid) AND 
                                                                            (A.yearmon = yearmon) AND (A.usermasterid = usermasterid)) 
                                              AS GrossSal,
                                                 COALESCE((SELECT     SUM(salarymasteramount) AS amount
                                                    FROM          public.ms_fun_rpt_hr_salary_tran(companyid, yyyymm) AS T1
                                                    WHERE      (vv_field_side = 'D') AND (salaryfieldshow = 'Y') AND (A.companymasterid = companymasterid) AND 
                                                                            (A.yearmon = yearmon) AND (A.usermasterid = usermasterid)),0) 
                                              AS TotalDedn
											from (SELECT DISTINCT companymasterid,  yearmon,usermasterid,employeename,companyname,designationname,departmentname
                                               FROM         public.ms_fun_rpt_hr_salary_tran(companyid, yyyymm)
                                               WHERE      (salaryfieldshow = 'Y')) AS A) AS B;
	
$$;



-- Name: ms_fun_leaves_attnsum(date, date, bigint, bigint); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_leaves_attnsum(fdate date, tdate date, l_tranid bigint, u_masterid bigint) RETURNS TABLE(totday double precision, sdate date, edate date, ltid bigint, userid bigint)
    LANGUAGE plpgsql
    AS $$
                        declare 
                        totaldays float; 
                        
                        BEGIN
                                    
                            select coalesce(sum("LeaveDays"), 0) into totaldays from 
                            Public."hrLeaveTypes" as LT inner Join public."userLeaves" as UL
                            on LT."LeaveTranId" = UL."LeaveTranId"
                            where UL."authorizationStatus" in(0,3) and LT."LeaveTranId"=l_tranid and UL."userMasterID"=u_masterid and UL."FromDate">= fdate  and UL."ToDate"<= tdate ;
                            
                            --RETURN totaldays;
                            RETURN QUERY (select totaldays as totday,fdate,tdate,l_tranid,u_masterid);
                        END;
                    
                        
                    
$$;



-- Name: ms_fun_leaves_name(integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_leaves_name(comapnymaster_id integer) RETURNS TABLE(leavename character varying, leavedesc character varying, leavetran integer, leaveid integer)
    LANGUAGE plpgsql
    AS $$

                BEGIN

                RETURN QUERY

                select LM."LeaveName" ,LM."LeaveDesc",LD."LeaveTranId",LM."LeaveID"

                from public."hrLeaveTypes" as LD inner join public."hrLeaveMasters" as LM

                on LD."LeaveID"=LM."LeaveID" where LD."status"=1 and LD."Leave_Allow"='Y'  and "companyMasterID"=comapnymaster_id;

                END;

            

$$;



-- Name: ms_fun_leaves_name_auth(integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_leaves_name_auth(comapnymaster_id integer) RETURNS TABLE(leavename character varying, leavedesc character varying, leavetran integer, leaveid integer)
    LANGUAGE plpgsql
    AS $$
                BEGIN
                RETURN QUERY
                 select LM."LeaveName" ,LM."LeaveDesc",LD."LeaveTranId",LM."LeaveID"
                from public."hrLeaveTypes" as LD inner join public."hrLeaveMasters" as LM
                on LD."LeaveID"=LM."LeaveID" where LD."status"=1 and LD."Leave_Allow"='Y'and LD."LeaveID" not in(5,18) and "companyMasterID"=comapnymaster_id 

UNION ALL
select LM."LeaveName" ,LM."LeaveDesc",LD."LeaveTranId",LM."LeaveID"
                from public."hrLeaveTypes" as LD inner join public."hrLeaveMasters" as LM
                on LD."LeaveID"=LM."LeaveID" where LD."status"=1 and "companyMasterID"=comapnymaster_id and LD."LeaveID" in(5,18);
                END;
            
$$;



-- Name: ms_fun_min_to_hrs(integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_min_to_hrs(mins integer) RETURNS numeric
    LANGUAGE sql
    AS $$ 

SELECT CAST(date_part('hours', interval '1 minute' * mins) + 
                (date_part('minutes', interval '1 minute' * mins) / 60.0) AS numeric(18, 2));

                $$;



-- Name: ms_fun_presendatt_sum_userwise(integer, date, date, numeric); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_presendatt_sum_userwise(cmpid integer, fromdate date, todate date, userid numeric) RETURNS TABLE(totalpresent numeric)
    LANGUAGE plpgsql
    AS $$
                    BEGIN
      			        RETURN QUERY
                        select sum(attcalc) as TotalPresent from public.ms_fun_getattendancecalc(cmpid,fromdate,todate) where usermasterid=userid;
                    END;
            
            $$;



-- Name: ms_fun_report_employeepenalty(integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_report_employeepenalty(cmpid integer) RETURNS TABLE(employeename character varying, penaltyname character varying, penaltydate date, penaltyamount numeric)
    LANGUAGE plpgsql
    AS $$
        BEGIN
              RETURN QUERY
            
             select "userMasters"."displayName" as EmployeeName,pm."penaltyName",ep."penaltyDate",ep."penaltyAmount"    from public."penalties" as pm inner join public."employeePenalties" ep
									on pm."penaltyID"=ep."penaltyID"
									inner join Public."userMasters" ON "userMasters"."userMasterID" = ep."userMasterID"
									where "userMasters"."companyMasterId"=cmpid;
        END;
        
$$;



-- Name: ms_fun_rpt_hr_attn_tran(integer, integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_rpt_hr_attn_tran(companyid integer, yyyymm integer) RETURNS TABLE(yearmon integer, usermasterid integer, sortindex integer, vv_field_side text, effrowtot integer, leavename character varying, vn_field_val double precision, mondays integer, monworkdays integer, leavetranid integer, companymasterid integer, employeename character varying, departmentname character varying, designationname character varying, departmentid integer, designationid integer, companyname character varying, branchname character varying, branchid integer)
    LANGUAGE sql STABLE PARALLEL SAFE
    AS $$

      			
	

select 
AttnTr."AttnYearMon" AS YearMon, AttnTr."userMasterID", LvTyp."SortIndex", 'z' AS VV_FIELD_SIDE,LvTyp."Eff_Total" AS EffRowTot, 
                      LM."LeaveName", AttnTr."AttnVal" AS VN_Field_Val, AttnTr."MonDays", AttnTr."MonWorkDays", AttnTr."LeaveTranId",
					  LvTyp."companyMasterID",vEmp."displayName" as employeename,dept."departmentName",desig."designationName",empdept."departmentID",empdesig."designationID",
					  CM."companyName",BM."branchName",eb."branchID"
from public."hrLeaveMonthlyTrans" as AttnTr 
inner join public."hrLeaveTypes"  AS LvTyp ON AttnTr."LeaveTranId" = LvTyp."LeaveTranId"
inner join public."hrLeaveMasters" as LM on LvTyp."LeaveID"=LM."LeaveID"
inner join public."userMasters" AS vEmp on AttnTr."userMasterID"=vEmp."userMasterID"
LEFT JOIN "employeeDesignations" empdesig ON vEmp."userMasterID" = empdesig."userMasterID" AND empdesig."endDate" IS NULL and empdesig."status"=1
LEFT JOIN "employeeDepartments" empdept ON vEmp."userMasterID" = empdept."userMasterID" AND empdept."endDate" IS NULL and empdept."status"=1
LEFT JOIN "employeeJoiningDetails" empdetails ON vEmp."userMasterID" = empdetails."userMasterID"
LEFT JOIN "bankMasters" bank ON empdetails."bankMasterID" = bank."bankMasterID"
LEFT JOIN "departments" dept ON empdept."departmentID" = dept."departmentId"
LEFT JOIN "designations" desig ON empdesig."designationID" = desig."designationId"
Left Join public."companyMasters" as CM on vEmp."companyMasterId"=CM."companyMasterID" 
left join public."employeeBranches" as eb on vEmp."userMasterID" = eb."userMasterID" AND eb."endDate" IS NULL and eb."status"=1
Left Join public."branchMasters" as BM on eb."branchID"=BM."branchMasterID"
where LvTyp."status"=1 and CM."companyMasterID"=companyid and AttnTr."AttnYearMon"=YYYYMM
ORDER BY AttnTr."AttnYearMon",vEmp."displayName", LvTyp."SortIndex";
	
$$;



-- Name: ms_fun_rpt_hr_employeemasterdata(integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_rpt_hr_employeemasterdata(companyid integer) RETURNS TABLE(usermasterid integer, employeename character varying, mobilenumber character varying, departmentname character varying, designationname character varying, employeecode character varying, biometriccode character varying, dateofbirth character varying, joiningdate character varying, leavingdate character varying, adharcard character varying, esicnumber character varying, pfnumber character varying, pancard character varying, bankname character varying, bankifsc character varying, bankaccountno character varying, salarycalcact text, employment character varying, overtime text, usersalary text, branchname character varying, branchcode character varying, biometricserialno character varying)
    LANGUAGE sql STABLE PARALLEL SAFE
    AS $$

      			
		
select vEmp."userMasterID",vEmp."displayName" as EmployeeName,vEmp."userNumber" as MobileNumber,dept."departmentName",desig."designationName",empdetails."employeeCode",empdetails."biometricCode",empdetails."dob" as DateofBirth,empdetails."joiningDate" as JoiningDate,empdetails."leavingDate",empdetails."adharCard",
empdetails."esicNumber",empdetails."pfNumber",empdetails."pancard",bank."bankName",empdetails."bankIFSC",empdetails."bankAccountNo",case when empdetails."salaryCalculationAct"='S' then 'Shop Act' else 'Factory Act' end SalaryCalcAct,
empdetails."employment",case when empdetails."overtime"=0 then 'No Over Time Applicable' else 'Over Time Applicable' end OverTime
,case when (select "userMasterID" from public."hrSalaryMasters" where "userMasterID"=vEmp."userMasterID" limit 1)>=1 then 'CTC' else 'NOTCTC' end as "UserSalary"
,Branch."branchName",Branch."branchCode",empdetails."biometricSerialNo"
from    public."userMasters" AS vEmp 
		 LEFT JOIN "employeeDesignations" empdesig ON vEmp."userMasterID" = empdesig."userMasterID" AND empdesig."endDate" IS NULL and coalesce(empdesig."status",99999)=1
     	 LEFT JOIN "employeeDepartments" empdept ON vEmp."userMasterID" = empdept."userMasterID" AND empdept."endDate" IS NULL and coalesce(empdept."status",99999)=1
     	 LEFT JOIN "employeeJoiningDetails" empdetails ON vEmp."userMasterID" = empdetails."userMasterID"
		 LEFT JOIN "bankMasters" bank ON empdetails."bankMasterID" = bank."bankMasterID"
    	 LEFT JOIN "departments" dept ON empdept."departmentID" = dept."departmentId"
     	 LEFT JOIN "designations" desig ON empdesig."designationID" = desig."designationId"
		 Left Join public."companyMasters" as CM on vEmp."companyMasterId"=CM."companyMasterID" 
		 Left join public."employeeBranches" as empBran on  empBran."userMasterID"=vEmp."userMasterID"  AND empBran."endDate" IS NULL and coalesce(empBran."status",99999)=1
		 left join public."branchMasters" as Branch on empBran."branchID"=Branch."branchMasterID"
		 where CM."companyMasterID"=companyid
		 order by vEmp."displayName" ;
	
$$;



-- Name: ms_fun_rpt_hr_salary_tran_summary(integer, integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_rpt_hr_salary_tran_summary(companyid integer, yyyymm integer) RETURNS TABLE(companymasterid integer, yearmon integer, usermsterid bigint, employeename character varying, companyname character varying, designationname character varying, departmentname character varying, departmentid integer, designationid integer, grosssal double precision, totaldedn double precision, netsal double precision)
    LANGUAGE sql STABLE PARALLEL SAFE
    AS $$

      			
				SELECT     companymasterid, yearmon, usermasterid,employeename,companyname,designationname,departmentname,departmentid,designationid, GrossSal, TotalDedn,   GrossSal - TotalDedn AS NetSal
				FROM  (select companymasterid,  yearmon,usermasterid,employeename,companyname,designationname,departmentname,departmentid,designationid,
				(SELECT     SUM(salarymasteramount) AS amount
                                                    FROM          public.ms_fun_rpt_hr_salary_tran(companyid, yyyymm) AS T1
                                                    WHERE      (vv_field_side = 'E') AND (salaryfieldshow = 'Y') AND (A.companymasterid = companymasterid) AND 
                                                                            (A.yearmon = yearmon) AND (A.usermasterid = usermasterid)) 
                                              AS GrossSal,
                                                 COALESCE((SELECT     SUM(salarymasteramount) AS amount
                                                    FROM          public.ms_fun_rpt_hr_salary_tran(companyid, yyyymm) AS T1
                                                    WHERE      (vv_field_side = 'D') AND (salaryfieldshow = 'Y') AND (A.companymasterid = companymasterid) AND 
                                                                            (A.yearmon = yearmon) AND (A.usermasterid = usermasterid)),0) 
                                              AS TotalDedn
											from (SELECT DISTINCT companymasterid,  yearmon,usermasterid,employeename,companyname,designationname,departmentname,departmentid,designationid
                                               FROM         public.ms_fun_rpt_hr_salary_tran(companyid, yyyymm)
                                               WHERE      (salaryfieldshow = 'Y')) AS A) AS B;
	
$$;



-- Name: ms_fun_rpt_hr_salary_tran_withatt(integer, integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_rpt_hr_salary_tran_withatt(companyid integer, yyyymm integer) RETURNS TABLE(yearmon integer, usermasterid integer, sortindex integer, vv_field_side text, employeesalaryamount double precision, employeename character varying, effrowtot integer, departmentname character varying, designationname character varying, departmentid integer, designationid integer, companyname character varying, companymasterid integer, payheadname character varying, payheadmasterid integer, branchname character varying, branchid integer, print integer, salaryfieldshow character varying, grosssal double precision, totaldedn double precision, netsal double precision)
    LANGUAGE sql STABLE PARALLEL SAFE
    AS $$

      			
	
select yearmon,usermasterid,vn_sort_index,vv_field_side,employeesalaryamount,employeename,effrowtot,designationname,departmentname,departmentid,designationid,
case when companyname='N.A' then companyname else companyname end companyname ,companymasterid,payheadname,payheadmasterid,branchName,branchID,Print,salaryfieldshow
,COALESCE((SELECT     SUM(employeesalaryamount) AS amount
                                                    FROM          public.ms_fun_rpt_hr_salary_tran(companyid, yyyymm) AS T1
                                                    WHERE      (T1.vv_field_side = 'E') AND (T1.salaryfieldshow = 'Y') AND (T1.companymasterid = companyid) AND 
                                                                            (T1.yearmon = YYYYMM) AND (T1.usermasterid = A.usermasterid)),0) 
                                              AS GrossSal,
                                                 COALESCE((SELECT     SUM(employeesalaryamount) AS amount
                                                    FROM          public.ms_fun_rpt_hr_salary_tran(companyid, yyyymm) AS T2
                                                    WHERE      (T2.vv_field_side = 'D') AND (T2.salaryfieldshow = 'Y') AND (T2.companymasterid = companyid) AND 
                                                                            (T2.yearmon = YYYYMM) AND (T2.usermasterid = A.usermasterid)),0) 
                                              AS TotalDedn,
											  
											  (COALESCE((SELECT     SUM(employeesalaryamount) AS amount
                                                    FROM          public.ms_fun_rpt_hr_salary_tran(companyid, yyyymm) AS T1
                                                    WHERE      (T1.vv_field_side = 'E') AND (T1.salaryfieldshow = 'Y') AND (T1.companymasterid = companyid) AND 
                                                                            (T1.yearmon = YYYYMM) AND (T1.usermasterid = A.usermasterid)),0)
											   -
                                                 COALESCE((SELECT     SUM(employeesalaryamount) AS amount
                                                    FROM          public.ms_fun_rpt_hr_salary_tran(companyid, yyyymm) AS T2
                                                    WHERE      (T2.vv_field_side = 'D') AND (T2.salaryfieldshow = 'Y') AND (T2.companymasterid = companyid) AND 
                                                                            (T2.yearmon = YYYYMM) AND (T2.usermasterid = A.usermasterid)),0) 
                                              
											  )as NetSal
from(
select yearmon,usermasterid,vn_sort_index,vv_field_side,employeesalaryamount,employeename,effrowtot,designationname,departmentname,departmentid,designationid,
companyname,companymasterid,payheadname,payheadmasterid,branchName,branchID,2 as Print,salaryfieldshow
											
	
	
	from public.ms_fun_rpt_hr_salary_tran(companyid, YYYYMM) where employeesalaryamount<>0
 UNION
select yearmon,usermasterid,sortindex,vv_field_side,vn_field_val,employeename,effrowtot,designationname,departmentname,departmentid,designationid,
companyname,companymasterid,leavename,leavetranid,branchName,branchID,1 as Print,'Y' as salaryfieldshow 
	
	from ms_fun_rpt_HR_Attn_Tran(companyid, YYYYMM)
	) as A 
	order by companyname,usermasterid,Print,vn_sort_index,vv_field_side;
	
$$;



-- Name: ms_fun_salaryfieldchildlist(integer, integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_salaryfieldchildlist(company_master_id integer, salary_field_id integer) RETURNS TABLE(salaryfieldside character varying, salaryfieldactive character varying, salary_field_name character varying, salary_child_field character varying, salaryfieldid integer, salaryfieldseffect integer, companymasterid integer)
    LANGUAGE plpgsql
    AS $$
            BEGIN
      			RETURN QUERY
                Select   SF."salaryFieldSide", SF."salaryFieldActive",phm."payheadName" as VV_SALARY_FIELD_NAME,
                phm1."payheadName" AS VV_SALARY_CHILD_FIELD
                ,SFC."salaryFieldID",SFC."salaryFieldsEffect",
                SF."companyMasterID"
                from "hrSalaryFieldChildren" as SFC inner join "hrSalaryFields" as SF on SFC."salaryFieldID"=SF."salaryFieldID"
                inner join "Payheadmasters" as phm on SF."payheadMasterId"=phm."payheadMasterId"
                inner join "hrSalaryFields" as SF_1 on  SFC."salaryFieldsEffect"=SF_1."salaryFieldID"
                inner join "Payheadmasters" as phm1 on SF_1."payheadMasterId"=phm1."payheadMasterId"
                WHERE SF."companyMasterID"=company_master_id AND SFC."salaryFieldID"=salary_field_id;
            END;
            $$;



-- Name: ms_fun_salaryslip_data_userwise(integer, integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_salaryslip_data_userwise(cmpid integer, finyear integer) RETURNS TABLE(employeename character varying, mobile character varying, gender character varying, email character varying, employeecode character varying, dob character varying, joiningdate character varying, adharcard character varying, esicnumber character varying, pfnumber character varying, pancard character varying, bankifsc character varying, bankaccountno character varying, salarycalculationact character varying, bankname character varying, payheadname character varying, employeesalaryper double precision, employeesalaryamount double precision, salaryyyyymm integer, salarycalcper double precision, salarycalcamt double precision, salarycalcondays double precision, salaryfieldindex integer, salaryfieldside character varying, salaryfieldshow character varying, companyname character varying, companyaddress character varying, companylogo character varying)
    LANGUAGE plpgsql
    AS $$
                    BEGIN
      			        RETURN QUERY
                        select Empview."empname" as EmployeeName,Empview."mobile",Empview."gender",Empview."email",Empview."employeeCode",
						Empview."dob",Empview."joiningDate",Empview."adharCard",Empview."esicNumber",Empview."pfNumber",Empview."pancard",
						Empview."bankIFSC",Empview."bankAccountNo",Empview."salaryCalculationAct",Empview."bankName",
						PH."payheadName",SM."EmployeeSalaryPer",SM."EmployeeSalaryAmount",ST."salaryYYYYMM",
						ST."EmployeeSalaryPer" as SalaryCalcPer,ST."EmployeeSalaryAmount" as SalaryCalcAmt,
						ST."SalaryCalcOnDays",SF."salaryFieldIndex",SF."salaryFieldSide",SF."salaryFieldShow",
						CM."companyName",cm."companyAddress",cm."companyLogo"
						from public."hrSalaryTrasactions" as ST inner join
						public."hrSalaryMasters" as SM on ST."salaryMasterID"=SM."salaryMasterID"
						inner join public.ms_view_employeedetails as Empview on ST."userMasterID"=Empview."userMasterID"
						inner join  public."gradeSalaryStructures" as gss on SM."gradeSalaryStructureID"=gss."gradeSalaryStructureID"
						inner join public."hrSalaryFields" as SF on gss."salaryFieldID"=SF."salaryFieldID"
						inner join  public."Payheadmasters" as PH on SF."payheadMasterId"=PH."payheadMasterId"
						inner join public."companyMasters" as CM on SF."companyMasterID"=CM."companyMasterID"
						-- where SF."salaryFieldActive"='Y' and CM."companyMasterID"=cmpid and ST."salaryYYYYMM"=finyear
						 where  CM."companyMasterID"=cmpid and ST."salaryYYYYMM"=finyear
 						order by SF."salaryFieldIndex" ;
                    END;
            
            
$$;



-- Name: ms_fun_salaryslip_data_userwise(integer, integer, integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_salaryslip_data_userwise(cmpid integer, uid integer, finyear integer) RETURNS TABLE(employeename character varying, mobile character varying, gender character varying, email character varying, employeecode character varying, dob character varying, joiningdate character varying, adharcard character varying, esicnumber character varying, pfnumber character varying, pancard character varying, bankifsc character varying, bankaccountno character varying, salarycalculationact character varying, bankname character varying, payheadname character varying, employeesalaryper double precision, employeesalaryamount double precision, salaryyyyymm integer, salarycalcper double precision, salarycalcamt double precision, salarycalcondays double precision, salaryfieldindex integer, salaryfieldside character varying, salaryfieldshow character varying, companyname character varying, companyaddress character varying, companylogo character varying)
    LANGUAGE plpgsql
    AS $$
                    BEGIN
      			        RETURN QUERY
                        select Empview."empname" as EmployeeName,Empview."mobile",Empview."gender",Empview."email",Empview."employeeCode",
						Empview."dob",Empview."joiningDate",Empview."adharCard",Empview."esicNumber",Empview."pfNumber",Empview."pancard",
						Empview."bankIFSC",Empview."bankAccountNo",Empview."salaryCalculationAct",Empview."bankName",
						PH."payheadName",SM."EmployeeSalaryPer",SM."EmployeeSalaryAmount",ST."salaryYYYYMM",
						ST."EmployeeSalaryPer" as SalaryCalcPer,ST."EmployeeSalaryAmount" as SalaryCalcAmt,
						ST."SalaryCalcOnDays",SF."salaryFieldIndex",SF."salaryFieldSide",SF."salaryFieldShow",
						CM."companyName",cm."companyAddress",cm."companyLogo"
						from public."hrSalaryTrasactions" as ST inner join
						public."hrSalaryMasters" as SM on ST."salaryMasterID"=SM."salaryMasterID"
						inner join public.ms_view_employeedetails as Empview on ST."userMasterID"=Empview."userMasterID"
						inner join  public."gradeSalaryStructures" as gss on SM."gradeSalaryStructureID"=gss."gradeSalaryStructureID"
						inner join public."hrSalaryFields" as SF on gss."salaryFieldID"=SF."salaryFieldID"
						inner join  public."Payheadmasters" as PH on SF."payheadMasterId"=PH."payheadMasterId"
						inner join public."companyMasters" as CM on SF."companyMasterID"=CM."companyMasterID"
						 --where SF."salaryFieldActive"='Y' and CM."companyMasterID"=cmpid and ST."userMasterID"=uid and ST."salaryYYYYMM"=finyear
 						where  CM."companyMasterID"=cmpid and ST."userMasterID"=uid and ST."salaryYYYYMM"=finyear
						order by SF."salaryFieldIndex" ;
                    END;
            
            
$$;



-- Name: ms_fun_shifttimes_min(integer, character varying); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_shifttimes_min(shiftid integer, dayname character varying) RETURNS double precision
    LANGUAGE sql
    AS $$ 

            select 
                coalesce((DATE_PART('hour',"secondhalfstarttime" ::time - "firsthalfendtime"::time) * 60 +
                DATE_PART('minute', "secondhalfstarttime"::time - "firsthalfendtime"::time)),0) as Mindiff
                from public."shiftTimes" where "shiftID"=shiftid and trim("day")=trim(dayname);
            $$;



-- Name: ms_fun_userbranchwise_stateid(integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_userbranchwise_stateid(uid integer) RETURNS TABLE(statename character varying, statemasterid integer)
    LANGUAGE sql STABLE PARALLEL SAFE
    AS $$

      			select ST."stateName",ST."stateMasterID" from "userMasters" as UM inner join "employeeBranches" as EB on UM."userMasterID"=EB."userMasterID"
inner join "branchMasters" as BM on EB."branchID"=BM."branchMasterID" inner join "cityMasters" as CM
on BM."cityMasterID"=CM."cityMasterID" inner join "stateMasters" as ST on CM."stateMasterID"=ST."stateMasterID"
where EB."status"=1 and EB."endDate" is null and UM."userMasterID"=UID;
	
$$;



-- Name: ms_fun_userleaveclosingbalance(integer, integer); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.ms_fun_userleaveclosingbalance(userid integer, leavetranid integer) RETURNS TABLE(closingbalance numeric, addleavesum numeric, usedleavesum numeric)
    LANGUAGE plpgsql
    AS $$
                DECLARE 
                                                                    
                            AddLeaveSum numeric;
                            UsedLeaveSum numeric;
							TotalDiff numeric;
                           
                BEGIN
                    drop table if exists temp_structure;
                    create temp table temp_structure (					  		
                                        ClosingBalance numeric ,AddLeaveSum numeric,UsedLeaveSum numeric                     
                                        );
                                        
                           		 AddLeaveSum:=0;
								 UsedLeaveSum:=0;
								 TotalDiff:=0;
							
									select 
									coalesce(sum(cast("LeaveAddNew" as numeric)),0)+coalesce(sum("OPBal"),0) as TotalAdd
									from public."hrLeaveBalances" where "userMasterID"=UserID and "LeaveTranId"=LeaveTranId
									group by "LeaveTranId","userMasterID" Into AddLeaveSum;
									
									
									--select coalesce(sum(LTran."LeaveDays"),0) as UsedLeave from public."userLeaves" as LTran 
									--where LTran."authorizationStatus"=3 AND LTran."status"=1 AND LTran."LeaveTranId"=LeaveTranId and LTran."userMasterID"=UserID
									--group by LTran."LeaveTranId",LTran."userMasterID" into UsedLeaveSum;
									
									
									select coalesce(sum(AuthTran."days"),0) as UsedLeave from  public."userLeaves" as LTran 
									inner join "userLeaveTransactions"  as AuthTran 
									on LTran."UserLeaveApplicationID"=AuthTran."ReferenceID"
									where LTran."status"=1 AND AuthTran."status"=1
									AND AuthTran."LeaveTranId"=LeaveTranId and LTran."userMasterID"=UserID
									group by AuthTran."LeaveTranId",LTran."userMasterID" into UsedLeaveSum;

							
									--select coalesce(sum(LTran."AttnVal"),0) as UsedLeave from public."hrLeaveMonthlyTrans" as LTran 
									--where LTran."LeaveTranId"=LeaveTranId and LTran."userMasterID"=UserID
									--group by LTran."LeaveTranId",LTran."userMasterID" into UsedLeaveSum;
							
							if UsedLeaveSum=0 or UsedLeaveSum IS NULL then
									UsedLeaveSum:=0;
							end if;	
							if AddLeaveSum=0 or AddLeaveSum is NULL then
									AddLeaveSum:=0;
							end if;
							
                            TotalDiff:= (AddLeaveSum-UsedLeaveSum);
							
							if TotalDiff<0 then
								TotalDiff:=0;
							end if;
                            
                            INSERT INTO temp_structure VALUES (							
                                        TotalDiff,
										AddLeaveSum,
										UsedLeaveSum
                                        );
                                        
                        RETURN QUERY select * from temp_structure ;
                end;
                            
            
$$;



-- Name: next_sunday(); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.next_sunday() RETURNS date
    LANGUAGE sql STABLE PARALLEL SAFE
    AS $$
SELECT date_trunc('week', LOCALTIMESTAMP)::date + 6;
$$;



-- Name: sumemployeesalary(); Type: FUNCTION; Schema: public; Owner: musterbox_migrator
--

CREATE FUNCTION public.sumemployeesalary() RETURNS numeric
    LANGUAGE plpgsql
    AS $$
  DECLARE
        employeesalary numeric;
  BEGIN
  SELECT count() INTO employeesalary FROM public."Payheadmasters" ;
  RETURN employeesalary;
  END;

$$;


