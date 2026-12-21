-- Tables and sequences extracted from the schema-only dump.

-- TOC entry 221 (class 1259 OID 33431)
-- Name: AuthorizationCriteriaMasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."AuthorizationCriteriaMasters" (
    "AuthorizationCriteriaID" bigint NOT NULL,
    "AuthorizationCriteria" character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 222 (class 1259 OID 33442)
-- Name: AuthorizationCriteriaMasters_AuthorizationCriteriaID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."AuthorizationCriteriaMasters_AuthorizationCriteriaID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9391 (class 0 OID 0)
-- Dependencies: 222
-- Name: AuthorizationCriteriaMasters_AuthorizationCriteriaID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."AuthorizationCriteriaMasters_AuthorizationCriteriaID_seq" OWNED BY public."AuthorizationCriteriaMasters"."AuthorizationCriteriaID";


--


-- TOC entry 223 (class 1259 OID 33443)
-- Name: AuthorizationRequests; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."AuthorizationRequests" (
    "AuthorizationRequestId" bigint NOT NULL,
    "formMasterID" bigint NOT NULL,
    "TableName" character varying(255) NOT NULL,
    "ReferenceID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    status integer,
    authstatus integer,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 224 (class 1259 OID 33455)
-- Name: AuthorizationRequests_AuthorizationRequestId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."AuthorizationRequests_AuthorizationRequestId_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9392 (class 0 OID 0)
-- Dependencies: 224
-- Name: AuthorizationRequests_AuthorizationRequestId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."AuthorizationRequests_AuthorizationRequestId_seq" OWNED BY public."AuthorizationRequests"."AuthorizationRequestId";


--


-- TOC entry 225 (class 1259 OID 33456)
-- Name: ESICSetups; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."ESICSetups" (
    "ESICSetupID" integer NOT NULL,
    "ESICStatus" boolean NOT NULL,
    "grossSalaryForESIC" numeric,
    "ESICEmployee" numeric,
    "ESICEmployer" numeric,
    "hideESICEmployeePaySlip" boolean,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "companyMasterID" integer
);



--


-- TOC entry 226 (class 1259 OID 33468)
-- Name: ESICSetups_ESICSetupID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."ESICSetups_ESICSetupID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9393 (class 0 OID 0)
-- Dependencies: 226
-- Name: ESICSetups_ESICSetupID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."ESICSetups_ESICSetupID_seq" OWNED BY public."ESICSetups"."ESICSetupID";


--


-- TOC entry 227 (class 1259 OID 33469)
-- Name: Mailfields; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."Mailfields" (
    mailfieldsid integer NOT NULL,
    mailfields_name character varying(255),
    "mailTypeID" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 228 (class 1259 OID 33481)
-- Name: Mailfields_mailfieldsid_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."Mailfields_mailfieldsid_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9394 (class 0 OID 0)
-- Dependencies: 228
-- Name: Mailfields_mailfieldsid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."Mailfields_mailfieldsid_seq" OWNED BY public."Mailfields".mailfieldsid;


--


-- TOC entry 229 (class 1259 OID 33482)
-- Name: MasterAdmins; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."MasterAdmins" (
    adminid integer NOT NULL,
    first_name character varying(255) NOT NULL,
    last_name character varying(255) NOT NULL,
    phone character varying(255) NOT NULL,
    email_id character varying(255) NOT NULL,
    password character varying(255) NOT NULL,
    reset_password_token character varying(255),
    status bigint NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 230 (class 1259 OID 33497)
-- Name: MasterAdmins_adminid_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."MasterAdmins_adminid_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9395 (class 0 OID 0)
-- Dependencies: 230
-- Name: MasterAdmins_adminid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."MasterAdmins_adminid_seq" OWNED BY public."MasterAdmins".adminid;


--


-- TOC entry 231 (class 1259 OID 33498)
-- Name: ModuleDetails; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."ModuleDetails" (
    "moduleDetailsID" integer NOT NULL,
    "moduleId" bigint NOT NULL,
    "FAQs" character varying(255),
    "Description" character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 232 (class 1259 OID 33510)
-- Name: ModuleDetails_moduleDetailsID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."ModuleDetails_moduleDetailsID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9396 (class 0 OID 0)
-- Dependencies: 232
-- Name: ModuleDetails_moduleDetailsID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."ModuleDetails_moduleDetailsID_seq" OWNED BY public."ModuleDetails"."moduleDetailsID";


--


-- TOC entry 233 (class 1259 OID 33511)
-- Name: ModuleLists; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."ModuleLists" (
    "moduleId" integer NOT NULL,
    "moduleName" character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 234 (class 1259 OID 33522)
-- Name: ModuleLists_moduleId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."ModuleLists_moduleId_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9397 (class 0 OID 0)
-- Dependencies: 234
-- Name: ModuleLists_moduleId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."ModuleLists_moduleId_seq" OWNED BY public."ModuleLists"."moduleId";


--


-- TOC entry 235 (class 1259 OID 33523)
-- Name: Ndacategories; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."Ndacategories" (
    "Ndacategoryid" integer NOT NULL,
    nda_category character varying(255),
    "companyMasterID" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 236 (class 1259 OID 33535)
-- Name: Ndacategories_Ndacategoryid_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."Ndacategories_Ndacategoryid_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9398 (class 0 OID 0)
-- Dependencies: 236
-- Name: Ndacategories_Ndacategoryid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."Ndacategories_Ndacategoryid_seq" OWNED BY public."Ndacategories"."Ndacategoryid";


--


-- TOC entry 237 (class 1259 OID 33536)
-- Name: NotificationPolicies; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."NotificationPolicies" (
    "notificationPolicyID" integer NOT NULL,
    email character varying(255) NOT NULL,
    password character varying(255) NOT NULL,
    hostmail character varying(255) DEFAULT 'smtp.gmail.com'::character varying NOT NULL,
    port integer DEFAULT 5432 NOT NULL,
    "companyMasterID" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    secure boolean DEFAULT true NOT NULL
);



--


-- TOC entry 238 (class 1259 OID 33556)
-- Name: NotificationPolicies_notificationPolicyID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."NotificationPolicies_notificationPolicyID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9399 (class 0 OID 0)
-- Dependencies: 238
-- Name: NotificationPolicies_notificationPolicyID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."NotificationPolicies_notificationPolicyID_seq" OWNED BY public."NotificationPolicies"."notificationPolicyID";


--


-- TOC entry 239 (class 1259 OID 33557)
-- Name: OverTimeCalculationMains; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."OverTimeCalculationMains" (
    "overTimeCalculationMainID" bigint NOT NULL,
    "userMasterID" bigint,
    yyyymm bigint,
    overtimehrs double precision,
    ratio double precision,
    grossamount bigint,
    dailyrate bigint,
    "TotalAmount" bigint,
    "createBy" bigint,
    "createByIp" character varying(255),
    "updateBy" bigint,
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "rateBy" character varying(255),
    "ReferenceId" bigint,
    "tableName" character varying(255)
);



--


-- TOC entry 240 (class 1259 OID 33565)
-- Name: OverTimeCalculationMains_overTimeCalculationMainID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."OverTimeCalculationMains_overTimeCalculationMainID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9400 (class 0 OID 0)
-- Dependencies: 240
-- Name: OverTimeCalculationMains_overTimeCalculationMainID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."OverTimeCalculationMains_overTimeCalculationMainID_seq" OWNED BY public."OverTimeCalculationMains"."overTimeCalculationMainID";


--


-- TOC entry 241 (class 1259 OID 33566)
-- Name: OverTimeCalculations; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."OverTimeCalculations" (
    "OverTimeID" bigint NOT NULL,
    "CompanyMasterID" bigint,
    "AttendancePolicyID" bigint,
    "AttendanceTransID" bigint,
    "UserMasterID" bigint,
    "OverTimeDate" date,
    "OverTimeIn" character varying(255),
    "OverTimeOut" character varying(255),
    "OverTimeHourAndMin" bigint,
    "UpdateTimeIn" character varying(255),
    "UpdateTimeOut" character varying(255),
    "UpdateOverTimeHourAndMin" bigint,
    "AuthorizationRequired" integer NOT NULL,
    "createBy" bigint NOT NULL,
    "createByIp" character varying(255),
    "updateBy" bigint,
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "OverTimeInDateTime" timestamp with time zone,
    "OverTimeOutDateTime" timestamp with time zone,
    "UpdateTimeInDateTime" timestamp with time zone,
    "UpdateTimeOutDateTime" timestamp with time zone,
    "autoApprove" boolean
);



--


-- TOC entry 242 (class 1259 OID 33576)
-- Name: OverTimeCalculations_OverTimeID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."OverTimeCalculations_OverTimeID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9401 (class 0 OID 0)
-- Dependencies: 242
-- Name: OverTimeCalculations_OverTimeID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."OverTimeCalculations_OverTimeID_seq" OWNED BY public."OverTimeCalculations"."OverTimeID";


--


-- TOC entry 243 (class 1259 OID 33577)
-- Name: OverTimePolicies; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."OverTimePolicies" (
    "overTimePolicyID" bigint NOT NULL,
    "companyMasterID" bigint NOT NULL,
    "overtimePolicyName" character varying(255) NOT NULL,
    "overtimeSkipMin" character varying(255),
    "afterOvertimeCalculationHour" character varying(255),
    "createBy" bigint NOT NULL,
    "createByIp" character varying(255) NOT NULL,
    "updateBy" bigint,
    "updateByIp" character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 244 (class 1259 OID 33591)
-- Name: OverTimePolicies_overTimePolicyID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."OverTimePolicies_overTimePolicyID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9402 (class 0 OID 0)
-- Dependencies: 244
-- Name: OverTimePolicies_overTimePolicyID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."OverTimePolicies_overTimePolicyID_seq" OWNED BY public."OverTimePolicies"."overTimePolicyID";


--


-- TOC entry 245 (class 1259 OID 33592)
-- Name: PFSetups; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."PFSetups" (
    "PFSetupID" integer NOT NULL,
    "PFStatus" boolean NOT NULL,
    "basicForPF" numeric,
    "maximumMonthlyPF" numeric,
    "hidePFEmployerPayslip" boolean,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "companyMasterID" integer
);



--


-- TOC entry 246 (class 1259 OID 33602)
-- Name: PFSetups_PFSetupID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."PFSetups_PFSetupID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9403 (class 0 OID 0)
-- Dependencies: 246
-- Name: PFSetups_PFSetupID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."PFSetups_PFSetupID_seq" OWNED BY public."PFSetups"."PFSetupID";


--


-- TOC entry 247 (class 1259 OID 33603)
-- Name: Payheadmasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."Payheadmasters" (
    "payheadMasterId" integer NOT NULL,
    "payheadName" character varying(255) NOT NULL,
    "payheadDesc" character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "taxApplicability" public."enum_Payheadmasters_taxApplicability" DEFAULT 'NA'::public."enum_Payheadmasters_taxApplicability" NOT NULL
);



--


-- TOC entry 248 (class 1259 OID 33618)
-- Name: Payheadmasters_payheadMasterId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."Payheadmasters_payheadMasterId_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9404 (class 0 OID 0)
-- Dependencies: 248
-- Name: Payheadmasters_payheadMasterId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."Payheadmasters_payheadMasterId_seq" OWNED BY public."Payheadmasters"."payheadMasterId";


--


-- TOC entry 220 (class 1259 OID 24576)
-- Name: SequelizeMeta; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."SequelizeMeta" (
    name character varying(255) NOT NULL
);



--


-- TOC entry 249 (class 1259 OID 33619)
-- Name: ToursMasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."ToursMasters" (
    "ToursMasterID" bigint NOT NULL,
    "ToursName" character varying(255),
    "FromDate" date,
    "ToDate" date,
    "TotalDays" numeric,
    "CoPersonId" bigint[],
    "Description" character varying(255),
    "UserMasterID" bigint,
    "authorizationStatus" bigint,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "createByIp" character varying(255),
    "updateBy" bigint,
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 250 (class 1259 OID 33630)
-- Name: ToursMasters_ToursMasterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."ToursMasters_ToursMasterID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9405 (class 0 OID 0)
-- Dependencies: 250
-- Name: ToursMasters_ToursMasterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."ToursMasters_ToursMasterID_seq" OWNED BY public."ToursMasters"."ToursMasterID";


--


-- TOC entry 251 (class 1259 OID 33631)
-- Name: TrackingKMs; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."TrackingKMs" (
    "TrackingKMID" bigint NOT NULL,
    "userMasterID" bigint,
    "Lattitude" character varying(255),
    "Longitude" character varying(255),
    date date,
    kilometer double precision,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "Status" integer DEFAULT 1 NOT NULL,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "UserTrackingID" bigint,
    "Address" character varying(255),
    "Track_datetime" timestamp with time zone,
    "Battery" character varying(255),
    "Gps" character varying(255),
    "Wifi" character varying(255),
    "Mobile_name" character varying(255),
    type character varying(255),
    "developerMode" character varying(255) DEFAULT 'off'::character varying NOT NULL,
    geofence character varying(255)
);



--


-- TOC entry 252 (class 1259 OID 33643)
-- Name: TrackingKMs_TrackingKMID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."TrackingKMs_TrackingKMID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9406 (class 0 OID 0)
-- Dependencies: 252
-- Name: TrackingKMs_TrackingKMID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."TrackingKMs_TrackingKMID_seq" OWNED BY public."TrackingKMs"."TrackingKMID";


--


-- TOC entry 253 (class 1259 OID 33644)
-- Name: TrackingOutageCategories; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."TrackingOutageCategories" (
    "trackingCategoryID" bigint NOT NULL,
    "categoryName" character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 254 (class 1259 OID 33655)
-- Name: TrackingOutageCategories_trackingCategoryID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."TrackingOutageCategories_trackingCategoryID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9407 (class 0 OID 0)
-- Dependencies: 254
-- Name: TrackingOutageCategories_trackingCategoryID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."TrackingOutageCategories_trackingCategoryID_seq" OWNED BY public."TrackingOutageCategories"."trackingCategoryID";


--


-- TOC entry 255 (class 1259 OID 33656)
-- Name: TrackingOutageCategoryDetails; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."TrackingOutageCategoryDetails" (
    "categoryDetailsID" bigint NOT NULL,
    "trackingCategoryID" bigint NOT NULL,
    title character varying(255) NOT NULL,
    description character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 256 (class 1259 OID 33669)
-- Name: TrackingOutageCategoryDetails_categoryDetailsID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."TrackingOutageCategoryDetails_categoryDetailsID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9408 (class 0 OID 0)
-- Dependencies: 256
-- Name: TrackingOutageCategoryDetails_categoryDetailsID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."TrackingOutageCategoryDetails_categoryDetailsID_seq" OWNED BY public."TrackingOutageCategoryDetails"."categoryDetailsID";


--


-- TOC entry 257 (class 1259 OID 33670)
-- Name: Trackings; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."Trackings" (
    "UserTrackingID" bigint NOT NULL,
    "userMasterID" bigint,
    "Lattitude" character varying(255),
    "Longitude" character varying(255),
    "Address" text,
    "Track_datetime" timestamp with time zone,
    "Battery" character varying(255),
    "Gps" character varying(255),
    "Wifi" character varying(255),
    "Mobile_name" character varying(255),
    type character varying(255),
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "Status" integer DEFAULT 1 NOT NULL,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "developerMode" character varying(255) DEFAULT 'off'::character varying NOT NULL,
    geofence character varying(255)
);



--


-- TOC entry 258 (class 1259 OID 33682)
-- Name: Trackings_UserTrackingID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."Trackings_UserTrackingID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9409 (class 0 OID 0)
-- Dependencies: 258
-- Name: Trackings_UserTrackingID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."Trackings_UserTrackingID_seq" OWNED BY public."Trackings"."UserTrackingID";


--


-- TOC entry 259 (class 1259 OID 33683)
-- Name: YTDIncomeTaxSlabs; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."YTDIncomeTaxSlabs" (
    id bigint NOT NULL,
    "fromAmount" integer NOT NULL,
    "toAmount" integer NOT NULL,
    type public."enum_YTDIncomeTaxSlabs_type",
    value character varying(255) NOT NULL,
    "incomeTaxSlabMasterID" bigint NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "createByIp" character varying(255),
    "updateBy" bigint,
    "updateByIp" character varying(255),
    "deleteBy" bigint,
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 260 (class 1259 OID 33697)
-- Name: YTDIncomeTaxSlabs_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."YTDIncomeTaxSlabs_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9410 (class 0 OID 0)
-- Dependencies: 260
-- Name: YTDIncomeTaxSlabs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."YTDIncomeTaxSlabs_id_seq" OWNED BY public."YTDIncomeTaxSlabs".id;


--


-- TOC entry 261 (class 1259 OID 33698)
-- Name: advancePayments; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."advancePayments" (
    "advancePaymentID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    "companyMasterID" bigint,
    description character varying(255) NOT NULL,
    amount double precision NOT NULL,
    "advanceDate" date,
    "paymentYearMonth" integer,
    paymentmode character varying(255),
    "referenceNO" character varying(255),
    "referenceDate" date,
    "tablereferenceID" integer,
    "tableName" character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "createByIp" character varying(255),
    "updateBy" bigint,
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "AdvanceStatus" integer DEFAULT 0 NOT NULL,
    "RejectionRemark" character varying(255),
    viewstatus integer DEFAULT 0 NOT NULL
);



--


-- TOC entry 262 (class 1259 OID 33716)
-- Name: advancePayments_advancePaymentID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."advancePayments_advancePaymentID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9411 (class 0 OID 0)
-- Dependencies: 262
-- Name: advancePayments_advancePaymentID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."advancePayments_advancePaymentID_seq" OWNED BY public."advancePayments"."advancePaymentID";


--


-- TOC entry 263 (class 1259 OID 33717)
-- Name: aiBiometrics; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."aiBiometrics" (
    "aiBiometricID" bigint NOT NULL,
    "serialNo" bigint NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "userMasterID" integer
);



--


-- TOC entry 264 (class 1259 OID 33726)
-- Name: aiBiometrics_aiBiometricID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."aiBiometrics_aiBiometricID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9412 (class 0 OID 0)
-- Dependencies: 264
-- Name: aiBiometrics_aiBiometricID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."aiBiometrics_aiBiometricID_seq" OWNED BY public."aiBiometrics"."aiBiometricID";


--


-- TOC entry 265 (class 1259 OID 33727)
-- Name: allocateOfficeExpenseRights; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."allocateOfficeExpenseRights" (
    "allocateOfficeExpenseRightsID" integer CONSTRAINT "allocateOfficeExpenseRights_allocateOfficeExpenseRight_not_null" NOT NULL,
    "branchMasterID" integer,
    "siteID" integer,
    "userMasterID" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "deleteBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 266 (class 1259 OID 33738)
-- Name: allocateOfficeExpenseRights_allocateOfficeExpenseRightsID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."allocateOfficeExpenseRights_allocateOfficeExpenseRightsID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9413 (class 0 OID 0)
-- Dependencies: 266
-- Name: allocateOfficeExpenseRights_allocateOfficeExpenseRightsID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."allocateOfficeExpenseRights_allocateOfficeExpenseRightsID_seq" OWNED BY public."allocateOfficeExpenseRights"."allocateOfficeExpenseRightsID";


--


-- TOC entry 267 (class 1259 OID 33739)
-- Name: announcements; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.announcements (
    "announcementID" integer NOT NULL,
    announcement character varying(255) NOT NULL,
    attachment character varying(255),
    "companyMasterID" integer NOT NULL,
    "branchMasterID" integer,
    "designationId" integer,
    "departmentId" integer,
    gender character varying(255),
    "announcementDate" timestamp with time zone NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 268 (class 1259 OID 33753)
-- Name: announcements_announcementID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."announcements_announcementID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9414 (class 0 OID 0)
-- Dependencies: 268
-- Name: announcements_announcementID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."announcements_announcementID_seq" OWNED BY public.announcements."announcementID";


--


-- TOC entry 269 (class 1259 OID 33754)
-- Name: anonymousFeedbacks; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."anonymousFeedbacks" (
    "AnonymousFeedbackID" bigint NOT NULL,
    feedback character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "userMasterID" integer NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 270 (class 1259 OID 33766)
-- Name: anonymousFeedbacks_AnonymousFeedbackID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."anonymousFeedbacks_AnonymousFeedbackID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9415 (class 0 OID 0)
-- Dependencies: 270
-- Name: anonymousFeedbacks_AnonymousFeedbackID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."anonymousFeedbacks_AnonymousFeedbackID_seq" OWNED BY public."anonymousFeedbacks"."AnonymousFeedbackID";


--


-- TOC entry 271 (class 1259 OID 33767)
-- Name: appVersions; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."appVersions" (
    "appVersionID" integer NOT NULL,
    "deviceType" character varying(255),
    "appVersion" character varying(255),
    "updateBy" bigint,
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 272 (class 1259 OID 33775)
-- Name: appVersions_appVersionID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."appVersions_appVersionID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9416 (class 0 OID 0)
-- Dependencies: 272
-- Name: appVersions_appVersionID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."appVersions_appVersionID_seq" OWNED BY public."appVersions"."appVersionID";


--


-- TOC entry 273 (class 1259 OID 33776)
-- Name: appointmentLetters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."appointmentLetters" (
    "appointmentLetterID" integer NOT NULL,
    "appointmentLetterName" character varying(255) NOT NULL,
    "letterTemplate" text NOT NULL,
    "letterHead" character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "companyMasterID" integer,
    "setReferenceNumber" boolean DEFAULT false NOT NULL,
    prefix character varying(255),
    "refNoFormat" character varying(255),
    "startingSequence" integer,
    "currentSequence" integer
);



--


-- TOC entry 274 (class 1259 OID 33791)
-- Name: appointmentLetters_appointmentLetterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."appointmentLetters_appointmentLetterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9417 (class 0 OID 0)
-- Dependencies: 274
-- Name: appointmentLetters_appointmentLetterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."appointmentLetters_appointmentLetterID_seq" OWNED BY public."appointmentLetters"."appointmentLetterID";


--


-- TOC entry 275 (class 1259 OID 33792)
-- Name: approvedLeaveAuthorizations; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."approvedLeaveAuthorizations" (
    "approvedLeaveAuthorizationID" bigint CONSTRAINT "approvedLeaveAuthorizations_approvedLeaveAuthorization_not_null" NOT NULL,
    "UserLeaveApplicationID" integer NOT NULL,
    "AuthorizationRequestId" integer NOT NULL,
    "LeaveTranId" integer NOT NULL,
    days double precision NOT NULL,
    date date NOT NULL,
    issandwichleave integer,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 276 (class 1259 OID 33807)
-- Name: approvedLeaveAuthorizations_approvedLeaveAuthorizationID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."approvedLeaveAuthorizations_approvedLeaveAuthorizationID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9418 (class 0 OID 0)
-- Dependencies: 276
-- Name: approvedLeaveAuthorizations_approvedLeaveAuthorizationID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."approvedLeaveAuthorizations_approvedLeaveAuthorizationID_seq" OWNED BY public."approvedLeaveAuthorizations"."approvedLeaveAuthorizationID";


--


-- TOC entry 277 (class 1259 OID 33808)
-- Name: assetCategories; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."assetCategories" (
    "assetCategoryID" integer NOT NULL,
    "assetCategory" character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "companyMasterID" integer
);



--


-- TOC entry 278 (class 1259 OID 33820)
-- Name: assetCategories_assetCategoryID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."assetCategories_assetCategoryID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9419 (class 0 OID 0)
-- Dependencies: 278
-- Name: assetCategories_assetCategoryID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."assetCategories_assetCategoryID_seq" OWNED BY public."assetCategories"."assetCategoryID";


--


-- TOC entry 279 (class 1259 OID 33821)
-- Name: assetMasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."assetMasters" (
    "assetMasterID" integer NOT NULL,
    "assetSerialNo" character varying(255) NOT NULL,
    "assetName" character varying(255) NOT NULL,
    "assetCategoryID" integer NOT NULL,
    "purchaseDate" date NOT NULL,
    description character varying(255) NOT NULL,
    "assetDocument" character varying(255),
    "companyMasterID" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    quantity integer
);



--


-- TOC entry 280 (class 1259 OID 33838)
-- Name: assetMasters_assetMasterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."assetMasters_assetMasterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9420 (class 0 OID 0)
-- Dependencies: 280
-- Name: assetMasters_assetMasterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."assetMasters_assetMasterID_seq" OWNED BY public."assetMasters"."assetMasterID";


--


-- TOC entry 281 (class 1259 OID 33839)
-- Name: assignAssetToEmployees; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."assignAssetToEmployees" (
    "assignAssetToEmployeeID" integer NOT NULL,
    "userMasterID" integer NOT NULL,
    "assetCategoryID" integer NOT NULL,
    "assetMasterID" integer NOT NULL,
    description text NOT NULL,
    "assetImages" character varying(255)[],
    "assignDate" date NOT NULL,
    "returnDate" date,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    quantity integer
);



--


-- TOC entry 282 (class 1259 OID 33855)
-- Name: assignAssetToEmployees_assignAssetToEmployeeID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."assignAssetToEmployees_assignAssetToEmployeeID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9421 (class 0 OID 0)
-- Dependencies: 282
-- Name: assignAssetToEmployees_assignAssetToEmployeeID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."assignAssetToEmployees_assignAssetToEmployeeID_seq" OWNED BY public."assignAssetToEmployees"."assignAssetToEmployeeID";


--


-- TOC entry 283 (class 1259 OID 33856)
-- Name: attedanceCorrections; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."attedanceCorrections" (
    "AttendanceCorrectionID" bigint NOT NULL,
    "AttendanceTransID" bigint,
    "userMasterID" integer NOT NULL,
    "departmentID" integer,
    "designationID" integer,
    "branchID" bigint,
    "InDatetime" timestamp with time zone,
    "OutDateTime" timestamp with time zone,
    "AttendanceDate" date,
    "Shifthrs" character varying(255),
    "ShiftIntime" character varying(255),
    "ShiftoutTime" character varying(255),
    "InHrs" character varying(255),
    "OutHrs" character varying(255),
    "LateBy" character varying(255),
    "EarlyBy" character varying(255),
    "Panalty" character varying(255),
    "PanaltyDeduction" character varying(255),
    "Othrs" character varying(255),
    fulldayhalfday double precision,
    "punchINbranch" integer,
    "punchOUTbranch" integer,
    "goEarlyUsed" integer,
    "createBy" bigint NOT NULL,
    "createByIp" character varying(255),
    "Status" integer DEFAULT 1 NOT NULL,
    "updateBy" bigint,
    "updateByIp" character varying(255),
    "ChangeBy" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "Shift" integer,
    "roundOffMinutes" integer,
    remarks character varying(255),
    "withoutOtMinutes" integer,
    "LCPenaltyFrom" character varying(255),
    "EGPenaltyFrom" character varying(255)
);



--


-- TOC entry 284 (class 1259 OID 33868)
-- Name: attedanceCorrections_AttendanceCorrectionID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."attedanceCorrections_AttendanceCorrectionID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9422 (class 0 OID 0)
-- Dependencies: 284
-- Name: attedanceCorrections_AttendanceCorrectionID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."attedanceCorrections_AttendanceCorrectionID_seq" OWNED BY public."attedanceCorrections"."AttendanceCorrectionID";


--


-- TOC entry 285 (class 1259 OID 33869)
-- Name: attendanceBonusPolicies; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."attendanceBonusPolicies" (
    "attendanceBonusPolicyId" integer NOT NULL,
    "companyMasterID" integer NOT NULL,
    "attendanceBonusPolicyName" character varying(255) NOT NULL,
    "setNoattendanceBonusPolicy" boolean DEFAULT false NOT NULL,
    "setPresentDay" character varying(255),
    "noofPrentDay" integer,
    "attendanceBonustype" character varying(255),
    "attendanceBonusAmount" character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    slots character varying(255),
    "noofPrentDaySlot2" integer,
    "attendanceBonustypeSlot2" character varying(255),
    "attendanceBonusAmountSlot2" character varying(255),
    type character varying(255),
    min_bonus_hrs double precision,
    bonus_criteria character varying(255),
    hours double precision
);



--


-- TOC entry 286 (class 1259 OID 33883)
-- Name: attendanceBonusPolicies_attendanceBonusPolicyId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."attendanceBonusPolicies_attendanceBonusPolicyId_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9423 (class 0 OID 0)
-- Dependencies: 286
-- Name: attendanceBonusPolicies_attendanceBonusPolicyId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."attendanceBonusPolicies_attendanceBonusPolicyId_seq" OWNED BY public."attendanceBonusPolicies"."attendanceBonusPolicyId";


--


-- TOC entry 287 (class 1259 OID 33884)
-- Name: attendanceCorrectionAuthorizations; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."attendanceCorrectionAuthorizations" (
    id integer NOT NULL,
    "userMasterID" integer NOT NULL,
    "authStatus" integer NOT NULL,
    remarks character varying(255),
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "attendanceCorrectionRequestId" integer,
    status integer DEFAULT 1
);



--


-- TOC entry 288 (class 1259 OID 33895)
-- Name: attendanceCorrectionAuthorizations_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."attendanceCorrectionAuthorizations_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9424 (class 0 OID 0)
-- Dependencies: 288
-- Name: attendanceCorrectionAuthorizations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."attendanceCorrectionAuthorizations_id_seq" OWNED BY public."attendanceCorrectionAuthorizations".id;


--


-- TOC entry 289 (class 1259 OID 33896)
-- Name: attendanceCorrectionLogs; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."attendanceCorrectionLogs" (
    id integer NOT NULL,
    "logDateTime" timestamp with time zone,
    direction character varying(255),
    "attendanceStatus" character varying(255),
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "attendanceCorrectionRequestId" integer,
    "shiftID" integer,
    "isChangeLog" boolean,
    "logId" bigint
);



--


-- TOC entry 290 (class 1259 OID 33904)
-- Name: attendanceCorrectionLogs_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."attendanceCorrectionLogs_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9425 (class 0 OID 0)
-- Dependencies: 290
-- Name: attendanceCorrectionLogs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."attendanceCorrectionLogs_id_seq" OWNED BY public."attendanceCorrectionLogs".id;


--


-- TOC entry 291 (class 1259 OID 33905)
-- Name: attendanceCorrectionReasons; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."attendanceCorrectionReasons" (
    "attendanceCorrectionReasonID" bigint CONSTRAINT "attendanceCorrectionReasons_attendanceCorrectionReason_not_null" NOT NULL,
    reason character varying(255),
    "isDefault" boolean DEFAULT false,
    "companyMasterID" integer,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 292 (class 1259 OID 33914)
-- Name: attendanceCorrectionReasons_attendanceCorrectionReasonID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."attendanceCorrectionReasons_attendanceCorrectionReasonID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9426 (class 0 OID 0)
-- Dependencies: 292
-- Name: attendanceCorrectionReasons_attendanceCorrectionReasonID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."attendanceCorrectionReasons_attendanceCorrectionReasonID_seq" OWNED BY public."attendanceCorrectionReasons"."attendanceCorrectionReasonID";


--


-- TOC entry 293 (class 1259 OID 33915)
-- Name: attendanceCorrectionRequests; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."attendanceCorrectionRequests" (
    "attendanceCorrectionRequestId" integer CONSTRAINT "attendanceCorrectionRequest_attendanceCorrectionReques_not_null" NOT NULL,
    "AttendanceDate" date NOT NULL,
    "authorizationStatus" integer DEFAULT 0 NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "userMasterID" integer,
    "correctionStatus" integer NOT NULL,
    remark character varying(255),
    "attendanceCorrectionReasonID" bigint DEFAULT 1 CONSTRAINT "attendanceCorrectionRequest_attendanceCorrectionReason_not_null" NOT NULL
);



--


-- TOC entry 294 (class 1259 OID 33931)
-- Name: attendanceCorrectionRequests_attendanceCorrectionRequestId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."attendanceCorrectionRequests_attendanceCorrectionRequestId_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9427 (class 0 OID 0)
-- Dependencies: 294
-- Name: attendanceCorrectionRequests_attendanceCorrectionRequestId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."attendanceCorrectionRequests_attendanceCorrectionRequestId_seq" OWNED BY public."attendanceCorrectionRequests"."attendanceCorrectionRequestId";


--


-- TOC entry 295 (class 1259 OID 33932)
-- Name: attendancePolicies; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."attendancePolicies" (
    "attendancePolicyID" integer NOT NULL,
    "attendancePolicyName" character varying(255),
    "selfieAttendance" integer,
    "outsidePunchInPunchOut" integer,
    "singleMultiplePunchInPunchOut" character varying(255),
    "automaticAssignShift" integer,
    "sandwichLeave" boolean,
    "BeforeAfterLeave" boolean,
    "weekoffsandwichLeave" boolean,
    "holidaysandwichLeave" boolean,
    "considerWorkingHours" character varying(255),
    "considerOvertimeAfter" character varying(255),
    "overtimeEntryAfterMin" character varying(255),
    "attendanceInMobile" character varying(255),
    coff character varying(255),
    coffhalfday double precision,
    cofffullday double precision,
    "overtimeHrs" integer,
    status integer DEFAULT 1 NOT NULL,
    showinsalaryslip character varying(255),
    consider character varying(255),
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "companyMasterID" integer,
    "pfApplicable" character varying(255),
    "esicApplicable" character varying(255),
    "missPunchMinutes" bigint,
    "selfieWithFaceDetection" integer,
    "autoApprove" integer,
    "payType" character varying(255),
    "payAmount" double precision,
    "skipMinutesInOvertime" integer,
    "overtimeType" character varying(255) DEFAULT 'actual'::character varying NOT NULL,
    "typeValue" integer,
    "monthDays" integer,
    "toShowOT" character varying(255),
    "payheadMasterId" integer,
    "employeeESICPer" double precision,
    "employerESICPer" double precision,
    "preShiftHrsConsideration" integer,
    "showShift" boolean DEFAULT false NOT NULL,
    "extraOt" boolean,
    min_extra_ot_mins integer,
    extra_ot_mins integer,
    "HFDBeforeAfterLeave" boolean,
    "coffOneAndHalfDay" double precision,
    "coffTwoFullDay" double precision,
    "giveOTAs" character varying(255),
    "halfdayCoffEday" double precision,
    "fulldayCoffEday" double precision,
    "oneAndHalfDayCoffEday" double precision,
    "twoDayCoffEday" double precision,
    "WHPHPriority" character varying(255),
    "setCorrLimit" boolean DEFAULT false,
    "attCorrLimit" integer,
    "attBrType" character varying(255) DEFAULT 'all'::character varying,
    "attBranch" bigint[],
    "preShiftMin" integer
);



--


-- TOC entry 296 (class 1259 OID 33949)
-- Name: attendancePolicies_attendancePolicyID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."attendancePolicies_attendancePolicyID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9428 (class 0 OID 0)
-- Dependencies: 296
-- Name: attendancePolicies_attendancePolicyID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."attendancePolicies_attendancePolicyID_seq" OWNED BY public."attendancePolicies"."attendancePolicyID";


--


-- TOC entry 297 (class 1259 OID 33950)
-- Name: attendanceTransactions; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."attendanceTransactions" (
    "AttendanceTransID" bigint NOT NULL,
    "userMasterID" integer NOT NULL,
    "departmentID" integer,
    "designationID" integer,
    "branchID" bigint,
    "InDatetime" timestamp with time zone,
    "OutDateTime" timestamp with time zone,
    "AttendanceDate" date,
    "Shift" integer,
    "Shifthrs" character varying(255),
    "ShiftIntime" character varying(255),
    "ShiftoutTime" character varying(255),
    "InHrs" character varying(255),
    "OutHrs" character varying(255),
    "LateBy" character varying(255),
    "EarlyBy" character varying(255),
    "Panalty" character varying(255),
    "PanaltyDeduction" character varying(255),
    "Othrs" character varying(255),
    fulldayhalfday double precision,
    "punchINbranch" integer,
    "punchOUTbranch" integer,
    "goEarlyUsed" integer,
    "createBy" bigint NOT NULL,
    "createByIp" character varying(255),
    "Status" integer DEFAULT 1 NOT NULL,
    "updateBy" bigint,
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "locationTypeIN" character varying(255),
    "locationTypeOUT" character varying(255),
    "latePenaltyMinutes" integer,
    "earlyPenaltyMinutes" integer,
    "lunchBreak" integer,
    "teaBreak" integer,
    "lunchBreakStartTime" timestamp with time zone,
    "lunchBreakEndTime" timestamp with time zone,
    "teaBreakInStartTime" timestamp with time zone,
    "teaBreakEndTime" timestamp with time zone,
    "goEarlyPanalty" character varying(255),
    "goEarlyPanaltyDeduction" character varying(255),
    "roundOffMinutes" integer,
    remarks character varying(255),
    "withoutOtMinutes" integer,
    "LCPenaltyFrom" character varying(255),
    "EGPenaltyFrom" character varying(255)
);



--


-- TOC entry 298 (class 1259 OID 33962)
-- Name: attendanceTransactions_AttendanceTransID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."attendanceTransactions_AttendanceTransID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9429 (class 0 OID 0)
-- Dependencies: 298
-- Name: attendanceTransactions_AttendanceTransID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."attendanceTransactions_AttendanceTransID_seq" OWNED BY public."attendanceTransactions"."AttendanceTransID";


--


-- TOC entry 299 (class 1259 OID 33963)
-- Name: attendancelogs; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.attendancelogs (
    "attendanceLogID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    "logDateTime" timestamp with time zone NOT NULL,
    direction character varying(255) NOT NULL,
    photo text NOT NULL,
    "attendnaceFrom" character varying(255) NOT NULL,
    longitude character varying(255) NOT NULL,
    latitude character varying(255) NOT NULL,
    address character varying(255) NOT NULL,
    "AttendanceTransID" bigint,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 300 (class 1259 OID 33980)
-- Name: attendancelogs_attendanceLogID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."attendancelogs_attendanceLogID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9430 (class 0 OID 0)
-- Dependencies: 300
-- Name: attendancelogs_attendanceLogID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."attendancelogs_attendanceLogID_seq" OWNED BY public.attendancelogs."attendanceLogID";


--


-- TOC entry 301 (class 1259 OID 33981)
-- Name: auditLogs; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."auditLogs" (
    "auditLogsID" bigint NOT NULL,
    "companyMasterID" bigint,
    operation public."enum_auditLogs_operation" NOT NULL,
    "oldValue" json,
    "newValue" json,
    "tableName" character varying(255) NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 302 (class 1259 OID 33991)
-- Name: auditLogs_auditLogsID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."auditLogs_auditLogsID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9431 (class 0 OID 0)
-- Dependencies: 302
-- Name: auditLogs_auditLogsID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."auditLogs_auditLogsID_seq" OWNED BY public."auditLogs"."auditLogsID";


--


-- TOC entry 303 (class 1259 OID 33992)
-- Name: authorizationDetails; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."authorizationDetails" (
    "AuthorizationDetailsId" bigint NOT NULL,
    "AuthorizationMasterID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    "AuthorizedByUserMasterId" integer[] NOT NULL,
    "AuthorizationCriteriaID" bigint NOT NULL,
    "SerialNo" integer[],
    "FromAmount" integer[],
    "ToAmount" integer[],
    "SequenceNo" integer[] NOT NULL,
    "RequiredAuthorizationMessage" integer[],
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "companyMasterID" integer
);



--


-- TOC entry 304 (class 1259 OID 34008)
-- Name: authorizationDetails_AuthorizationDetailsId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."authorizationDetails_AuthorizationDetailsId_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9432 (class 0 OID 0)
-- Dependencies: 304
-- Name: authorizationDetails_AuthorizationDetailsId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."authorizationDetails_AuthorizationDetailsId_seq" OWNED BY public."authorizationDetails"."AuthorizationDetailsId";


--


-- TOC entry 305 (class 1259 OID 34009)
-- Name: authorizationMasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."authorizationMasters" (
    "authorizationMasterID" integer NOT NULL,
    "authorizationMasterName" character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 306 (class 1259 OID 34021)
-- Name: authorizationMasters_authorizationMasterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."authorizationMasters_authorizationMasterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9433 (class 0 OID 0)
-- Dependencies: 306
-- Name: authorizationMasters_authorizationMasterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."authorizationMasters_authorizationMasterID_seq" OWNED BY public."authorizationMasters"."authorizationMasterID";


--


-- TOC entry 307 (class 1259 OID 34022)
-- Name: autoMailSetups; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."autoMailSetups" (
    id integer NOT NULL,
    "userMasterID" integer[] NOT NULL,
    "mailType" character varying(255) NOT NULL,
    "mailMode" character varying(255) NOT NULL,
    "time" time without time zone NOT NULL,
    day character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "companyMasterID" integer
);



--


-- TOC entry 308 (class 1259 OID 34036)
-- Name: autoMailSetups_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."autoMailSetups_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9434 (class 0 OID 0)
-- Dependencies: 308
-- Name: autoMailSetups_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."autoMailSetups_id_seq" OWNED BY public."autoMailSetups".id;


--


-- TOC entry 309 (class 1259 OID 34037)
-- Name: bankBranches; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."bankBranches" (
    "bankBranchID" bigint NOT NULL,
    "bankBranchName" character varying(255) NOT NULL,
    "bankBranchCode" character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "bankMasterID" integer
);



--


-- TOC entry 310 (class 1259 OID 34049)
-- Name: bankBranches_bankBranchID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."bankBranches_bankBranchID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9435 (class 0 OID 0)
-- Dependencies: 310
-- Name: bankBranches_bankBranchID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."bankBranches_bankBranchID_seq" OWNED BY public."bankBranches"."bankBranchID";


--


-- TOC entry 311 (class 1259 OID 34050)
-- Name: bankMasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."bankMasters" (
    "bankMasterID" integer NOT NULL,
    "bankName" character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 312 (class 1259 OID 34062)
-- Name: bankMasters_bankMasterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."bankMasters_bankMasterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9436 (class 0 OID 0)
-- Dependencies: 312
-- Name: bankMasters_bankMasterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."bankMasters_bankMasterID_seq" OWNED BY public."bankMasters"."bankMasterID";


--


-- TOC entry 313 (class 1259 OID 34063)
-- Name: bankStatementFormats; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."bankStatementFormats" (
    "bankStatementFormatID" integer NOT NULL,
    "companyMasterID" bigint NOT NULL,
    "bankMasterID" integer,
    fields character varying(255)[] NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 314 (class 1259 OID 34073)
-- Name: bankStatementFormats_bankStatementFormatID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."bankStatementFormats_bankStatementFormatID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9437 (class 0 OID 0)
-- Dependencies: 314
-- Name: bankStatementFormats_bankStatementFormatID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."bankStatementFormats_bankStatementFormatID_seq" OWNED BY public."bankStatementFormats"."bankStatementFormatID";


--


-- TOC entry 315 (class 1259 OID 34074)
-- Name: biometricLogs; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."biometricLogs" (
    "biometricLogsID" bigint NOT NULL,
    "EmployeeCode" character varying(255) NOT NULL,
    "Serialnumber" character varying(255) NOT NULL,
    "logDateTime" timestamp with time zone NOT NULL,
    "Image64" text,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 316 (class 1259 OID 34085)
-- Name: biometricLogs_biometricLogsID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."biometricLogs_biometricLogsID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9438 (class 0 OID 0)
-- Dependencies: 316
-- Name: biometricLogs_biometricLogsID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."biometricLogs_biometricLogsID_seq" OWNED BY public."biometricLogs"."biometricLogsID";


--


-- TOC entry 317 (class 1259 OID 34086)
-- Name: biometricUsers; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."biometricUsers" (
    "biometricUserID" integer NOT NULL,
    "biometricUserSerialNo" character varying(255) NOT NULL,
    enrollid integer,
    "firstName" character varying(255) NOT NULL,
    "lastName" character varying(255),
    "isAdmin" integer NOT NULL,
    face character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 318 (class 1259 OID 34099)
-- Name: biometricUsers_biometricUserID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."biometricUsers_biometricUserID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9439 (class 0 OID 0)
-- Dependencies: 318
-- Name: biometricUsers_biometricUserID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."biometricUsers_biometricUserID_seq" OWNED BY public."biometricUsers"."biometricUserID";


--


-- TOC entry 319 (class 1259 OID 34100)
-- Name: biometric_integrations; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.biometric_integrations (
    "biometricIntegrationID" integer NOT NULL,
    "companyMasterID" integer NOT NULL,
    "biometricSerialNo" character varying(255)[] NOT NULL,
    status bigint DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    algorithm character varying(255)[] NOT NULL,
    "table" character varying(255)[] NOT NULL,
    database character varying(255)[] NOT NULL,
    direction character varying(255)[],
    "integrationType" character varying(255)[],
    "serverIp" character varying(255)[],
    "biometricName" character varying(255)[]
);



--


-- TOC entry 320 (class 1259 OID 34116)
-- Name: biometric_integrations_biometricIntegrationID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."biometric_integrations_biometricIntegrationID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9440 (class 0 OID 0)
-- Dependencies: 320
-- Name: biometric_integrations_biometricIntegrationID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."biometric_integrations_biometricIntegrationID_seq" OWNED BY public.biometric_integrations."biometricIntegrationID";


--


-- TOC entry 321 (class 1259 OID 34117)
-- Name: bonusPolicies; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."bonusPolicies" (
    "bonusPolicyId" integer NOT NULL,
    "bonusPolicyName" character varying(255) NOT NULL,
    "bonusCycle" public."enum_bonusPolicies_bonusCycle" NOT NULL,
    "bonusCreditType" public."enum_bonusPolicies_bonusCreditType" NOT NULL,
    "bonusCreditCycle" public."enum_bonusPolicies_bonusCreditCycle",
    "payInSalary" boolean,
    "companyMasterID" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteBy" bigint,
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 322 (class 1259 OID 34131)
-- Name: bonusPolicies_bonusPolicyId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."bonusPolicies_bonusPolicyId_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9441 (class 0 OID 0)
-- Dependencies: 322
-- Name: bonusPolicies_bonusPolicyId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."bonusPolicies_bonusPolicyId_seq" OWNED BY public."bonusPolicies"."bonusPolicyId";


--


-- TOC entry 323 (class 1259 OID 34132)
-- Name: branchMasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."branchMasters" (
    "branchMasterID" integer NOT NULL,
    "branchName" character varying(255) NOT NULL,
    "branchCode" character varying(255) NOT NULL,
    "branchAddress" character varying(255) NOT NULL,
    latitude character varying(255),
    longitude character varying(255),
    radius numeric(12,4),
    status integer DEFAULT 1 NOT NULL,
    "gstNumber" character varying(255),
    "lwfNumber" character varying(255),
    "professionaltaxNumber" character varying(255),
    "pfNumber" character varying(255),
    "esicNumber" character varying(255),
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "cityMasterID" integer,
    "companyMasterID" integer
);



--


-- TOC entry 324 (class 1259 OID 34146)
-- Name: branchMasters_branchMasterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."branchMasters_branchMasterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9442 (class 0 OID 0)
-- Dependencies: 324
-- Name: branchMasters_branchMasterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."branchMasters_branchMasterID_seq" OWNED BY public."branchMasters"."branchMasterID";


--


-- TOC entry 325 (class 1259 OID 34147)
-- Name: callFollowups; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."callFollowups" (
    "callFollowUpID" integer NOT NULL,
    "visitID" integer,
    "customerCompanyID" integer,
    "contactPersonName" character varying(255),
    "contactPersonNumber" character varying(255),
    "callDateTime" timestamp with time zone,
    "estimatedTime" character varying(255),
    remarks character varying(255),
    "callFollowUpStatus" character varying(255),
    status bigint DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "userMasterID" integer
);



--


-- TOC entry 326 (class 1259 OID 34157)
-- Name: callFollowups_callFollowUpID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."callFollowups_callFollowUpID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9443 (class 0 OID 0)
-- Dependencies: 326
-- Name: callFollowups_callFollowUpID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."callFollowups_callFollowUpID_seq" OWNED BY public."callFollowups"."callFollowUpID";


--


-- TOC entry 327 (class 1259 OID 34158)
-- Name: canteenLogs; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."canteenLogs" (
    "canteenLogsID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    "logDateTime" timestamp with time zone NOT NULL,
    direction character varying(255) NOT NULL,
    photo text NOT NULL,
    "attendnaceFrom" character varying(255) NOT NULL,
    longitude character varying(255) NOT NULL,
    latitude character varying(255) NOT NULL,
    address character varying(255) NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 328 (class 1259 OID 34175)
-- Name: canteenLogs_canteenLogsID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."canteenLogs_canteenLogsID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9444 (class 0 OID 0)
-- Dependencies: 328
-- Name: canteenLogs_canteenLogsID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."canteenLogs_canteenLogsID_seq" OWNED BY public."canteenLogs"."canteenLogsID";


--


-- TOC entry 329 (class 1259 OID 34176)
-- Name: checklistQuestions; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."checklistQuestions" (
    "checkListQuestionID" integer NOT NULL,
    "checkListQuestion" character varying(255) NOT NULL,
    "checkListID" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 330 (class 1259 OID 34189)
-- Name: checklistQuestions_checkListQuestionID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."checklistQuestions_checkListQuestionID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9445 (class 0 OID 0)
-- Dependencies: 330
-- Name: checklistQuestions_checkListQuestionID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."checklistQuestions_checkListQuestionID_seq" OWNED BY public."checklistQuestions"."checkListQuestionID";


--


-- TOC entry 331 (class 1259 OID 34190)
-- Name: checklists; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.checklists (
    "checkListID" integer NOT NULL,
    "checkListName" character varying(255) NOT NULL,
    pastdays integer,
    "designationId" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 332 (class 1259 OID 34203)
-- Name: checklists_checkListID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."checklists_checkListID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9446 (class 0 OID 0)
-- Dependencies: 332
-- Name: checklists_checkListID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."checklists_checkListID_seq" OWNED BY public.checklists."checkListID";


--


-- TOC entry 333 (class 1259 OID 34204)
-- Name: cityMasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."cityMasters" (
    "cityMasterID" integer NOT NULL,
    "cityName" character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "stateMasterID" integer
);



--


-- TOC entry 334 (class 1259 OID 34216)
-- Name: cityMasters_cityMasterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."cityMasters_cityMasterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9447 (class 0 OID 0)
-- Dependencies: 334
-- Name: cityMasters_cityMasterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."cityMasters_cityMasterID_seq" OWNED BY public."cityMasters"."cityMasterID";


--


-- TOC entry 335 (class 1259 OID 34217)
-- Name: coffMasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."coffMasters" (
    "coffMasterID" integer NOT NULL,
    "LeaveBalTranId" integer,
    "LeaveTranId" integer NOT NULL,
    "userMasterID" integer NOT NULL,
    "LeaveCreatedDate" date NOT NULL,
    "YearMM" integer,
    "LeaveAddNew" character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "authorizationStatus" integer,
    "From" character varying(255)
);



--


-- TOC entry 336 (class 1259 OID 34231)
-- Name: coffMasters_coffMasterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."coffMasters_coffMasterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9448 (class 0 OID 0)
-- Dependencies: 336
-- Name: coffMasters_coffMasterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."coffMasters_coffMasterID_seq" OWNED BY public."coffMasters"."coffMasterID";


--


-- TOC entry 337 (class 1259 OID 34232)
-- Name: companyDocumentTypes; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."companyDocumentTypes" (
    "companyDocumentTypeID" integer NOT NULL,
    "documentName" character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 338 (class 1259 OID 34244)
-- Name: companyDocumentTypes_companyDocumentTypeID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."companyDocumentTypes_companyDocumentTypeID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9449 (class 0 OID 0)
-- Dependencies: 338
-- Name: companyDocumentTypes_companyDocumentTypeID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."companyDocumentTypes_companyDocumentTypeID_seq" OWNED BY public."companyDocumentTypes"."companyDocumentTypeID";


--


-- TOC entry 339 (class 1259 OID 34245)
-- Name: companyDocuments; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."companyDocuments" (
    "companyDocumentID" integer NOT NULL,
    document character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "userMasterID" integer,
    "companyDocumentTypeID" integer
);



--


-- TOC entry 340 (class 1259 OID 34257)
-- Name: companyDocuments_companyDocumentID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."companyDocuments_companyDocumentID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9450 (class 0 OID 0)
-- Dependencies: 340
-- Name: companyDocuments_companyDocumentID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."companyDocuments_companyDocumentID_seq" OWNED BY public."companyDocuments"."companyDocumentID";


--


-- TOC entry 341 (class 1259 OID 34258)
-- Name: companyLetterFormats; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."companyLetterFormats" (
    "companyLetterFormatID" bigint NOT NULL,
    "companyMasterID" integer NOT NULL,
    "letterName" character varying(255) NOT NULL,
    "letterFormat" character varying(255) NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255) NOT NULL,
    "updateByIp" character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 342 (class 1259 OID 34273)
-- Name: companyLetterFormats_companyLetterFormatID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."companyLetterFormats_companyLetterFormatID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9451 (class 0 OID 0)
-- Dependencies: 342
-- Name: companyLetterFormats_companyLetterFormatID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."companyLetterFormats_companyLetterFormatID_seq" OWNED BY public."companyLetterFormats"."companyLetterFormatID";


--


-- TOC entry 343 (class 1259 OID 34274)
-- Name: companyLetterheads; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."companyLetterheads" (
    "companyLetterheadID" integer NOT NULL,
    letterhead character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "companyMasterID" integer
);



--


-- TOC entry 344 (class 1259 OID 34286)
-- Name: companyLetterheads_companyLetterheadID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."companyLetterheads_companyLetterheadID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9452 (class 0 OID 0)
-- Dependencies: 344
-- Name: companyLetterheads_companyLetterheadID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."companyLetterheads_companyLetterheadID_seq" OWNED BY public."companyLetterheads"."companyLetterheadID";


--


-- TOC entry 345 (class 1259 OID 34287)
-- Name: companyMasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."companyMasters" (
    "companyMasterID" integer NOT NULL,
    "companyName" character varying(255) NOT NULL,
    "companyAddress" character varying(255) NOT NULL,
    "companyWebsite" character varying(255),
    "companyEmail" character varying(255),
    "companyLogo" character varying(255),
    "cpName" character varying(255),
    "cpMobileNo" character varying(255),
    "cpEmail" character varying(255),
    "parentCompanyMasterID" bigint,
    "subCompanyRequired" bigint,
    status bigint DEFAULT 1 NOT NULL,
    "employeeCodePattern" character varying(255),
    "expenseDatePicker" bigint,
    "panNumber" character varying(255),
    "tanNumber" character varying(255),
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "cityMasterID" integer,
    "companyTypeid" integer,
    otp character varying(255),
    "companyDescription" character varying(255),
    "employeeCodeType" character varying(255),
    "authorizedSignature" character varying(255),
    "customerListPreference" character varying(255),
    "ownerFatherName" character varying(255),
    "ownerName" character varying(255),
    tdsdeduction boolean DEFAULT false NOT NULL,
    "uniqueEmpCode" boolean DEFAULT false NOT NULL,
    "cinNumber" character varying(255),
    "setUpTime" integer,
    "fileUploadType" character varying(255),
    "letterHead" text,
    "weekOffSalaryType" public."enum_companyMasters_weekOffSalaryType",
    "payheadMasterId" integer[],
    "ptDeduction" public."enum_companyMasters_ptDeduction" DEFAULT 'monthly'::public."enum_companyMasters_ptDeduction" NOT NULL
);



--


-- TOC entry 346 (class 1259 OID 34306)
-- Name: companyMasters_companyMasterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."companyMasters_companyMasterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9453 (class 0 OID 0)
-- Dependencies: 346
-- Name: companyMasters_companyMasterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."companyMasters_companyMasterID_seq" OWNED BY public."companyMasters"."companyMasterID";


--


-- TOC entry 347 (class 1259 OID 34307)
-- Name: companyNotificationSetups; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."companyNotificationSetups" (
    id bigint NOT NULL,
    "notificationType" public."enum_companyNotificationSetups_notificationType" NOT NULL,
    "time" integer NOT NULL,
    "timeType" public."enum_companyNotificationSetups_timeType" NOT NULL,
    "timeFormat" public."enum_companyNotificationSetups_timeFormat" NOT NULL,
    metadata json,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "companyMasterId" integer NOT NULL
);



--


-- TOC entry 348 (class 1259 OID 34320)
-- Name: companyNotificationSetups_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."companyNotificationSetups_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9454 (class 0 OID 0)
-- Dependencies: 348
-- Name: companyNotificationSetups_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."companyNotificationSetups_id_seq" OWNED BY public."companyNotificationSetups".id;


--


-- TOC entry 349 (class 1259 OID 34321)
-- Name: companyProgresses; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."companyProgresses" (
    "companyProgressID" integer NOT NULL,
    remarks character varying(255),
    "companyMasterID" integer NOT NULL,
    "CompanyServiceStatusID" integer,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 350 (class 1259 OID 34332)
-- Name: companyProgresses_companyProgressID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."companyProgresses_companyProgressID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9455 (class 0 OID 0)
-- Dependencies: 350
-- Name: companyProgresses_companyProgressID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."companyProgresses_companyProgressID_seq" OWNED BY public."companyProgresses"."companyProgressID";


--


-- TOC entry 351 (class 1259 OID 34333)
-- Name: companyRegisters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."companyRegisters" (
    "companyRegisterID" integer NOT NULL,
    "companyMasterId" integer NOT NULL,
    "PFNo" character varying(255) NOT NULL,
    "ESINo" character varying(255) NOT NULL,
    "GSTNo" character varying(255) NOT NULL,
    "LWFNo" character varying(255) NOT NULL,
    "TANNo" character varying(255) NOT NULL,
    "PANNo" character varying(255) NOT NULL,
    status bigint NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 352 (class 1259 OID 34350)
-- Name: companyRegisters_companyRegisterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."companyRegisters_companyRegisterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9456 (class 0 OID 0)
-- Dependencies: 352
-- Name: companyRegisters_companyRegisterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."companyRegisters_companyRegisterID_seq" OWNED BY public."companyRegisters"."companyRegisterID";


--


-- TOC entry 353 (class 1259 OID 34351)
-- Name: companyServiceStatuses; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."companyServiceStatuses" (
    "CompanyServiceStatusID" integer NOT NULL,
    "CompanyServiceStatusName" character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "colorCode" character varying(255),
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 354 (class 1259 OID 34362)
-- Name: companyServiceStatuses_CompanyServiceStatusID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."companyServiceStatuses_CompanyServiceStatusID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9457 (class 0 OID 0)
-- Dependencies: 354
-- Name: companyServiceStatuses_CompanyServiceStatusID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."companyServiceStatuses_CompanyServiceStatusID_seq" OWNED BY public."companyServiceStatuses"."CompanyServiceStatusID";


--


-- TOC entry 355 (class 1259 OID 34363)
-- Name: companySubscriptions; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."companySubscriptions" (
    "companyPlanMasterID" integer NOT NULL,
    "companyMasterID" integer NOT NULL,
    "productMasterID" integer NOT NULL,
    "totalUser" integer NOT NULL,
    "totalTracking" integer NOT NULL,
    "startDate" date NOT NULL,
    "endDate" date NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 356 (class 1259 OID 34380)
-- Name: companySubscriptions_companyPlanMasterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."companySubscriptions_companyPlanMasterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9458 (class 0 OID 0)
-- Dependencies: 356
-- Name: companySubscriptions_companyPlanMasterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."companySubscriptions_companyPlanMasterID_seq" OWNED BY public."companySubscriptions"."companyPlanMasterID";


--


-- TOC entry 357 (class 1259 OID 34381)
-- Name: companyTrainings; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."companyTrainings" (
    "companyTrainingID" integer NOT NULL,
    "companyMasterID" integer NOT NULL,
    title character varying(255) NOT NULL,
    description character varying(255),
    "trainingDate" date NOT NULL,
    "startTrainingTiming" time without time zone NOT NULL,
    "endTrainingTiming" time without time zone NOT NULL,
    "trainingTakenBy" character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 358 (class 1259 OID 34397)
-- Name: companyTrainings_companyTrainingID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."companyTrainings_companyTrainingID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9459 (class 0 OID 0)
-- Dependencies: 358
-- Name: companyTrainings_companyTrainingID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."companyTrainings_companyTrainingID_seq" OWNED BY public."companyTrainings"."companyTrainingID";


--


-- TOC entry 359 (class 1259 OID 34398)
-- Name: companyTypes; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."companyTypes" (
    "companyTypeID" integer NOT NULL,
    "companyTypename" character varying(255) NOT NULL,
    status bigint NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 360 (class 1259 OID 34409)
-- Name: companyTypes_companyTypeID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."companyTypes_companyTypeID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9460 (class 0 OID 0)
-- Dependencies: 360
-- Name: companyTypes_companyTypeID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."companyTypes_companyTypeID_seq" OWNED BY public."companyTypes"."companyTypeID";


--


-- TOC entry 361 (class 1259 OID 34410)
-- Name: companywiseReports; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."companywiseReports" (
    "companywiseReportID" integer NOT NULL,
    "functionName" character varying(255) NOT NULL,
    "displayName" character varying(255) NOT NULL,
    params character varying(255)[] NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "companyMasterID" integer
);



--


-- TOC entry 362 (class 1259 OID 34423)
-- Name: companywiseReports_companywiseReportID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."companywiseReports_companywiseReportID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9461 (class 0 OID 0)
-- Dependencies: 362
-- Name: companywiseReports_companywiseReportID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."companywiseReports_companywiseReportID_seq" OWNED BY public."companywiseReports"."companywiseReportID";


--


-- TOC entry 363 (class 1259 OID 34424)
-- Name: compensatoryOffAuthorizations; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."compensatoryOffAuthorizations" (
    "CompensatoryOffAuthorizationID" integer CONSTRAINT "compensatoryOffAuthorizatio_CompensatoryOffAuthorizati_not_null" NOT NULL,
    "userMasterID" integer NOT NULL,
    authstatus integer NOT NULL,
    "TableName" character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    remarks character varying(255),
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "coffMasterID" integer
);



--


-- TOC entry 364 (class 1259 OID 34437)
-- Name: compensatoryOffAuthorizations_CompensatoryOffAuthorizationI_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."compensatoryOffAuthorizations_CompensatoryOffAuthorizationI_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9462 (class 0 OID 0)
-- Dependencies: 364
-- Name: compensatoryOffAuthorizations_CompensatoryOffAuthorizationI_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."compensatoryOffAuthorizations_CompensatoryOffAuthorizationI_seq" OWNED BY public."compensatoryOffAuthorizations"."CompensatoryOffAuthorizationID";


--


-- TOC entry 365 (class 1259 OID 34438)
-- Name: contractors; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.contractors (
    "contractorId" integer NOT NULL,
    "contractorName" character varying(255) NOT NULL,
    "shortName" character varying(255) NOT NULL,
    "contractorCode" character varying(255) NOT NULL,
    website character varying(255),
    "contactPersonName" character varying(255) NOT NULL,
    "contactNo" character varying(255) NOT NULL,
    "dateofIncorporation" character varying(255) NOT NULL,
    email character varying(255) NOT NULL,
    "cityMasterID" integer NOT NULL,
    "companyMasterID" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "registrationNo" character varying(255),
    "aboutContractor" character varying(255),
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "bankMasterID" integer,
    "bankIFSC" character varying(255),
    "bankAccountNo" character varying(255),
    pancard character varying(255),
    "gstNumber" character varying(255),
    "contractorAddress" text,
    "localName" text,
    "localAddress" text
);



--


-- TOC entry 366 (class 1259 OID 34457)
-- Name: contractors_contractorId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."contractors_contractorId_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9463 (class 0 OID 0)
-- Dependencies: 366
-- Name: contractors_contractorId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."contractors_contractorId_seq" OWNED BY public.contractors."contractorId";


--


-- TOC entry 367 (class 1259 OID 34458)
-- Name: corporations; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.corporations (
    id integer NOT NULL,
    "corporationName" character varying(255) NOT NULL,
    "stateMasterID" integer NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 368 (class 1259 OID 34468)
-- Name: corporations_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public.corporations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9464 (class 0 OID 0)
-- Dependencies: 368
-- Name: corporations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public.corporations_id_seq OWNED BY public.corporations.id;


--


-- TOC entry 369 (class 1259 OID 34469)
-- Name: costCenters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."costCenters" (
    "costCenterID" integer NOT NULL,
    "costCenterName" character varying(255) NOT NULL,
    "costCenterCode" character varying(255) NOT NULL,
    description character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 370 (class 1259 OID 34483)
-- Name: costCenters_costCenterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."costCenters_costCenterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9465 (class 0 OID 0)
-- Dependencies: 370
-- Name: costCenters_costCenterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."costCenters_costCenterID_seq" OWNED BY public."costCenters"."costCenterID";


--


-- TOC entry 371 (class 1259 OID 34484)
-- Name: countryMasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."countryMasters" (
    "countryMasterID" integer NOT NULL,
    "countryName" character varying(255) NOT NULL,
    "countryCode" character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 372 (class 1259 OID 34497)
-- Name: countryMasters_countryMasterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."countryMasters_countryMasterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9466 (class 0 OID 0)
-- Dependencies: 372
-- Name: countryMasters_countryMasterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."countryMasters_countryMasterID_seq" OWNED BY public."countryMasters"."countryMasterID";


--


-- TOC entry 373 (class 1259 OID 34498)
-- Name: cronNotifications; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."cronNotifications" (
    "userId" character varying(255) NOT NULL,
    "cronStartTime" character varying(255),
    "cronEndTime" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 374 (class 1259 OID 34506)
-- Name: customers; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.customers (
    "customerID" integer NOT NULL,
    "companyName" character varying(255) NOT NULL,
    "customerName" character varying(255) NOT NULL,
    "currentLocation" character varying(255),
    "mobileNumber1" character varying(255),
    "mobileNumber2" character varying(255),
    email character varying(255),
    website character varying(255),
    latitude numeric,
    longitude numeric,
    address character varying(255) NOT NULL,
    zipcode integer NOT NULL,
    "cityMasterID" integer NOT NULL,
    "companyMasterID" integer NOT NULL,
    status bigint DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 375 (class 1259 OID 34523)
-- Name: customers_customerID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."customers_customerID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9467 (class 0 OID 0)
-- Dependencies: 375
-- Name: customers_customerID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."customers_customerID_seq" OWNED BY public.customers."customerID";


--


-- TOC entry 376 (class 1259 OID 34524)
-- Name: customizeProfiles; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."customizeProfiles" (
    "customizeProfileID" integer NOT NULL,
    "companyMasterID" bigint NOT NULL,
    fields character varying(255)[] NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 377 (class 1259 OID 34534)
-- Name: customizeProfiles_customizeProfileID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."customizeProfiles_customizeProfileID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9468 (class 0 OID 0)
-- Dependencies: 377
-- Name: customizeProfiles_customizeProfileID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."customizeProfiles_customizeProfileID_seq" OWNED BY public."customizeProfiles"."customizeProfileID";


--


-- TOC entry 378 (class 1259 OID 34535)
-- Name: dailyTasks; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."dailyTasks" (
    "dailyTaskID" integer NOT NULL,
    "userMasterID" bigint NOT NULL,
    "taskDate" date NOT NULL,
    "taskDesc" character varying,
    attachment character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    attachments text[]
);



--


-- TOC entry 379 (class 1259 OID 34548)
-- Name: dailyTasks_dailyTaskID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."dailyTasks_dailyTaskID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9469 (class 0 OID 0)
-- Dependencies: 379
-- Name: dailyTasks_dailyTaskID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."dailyTasks_dailyTaskID_seq" OWNED BY public."dailyTasks"."dailyTaskID";


--


-- TOC entry 380 (class 1259 OID 34549)
-- Name: datewiseAttendancepolicies; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."datewiseAttendancepolicies" (
    "datewiseAttendancepolicyID" integer NOT NULL,
    "companyMasterID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    "fromDate" date NOT NULL,
    "ToDate" date NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 381 (class 1259 OID 34562)
-- Name: datewiseAttendancepolicies_datewiseAttendancepolicyID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."datewiseAttendancepolicies_datewiseAttendancepolicyID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9470 (class 0 OID 0)
-- Dependencies: 381
-- Name: datewiseAttendancepolicies_datewiseAttendancepolicyID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."datewiseAttendancepolicies_datewiseAttendancepolicyID_seq" OWNED BY public."datewiseAttendancepolicies"."datewiseAttendancepolicyID";


--


-- TOC entry 382 (class 1259 OID 34563)
-- Name: dealerPlans; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."dealerPlans" (
    "dealerPlanID" bigint NOT NULL,
    "planName" character varying(255) NOT NULL,
    "Description" character varying(255) NOT NULL,
    "numberOfEmployee" character varying(255) NOT NULL,
    "numberOfCompany" character varying(255) NOT NULL,
    features character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 383 (class 1259 OID 34577)
-- Name: dealerPlans_dealerPlanID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."dealerPlans_dealerPlanID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9471 (class 0 OID 0)
-- Dependencies: 383
-- Name: dealerPlans_dealerPlanID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."dealerPlans_dealerPlanID_seq" OWNED BY public."dealerPlans"."dealerPlanID";


--


-- TOC entry 384 (class 1259 OID 34578)
-- Name: dealerSubscriptions; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."dealerSubscriptions" (
    "dealerSubscriptionID" bigint NOT NULL,
    "dealerPlanID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    "noOfEmployee" bigint NOT NULL,
    "noOfCompany" bigint NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 385 (class 1259 OID 34592)
-- Name: dealerSubscriptions_dealerSubscriptionID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."dealerSubscriptions_dealerSubscriptionID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9472 (class 0 OID 0)
-- Dependencies: 385
-- Name: dealerSubscriptions_dealerSubscriptionID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."dealerSubscriptions_dealerSubscriptionID_seq" OWNED BY public."dealerSubscriptions"."dealerSubscriptionID";


--


-- TOC entry 386 (class 1259 OID 34593)
-- Name: departments; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.departments (
    "departmentId" integer NOT NULL,
    "departmentName" character varying(255) NOT NULL,
    "companyMasterID" integer NOT NULL,
    status bigint NOT NULL,
    "authorizationStatus" bigint NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 387 (class 1259 OID 34606)
-- Name: departments_departmentId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."departments_departmentId_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9473 (class 0 OID 0)
-- Dependencies: 387
-- Name: departments_departmentId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."departments_departmentId_seq" OWNED BY public.departments."departmentId";


--


-- TOC entry 388 (class 1259 OID 34607)
-- Name: depositcategories; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.depositcategories (
    depositcategoryid integer NOT NULL,
    depositcategoryname character varying(255),
    "companyMasterID" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 389 (class 1259 OID 34619)
-- Name: depositcategories_depositcategoryid_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public.depositcategories_depositcategoryid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9474 (class 0 OID 0)
-- Dependencies: 389
-- Name: depositcategories_depositcategoryid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public.depositcategories_depositcategoryid_seq OWNED BY public.depositcategories.depositcategoryid;


--


-- TOC entry 390 (class 1259 OID 34620)
-- Name: deposits; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.deposits (
    "depositId" integer NOT NULL,
    "depositCategoryID" integer,
    "userMasterID" integer,
    amount double precision,
    description text,
    "dateOfDeposit" date,
    "depositReceiveAs" character varying(255),
    "salaryMonth" integer,
    "refundDate" date,
    "refundRemarks" text,
    "refundMode" character varying(255),
    "companyMasterID" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "ReferenceId" bigint,
    "TableName" character varying(255)
);



--


-- TOC entry 391 (class 1259 OID 34632)
-- Name: deposits_depositId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."deposits_depositId_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9475 (class 0 OID 0)
-- Dependencies: 391
-- Name: deposits_depositId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."deposits_depositId_seq" OWNED BY public.deposits."depositId";


--


-- TOC entry 392 (class 1259 OID 34633)
-- Name: designationWiseDocuments; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."designationWiseDocuments" (
    "designationWiseDocumentID" bigint NOT NULL,
    "isRequired" boolean DEFAULT false NOT NULL,
    "requiredUserType" public."enum_designationWiseDocuments_requiredUserType" DEFAULT '1'::public."enum_designationWiseDocuments_requiredUserType",
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "joiningDocumentMasterID" integer,
    "designationId" integer
);



--


-- TOC entry 393 (class 1259 OID 34646)
-- Name: designationWiseDocuments_designationWiseDocumentID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."designationWiseDocuments_designationWiseDocumentID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9476 (class 0 OID 0)
-- Dependencies: 393
-- Name: designationWiseDocuments_designationWiseDocumentID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."designationWiseDocuments_designationWiseDocumentID_seq" OWNED BY public."designationWiseDocuments"."designationWiseDocumentID";


--


-- TOC entry 394 (class 1259 OID 34647)
-- Name: designations; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.designations (
    "designationId" integer NOT NULL,
    "designationName" character varying(255) NOT NULL,
    "companyMasterID" integer NOT NULL,
    status bigint NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    jobdescription character varying(255)
);



--


-- TOC entry 395 (class 1259 OID 34659)
-- Name: designations_designationId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."designations_designationId_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9477 (class 0 OID 0)
-- Dependencies: 395
-- Name: designations_designationId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."designations_designationId_seq" OWNED BY public.designations."designationId";


--


-- TOC entry 396 (class 1259 OID 34660)
-- Name: discrepancyLetters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."discrepancyLetters" (
    "discrepancyLetterID" integer NOT NULL,
    "discrepancyLetterName" character varying(255) NOT NULL,
    "letterTemplate" text NOT NULL,
    "letterHead" character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "companyMasterID" integer,
    "setReferenceNumber" boolean DEFAULT false NOT NULL,
    prefix character varying(255),
    "refNoFormat" character varying(255),
    "startingSequence" integer,
    "currentSequence" integer
);



--


-- TOC entry 397 (class 1259 OID 34675)
-- Name: discrepancyLetters_discrepancyLetterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."discrepancyLetters_discrepancyLetterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9478 (class 0 OID 0)
-- Dependencies: 397
-- Name: discrepancyLetters_discrepancyLetterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."discrepancyLetters_discrepancyLetterID_seq" OWNED BY public."discrepancyLetters"."discrepancyLetterID";


--


-- TOC entry 398 (class 1259 OID 34676)
-- Name: districtMasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."districtMasters" (
    "districtID" bigint NOT NULL,
    "districtName" character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "stateMasterID" integer
);



--


-- TOC entry 399 (class 1259 OID 34686)
-- Name: districtMasters_districtID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."districtMasters_districtID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9479 (class 0 OID 0)
-- Dependencies: 399
-- Name: districtMasters_districtID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."districtMasters_districtID_seq" OWNED BY public."districtMasters"."districtID";


--


-- TOC entry 400 (class 1259 OID 34687)
-- Name: divisions; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.divisions (
    id integer NOT NULL,
    "divisionName" character varying(255) NOT NULL,
    "companyMasterID" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 401 (class 1259 OID 34699)
-- Name: divisions_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public.divisions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9480 (class 0 OID 0)
-- Dependencies: 401
-- Name: divisions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public.divisions_id_seq OWNED BY public.divisions.id;


--


-- TOC entry 402 (class 1259 OID 34700)
-- Name: documentLists; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."documentLists" (
    "documentListID" integer NOT NULL,
    "documentName" character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 403 (class 1259 OID 34712)
-- Name: documentLists_documentListID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."documentLists_documentListID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9481 (class 0 OID 0)
-- Dependencies: 403
-- Name: documentLists_documentListID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."documentLists_documentListID_seq" OWNED BY public."documentLists"."documentListID";


--


-- TOC entry 404 (class 1259 OID 34713)
-- Name: empLeavePolicies; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."empLeavePolicies" (
    id integer NOT NULL,
    "userMasterID" integer NOT NULL,
    "employeeLeavePolicyID" integer[] NOT NULL,
    "applicableDate" date NOT NULL,
    "endDate" date,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 405 (class 1259 OID 34726)
-- Name: empLeavePolicies_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."empLeavePolicies_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9482 (class 0 OID 0)
-- Dependencies: 405
-- Name: empLeavePolicies_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."empLeavePolicies_id_seq" OWNED BY public."empLeavePolicies".id;


--


-- TOC entry 406 (class 1259 OID 34727)
-- Name: empLetterHeads; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."empLetterHeads" (
    "empLetterId" integer NOT NULL,
    "userMasterID" integer NOT NULL,
    pdf text NOT NULL,
    "letterID" integer NOT NULL,
    "issueDate" timestamp with time zone NOT NULL,
    show boolean,
    status bigint DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 407 (class 1259 OID 34742)
-- Name: empLetterHeads_empLetterId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."empLetterHeads_empLetterId_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9483 (class 0 OID 0)
-- Dependencies: 407
-- Name: empLetterHeads_empLetterId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."empLetterHeads_empLetterId_seq" OWNED BY public."empLetterHeads"."empLetterId";


--


-- TOC entry 408 (class 1259 OID 34743)
-- Name: empNCSLDeductions; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."empNCSLDeductions" (
    id integer NOT NULL,
    category public."enum_empNCSLDeductions_category" NOT NULL,
    amount double precision NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "userMasterID" integer NOT NULL
);



--


-- TOC entry 409 (class 1259 OID 34756)
-- Name: empNCSLDeductions_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."empNCSLDeductions_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9484 (class 0 OID 0)
-- Dependencies: 409
-- Name: empNCSLDeductions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."empNCSLDeductions_id_seq" OWNED BY public."empNCSLDeductions".id;


--


-- TOC entry 410 (class 1259 OID 34757)
-- Name: employeeAccidents; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeAccidents" (
    "AccidentID" integer NOT NULL,
    "userMasterID" integer NOT NULL,
    "NoticeDate" date NOT NULL,
    "AccidentDate" date NOT NULL,
    "AccidentTime" character varying(255) NOT NULL,
    "AccidentLocation" character varying(255) NOT NULL,
    "AccidentCause" character varying(255) NOT NULL,
    "InjuryNature" character varying(255) NOT NULL,
    "WitnessOneName" character varying(255) NOT NULL,
    "WitnessOneAddress" character varying(255) NOT NULL,
    "WitnessOneOccupation" character varying(255) NOT NULL,
    "WitnessSecondName" character varying(255) NOT NULL,
    "WitnessSecondAddress" character varying(255) NOT NULL,
    "WitnessSecondOccupation" character varying(255) NOT NULL,
    "ReturnDate" character varying(255),
    "TotalDays" character varying(255),
    status bigint DEFAULT 1 NOT NULL,
    "createBy" integer NOT NULL,
    "updateBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 411 (class 1259 OID 34781)
-- Name: employeeAccidents_AccidentID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeAccidents_AccidentID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9485 (class 0 OID 0)
-- Dependencies: 411
-- Name: employeeAccidents_AccidentID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeAccidents_AccidentID_seq" OWNED BY public."employeeAccidents"."AccidentID";


--


-- TOC entry 412 (class 1259 OID 34782)
-- Name: employeeAttendanceBonusPolicies; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeAttendanceBonusPolicies" (
    "employeeAttendanceBonusID" integer CONSTRAINT "employeeAttendanceBonusPolic_employeeAttendanceBonusID_not_null" NOT NULL,
    "userMasterID" integer NOT NULL,
    "attendanceBonusPolicyId" integer CONSTRAINT "employeeAttendanceBonusPolicie_attendanceBonusPolicyId_not_null" NOT NULL,
    "startDate" timestamp with time zone NOT NULL,
    "endDate" timestamp with time zone,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "deleteBy" integer,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 413 (class 1259 OID 34796)
-- Name: employeeAttendanceBonusPolicies_employeeAttendanceBonusID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeAttendanceBonusPolicies_employeeAttendanceBonusID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9486 (class 0 OID 0)
-- Dependencies: 413
-- Name: employeeAttendanceBonusPolicies_employeeAttendanceBonusID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeAttendanceBonusPolicies_employeeAttendanceBonusID_seq" OWNED BY public."employeeAttendanceBonusPolicies"."employeeAttendanceBonusID";


--


-- TOC entry 414 (class 1259 OID 34797)
-- Name: employeeAttendancePolicies; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeAttendancePolicies" (
    "employeeAttendancePolicyID" integer NOT NULL,
    "userMasterID" integer NOT NULL,
    "attendancePolicyID" integer NOT NULL,
    "startDate" timestamp with time zone NOT NULL,
    "endDate" timestamp with time zone,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 415 (class 1259 OID 34811)
-- Name: employeeAttendancePolicies_employeeAttendancePolicyID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeAttendancePolicies_employeeAttendancePolicyID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9487 (class 0 OID 0)
-- Dependencies: 415
-- Name: employeeAttendancePolicies_employeeAttendancePolicyID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeAttendancePolicies_employeeAttendancePolicyID_seq" OWNED BY public."employeeAttendancePolicies"."employeeAttendancePolicyID";


--


-- TOC entry 416 (class 1259 OID 34812)
-- Name: employeeBonus; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeBonus" (
    id integer NOT NULL,
    "userMasterID" integer NOT NULL,
    amount integer NOT NULL,
    "bonusYYYYMM" integer NOT NULL,
    "payYYYYMM" integer,
    "referenceId" bigint,
    "payReferenceId" bigint,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "employeePaymentId" bigint,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 417 (class 1259 OID 34825)
-- Name: employeeBonusPolicies; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeBonusPolicies" (
    id integer NOT NULL,
    "applicableYYYYMM" integer NOT NULL,
    "endYYYYMM" integer,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "userMasterID" integer NOT NULL,
    "bonusPolicyId" integer NOT NULL
);



--


-- TOC entry 418 (class 1259 OID 34838)
-- Name: employeeBonusPolicies_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeBonusPolicies_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9488 (class 0 OID 0)
-- Dependencies: 418
-- Name: employeeBonusPolicies_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeBonusPolicies_id_seq" OWNED BY public."employeeBonusPolicies".id;


--


-- TOC entry 419 (class 1259 OID 34839)
-- Name: employeeBonus_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeBonus_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9489 (class 0 OID 0)
-- Dependencies: 419
-- Name: employeeBonus_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeBonus_id_seq" OWNED BY public."employeeBonus".id;


--


-- TOC entry 420 (class 1259 OID 34840)
-- Name: employeeBranches; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeBranches" (
    "employeeBranchID" integer NOT NULL,
    "userMasterID" integer NOT NULL,
    "branchID" integer NOT NULL,
    "applicableDate" date NOT NULL,
    "endDate" date,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 421 (class 1259 OID 34854)
-- Name: employeeBranches_employeeBranchID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeBranches_employeeBranchID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9490 (class 0 OID 0)
-- Dependencies: 421
-- Name: employeeBranches_employeeBranchID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeBranches_employeeBranchID_seq" OWNED BY public."employeeBranches"."employeeBranchID";


--


-- TOC entry 422 (class 1259 OID 34855)
-- Name: employeeDeclarations; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeDeclarations" (
    "employeeDeclarationID" bigint NOT NULL,
    "assessmentYear" character varying(255),
    "declarationAmount" bigint,
    remarks character varying(255),
    attachments text[],
    "acceptRejectRemark" character varying(255),
    "authStatus" integer DEFAULT 0 NOT NULL,
    "createBy" bigint NOT NULL,
    "createByIp" character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "updateBy" bigint,
    "updateByIp" character varying(255),
    "deleteBy" bigint,
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "userMasterID" integer,
    "tdsSubSectionID" bigint
);



--


-- TOC entry 423 (class 1259 OID 34868)
-- Name: employeeDeclarations_employeeDeclarationID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeDeclarations_employeeDeclarationID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9491 (class 0 OID 0)
-- Dependencies: 423
-- Name: employeeDeclarations_employeeDeclarationID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeDeclarations_employeeDeclarationID_seq" OWNED BY public."employeeDeclarations"."employeeDeclarationID";


--


-- TOC entry 424 (class 1259 OID 34869)
-- Name: employeeDepartments; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeDepartments" (
    "employeeDepartmentID" integer NOT NULL,
    "userMasterID" integer NOT NULL,
    "departmentID" integer NOT NULL,
    "applicableDate" date NOT NULL,
    "endDate" date,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 425 (class 1259 OID 34883)
-- Name: employeeDepartments_employeeDepartmentID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeDepartments_employeeDepartmentID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9492 (class 0 OID 0)
-- Dependencies: 425
-- Name: employeeDepartments_employeeDepartmentID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeDepartments_employeeDepartmentID_seq" OWNED BY public."employeeDepartments"."employeeDepartmentID";


--


-- TOC entry 426 (class 1259 OID 34884)
-- Name: employeeDesignations; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeDesignations" (
    "employeeDesignationID" integer NOT NULL,
    "userMasterID" integer NOT NULL,
    "designationID" integer NOT NULL,
    "applicableDate" date NOT NULL,
    "endDate" date,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 427 (class 1259 OID 34898)
-- Name: employeeDesignations_employeeDesignationID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeDesignations_employeeDesignationID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9493 (class 0 OID 0)
-- Dependencies: 427
-- Name: employeeDesignations_employeeDesignationID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeDesignations_employeeDesignationID_seq" OWNED BY public."employeeDesignations"."employeeDesignationID";


--


-- TOC entry 428 (class 1259 OID 34899)
-- Name: employeeDigitalSignatures; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeDigitalSignatures" (
    "employeeDigitalSignatureID" integer NOT NULL,
    signature character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "userMasterID" integer
);



--


-- TOC entry 429 (class 1259 OID 34911)
-- Name: employeeDigitalSignatures_employeeDigitalSignatureID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeDigitalSignatures_employeeDigitalSignatureID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9494 (class 0 OID 0)
-- Dependencies: 429
-- Name: employeeDigitalSignatures_employeeDigitalSignatureID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeDigitalSignatures_employeeDigitalSignatureID_seq" OWNED BY public."employeeDigitalSignatures"."employeeDigitalSignatureID";


--


-- TOC entry 430 (class 1259 OID 34912)
-- Name: employeeDiscrepancyLetters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeDiscrepancyLetters" (
    "employeeDiscrepancyLetterID" integer NOT NULL,
    "discrepancyLetterHTML" text NOT NULL,
    path character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "userMasterID" integer,
    "discrepancyLetterID" integer,
    "referenceNumber" character varying(255)
);



--


-- TOC entry 431 (class 1259 OID 34923)
-- Name: employeeDiscrepancyLetters_employeeDiscrepancyLetterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeDiscrepancyLetters_employeeDiscrepancyLetterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9495 (class 0 OID 0)
-- Dependencies: 431
-- Name: employeeDiscrepancyLetters_employeeDiscrepancyLetterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeDiscrepancyLetters_employeeDiscrepancyLetterID_seq" OWNED BY public."employeeDiscrepancyLetters"."employeeDiscrepancyLetterID";


--


-- TOC entry 432 (class 1259 OID 34924)
-- Name: employeeDivisions; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeDivisions" (
    id integer NOT NULL,
    "startDate" date NOT NULL,
    "endDate" date,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "userMasterID" integer,
    "divisionId" integer
);



--


-- TOC entry 433 (class 1259 OID 34935)
-- Name: employeeDivisions_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeDivisions_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9496 (class 0 OID 0)
-- Dependencies: 433
-- Name: employeeDivisions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeDivisions_id_seq" OWNED BY public."employeeDivisions".id;


--


-- TOC entry 434 (class 1259 OID 34936)
-- Name: employeeEmployeements; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeEmployeements" (
    "employeeEmployeementId" integer NOT NULL,
    "userMasterID" integer NOT NULL,
    employeement character varying(255) NOT NULL,
    "applicableDate" timestamp with time zone NOT NULL,
    "endDate" timestamp with time zone,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 435 (class 1259 OID 34950)
-- Name: employeeEmployeements_employeeEmployeementId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeEmployeements_employeeEmployeementId_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9497 (class 0 OID 0)
-- Dependencies: 435
-- Name: employeeEmployeements_employeeEmployeementId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeEmployeements_employeeEmployeementId_seq" OWNED BY public."employeeEmployeements"."employeeEmployeementId";


--


-- TOC entry 436 (class 1259 OID 34951)
-- Name: employeeFoodAllowancePolicies; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeFoodAllowancePolicies" (
    id integer NOT NULL,
    "startDate" date NOT NULL,
    "endDate" date,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "userMasterID" integer,
    "foodAllowancePolicyId" integer
);



--


-- TOC entry 437 (class 1259 OID 34962)
-- Name: employeeFoodAllowancePolicies_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeFoodAllowancePolicies_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9498 (class 0 OID 0)
-- Dependencies: 437
-- Name: employeeFoodAllowancePolicies_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeFoodAllowancePolicies_id_seq" OWNED BY public."employeeFoodAllowancePolicies".id;


--


-- TOC entry 438 (class 1259 OID 34963)
-- Name: employeeGatepassCheckInOuts; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeGatepassCheckInOuts" (
    id bigint NOT NULL,
    attachment text,
    date date,
    "time" character varying(255),
    address character varying(255) DEFAULT ' '::character varying NOT NULL,
    type public."enum_employeeGatepassCheckInOuts_type",
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "employeeGatepassId" bigint
);



--


-- TOC entry 439 (class 1259 OID 34973)
-- Name: employeeGatepassCheckInOuts_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeGatepassCheckInOuts_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9499 (class 0 OID 0)
-- Dependencies: 439
-- Name: employeeGatepassCheckInOuts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeGatepassCheckInOuts_id_seq" OWNED BY public."employeeGatepassCheckInOuts".id;


--


-- TOC entry 440 (class 1259 OID 34974)
-- Name: employeeGatepasses; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeGatepasses" (
    id bigint NOT NULL,
    description text,
    date date,
    "fromTime" character varying(255),
    "toTime" character varying(255),
    status public."enum_employeeGatepasses_status",
    "purposeFor" public."enum_employeeGatepasses_purposeFor",
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "rejectionRemarks" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "userMasterId" integer,
    "companyMasterId" integer NOT NULL,
    "authorizationStatus" integer NOT NULL
);



--


-- TOC entry 441 (class 1259 OID 34984)
-- Name: employeeGatepasses_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeGatepasses_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9500 (class 0 OID 0)
-- Dependencies: 441
-- Name: employeeGatepasses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeGatepasses_id_seq" OWNED BY public."employeeGatepasses".id;


--


-- TOC entry 442 (class 1259 OID 34985)
-- Name: employeeGoalReviewFeedbacks; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeGoalReviewFeedbacks" (
    id bigint NOT NULL,
    remarks text,
    "targetAchieved" numeric(10,2) DEFAULT 0,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "employeeGoalReviewId" bigint NOT NULL,
    "kpiMasterId" bigint NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer
);



--


-- TOC entry 443 (class 1259 OID 34996)
-- Name: employeeGoalReviewFeedbacks_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeGoalReviewFeedbacks_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9501 (class 0 OID 0)
-- Dependencies: 443
-- Name: employeeGoalReviewFeedbacks_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeGoalReviewFeedbacks_id_seq" OWNED BY public."employeeGoalReviewFeedbacks".id;


--


-- TOC entry 444 (class 1259 OID 34997)
-- Name: employeeGoalReviewers; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeGoalReviewers" (
    id bigint NOT NULL,
    "startDate" integer,
    "noDays" integer,
    "createByIp" character varying(255),
    "updateBy" bigint,
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "employeeGoalId" bigint NOT NULL,
    "reviewerId" integer NOT NULL,
    "createBy" integer,
    "deleteBy" integer
);



--


-- TOC entry 445 (class 1259 OID 35007)
-- Name: employeeGoalReviewers_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeGoalReviewers_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9502 (class 0 OID 0)
-- Dependencies: 445
-- Name: employeeGoalReviewers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeGoalReviewers_id_seq" OWNED BY public."employeeGoalReviewers".id;


--


-- TOC entry 446 (class 1259 OID 35008)
-- Name: employeeGoalReviews; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeGoalReviews" (
    id bigint NOT NULL,
    status character varying(255),
    "isCompleted" boolean DEFAULT false,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "employeeGoalId" bigint NOT NULL,
    "reviewerId" integer NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "startDate" date,
    "endDate" date
);



--


-- TOC entry 447 (class 1259 OID 35019)
-- Name: employeeGoalReviews_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeGoalReviews_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9503 (class 0 OID 0)
-- Dependencies: 447
-- Name: employeeGoalReviews_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeGoalReviews_id_seq" OWNED BY public."employeeGoalReviews".id;


--


-- TOC entry 448 (class 1259 OID 35020)
-- Name: employeeGoalUpdates; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeGoalUpdates" (
    id bigint NOT NULL,
    "targetAchieved" numeric(10,2),
    status public."enum_employeeGoalUpdates_status",
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "employeeGoalId" bigint NOT NULL
);



--


-- TOC entry 449 (class 1259 OID 35029)
-- Name: employeeGoalUpdates_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeGoalUpdates_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9504 (class 0 OID 0)
-- Dependencies: 449
-- Name: employeeGoalUpdates_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeGoalUpdates_id_seq" OWNED BY public."employeeGoalUpdates".id;


--


-- TOC entry 450 (class 1259 OID 35030)
-- Name: employeeGoals; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeGoals" (
    id bigint NOT NULL,
    remarks text,
    "targetGiven" numeric(10,2) DEFAULT 100,
    "targetAchieved" numeric(10,2) DEFAULT 0,
    "evaluationPeriod" public."enum_employeeGoals_evaluationPeriod" NOT NULL,
    status public."enum_employeeGoals_status" DEFAULT 'Open'::public."enum_employeeGoals_status",
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "userMasterId" integer NOT NULL,
    "goalMasterId" bigint NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "reviewPeriod" public."enum_employeeGoals_reviewPeriod" DEFAULT 'Monthly'::public."enum_employeeGoals_reviewPeriod",
    "startDate" date,
    "endDate" date,
    "reviewerRole" public."enum_employeeGoals_reviewerRole" DEFAULT 'Other'::public."enum_employeeGoals_reviewerRole",
    "reviewType" public."enum_employeeGoals_reviewType" DEFAULT 'Any'::public."enum_employeeGoals_reviewType"
);



--


-- TOC entry 451 (class 1259 OID 35047)
-- Name: employeeGoals_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeGoals_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9505 (class 0 OID 0)
-- Dependencies: 451
-- Name: employeeGoals_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeGoals_id_seq" OWNED BY public."employeeGoals".id;


--


-- TOC entry 452 (class 1259 OID 35048)
-- Name: employeeHolidayPolicies; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeHolidayPolicies" (
    "employeeholidayPolicyID" integer NOT NULL,
    "userMasterID" integer NOT NULL,
    "holidayPolicyID" integer NOT NULL,
    "applicableDate" timestamp with time zone NOT NULL,
    "endDate" timestamp with time zone,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 453 (class 1259 OID 35062)
-- Name: employeeHolidayPolicies_employeeholidayPolicyID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeHolidayPolicies_employeeholidayPolicyID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9506 (class 0 OID 0)
-- Dependencies: 453
-- Name: employeeHolidayPolicies_employeeholidayPolicyID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeHolidayPolicies_employeeholidayPolicyID_seq" OWNED BY public."employeeHolidayPolicies"."employeeholidayPolicyID";


--


-- TOC entry 454 (class 1259 OID 35063)
-- Name: employeeJoiningDetails; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeJoiningDetails" (
    "employeeJoiningDetailId" integer NOT NULL,
    "userMasterID" integer NOT NULL,
    "employeeCode" character varying(255),
    "AccountMasterId" bigint,
    dob character varying(255),
    "joiningDate" character varying(255),
    "leavingDate" character varying(255),
    "adharCard" character varying(255),
    "esicNumber" character varying(255),
    "pfNumber" character varying(255),
    "uanNumber" character varying(255),
    pancard character varying(255),
    "bankMasterID" integer,
    "bankIFSC" character varying(255),
    "bankAccountNo" character varying(255),
    "retirementAge" bigint,
    "retirementDate" character varying(255),
    "noticePeriod" bigint,
    "applicableDate" character varying(255),
    "endDate" character varying(255),
    "biometricCode" character varying(255),
    "biometricSerialNo" text,
    "salaryCalculationAct" character varying(255),
    employment character varying(255),
    overtime integer,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    salarytype character varying(255),
    "adharName" character varying(255),
    "adharPhoto" character varying(255),
    "panPhoto" character varying(255),
    "pfjoiningDate" character varying(255),
    "pfbankMasterID" integer,
    "pfbankIFSC" character varying(255),
    "pfbankAccountNo" character varying(255),
    "esicjoiningDate" character varying(255),
    bloodgroup character varying(255),
    nationality character varying(255),
    "esicEndMonth" character varying(255),
    "attendanceFrom" character varying(255),
    "fullMonthPresence" integer DEFAULT 0 NOT NULL,
    "nameAsBank" character varying(255),
    "employeeType" character varying(255) DEFAULT 'national'::character varying,
    "bankBranchID" integer,
    "contractorId" integer,
    "payrollFrequency" public."enum_employeeJoiningDetails_payrollFrequency" DEFAULT 'Monthly'::public."enum_employeeJoiningDetails_payrollFrequency" NOT NULL,
    "adharPhoto1" character varying(255),
    "isMultiPageAadharCard" boolean DEFAULT false
);



--


-- TOC entry 455 (class 1259 OID 35081)
-- Name: employeeJoiningDetailsChanges; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeJoiningDetailsChanges" (
    "employeeJoiningDetailChangesId" integer CONSTRAINT "employeeJoiningDetailsChang_employeeJoiningDetailChang_not_null" NOT NULL,
    "userMasterID" integer NOT NULL,
    "employeeCode" character varying(255),
    "AccountMasterId" bigint,
    dob character varying(255),
    "joiningDate" character varying(255),
    "leavingDate" character varying(255),
    "adharCard" character varying(255),
    "esicNumber" character varying(255),
    "pfNumber" character varying(255),
    "uanNumber" character varying(255),
    pancard character varying(255),
    "bankMasterID" integer,
    "bankIFSC" character varying(255),
    "bankAccountNo" character varying(255),
    "retirementAge" bigint,
    "retirementDate" character varying(255),
    "noticePeriod" bigint,
    "applicableDate" character varying(255),
    "endDate" character varying(255),
    salarytype character varying(255),
    "biometricCode" character varying(255),
    "biometricSerialNo" character varying(255),
    "salaryCalculationAct" character varying(255),
    employment character varying(255),
    overtime integer,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "esicEndMonth" character varying(255),
    "adharName" character varying(255),
    "adharPhoto" character varying(255),
    "panPhoto" character varying(255),
    "pfjoiningDate" character varying(255),
    "pfbankMasterID" integer,
    "pfbankIFSC" character varying(255),
    "pfbankAccountNo" character varying(255),
    "esicjoiningDate" character varying(255),
    bloodgroup character varying(255),
    nationality character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "nameAsBank" character varying(255)
);



--


-- TOC entry 456 (class 1259 OID 35093)
-- Name: employeeJoiningDetailsChanges_employeeJoiningDetailChangesI_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeJoiningDetailsChanges_employeeJoiningDetailChangesI_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9507 (class 0 OID 0)
-- Dependencies: 456
-- Name: employeeJoiningDetailsChanges_employeeJoiningDetailChangesI_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeJoiningDetailsChanges_employeeJoiningDetailChangesI_seq" OWNED BY public."employeeJoiningDetailsChanges"."employeeJoiningDetailChangesId";


--


-- TOC entry 457 (class 1259 OID 35094)
-- Name: employeeJoiningDetails_employeeJoiningDetailId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeJoiningDetails_employeeJoiningDetailId_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9508 (class 0 OID 0)
-- Dependencies: 457
-- Name: employeeJoiningDetails_employeeJoiningDetailId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeJoiningDetails_employeeJoiningDetailId_seq" OWNED BY public."employeeJoiningDetails"."employeeJoiningDetailId";


--


-- TOC entry 458 (class 1259 OID 35095)
-- Name: employeeJoiningRequests; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeJoiningRequests" (
    "employeeJoiningRequestID" integer NOT NULL,
    "mobileNumber" character varying(255) NOT NULL,
    "aadharNumber" character varying(255),
    "panCardNo" character varying(255),
    "dateOfJoining" date,
    photo character varying(255),
    "firstName" character varying(255) NOT NULL,
    "lastName" character varying(255),
    "nameAsAAdhar" character varying(255),
    "presentAddress" character varying(255),
    "permenetAddress" character varying(255),
    dob character varying(255),
    "maratialStatus" character varying(255),
    gender character varying(255),
    "shirtSize" character varying(255),
    "pantSize" character varying(255),
    "shoesSize" character varying(255),
    salary character varying(255),
    "bankAccountNumber" character varying(255),
    "IFSCNumber" character varying(255),
    "ESICNumber" character varying(255),
    "uanNumber" character varying(255),
    "JoiningRequestStatus" public."enum_employeeJoiningRequests_JoiningRequestStatus",
    "rejectionRemarks" character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "presentAddressCityID" integer,
    "permenetAddressCityID" integer,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteBy" integer,
    "deleteByIp" character varying(255),
    "deletedAt" timestamp with time zone,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "companyMasterID" integer,
    "userMasterID" integer,
    "branchMasterID" integer,
    "departmentId" integer,
    "designationId" integer,
    "bankMasterID" integer,
    "aadharCardPhoto" character varying(255),
    "panCardPhoto" character varying(255),
    "drivingLicensePhoto" character varying(255),
    "bankPassbookPhoto" character varying(255),
    "declarationFormPhoto" character varying(255),
    "candidateSignature" character varying(255),
    "middleName" character varying(255),
    remarks character varying(255),
    "aadharCardPhoto1" character varying(255),
    "isMultiPageAadharCard" boolean DEFAULT false
);



--


-- TOC entry 459 (class 1259 OID 35109)
-- Name: employeeJoiningRequests_employeeJoiningRequestID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeJoiningRequests_employeeJoiningRequestID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9509 (class 0 OID 0)
-- Dependencies: 459
-- Name: employeeJoiningRequests_employeeJoiningRequestID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeJoiningRequests_employeeJoiningRequestID_seq" OWNED BY public."employeeJoiningRequests"."employeeJoiningRequestID";


--


-- TOC entry 460 (class 1259 OID 35110)
-- Name: employeeLateEarlyPolicies; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeLateEarlyPolicies" (
    "employeeLateEarlyPolicyID" integer NOT NULL,
    "startDate" date NOT NULL,
    "endDate" date,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "userMasterID" integer,
    "lateEarlyPolicyMasterID" integer
);



--


-- TOC entry 461 (class 1259 OID 35122)
-- Name: employeeLateEarlyPolicies_employeeLateEarlyPolicyID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeLateEarlyPolicies_employeeLateEarlyPolicyID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9510 (class 0 OID 0)
-- Dependencies: 461
-- Name: employeeLateEarlyPolicies_employeeLateEarlyPolicyID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeLateEarlyPolicies_employeeLateEarlyPolicyID_seq" OWNED BY public."employeeLateEarlyPolicies"."employeeLateEarlyPolicyID";


--


-- TOC entry 462 (class 1259 OID 35123)
-- Name: employeeLeavePolicies; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeLeavePolicies" (
    id integer NOT NULL,
    "leavePolicyName" character varying(255) NOT NULL,
    "leaveType" character varying(255) NOT NULL,
    "yearlyLeave" double precision,
    "leaveOperationalYear" character varying(255) NOT NULL,
    "minDaysRequire" integer,
    "earnBaseType" character varying(255),
    "creditPeriod" character varying(255) NOT NULL,
    "creditDate" integer NOT NULL,
    "creditType" character varying(255) NOT NULL,
    "carryForward" character varying(255) NOT NULL,
    "carryForwardLimit" character varying(255),
    "leavesToCarryForward" double precision,
    "leaveLapse" character varying(255),
    "allowFutureApplyDays" integer NOT NULL,
    "allowPastApplyDays" integer NOT NULL,
    "allowMinInMonth" integer NOT NULL,
    "allowMaxInMonth" integer NOT NULL,
    "allowHalfDays" integer NOT NULL,
    "employementType" character varying(255)[] NOT NULL,
    "leaveEncashment" character varying(255) NOT NULL,
    "cappingLeaveEncashment" integer,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "leaveId" integer,
    "companyMasterId" integer,
    min_leave_attachment double precision,
    priority character varying(255)[],
    "monthly_CF_ENC_LPS" boolean DEFAULT false NOT NULL,
    "isMonthly_CF" boolean DEFAULT false NOT NULL,
    "monthly_CF_limit" double precision,
    "isMonthly_ENC" boolean DEFAULT false NOT NULL,
    "monthly_ENC_limit" double precision,
    "isMonthly_LPS" boolean DEFAULT false NOT NULL,
    "monthly_LPS_limit" double precision,
    "quarterly_CF_ENC_LPS" boolean DEFAULT false NOT NULL,
    "isQuarterly_CF" boolean DEFAULT false NOT NULL,
    "quarterly_CF_limit" double precision,
    "isQuarterly_ENC" boolean DEFAULT false NOT NULL,
    "quarterly_ENC_limit" double precision,
    "isQuarterly_LPS" boolean DEFAULT false NOT NULL,
    "quarterly_LPS_limit" double precision,
    "halfYearly_CF_ENC_LPS" boolean DEFAULT false NOT NULL,
    "isHalfYearly_CF" boolean DEFAULT false NOT NULL,
    "halfYearly_CF_limit" double precision,
    "isHalfYearly_ENC" boolean DEFAULT false NOT NULL,
    "halfYearly_ENC_limit" double precision,
    "isHalfYearly_LPS" boolean DEFAULT false NOT NULL,
    "halfYearly_LPS_limit" double precision,
    "yearly_CF_ENC_LPS" boolean DEFAULT false NOT NULL,
    "isYearly_CF" boolean DEFAULT false NOT NULL,
    "yearly_CF_limit" double precision,
    "isYearly_ENC" boolean DEFAULT false NOT NULL,
    "yearly_ENC_limit" double precision,
    "isYearly_LPS" boolean DEFAULT false NOT NULL,
    "yearly_LPS_limit" double precision,
    "fixedAmount_ENC" integer,
    "payheadIds" integer[],
    ratio double precision,
    "allowMaxInQuarter" integer,
    "allowMaxInHalfYear" integer,
    "allowMaxInYear" integer,
    "leaveOnNoticePeriod" character varying(255) DEFAULT '1'::character varying NOT NULL
);



--


-- TOC entry 463 (class 1259 OID 35179)
-- Name: employeeLeavePolicies_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeLeavePolicies_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9511 (class 0 OID 0)
-- Dependencies: 463
-- Name: employeeLeavePolicies_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeLeavePolicies_id_seq" OWNED BY public."employeeLeavePolicies".id;


--


-- TOC entry 464 (class 1259 OID 35180)
-- Name: employeeNdas; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeNdas" (
    "employeeNdaid" integer NOT NULL,
    "Ndacategoryid" integer NOT NULL,
    "Ndaname" character varying(255),
    "userMasterID" integer NOT NULL,
    "companyMasterID" integer NOT NULL,
    description character varying(255),
    givendate timestamp with time zone,
    pdf character varying(255),
    showtoemployee character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 465 (class 1259 OID 35195)
-- Name: employeeNdas_employeeNdaid_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeNdas_employeeNdaid_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9512 (class 0 OID 0)
-- Dependencies: 465
-- Name: employeeNdas_employeeNdaid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeNdas_employeeNdaid_seq" OWNED BY public."employeeNdas"."employeeNdaid";


--


-- TOC entry 466 (class 1259 OID 35196)
-- Name: employeePayments; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeePayments" (
    "employeePaymentId" integer NOT NULL,
    amount integer NOT NULL,
    "paymentDate" date NOT NULL,
    "paymentMode" public."enum_employeePayments_paymentMode",
    "referenceNO" character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 467 (class 1259 OID 35208)
-- Name: employeePayments_employeePaymentId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeePayments_employeePaymentId_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9513 (class 0 OID 0)
-- Dependencies: 467
-- Name: employeePayments_employeePaymentId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeePayments_employeePaymentId_seq" OWNED BY public."employeePayments"."employeePaymentId";


--


-- TOC entry 468 (class 1259 OID 35209)
-- Name: employeePenalties; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeePenalties" (
    "employeePenaltyID" integer NOT NULL,
    "userMasterID" integer NOT NULL,
    "penaltyID" integer NOT NULL,
    "penaltyDate" date NOT NULL,
    "penaltyAmount" numeric,
    description character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "RefrenceId" bigint,
    "TableName" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    attachment character varying(255)
);



--


-- TOC entry 469 (class 1259 OID 35223)
-- Name: employeePenalties_employeePenaltyID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeePenalties_employeePenaltyID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9514 (class 0 OID 0)
-- Dependencies: 469
-- Name: employeePenalties_employeePenaltyID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeePenalties_employeePenaltyID_seq" OWNED BY public."employeePenalties"."employeePenaltyID";


--


-- TOC entry 470 (class 1259 OID 35224)
-- Name: employeePerformanceReviews; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeePerformanceReviews" (
    id bigint NOT NULL,
    notes text,
    "isCompleted" boolean DEFAULT false,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "performanceReviewId" bigint NOT NULL,
    "reviewerId" integer,
    "revieweeId" integer NOT NULL
);



--


-- TOC entry 471 (class 1259 OID 35235)
-- Name: employeePerformanceReviews_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeePerformanceReviews_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9515 (class 0 OID 0)
-- Dependencies: 471
-- Name: employeePerformanceReviews_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeePerformanceReviews_id_seq" OWNED BY public."employeePerformanceReviews".id;


--


-- TOC entry 472 (class 1259 OID 35236)
-- Name: employeeProjects; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeProjects" (
    "employeeProjectID" integer NOT NULL,
    "startDate" date NOT NULL,
    "releaseDate" date,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "userMasterID" integer,
    "projectID" bigint
);



--


-- TOC entry 473 (class 1259 OID 35247)
-- Name: employeeProjects_employeeProjectID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeProjects_employeeProjectID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9516 (class 0 OID 0)
-- Dependencies: 473
-- Name: employeeProjects_employeeProjectID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeProjects_employeeProjectID_seq" OWNED BY public."employeeProjects"."employeeProjectID";


--


-- TOC entry 474 (class 1259 OID 35248)
-- Name: employeeRentedResidences; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeRentedResidences" (
    id bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    "financialYear" text NOT NULL,
    "fromMonth" text NOT NULL,
    "toMonth" text NOT NULL,
    amount integer NOT NULL,
    address character varying(255),
    city character varying(255),
    attachment text,
    "ownerName" character varying(255),
    "ownerAddress" character varying(255),
    "ownerPAN" character varying(255),
    "ownerAttachment" text,
    "acceptRejectRemark" character varying(255),
    "authStatus" integer DEFAULT 0 NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "createByIp" character varying(255),
    "updateBy" bigint,
    "updateByIp" character varying(255),
    "deleteBy" bigint,
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 475 (class 1259 OID 35266)
-- Name: employeeRentedResidences_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeRentedResidences_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9517 (class 0 OID 0)
-- Dependencies: 475
-- Name: employeeRentedResidences_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeRentedResidences_id_seq" OWNED BY public."employeeRentedResidences".id;


--


-- TOC entry 476 (class 1259 OID 35267)
-- Name: employeeRepayments; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeRepayments" (
    id bigint NOT NULL,
    type public."enum_employeeRepayments_type" NOT NULL,
    date date NOT NULL,
    "salaryMonth" character varying(255) NOT NULL,
    amount integer NOT NULL,
    "paymentMode" public."enum_employeeRepayments_paymentMode" NOT NULL,
    "referenceNO" character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "createByIp" character varying(255),
    "updateBy" bigint,
    "updateByIp" character varying(255),
    "deleteBy" bigint,
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "advancePaymentID" bigint,
    "employeePenaltyID" integer
);



--


-- TOC entry 477 (class 1259 OID 35282)
-- Name: employeeRepayments_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeRepayments_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9518 (class 0 OID 0)
-- Dependencies: 477
-- Name: employeeRepayments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeRepayments_id_seq" OWNED BY public."employeeRepayments".id;


--


-- TOC entry 478 (class 1259 OID 35283)
-- Name: employeeReportTos; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeReportTos" (
    "employeeReportToID" integer NOT NULL,
    "userMasterID" integer NOT NULL,
    "reportToID" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 479 (class 1259 OID 35296)
-- Name: employeeReportTos_employeeReportToID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeReportTos_employeeReportToID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9519 (class 0 OID 0)
-- Dependencies: 479
-- Name: employeeReportTos_employeeReportToID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeReportTos_employeeReportToID_seq" OWNED BY public."employeeReportTos"."employeeReportToID";


--


-- TOC entry 480 (class 1259 OID 35297)
-- Name: employeeSalaryPolicies; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeSalaryPolicies" (
    "employeeSalaryPolicyID" integer NOT NULL,
    "userMasterID" integer NOT NULL,
    "salaryPolicyID" integer NOT NULL,
    "startDate" date NOT NULL,
    "endDate" date,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 481 (class 1259 OID 35311)
-- Name: employeeSalaryPolicies_employeeSalaryPolicyID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeSalaryPolicies_employeeSalaryPolicyID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9520 (class 0 OID 0)
-- Dependencies: 481
-- Name: employeeSalaryPolicies_employeeSalaryPolicyID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeSalaryPolicies_employeeSalaryPolicyID_seq" OWNED BY public."employeeSalaryPolicies"."employeeSalaryPolicyID";


--


-- TOC entry 482 (class 1259 OID 35312)
-- Name: employeeShifts; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeShifts" (
    "employeeShiftID" integer NOT NULL,
    "userMasterID" integer NOT NULL,
    "shiftID" integer,
    "startDate" date NOT NULL,
    "endDate" date,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "shiftsID" bigint[]
);



--


-- TOC entry 483 (class 1259 OID 35325)
-- Name: employeeShifts_employeeShiftID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeShifts_employeeShiftID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9521 (class 0 OID 0)
-- Dependencies: 483
-- Name: employeeShifts_employeeShiftID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeShifts_employeeShiftID_seq" OWNED BY public."employeeShifts"."employeeShiftID";


--


-- TOC entry 484 (class 1259 OID 35326)
-- Name: employeeShortLeavePolicies; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeShortLeavePolicies" (
    id integer NOT NULL,
    "userMasterID" integer NOT NULL,
    "shortLeavePolicyID" integer NOT NULL,
    "applicableDate" date NOT NULL,
    "endDate" date,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "deleteBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 485 (class 1259 OID 35339)
-- Name: employeeShortLeavePolicies_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeShortLeavePolicies_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9522 (class 0 OID 0)
-- Dependencies: 485
-- Name: employeeShortLeavePolicies_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeShortLeavePolicies_id_seq" OWNED BY public."employeeShortLeavePolicies".id;


--


-- TOC entry 486 (class 1259 OID 35340)
-- Name: employeeSkillCategories; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeSkillCategories" (
    id integer NOT NULL,
    "userMasterID" integer NOT NULL,
    "skillCategory" public."enum_employeeSkillCategories_skillCategory",
    "applicableYYYYMM" integer NOT NULL,
    "endYYYYMM" integer,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "deleteBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 487 (class 1259 OID 35352)
-- Name: employeeSkillCategories_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeSkillCategories_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9523 (class 0 OID 0)
-- Dependencies: 487
-- Name: employeeSkillCategories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeSkillCategories_id_seq" OWNED BY public."employeeSkillCategories".id;


--


-- TOC entry 488 (class 1259 OID 35353)
-- Name: employeeTaxRegimes; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeTaxRegimes" (
    "employeeTaxRegimeID" integer NOT NULL,
    "userMasterID" integer NOT NULL,
    "financialYear" character varying(255) NOT NULL,
    regime character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteBy" bigint,
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 489 (class 1259 OID 35367)
-- Name: employeeTaxRegimes_employeeTaxRegimeID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeTaxRegimes_employeeTaxRegimeID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9524 (class 0 OID 0)
-- Dependencies: 489
-- Name: employeeTaxRegimes_employeeTaxRegimeID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeTaxRegimes_employeeTaxRegimeID_seq" OWNED BY public."employeeTaxRegimes"."employeeTaxRegimeID";


--


-- TOC entry 490 (class 1259 OID 35368)
-- Name: employeeWeekOffs; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeWeekOffs" (
    "employeeWeekOffID" integer NOT NULL,
    "userMasterID" integer NOT NULL,
    "weekOffPolicyID" integer NOT NULL,
    "applicableDate" date NOT NULL,
    "endDate" date,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 491 (class 1259 OID 35382)
-- Name: employeeWeekOffs_employeeWeekOffID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeWeekOffs_employeeWeekOffID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9525 (class 0 OID 0)
-- Dependencies: 491
-- Name: employeeWeekOffs_employeeWeekOffID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeWeekOffs_employeeWeekOffID_seq" OWNED BY public."employeeWeekOffs"."employeeWeekOffID";


--


-- TOC entry 492 (class 1259 OID 35383)
-- Name: employeeWorkingAreas; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeWorkingAreas" (
    id integer NOT NULL,
    "startDate" date NOT NULL,
    "endDate" date,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "userMasterID" integer,
    "workingAreaId" integer
);



--


-- TOC entry 493 (class 1259 OID 35394)
-- Name: employeeWorkingAreas_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeWorkingAreas_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9526 (class 0 OID 0)
-- Dependencies: 493
-- Name: employeeWorkingAreas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeWorkingAreas_id_seq" OWNED BY public."employeeWorkingAreas".id;


--


-- TOC entry 494 (class 1259 OID 35395)
-- Name: employeeWorkingLocations; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."employeeWorkingLocations" (
    "employeeWorkingLocationID" integer NOT NULL,
    "userMasterID" integer NOT NULL,
    "workingLocationIDs" integer[],
    "startDate" date NOT NULL,
    "endDate" date,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 495 (class 1259 OID 35408)
-- Name: employeeWorkingLocations_employeeWorkingLocationID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeWorkingLocations_employeeWorkingLocationID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9527 (class 0 OID 0)
-- Dependencies: 495
-- Name: employeeWorkingLocations_employeeWorkingLocationID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeWorkingLocations_employeeWorkingLocationID_seq" OWNED BY public."employeeWorkingLocations"."employeeWorkingLocationID";


--


-- TOC entry 496 (class 1259 OID 35409)
-- Name: employeeincentives; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.employeeincentives (
    "employeeincentiveID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    yearmonth integer,
    amount double precision,
    "IncentivetypeID" bigint,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "createByIp" character varying(255),
    "updateBy" bigint,
    "updateByIp" character varying(255),
    incentivetypename character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "ReferenceId" bigint,
    "TableName" character varying(255),
    "incentiveDate" date,
    description character varying(255)
);



--


-- TOC entry 497 (class 1259 OID 35421)
-- Name: employeeincentives_employeeincentiveID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeeincentives_employeeincentiveID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9528 (class 0 OID 0)
-- Dependencies: 497
-- Name: employeeincentives_employeeincentiveID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeeincentives_employeeincentiveID_seq" OWNED BY public.employeeincentives."employeeincentiveID";


--


-- TOC entry 498 (class 1259 OID 35422)
-- Name: employeements; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.employeements (
    "employeementId" integer NOT NULL,
    type character varying(255) NOT NULL,
    "companyMasterID" integer NOT NULL,
    "typePeriod" integer NOT NULL,
    status integer NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 499 (class 1259 OID 35435)
-- Name: employeements_employeementId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."employeements_employeementId_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9529 (class 0 OID 0)
-- Dependencies: 499
-- Name: employeements_employeementId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."employeements_employeementId_seq" OWNED BY public.employeements."employeementId";


--


-- TOC entry 500 (class 1259 OID 35436)
-- Name: erpAcountMasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."erpAcountMasters" (
    "erpAcountMasterID" integer NOT NULL,
    "erpAcountID" character varying(255) NOT NULL,
    "userMasterID" integer NOT NULL,
    "companyMasterID" integer NOT NULL,
    status bigint NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 501 (class 1259 OID 35449)
-- Name: erpAcountMasters_erpAcountMasterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."erpAcountMasters_erpAcountMasterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9530 (class 0 OID 0)
-- Dependencies: 501
-- Name: erpAcountMasters_erpAcountMasterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."erpAcountMasters_erpAcountMasterID_seq" OWNED BY public."erpAcountMasters"."erpAcountMasterID";


--


-- TOC entry 502 (class 1259 OID 35450)
-- Name: erpIntegrations; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."erpIntegrations" (
    "erpIntegrationID" integer NOT NULL,
    "erpName" character varying(255) NOT NULL,
    "baseUrl" character varying(255) NOT NULL,
    "empCodeUrl" character varying(255),
    "apiKey" character varying(255),
    "apiSecret" character varying(255),
    "companyMasterID" integer NOT NULL,
    "advanceExpenceUrl" character varying(255),
    "expenseUrl" character varying(255),
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "expenseHeadUrl" character varying(255),
    "salarySyncUrl" character varying(255)
);



--


-- TOC entry 503 (class 1259 OID 35461)
-- Name: erpIntegrations_erpIntegrationID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."erpIntegrations_erpIntegrationID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9531 (class 0 OID 0)
-- Dependencies: 503
-- Name: erpIntegrations_erpIntegrationID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."erpIntegrations_erpIntegrationID_seq" OWNED BY public."erpIntegrations"."erpIntegrationID";


--


-- TOC entry 504 (class 1259 OID 35462)
-- Name: esicFamilyDetails; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."esicFamilyDetails" (
    "esicFamilyDetailsID" integer NOT NULL,
    "familyMemberName" character varying(255) NOT NULL,
    dob character varying(255),
    relation character varying(255),
    gender character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteBy" integer,
    "deleteByIp" character varying(255),
    "deletedAt" timestamp with time zone,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "employeeJoiningRequestID" integer
);



--


-- TOC entry 505 (class 1259 OID 35474)
-- Name: esicFamilyDetails_esicFamilyDetailsID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."esicFamilyDetails_esicFamilyDetailsID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9532 (class 0 OID 0)
-- Dependencies: 505
-- Name: esicFamilyDetails_esicFamilyDetailsID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."esicFamilyDetails_esicFamilyDetailsID_seq" OWNED BY public."esicFamilyDetails"."esicFamilyDetailsID";


--


-- TOC entry 506 (class 1259 OID 35475)
-- Name: executionStatuses; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."executionStatuses" (
    "executionStatusID" integer NOT NULL,
    "userMasterID" integer NOT NULL,
    "companyMasterID" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 507 (class 1259 OID 35488)
-- Name: executionStatuses_executionStatusID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."executionStatuses_executionStatusID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9533 (class 0 OID 0)
-- Dependencies: 507
-- Name: executionStatuses_executionStatusID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."executionStatuses_executionStatusID_seq" OWNED BY public."executionStatuses"."executionStatusID";


--


-- TOC entry 508 (class 1259 OID 35489)
-- Name: expenseAuthorizationDeletes; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."expenseAuthorizationDeletes" (
    "expenseAuthorizationDeletedataID" bigint CONSTRAINT "expenseAuthorizationDeletes_expenseAuthorizationDelete_not_null" NOT NULL,
    "AuthorizationRequestId" bigint NOT NULL,
    "ReferenceID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    status integer,
    authstatus integer,
    remarks text,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 509 (class 1259 OID 35500)
-- Name: expenseAuthorizationDeletes_expenseAuthorizationDeletedataI_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."expenseAuthorizationDeletes_expenseAuthorizationDeletedataI_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9534 (class 0 OID 0)
-- Dependencies: 509
-- Name: expenseAuthorizationDeletes_expenseAuthorizationDeletedataI_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."expenseAuthorizationDeletes_expenseAuthorizationDeletedataI_seq" OWNED BY public."expenseAuthorizationDeletes"."expenseAuthorizationDeletedataID";


--


-- TOC entry 510 (class 1259 OID 35501)
-- Name: expenseAuthorizations; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."expenseAuthorizations" (
    "AuthorizationRequestId" bigint NOT NULL,
    "ReferenceID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    status integer,
    authstatus integer,
    remarks text,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    viewstatus integer DEFAULT 0 NOT NULL
);



--


-- TOC entry 511 (class 1259 OID 35513)
-- Name: expenseAuthorizations_AuthorizationRequestId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."expenseAuthorizations_AuthorizationRequestId_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9535 (class 0 OID 0)
-- Dependencies: 511
-- Name: expenseAuthorizations_AuthorizationRequestId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."expenseAuthorizations_AuthorizationRequestId_seq" OWNED BY public."expenseAuthorizations"."AuthorizationRequestId";


--


-- TOC entry 512 (class 1259 OID 35514)
-- Name: expenseCategories; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."expenseCategories" (
    "expenseCategoryId" integer NOT NULL,
    "expenseCategory" character varying(255) NOT NULL,
    "companyMasterID" integer NOT NULL,
    status bigint DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 513 (class 1259 OID 35527)
-- Name: expenseCategories_expenseCategoryId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."expenseCategories_expenseCategoryId_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9536 (class 0 OID 0)
-- Dependencies: 513
-- Name: expenseCategories_expenseCategoryId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."expenseCategories_expenseCategoryId_seq" OWNED BY public."expenseCategories"."expenseCategoryId";


--


-- TOC entry 514 (class 1259 OID 35528)
-- Name: expenseHeads; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."expenseHeads" (
    "expenseHeadId" integer NOT NULL,
    "expenseHead" character varying(255) NOT NULL,
    "expenseCategoryId" integer NOT NULL,
    "companyMasterID" integer NOT NULL,
    "accountHeadID" character varying(255),
    status bigint DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 515 (class 1259 OID 35542)
-- Name: expenseHeads_expenseHeadId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."expenseHeads_expenseHeadId_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9537 (class 0 OID 0)
-- Dependencies: 515
-- Name: expenseHeads_expenseHeadId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."expenseHeads_expenseHeadId_seq" OWNED BY public."expenseHeads"."expenseHeadId";


--


-- TOC entry 516 (class 1259 OID 35543)
-- Name: expensePayments; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."expensePayments" (
    "ExpensePaymentID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    amount double precision NOT NULL,
    "paymentDate" timestamp with time zone NOT NULL,
    paymentmode character varying(255),
    "referenceNO" character varying(255),
    "referenceDate" timestamp with time zone,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "createByIp" character varying(255),
    "updateBy" bigint,
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "paymentType" integer DEFAULT 0 NOT NULL,
    "erpNo" character varying(255),
    remarks character varying(255)
);



--


-- TOC entry 517 (class 1259 OID 35559)
-- Name: expensePayments_ExpensePaymentID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."expensePayments_ExpensePaymentID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9538 (class 0 OID 0)
-- Dependencies: 517
-- Name: expensePayments_ExpensePaymentID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."expensePayments_ExpensePaymentID_seq" OWNED BY public."expensePayments"."ExpensePaymentID";


--


-- TOC entry 518 (class 1259 OID 35560)
-- Name: expensePriceRules; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."expensePriceRules" (
    "expensePriceRuleID" integer NOT NULL,
    "expenseHeadId" integer NOT NULL,
    rule character varying(255) NOT NULL,
    "applicableDate" timestamp with time zone NOT NULL,
    "endDate" timestamp with time zone,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 519 (class 1259 OID 35574)
-- Name: expensePriceRules_expensePriceRuleID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."expensePriceRules_expensePriceRuleID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9539 (class 0 OID 0)
-- Dependencies: 519
-- Name: expensePriceRules_expensePriceRuleID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."expensePriceRules_expensePriceRuleID_seq" OWNED BY public."expensePriceRules"."expensePriceRuleID";


--


-- TOC entry 520 (class 1259 OID 35575)
-- Name: experienceLetters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."experienceLetters" (
    "experienceLetterID" integer NOT NULL,
    "experienceLetterName" character varying(255) NOT NULL,
    "letterTemplate" text NOT NULL,
    "letterHead" character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "companyMasterID" integer,
    "setReferenceNumber" boolean DEFAULT false NOT NULL,
    prefix character varying(255),
    "refNoFormat" character varying(255),
    "startingSequence" integer,
    "currentSequence" integer
);



--


-- TOC entry 521 (class 1259 OID 35590)
-- Name: experienceLetters_experienceLetterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."experienceLetters_experienceLetterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9540 (class 0 OID 0)
-- Dependencies: 521
-- Name: experienceLetters_experienceLetterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."experienceLetters_experienceLetterID_seq" OWNED BY public."experienceLetters"."experienceLetterID";


--


-- TOC entry 522 (class 1259 OID 35591)
-- Name: extraDays; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."extraDays" (
    "extraDaysID" bigint NOT NULL,
    "userMasterID" integer NOT NULL,
    date date NOT NULL,
    days double precision NOT NULL,
    "employeeincentiveID" bigint,
    "authorizationStatus" integer DEFAULT 0 NOT NULL,
    remarks character varying(255),
    "cancelRemarks" character varying(255),
    "createBy" bigint,
    "updateBy" bigint,
    "deleteBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "From" character varying(255)
);



--


-- TOC entry 523 (class 1259 OID 35604)
-- Name: extraDaysAuthorizations; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."extraDaysAuthorizations" (
    "extraDaysAuthorizationID" bigint NOT NULL,
    "userMasterID" integer NOT NULL,
    "authStatus" integer DEFAULT 2,
    remarks character varying(255),
    "extraDaysID" bigint NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "deleteBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 524 (class 1259 OID 35615)
-- Name: extraDaysAuthorizations_extraDaysAuthorizationID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."extraDaysAuthorizations_extraDaysAuthorizationID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9541 (class 0 OID 0)
-- Dependencies: 524
-- Name: extraDaysAuthorizations_extraDaysAuthorizationID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."extraDaysAuthorizations_extraDaysAuthorizationID_seq" OWNED BY public."extraDaysAuthorizations"."extraDaysAuthorizationID";


--


-- TOC entry 525 (class 1259 OID 35616)
-- Name: extraDays_extraDaysID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."extraDays_extraDaysID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9542 (class 0 OID 0)
-- Dependencies: 525
-- Name: extraDays_extraDaysID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."extraDays_extraDaysID_seq" OWNED BY public."extraDays"."extraDaysID";


--


-- TOC entry 526 (class 1259 OID 35617)
-- Name: foodAllowancePolicies; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."foodAllowancePolicies" (
    id integer NOT NULL,
    "foodAllowancePolicyName" character varying(255) NOT NULL,
    "companyMasterID" integer NOT NULL,
    "foodAllowanceType" public."enum_foodAllowancePolicies_foodAllowanceType",
    "foodAllowanceOnBasisOfInTime" boolean DEFAULT false NOT NULL,
    "foodAllowanceOnBasisOfOutTime" boolean DEFAULT false NOT NULL,
    "foodAllowanceCompleteHours" boolean DEFAULT false NOT NULL,
    "minimumWorkingMinutes" integer,
    "workingTimeAmount" integer,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "teaAllowanceType" public."enum_foodAllowancePolicies_teaAllowanceType",
    "teaHalfDayAmount" integer,
    "teaFullDayAmount" integer
);



--


-- TOC entry 527 (class 1259 OID 35635)
-- Name: foodAllowancePolicies_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."foodAllowancePolicies_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9543 (class 0 OID 0)
-- Dependencies: 527
-- Name: foodAllowancePolicies_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."foodAllowancePolicies_id_seq" OWNED BY public."foodAllowancePolicies".id;


--


-- TOC entry 528 (class 1259 OID 35636)
-- Name: foodAllowancePolicyDetails; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."foodAllowancePolicyDetails" (
    id integer NOT NULL,
    "foodAllowanceType" character varying(255) NOT NULL,
    "foodAllowanceTime" character varying(255),
    "foodAllowanceAmount" integer NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "foodAllowancePolicyId" integer,
    "shiftID" integer,
    "allowanceType" public."enum_foodAllowancePolicyDetails_allowanceType"
);



--


-- TOC entry 529 (class 1259 OID 35646)
-- Name: foodAllowancePolicyDetails_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."foodAllowancePolicyDetails_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9544 (class 0 OID 0)
-- Dependencies: 529
-- Name: foodAllowancePolicyDetails_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."foodAllowancePolicyDetails_id_seq" OWNED BY public."foodAllowancePolicyDetails".id;


--


-- TOC entry 530 (class 1259 OID 35647)
-- Name: form16children; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.form16children (
    "Form16ChildID" bigint NOT NULL,
    "Form16ID" bigint NOT NULL,
    "GrossAmount" numeric NOT NULL,
    "QualifyingAmount" numeric NOT NULL,
    "StartDate" timestamp with time zone NOT NULL,
    "EndDate" timestamp with time zone,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 531 (class 1259 OID 35662)
-- Name: form16children_Form16ChildID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."form16children_Form16ChildID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9545 (class 0 OID 0)
-- Dependencies: 531
-- Name: form16children_Form16ChildID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."form16children_Form16ChildID_seq" OWNED BY public.form16children."Form16ChildID";


--


-- TOC entry 532 (class 1259 OID 35663)
-- Name: form16s; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.form16s (
    "Form16ID" bigint NOT NULL,
    "SalaryDetails" character varying(255) NOT NULL,
    "Series" character varying(255) NOT NULL,
    "ParentForm16ID" bigint DEFAULT 0 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 533 (class 1259 OID 35678)
-- Name: form16s_Form16ID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."form16s_Form16ID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9546 (class 0 OID 0)
-- Dependencies: 533
-- Name: form16s_Form16ID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."form16s_Form16ID_seq" OWNED BY public.form16s."Form16ID";


--


-- TOC entry 534 (class 1259 OID 35679)
-- Name: formAuthorizationDetails; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."formAuthorizationDetails" (
    "AuthorizationDetailsId" bigint NOT NULL,
    "FormMasterId" bigint NOT NULL,
    "AuthorizedByUserMasterId" integer[] NOT NULL,
    "AuthorizationCriteriaID" bigint NOT NULL,
    "SerialNo" integer[],
    "FromAmount" integer[],
    "ToAmount" integer[],
    "SequenceNo" integer[] NOT NULL,
    "RequiredAuthorizationMessage" integer[],
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "companyMasterID" integer
);



--


-- TOC entry 535 (class 1259 OID 35694)
-- Name: formAuthorizationDetails_AuthorizationDetailsId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."formAuthorizationDetails_AuthorizationDetailsId_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9547 (class 0 OID 0)
-- Dependencies: 535
-- Name: formAuthorizationDetails_AuthorizationDetailsId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."formAuthorizationDetails_AuthorizationDetailsId_seq" OWNED BY public."formAuthorizationDetails"."AuthorizationDetailsId";


--


-- TOC entry 536 (class 1259 OID 35695)
-- Name: formMasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."formMasters" (
    "formMasterID" integer NOT NULL,
    "formName" character varying(255),
    description character varying(255),
    operation character varying(255)[],
    "defaultRight" boolean,
    icon character varying(255),
    path character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "parentFormMasterID" integer,
    "menuName" character varying(255)
);



--


-- TOC entry 537 (class 1259 OID 35706)
-- Name: formMasters_formMasterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."formMasters_formMasterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9548 (class 0 OID 0)
-- Dependencies: 537
-- Name: formMasters_formMasterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."formMasters_formMasterID_seq" OWNED BY public."formMasters"."formMasterID";


--


-- TOC entry 538 (class 1259 OID 35707)
-- Name: gatePassAuthorizations; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."gatePassAuthorizations" (
    "AuthorizationRequestId" bigint NOT NULL,
    "TableName" character varying(255) NOT NULL,
    "ReferenceID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    status integer,
    authstatus integer NOT NULL,
    remarks character varying(255),
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    viewstatus integer DEFAULT 0 NOT NULL,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 539 (class 1259 OID 35721)
-- Name: gatePassAuthorizations_AuthorizationRequestId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."gatePassAuthorizations_AuthorizationRequestId_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9549 (class 0 OID 0)
-- Dependencies: 539
-- Name: gatePassAuthorizations_AuthorizationRequestId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."gatePassAuthorizations_AuthorizationRequestId_seq" OWNED BY public."gatePassAuthorizations"."AuthorizationRequestId";


--


-- TOC entry 540 (class 1259 OID 35722)
-- Name: gatePasses; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."gatePasses" (
    "gatePassid" integer NOT NULL,
    visitorsid integer,
    "companyMasterID" integer,
    "userMasterID" integer,
    date date,
    "inTime" character varying(255),
    "outTime" character varying(255),
    "fromTime" character varying(255),
    "toTime" character varying(255),
    "meetingPlaceID" integer,
    remarks text,
    status integer DEFAULT 1,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    attachment text,
    "checkINattachment" text,
    "checkOUTattachment" text,
    visitortype character varying(255) NOT NULL,
    "vehicleNo" character varying(255),
    noofperson integer,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "personName" character varying(255)[],
    "personNumber" character varying(255)[]
);



--


-- TOC entry 541 (class 1259 OID 35732)
-- Name: gatePasses_gatePassid_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."gatePasses_gatePassid_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9550 (class 0 OID 0)
-- Dependencies: 541
-- Name: gatePasses_gatePassid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."gatePasses_gatePassid_seq" OWNED BY public."gatePasses"."gatePassid";


--


-- TOC entry 542 (class 1259 OID 35733)
-- Name: goalMasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."goalMasters" (
    id bigint NOT NULL,
    title text NOT NULL,
    type public."enum_goalMasters_type" NOT NULL,
    description text,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "companyMasterId" integer NOT NULL,
    "goalSettingId" bigint NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "evaluationPeriod" public."enum_goalMasters_evaluationPeriod" DEFAULT 'Annually'::public."enum_goalMasters_evaluationPeriod" NOT NULL
);



--


-- TOC entry 543 (class 1259 OID 35747)
-- Name: goalMasters_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."goalMasters_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9551 (class 0 OID 0)
-- Dependencies: 543
-- Name: goalMasters_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."goalMasters_id_seq" OWNED BY public."goalMasters".id;


--


-- TOC entry 544 (class 1259 OID 35748)
-- Name: goalSettings; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."goalSettings" (
    id bigint NOT NULL,
    title character varying(30) NOT NULL,
    grade json NOT NULL,
    description text,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "companyMasterId" integer NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer
);



--


-- TOC entry 545 (class 1259 OID 35759)
-- Name: goalSettings_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."goalSettings_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9552 (class 0 OID 0)
-- Dependencies: 545
-- Name: goalSettings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."goalSettings_id_seq" OWNED BY public."goalSettings".id;


--


-- TOC entry 546 (class 1259 OID 35760)
-- Name: gradeSalaryStructures; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."gradeSalaryStructures" (
    "gradeSalaryStructureID" integer NOT NULL,
    "gradeStructureID" integer NOT NULL,
    "salaryFieldID" integer NOT NULL,
    "fieldDefaultPer" double precision,
    "fieldFixAmount" double precision,
    formula character varying(255),
    "formulaID" character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    salaryfieldindex integer,
    salaryfieldmaxrange integer,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "fieldFixAmount1" double precision,
    formula1 character varying(255),
    "formulaPreference" public."enum_gradeSalaryStructures_formulaPreference"
);



--


-- TOC entry 547 (class 1259 OID 35773)
-- Name: gradeSalaryStructures_gradeSalaryStructureID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."gradeSalaryStructures_gradeSalaryStructureID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9553 (class 0 OID 0)
-- Dependencies: 547
-- Name: gradeSalaryStructures_gradeSalaryStructureID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."gradeSalaryStructures_gradeSalaryStructureID_seq" OWNED BY public."gradeSalaryStructures"."gradeSalaryStructureID";


--


-- TOC entry 548 (class 1259 OID 35774)
-- Name: gradeStructures; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."gradeStructures" (
    "gradeStructureID" integer NOT NULL,
    "gradeName" character varying(255) NOT NULL,
    "baseOnCalculation" character varying(255),
    "gradeFrom" integer NOT NULL,
    "gradeTo" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "companyMasterID" integer,
    "isContractorGrade" boolean DEFAULT false NOT NULL,
    "contractorId" bigint,
    "skillCategory" public."enum_gradeStructures_skillCategory",
    "applicableYYYYMM" integer,
    "payrollFrequency" public."enum_gradeStructures_payrollFrequency" DEFAULT 'Monthly'::public."enum_gradeStructures_payrollFrequency" NOT NULL
);



--


-- TOC entry 549 (class 1259 OID 35792)
-- Name: gradeStructures_gradeStructureID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."gradeStructures_gradeStructureID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9554 (class 0 OID 0)
-- Dependencies: 549
-- Name: gradeStructures_gradeStructureID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."gradeStructures_gradeStructureID_seq" OWNED BY public."gradeStructures"."gradeStructureID";


--


-- TOC entry 550 (class 1259 OID 35793)
-- Name: holidayLists; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."holidayLists" (
    "holidayListID" integer NOT NULL,
    "holidayListName" character varying(255)[] NOT NULL,
    "holidayDate" timestamp with time zone[] NOT NULL,
    "holidayPolicyID" integer NOT NULL,
    status bigint DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "optionalHoliday" boolean[]
);



--


-- TOC entry 551 (class 1259 OID 35807)
-- Name: holidayLists_holidayListID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."holidayLists_holidayListID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9555 (class 0 OID 0)
-- Dependencies: 551
-- Name: holidayLists_holidayListID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."holidayLists_holidayListID_seq" OWNED BY public."holidayLists"."holidayListID";


--


-- TOC entry 552 (class 1259 OID 35808)
-- Name: holidayPolicies; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."holidayPolicies" (
    "holidayPolicyID" integer NOT NULL,
    "holidayPolicyName" character varying(255) NOT NULL,
    "holidayYear" character varying(255) NOT NULL,
    "companyMasterID" integer NOT NULL,
    status bigint DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 553 (class 1259 OID 35822)
-- Name: holidayPolicies_holidayPolicyID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."holidayPolicies_holidayPolicyID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9556 (class 0 OID 0)
-- Dependencies: 553
-- Name: holidayPolicies_holidayPolicyID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."holidayPolicies_holidayPolicyID_seq" OWNED BY public."holidayPolicies"."holidayPolicyID";


--


-- TOC entry 554 (class 1259 OID 35823)
-- Name: hrLeaveBalances; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."hrLeaveBalances" (
    "LeaveBalTranId" integer NOT NULL,
    "LeaveTranId" integer NOT NULL,
    "userMasterID" integer NOT NULL,
    "YearMM" integer,
    "LeaveAddNew" double precision,
    "OPBal" double precision,
    "LeaveInCash" double precision,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 555 (class 1259 OID 35834)
-- Name: hrLeaveBalances_LeaveBalTranId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."hrLeaveBalances_LeaveBalTranId_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9557 (class 0 OID 0)
-- Dependencies: 555
-- Name: hrLeaveBalances_LeaveBalTranId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."hrLeaveBalances_LeaveBalTranId_seq" OWNED BY public."hrLeaveBalances"."LeaveBalTranId";


--


-- TOC entry 556 (class 1259 OID 35835)
-- Name: hrLeaveMasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."hrLeaveMasters" (
    "LeaveID" integer NOT NULL,
    "LeaveName" character varying(255) NOT NULL,
    "LeaveDesc" character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "CF_LeaveID" integer
);



--


-- TOC entry 557 (class 1259 OID 35848)
-- Name: hrLeaveMasters_LeaveID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."hrLeaveMasters_LeaveID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9558 (class 0 OID 0)
-- Dependencies: 557
-- Name: hrLeaveMasters_LeaveID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."hrLeaveMasters_LeaveID_seq" OWNED BY public."hrLeaveMasters"."LeaveID";


--


-- TOC entry 558 (class 1259 OID 35849)
-- Name: hrLeaveMonthlyTrans; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."hrLeaveMonthlyTrans" (
    "AttnTranId" integer NOT NULL,
    "userMasterID" integer NOT NULL,
    "LeaveTranId" integer NOT NULL,
    "AttnYearMon" integer NOT NULL,
    "MonDays" integer NOT NULL,
    "MonWorkDays" double precision NOT NULL,
    "AttnVal" double precision NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    verified bigint DEFAULT 0 NOT NULL,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    monthstartdate character varying(255),
    monthenddate character varying(255),
    "payrollFrequency" public."enum_hrLeaveMonthlyTrans_payrollFrequency" DEFAULT 'Monthly'::public."enum_hrLeaveMonthlyTrans_payrollFrequency" NOT NULL,
    "branchId" integer,
    "departmentId" integer,
    "designationId" integer,
    "startDate" date,
    "endDate" date
);



--


-- TOC entry 559 (class 1259 OID 35868)
-- Name: hrLeaveMonthlyTrans_AttnTranId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."hrLeaveMonthlyTrans_AttnTranId_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9559 (class 0 OID 0)
-- Dependencies: 559
-- Name: hrLeaveMonthlyTrans_AttnTranId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."hrLeaveMonthlyTrans_AttnTranId_seq" OWNED BY public."hrLeaveMonthlyTrans"."AttnTranId";


--


-- TOC entry 560 (class 1259 OID 35869)
-- Name: hrLeaveTypes; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."hrLeaveTypes" (
    "LeaveTranId" integer NOT NULL,
    "LeaveID" integer NOT NULL,
    "companyMasterID" integer NOT NULL,
    "SortIndex" integer,
    "Allow_On_H" character varying(255),
    "Leave_Max_Days" integer,
    "Leave_Elegibility_Days" integer,
    "Leave_per_Days" double precision,
    "Leave_CF" character varying(255),
    "Leave_Allow" character varying(255),
    "Eff_Total" integer,
    "Allow_Field_Entry" character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 561 (class 1259 OID 35882)
-- Name: hrLeaveTypes_LeaveTranId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."hrLeaveTypes_LeaveTranId_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9560 (class 0 OID 0)
-- Dependencies: 561
-- Name: hrLeaveTypes_LeaveTranId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."hrLeaveTypes_LeaveTranId_seq" OWNED BY public."hrLeaveTypes"."LeaveTranId";


--


-- TOC entry 562 (class 1259 OID 35883)
-- Name: hrSalaryFieldChildren; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."hrSalaryFieldChildren" (
    "salaryFieldChildID" integer NOT NULL,
    "salaryFieldID" integer NOT NULL,
    "salaryFieldsEffect" integer NOT NULL,
    status bigint DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 563 (class 1259 OID 35896)
-- Name: hrSalaryFieldChildren_salaryFieldChildID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."hrSalaryFieldChildren_salaryFieldChildID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9561 (class 0 OID 0)
-- Dependencies: 563
-- Name: hrSalaryFieldChildren_salaryFieldChildID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."hrSalaryFieldChildren_salaryFieldChildID_seq" OWNED BY public."hrSalaryFieldChildren"."salaryFieldChildID";


--


-- TOC entry 564 (class 1259 OID 35897)
-- Name: hrSalaryFields; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."hrSalaryFields" (
    "salaryFieldID" integer NOT NULL,
    "payheadMasterId" integer,
    "salaryFieldActive" character varying(255),
    "salaryFieldInactiveDate" timestamp with time zone,
    "salaryFieldIndex" integer,
    "salaryFieldSide" character varying(255),
    "salaryFieldAttanChk" integer,
    "salaryFieldMaxAmt" integer,
    "salaryFieldWhen" character varying(255),
    "salaryFieldWhenMonth" character varying(255)[],
    "salaryFieldDefaultPer" numeric,
    "salaryFieldRound" character varying(255),
    "salaryFieldRoundNo" integer,
    "salaryFieldShow" character varying(255),
    "salaryFieldShowInCTC" character varying(255),
    "salaryFieldInCTCEff" integer,
    "salaryFieldFixVariable" character varying(255),
    "salaryFieldMaxRange" integer,
    "salaryFieldSrNo" character varying(255),
    "companyMasterID" integer NOT NULL,
    "Form16ID" integer,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    formula character varying(255),
    "formulaID" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "payheadDisplayName" character varying(255),
    "roundOffType" character varying(255),
    "considerIn" character varying(255),
    "assignSalaryRound" character varying(255),
    "assignSalaryRoundNo" integer,
    "assignSalaryRoundOffType" integer
);



--


-- TOC entry 565 (class 1259 OID 35909)
-- Name: hrSalaryFields_salaryFieldID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."hrSalaryFields_salaryFieldID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9562 (class 0 OID 0)
-- Dependencies: 565
-- Name: hrSalaryFields_salaryFieldID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."hrSalaryFields_salaryFieldID_seq" OWNED BY public."hrSalaryFields"."salaryFieldID";


--


-- TOC entry 566 (class 1259 OID 35910)
-- Name: hrSalaryMasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."hrSalaryMasters" (
    "salaryMasterID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    "gradeSalaryStructureID" bigint NOT NULL,
    "EmployeeSalaryPer" double precision,
    "EmployeeSalaryAmount" double precision,
    "salaryFromYYYYMM" integer,
    status integer DEFAULT 1 NOT NULL,
    ptaxinctc integer DEFAULT 0 NOT NULL,
    stateid integer NOT NULL,
    "AmountIn" integer DEFAULT 0 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "ActualEmployeeSalaryAmount" double precision,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "skillCategory" public."enum_hrSalaryMasters_skillCategory",
    "corporationId" integer,
    "minWagesMasterId" integer
);



--


-- TOC entry 567 (class 1259 OID 35928)
-- Name: hrSalaryMasters_salaryMasterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."hrSalaryMasters_salaryMasterID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9563 (class 0 OID 0)
-- Dependencies: 567
-- Name: hrSalaryMasters_salaryMasterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."hrSalaryMasters_salaryMasterID_seq" OWNED BY public."hrSalaryMasters"."salaryMasterID";


--


-- TOC entry 568 (class 1259 OID 35929)
-- Name: hrSalarySlips; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."hrSalarySlips" (
    "hrSalarySlipID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    "salaryYYYYMM" integer,
    path text,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "salarySlipIssue" integer NOT NULL,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    paid boolean DEFAULT false NOT NULL,
    "paidDate" date,
    "payrollFrequency" public."enum_hrSalarySlips_payrollFrequency" DEFAULT 'Monthly'::public."enum_hrSalarySlips_payrollFrequency" NOT NULL,
    "startDate" date,
    "endDate" date
);



--


-- TOC entry 569 (class 1259 OID 35943)
-- Name: hrSalarySlips_hrSalarySlipID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."hrSalarySlips_hrSalarySlipID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9564 (class 0 OID 0)
-- Dependencies: 569
-- Name: hrSalarySlips_hrSalarySlipID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."hrSalarySlips_hrSalarySlipID_seq" OWNED BY public."hrSalarySlips"."hrSalarySlipID";


--


-- TOC entry 570 (class 1259 OID 35944)
-- Name: hrSalaryTrasactions; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."hrSalaryTrasactions" (
    "userSalaryTranID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    "salaryMasterID" bigint NOT NULL,
    "salaryYYYYMM" integer,
    "EmployeeSalaryPer" double precision,
    "EmployeeSalaryAmount" double precision,
    "SalaryCalcOnDays" double precision,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "calculatedOn" bigint,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "startDate" date,
    "endDate" date,
    "payrollFrequency" public."enum_hrSalaryTrasactions_payrollFrequency" DEFAULT 'Monthly'::public."enum_hrSalaryTrasactions_payrollFrequency" NOT NULL,
    "branchId" integer,
    "departmentId" integer,
    "designationId" integer
);



--


-- TOC entry 571 (class 1259 OID 35959)
-- Name: hrSalaryTrasactions_userSalaryTranID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."hrSalaryTrasactions_userSalaryTranID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9565 (class 0 OID 0)
-- Dependencies: 571
-- Name: hrSalaryTrasactions_userSalaryTranID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."hrSalaryTrasactions_userSalaryTranID_seq" OWNED BY public."hrSalaryTrasactions"."userSalaryTranID";


--


-- TOC entry 572 (class 1259 OID 35960)
-- Name: hrToolKits; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."hrToolKits" (
    "hrTollKitID" integer NOT NULL,
    "DocumentName" character varying(255) NOT NULL,
    "DocumentZip" character varying(255),
    "No_of_file" bigint,
    status bigint DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 573 (class 1259 OID 35972)
-- Name: hrToolKits_hrTollKitID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."hrToolKits_hrTollKitID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9566 (class 0 OID 0)
-- Dependencies: 573
-- Name: hrToolKits_hrTollKitID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."hrToolKits_hrTollKitID_seq" OWNED BY public."hrToolKits"."hrTollKitID";


--


-- TOC entry 574 (class 1259 OID 35973)
-- Name: incentivetypes; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.incentivetypes (
    "IncentivetypeID" bigint NOT NULL,
    "companyMasterID" bigint,
    incentivetypename character varying(255),
    showinsalaryslip character varying(255),
    consider character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "createByIp" character varying(255),
    "updateBy" bigint,
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "pfApplicable" character varying(255),
    "esicApplicable" character varying(255),
    "employeeESICPer" double precision,
    "employerESICPer" double precision,
    "inc_type_displayName" character varying(255)
);



--


-- TOC entry 575 (class 1259 OID 35984)
-- Name: incentivetypes_IncentivetypeID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."incentivetypes_IncentivetypeID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9567 (class 0 OID 0)
-- Dependencies: 575
-- Name: incentivetypes_IncentivetypeID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."incentivetypes_IncentivetypeID_seq" OWNED BY public.incentivetypes."IncentivetypeID";


--


-- TOC entry 576 (class 1259 OID 35985)
-- Name: incomeTaxSlabMasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."incomeTaxSlabMasters" (
    "incomeTaxSlabMasterID" bigint NOT NULL,
    "assessmentYear" character varying(255) NOT NULL,
    gender character varying(255) NOT NULL,
    regime character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "createByIp" character varying(255),
    "updateBy" bigint,
    "updateByIp" character varying(255),
    "deleteBy" integer,
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 577 (class 1259 OID 35999)
-- Name: incomeTaxSlabMasters_incomeTaxSlabMasterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."incomeTaxSlabMasters_incomeTaxSlabMasterID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9568 (class 0 OID 0)
-- Dependencies: 577
-- Name: incomeTaxSlabMasters_incomeTaxSlabMasterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."incomeTaxSlabMasters_incomeTaxSlabMasterID_seq" OWNED BY public."incomeTaxSlabMasters"."incomeTaxSlabMasterID";


--


-- TOC entry 578 (class 1259 OID 36000)
-- Name: incomeTaxSlabs; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."incomeTaxSlabs" (
    "incomeTaxSlabID" bigint NOT NULL,
    "fromAmount" integer NOT NULL,
    "toAmount" integer NOT NULL,
    percentage integer NOT NULL,
    "incomeTaxSlabMasterID" bigint NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "createByIp" character varying(255),
    "updateBy" bigint,
    "updateByIp" character varying(255),
    "deleteBy" bigint,
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 579 (class 1259 OID 36015)
-- Name: incomeTaxSlabs_incomeTaxSlabID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."incomeTaxSlabs_incomeTaxSlabID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9569 (class 0 OID 0)
-- Dependencies: 579
-- Name: incomeTaxSlabs_incomeTaxSlabID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."incomeTaxSlabs_incomeTaxSlabID_seq" OWNED BY public."incomeTaxSlabs"."incomeTaxSlabID";


--


-- TOC entry 580 (class 1259 OID 36016)
-- Name: incrementAuthorizations; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."incrementAuthorizations" (
    "AuthorizationRequestId" bigint NOT NULL,
    "ReferenceID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    status integer,
    authstatus integer,
    remarks text,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 581 (class 1259 OID 36026)
-- Name: incrementAuthorizations_AuthorizationRequestId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."incrementAuthorizations_AuthorizationRequestId_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9570 (class 0 OID 0)
-- Dependencies: 581
-- Name: incrementAuthorizations_AuthorizationRequestId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."incrementAuthorizations_AuthorizationRequestId_seq" OWNED BY public."incrementAuthorizations"."AuthorizationRequestId";


--


-- TOC entry 582 (class 1259 OID 36027)
-- Name: incrementLetters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."incrementLetters" (
    "incrementLetterID" integer NOT NULL,
    "incrementLetterName" character varying(255) NOT NULL,
    "letterTemplate" text NOT NULL,
    "letterHead" character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "companyMasterID" integer,
    "setReferenceNumber" boolean DEFAULT false NOT NULL,
    prefix character varying(255),
    "refNoFormat" character varying(255),
    "startingSequence" integer,
    "currentSequence" integer
);



--


-- TOC entry 583 (class 1259 OID 36042)
-- Name: incrementLetters_incrementLetterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."incrementLetters_incrementLetterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9571 (class 0 OID 0)
-- Dependencies: 583
-- Name: incrementLetters_incrementLetterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."incrementLetters_incrementLetterID_seq" OWNED BY public."incrementLetters"."incrementLetterID";


--


-- TOC entry 584 (class 1259 OID 36043)
-- Name: investmentdetails; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.investmentdetails (
    "InvestmentDetailsID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    "Form16ChildID" bigint NOT NULL,
    "InvestmentName" character varying(255) NOT NULL,
    "InvestmentAmount" numeric NOT NULL,
    "YearMonth" integer NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "Status" integer DEFAULT 1 NOT NULL,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 585 (class 1259 OID 36059)
-- Name: investmentdetails_InvestmentDetailsID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."investmentdetails_InvestmentDetailsID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9572 (class 0 OID 0)
-- Dependencies: 585
-- Name: investmentdetails_InvestmentDetailsID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."investmentdetails_InvestmentDetailsID_seq" OWNED BY public.investmentdetails."InvestmentDetailsID";


--


-- TOC entry 586 (class 1259 OID 36060)
-- Name: jobApplications; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."jobApplications" (
    "jobApplicationID" bigint NOT NULL,
    "firstName" character varying(255),
    "middleName" character varying(255),
    "lastName" character varying(255),
    "userNumber" bigint,
    email character varying(255),
    "jobApplicationStatus" integer DEFAULT 1,
    "interViewType" character varying(255),
    "interViewDate" date,
    "interViewTime" time without time zone,
    "interViewLink" text,
    "acceptRemarks" text,
    "rejectionRemarks" text,
    "resumeAttachment" character varying(255),
    "candidateComment" text,
    "branchMasterID" bigint NOT NULL,
    "interViewBranchMasterID" bigint,
    "preboardingMasterID" integer,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteBy" integer,
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "companyMasterID" integer,
    "departmentId" integer,
    "designationId" integer,
    "jobPostingID" bigint,
    "userNumberCountryMasterID" bigint,
    "employeeType" character varying(255) DEFAULT 'national'::character varying,
    nationality character varying(255)
);



--


-- TOC entry 587 (class 1259 OID 36073)
-- Name: jobApplications_jobApplicationID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."jobApplications_jobApplicationID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9573 (class 0 OID 0)
-- Dependencies: 587
-- Name: jobApplications_jobApplicationID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."jobApplications_jobApplicationID_seq" OWNED BY public."jobApplications"."jobApplicationID";


--


-- TOC entry 588 (class 1259 OID 36074)
-- Name: jobPostings; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."jobPostings" (
    "jobPostingID" bigint NOT NULL,
    "jobTitle" character varying(255) NOT NULL,
    "jobDescription" text,
    "jobLocation" character varying(255),
    requirements text,
    "lastApplicableDate" date,
    "minSalary" bigint,
    "maxSalary" bigint,
    "noOfPosition" bigint,
    "secretKey" character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "companyMasterID" integer,
    "branchMasterID" integer,
    "departmentId" integer,
    "designationId" integer,
    "employmentType" character varying(255),
    "jobRoleClassificationID" integer
);



--


-- TOC entry 589 (class 1259 OID 36086)
-- Name: jobPostings_jobPostingID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."jobPostings_jobPostingID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9574 (class 0 OID 0)
-- Dependencies: 589
-- Name: jobPostings_jobPostingID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."jobPostings_jobPostingID_seq" OWNED BY public."jobPostings"."jobPostingID";


--


-- TOC entry 590 (class 1259 OID 36087)
-- Name: jobRoleClassifications; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."jobRoleClassifications" (
    "jobRoleClassificationID" integer NOT NULL,
    "companyMasterID" integer NOT NULL,
    "jobRoleClassificationName" character varying(255) NOT NULL,
    "jobRoleClassificationDescription" text,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 591 (class 1259 OID 36099)
-- Name: jobRoleClassifications_jobRoleClassificationID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."jobRoleClassifications_jobRoleClassificationID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9575 (class 0 OID 0)
-- Dependencies: 591
-- Name: jobRoleClassifications_jobRoleClassificationID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."jobRoleClassifications_jobRoleClassificationID_seq" OWNED BY public."jobRoleClassifications"."jobRoleClassificationID";


--


-- TOC entry 592 (class 1259 OID 36100)
-- Name: joiningDocumentTypes; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."joiningDocumentTypes" (
    "joiningDocumentMasterID" integer NOT NULL,
    "documentName" character varying(255) NOT NULL,
    description character varying(255) NOT NULL,
    "documentFileType" character varying(255)[] NOT NULL,
    "hasFromDate" boolean DEFAULT false NOT NULL,
    "hasIssueDate" boolean DEFAULT false NOT NULL,
    "hasExpiryDate" boolean DEFAULT false NOT NULL,
    "hasIdentificationNumber" boolean DEFAULT false NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteBy" integer,
    "deleteByIp" character varying(255),
    "deletedAt" timestamp with time zone,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "companyMasterID" integer,
    "setReminderForExpiry" boolean DEFAULT false,
    "reminderBeforeDays" bigint,
    "reminderFrequency" public."enum_joiningDocumentTypes_reminderFrequency"
);



--


-- TOC entry 593 (class 1259 OID 36122)
-- Name: joiningDocumentTypes_joiningDocumentMasterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."joiningDocumentTypes_joiningDocumentMasterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9576 (class 0 OID 0)
-- Dependencies: 593
-- Name: joiningDocumentTypes_joiningDocumentMasterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."joiningDocumentTypes_joiningDocumentMasterID_seq" OWNED BY public."joiningDocumentTypes"."joiningDocumentMasterID";


--


-- TOC entry 594 (class 1259 OID 36123)
-- Name: joiningDocuments; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."joiningDocuments" (
    "joiningDocumentID" integer NOT NULL,
    attachment text[] NOT NULL,
    "fromDate" date,
    "issueDate" date,
    "expiryDate" date,
    "identificationNumber" text,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteBy" integer,
    "deleteByIp" character varying(255),
    "deletedAt" timestamp with time zone,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "userMasterID" integer,
    "joiningDocumentMasterID" integer,
    "designationWiseDocumentID" bigint
);



--


-- TOC entry 595 (class 1259 OID 36134)
-- Name: joiningDocuments_joiningDocumentID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."joiningDocuments_joiningDocumentID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9577 (class 0 OID 0)
-- Dependencies: 595
-- Name: joiningDocuments_joiningDocumentID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."joiningDocuments_joiningDocumentID_seq" OWNED BY public."joiningDocuments"."joiningDocumentID";


--


-- TOC entry 596 (class 1259 OID 36135)
-- Name: joiningLetters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."joiningLetters" (
    "joiningLetterID" integer NOT NULL,
    "joiningLetterName" character varying(255) NOT NULL,
    "letterTemplate" text NOT NULL,
    "letterHead" character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "companyMasterID" integer,
    "setReferenceNumber" boolean DEFAULT false NOT NULL,
    prefix character varying(255),
    "refNoFormat" character varying(255),
    "startingSequence" integer,
    "currentSequence" integer
);



--


-- TOC entry 597 (class 1259 OID 36151)
-- Name: joiningLetters_joiningLetterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."joiningLetters_joiningLetterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9578 (class 0 OID 0)
-- Dependencies: 597
-- Name: joiningLetters_joiningLetterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."joiningLetters_joiningLetterID_seq" OWNED BY public."joiningLetters"."joiningLetterID";


--


-- TOC entry 598 (class 1259 OID 36152)
-- Name: kpiMasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."kpiMasters" (
    id bigint NOT NULL,
    title text NOT NULL,
    description text,
    weightage numeric(10,2) NOT NULL,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "kraMasterId" bigint NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "targetGiven" numeric(10,2) NOT NULL,
    "overAchieve" public."enum_kpiMasters_overAchieve" DEFAULT 'No'::public."enum_kpiMasters_overAchieve" NOT NULL
);



--


-- TOC entry 599 (class 1259 OID 36166)
-- Name: kpiMasters_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."kpiMasters_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9579 (class 0 OID 0)
-- Dependencies: 599
-- Name: kpiMasters_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."kpiMasters_id_seq" OWNED BY public."kpiMasters".id;


--


-- TOC entry 600 (class 1259 OID 36167)
-- Name: kraMasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."kraMasters" (
    id bigint NOT NULL,
    title text NOT NULL,
    description text,
    weightage numeric(10,2) NOT NULL,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deletedByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "goalMasterId" bigint NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer
);



--


-- TOC entry 601 (class 1259 OID 36178)
-- Name: kraMasters_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."kraMasters_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9580 (class 0 OID 0)
-- Dependencies: 601
-- Name: kraMasters_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."kraMasters_id_seq" OWNED BY public."kraMasters".id;


--


-- TOC entry 602 (class 1259 OID 36179)
-- Name: lateEarlyPolicies; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."lateEarlyPolicies" (
    "lateEarlyPolicyMasterID" integer NOT NULL,
    "lateEarlyPolicyName" character varying(255) NOT NULL,
    "lateEarlyPolicyType" character varying(255) NOT NULL,
    latedeductionfrom character varying(255),
    latedeductioncycle character varying(255),
    latedeductioncategory character varying(255),
    latenoof character varying(255),
    latemaxminute character varying(255),
    latedeductiontype character varying(255),
    latevalue character varying(255),
    "graceInTime" integer,
    earlydeductionfrom character varying(255),
    earlydeductioncycle character varying(255),
    earlydeductioncategory character varying(255),
    earlynoof character varying(255),
    earlymaxminute character varying(255),
    earlydeductiontype character varying(255),
    earlyvalue character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "companyMasterID" integer,
    combineddeductionfrom character varying(255),
    combineddeductioncycle character varying(255),
    combineddeductioncategory character varying(255),
    combinednoof character varying(255),
    combinedmaxminute character varying(255),
    combineddeductiontype character varying(255),
    combinedvalue character varying(255),
    "lateRecurring" boolean DEFAULT false NOT NULL,
    "earlyRecurring" boolean DEFAULT false NOT NULL,
    "combinedRecurring" boolean DEFAULT false NOT NULL,
    "deleteBy" bigint,
    "deleteByIp" character varying(255),
    "deletedAt" timestamp with time zone,
    "onWorkingHours" boolean DEFAULT false NOT NULL,
    "combinedSlab1" boolean DEFAULT false NOT NULL,
    combineddeductionfrom1 character varying(255),
    combineddeductiontype1 character varying(255),
    combinedvalue1 character varying(255),
    combinedmaxminute1 character varying(255),
    "combinedSlab2" boolean DEFAULT false NOT NULL,
    combineddeductionfrom2 character varying(255),
    combineddeductiontype2 character varying(255),
    combinedvalue2 character varying(255),
    combinedmaxminute2 character varying(255),
    "lateComeSlab1" boolean DEFAULT false NOT NULL,
    latedeductionfrom1 character varying(255),
    latedeductiontype1 character varying(255),
    latevalue1 character varying(255),
    latemaxminute1 character varying(255),
    "lateComeSlab2" boolean DEFAULT false NOT NULL,
    latedeductionfrom2 character varying(255),
    latedeductiontype2 character varying(255),
    latevalue2 character varying(255),
    latemaxminute2 character varying(255),
    "earlyGoSlab1" boolean DEFAULT false NOT NULL,
    earlydeductionfrom1 character varying(255),
    earlydeductiontype1 character varying(255),
    earlyvalue1 character varying(255),
    earlymaxminute1 character varying(255),
    "earlyGoSlab2" boolean DEFAULT false NOT NULL,
    earlydeductionfrom2 character varying(255),
    earlydeductiontype2 character varying(255),
    earlyvalue2 character varying(255),
    earlymaxminute2 character varying(255),
    "deductFrom" public."enum_lateEarlyPolicies_deductFrom",
    "earlyGraceTime" integer
);



--


-- TOC entry 603 (class 1259 OID 36212)
-- Name: lateEarlyPolicies_lateEarlyPolicyMasterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."lateEarlyPolicies_lateEarlyPolicyMasterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9581 (class 0 OID 0)
-- Dependencies: 603
-- Name: lateEarlyPolicies_lateEarlyPolicyMasterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."lateEarlyPolicies_lateEarlyPolicyMasterID_seq" OWNED BY public."lateEarlyPolicies"."lateEarlyPolicyMasterID";


--


-- TOC entry 604 (class 1259 OID 36213)
-- Name: lcegPenalties; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."lcegPenalties" (
    id bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    "YYYYMM" integer NOT NULL,
    "penaltyType" public."enum_lcegPenalties_penaltyType" NOT NULL,
    "penaltyValue" double precision NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 605 (class 1259 OID 36227)
-- Name: lcegPenalties_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."lcegPenalties_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9582 (class 0 OID 0)
-- Dependencies: 605
-- Name: lcegPenalties_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."lcegPenalties_id_seq" OWNED BY public."lcegPenalties".id;


--


-- TOC entry 606 (class 1259 OID 36228)
-- Name: leadMasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."leadMasters" (
    "leadMasterID" integer NOT NULL,
    "leadCompanyName" character varying(255) NOT NULL,
    "leadCompanyAddress" character varying(255) NOT NULL,
    "contactPersonName" character varying(255),
    "contactPersonMobileNo" character varying(255),
    "contactPersonEmail" character varying(255),
    "registrationStatus" public."enum_leadMasters_registrationStatus",
    status bigint DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "cityMasterID" integer
);



--


-- TOC entry 607 (class 1259 OID 36241)
-- Name: leadMasters_leadMasterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."leadMasters_leadMasterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9583 (class 0 OID 0)
-- Dependencies: 607
-- Name: leadMasters_leadMasterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."leadMasters_leadMasterID_seq" OWNED BY public."leadMasters"."leadMasterID";


--


-- TOC entry 608 (class 1259 OID 36242)
-- Name: leaveAuthorizations; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."leaveAuthorizations" (
    "AuthorizationRequestId" bigint NOT NULL,
    "TableName" character varying(255) NOT NULL,
    "ReferenceID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    status integer,
    authstatus integer,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    viewstatus integer DEFAULT 0 NOT NULL,
    "rejectionRemarks" text
);



--


-- TOC entry 609 (class 1259 OID 36255)
-- Name: leaveAuthorizations_AuthorizationRequestId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."leaveAuthorizations_AuthorizationRequestId_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9584 (class 0 OID 0)
-- Dependencies: 609
-- Name: leaveAuthorizations_AuthorizationRequestId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."leaveAuthorizations_AuthorizationRequestId_seq" OWNED BY public."leaveAuthorizations"."AuthorizationRequestId";


--


-- TOC entry 610 (class 1259 OID 36256)
-- Name: leaveEncashments; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."leaveEncashments" (
    id bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    "LeaveTranId" bigint NOT NULL,
    days double precision NOT NULL,
    "YYYYMM" character varying(255) NOT NULL,
    "referenceId" bigint,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "payrollFrequency" public."enum_leaveEncashments_payrollFrequency" DEFAULT 'Monthly'::public."enum_leaveEncashments_payrollFrequency" NOT NULL,
    "startDate" date,
    "endDate" date
);



--


-- TOC entry 611 (class 1259 OID 36273)
-- Name: leaveEncashments_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."leaveEncashments_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9585 (class 0 OID 0)
-- Dependencies: 611
-- Name: leaveEncashments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."leaveEncashments_id_seq" OWNED BY public."leaveEncashments".id;


--


-- TOC entry 612 (class 1259 OID 36274)
-- Name: letterFields; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."letterFields" (
    "letterFieldsID" integer NOT NULL,
    "letterFieldsname" character varying(255) NOT NULL,
    "letterTypeID" integer NOT NULL,
    status bigint DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 613 (class 1259 OID 36287)
-- Name: letterFields_letterFieldsID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."letterFields_letterFieldsID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9586 (class 0 OID 0)
-- Dependencies: 613
-- Name: letterFields_letterFieldsID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."letterFields_letterFieldsID_seq" OWNED BY public."letterFields"."letterFieldsID";


--


-- TOC entry 614 (class 1259 OID 36288)
-- Name: letterHeadSetups; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."letterHeadSetups" (
    "letterID" integer NOT NULL,
    lettername character varying(255) NOT NULL,
    letterhtml text NOT NULL,
    dynamicwords character varying(255)[] NOT NULL,
    status bigint DEFAULT 1 NOT NULL,
    "companyMasterID" integer NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 615 (class 1259 OID 36303)
-- Name: letterHeadSetups_letterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."letterHeadSetups_letterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9587 (class 0 OID 0)
-- Dependencies: 615
-- Name: letterHeadSetups_letterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."letterHeadSetups_letterID_seq" OWNED BY public."letterHeadSetups"."letterID";


--


-- TOC entry 616 (class 1259 OID 36304)
-- Name: letterTemplateEditors; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."letterTemplateEditors" (
    "letterTemplateID" integer NOT NULL,
    "companyMasterID" integer NOT NULL,
    "letterTypeID" integer NOT NULL,
    letter character varying,
    path character varying(255),
    letterhead character varying,
    status bigint DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 617 (class 1259 OID 36317)
-- Name: letterTemplateEditors_letterTemplateID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."letterTemplateEditors_letterTemplateID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9588 (class 0 OID 0)
-- Dependencies: 617
-- Name: letterTemplateEditors_letterTemplateID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."letterTemplateEditors_letterTemplateID_seq" OWNED BY public."letterTemplateEditors"."letterTemplateID";


--


-- TOC entry 618 (class 1259 OID 36318)
-- Name: letterTemplateTypes; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."letterTemplateTypes" (
    "letterTypeID" integer NOT NULL,
    "letterTypename" character varying(255) NOT NULL,
    status bigint NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 619 (class 1259 OID 36329)
-- Name: letterTemplateTypes_letterTypeID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."letterTemplateTypes_letterTypeID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9589 (class 0 OID 0)
-- Dependencies: 619
-- Name: letterTemplateTypes_letterTypeID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."letterTemplateTypes_letterTypeID_seq" OWNED BY public."letterTemplateTypes"."letterTypeID";


--


-- TOC entry 620 (class 1259 OID 36330)
-- Name: loanAdvances; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."loanAdvances" (
    "LoanAdvanceID" bigint NOT NULL,
    "LoanID" bigint NOT NULL,
    "Amount" double precision NOT NULL,
    "givenDate" date NOT NULL,
    paymentmode character varying(255),
    "refrenceNo" character varying(255),
    "refrenceDate" date,
    remarks character varying(255),
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 621 (class 1259 OID 36342)
-- Name: loanAdvances_LoanAdvanceID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."loanAdvances_LoanAdvanceID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9590 (class 0 OID 0)
-- Dependencies: 621
-- Name: loanAdvances_LoanAdvanceID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."loanAdvances_LoanAdvanceID_seq" OWNED BY public."loanAdvances"."LoanAdvanceID";


--


-- TOC entry 622 (class 1259 OID 36343)
-- Name: loanMasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."loanMasters" (
    "LoanID" integer NOT NULL,
    "companyMasterID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    "LoanAmount" double precision NOT NULL,
    "LoanRemark" character varying(255) NOT NULL,
    "EMIMonths" integer,
    "startMonth" integer,
    "givenDate" date,
    paymentmode character varying(255),
    "referenceNO" character varying(255),
    "referenceDate" date,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    loanstatus integer DEFAULT 0 NOT NULL,
    rejectionremarks character varying(255),
    viewstatus integer DEFAULT 0 NOT NULL,
    interest double precision DEFAULT '0'::double precision NOT NULL
);



--


-- TOC entry 623 (class 1259 OID 36364)
-- Name: loanMasters_LoanID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."loanMasters_LoanID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9591 (class 0 OID 0)
-- Dependencies: 623
-- Name: loanMasters_LoanID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."loanMasters_LoanID_seq" OWNED BY public."loanMasters"."LoanID";


--


-- TOC entry 624 (class 1259 OID 36365)
-- Name: loanTransactions; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."loanTransactions" (
    "LoanTrasactionId" bigint NOT NULL,
    "LoanID" bigint NOT NULL,
    "EMIAmount" double precision NOT NULL,
    "EMIMonth" bigint,
    "RefrenceId" integer,
    "TableName" character varying(255),
    "BalAmount" double precision,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "monthlyPrinciple" integer DEFAULT 0 NOT NULL,
    "monthlyInterest" integer DEFAULT 0 NOT NULL
);



--


-- TOC entry 625 (class 1259 OID 36382)
-- Name: loanTransactions_LoanTrasactionId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."loanTransactions_LoanTrasactionId_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9592 (class 0 OID 0)
-- Dependencies: 625
-- Name: loanTransactions_LoanTrasactionId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."loanTransactions_LoanTrasactionId_seq" OWNED BY public."loanTransactions"."LoanTrasactionId";


--


-- TOC entry 626 (class 1259 OID 36383)
-- Name: mailConfigurations; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."mailConfigurations" (
    "mailConfigurationID" integer NOT NULL,
    host character varying(255),
    port integer,
    email character varying(255),
    password character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "companyMasterID" integer
);



--


-- TOC entry 627 (class 1259 OID 36393)
-- Name: mailConfigurations_mailConfigurationID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."mailConfigurations_mailConfigurationID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9593 (class 0 OID 0)
-- Dependencies: 627
-- Name: mailConfigurations_mailConfigurationID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."mailConfigurations_mailConfigurationID_seq" OWNED BY public."mailConfigurations"."mailConfigurationID";


--


-- TOC entry 628 (class 1259 OID 36394)
-- Name: mailCrons; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."mailCrons" (
    id bigint NOT NULL,
    type public."enum_mailCrons_type",
    "time" time without time zone,
    date date,
    users bigint[],
    metadata json,
    "cronExpression" character varying(255),
    status character varying(255) DEFAULT 'SCHEDULED'::character varying,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 629 (class 1259 OID 36403)
-- Name: mailCrons_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."mailCrons_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9594 (class 0 OID 0)
-- Dependencies: 629
-- Name: mailCrons_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."mailCrons_id_seq" OWNED BY public."mailCrons".id;


--


-- TOC entry 630 (class 1259 OID 36404)
-- Name: mailTemplateEditors; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."mailTemplateEditors" (
    "mailTemplateID" integer NOT NULL,
    "companyMasterID" integer NOT NULL,
    "mailTypeID" integer NOT NULL,
    subject text NOT NULL,
    body text NOT NULL,
    status bigint NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 631 (class 1259 OID 36418)
-- Name: mailTemplateEditors_mailTemplateID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."mailTemplateEditors_mailTemplateID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9595 (class 0 OID 0)
-- Dependencies: 631
-- Name: mailTemplateEditors_mailTemplateID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."mailTemplateEditors_mailTemplateID_seq" OWNED BY public."mailTemplateEditors"."mailTemplateID";


--


-- TOC entry 632 (class 1259 OID 36419)
-- Name: mailTemplateTypes; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."mailTemplateTypes" (
    "mailTypeID" integer NOT NULL,
    "mailTypename" character varying(255) NOT NULL,
    status bigint NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 633 (class 1259 OID 36430)
-- Name: mailTemplateTypes_mailTypeID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."mailTemplateTypes_mailTypeID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9596 (class 0 OID 0)
-- Dependencies: 633
-- Name: mailTemplateTypes_mailTypeID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."mailTemplateTypes_mailTypeID_seq" OWNED BY public."mailTemplateTypes"."mailTypeID";


--


-- TOC entry 634 (class 1259 OID 36431)
-- Name: manualIncomeTaxdeductions; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."manualIncomeTaxdeductions" (
    "manualIncomeTaxdeductionID" bigint NOT NULL,
    "yearMonth" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    amount double precision NOT NULL,
    "createBy" bigint NOT NULL,
    "createByIp" character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "updateBy" bigint,
    "updateByIp" character varying(255),
    "deleteBy" bigint,
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 635 (class 1259 OID 36445)
-- Name: manualIncomeTaxdeductions_manualIncomeTaxdeductionID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."manualIncomeTaxdeductions_manualIncomeTaxdeductionID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9597 (class 0 OID 0)
-- Dependencies: 635
-- Name: manualIncomeTaxdeductions_manualIncomeTaxdeductionID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."manualIncomeTaxdeductions_manualIncomeTaxdeductionID_seq" OWNED BY public."manualIncomeTaxdeductions"."manualIncomeTaxdeductionID";


--


-- TOC entry 636 (class 1259 OID 36446)
-- Name: manualOldAttendances; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."manualOldAttendances" (
    "ManualOldAttendanceID" bigint NOT NULL,
    "AttendanceTransID" bigint NOT NULL,
    "userMasterID" integer NOT NULL,
    "InDatetime" timestamp with time zone,
    "OutDateTime" timestamp with time zone,
    "AttendanceDate" date,
    fulldayhalfday double precision,
    "createBy" bigint NOT NULL,
    "createByIp" character varying(255),
    "Status" integer DEFAULT 1 NOT NULL,
    "updateBy" bigint,
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 637 (class 1259 OID 36459)
-- Name: manualOldAttendances_ManualOldAttendanceID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."manualOldAttendances_ManualOldAttendanceID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9598 (class 0 OID 0)
-- Dependencies: 637
-- Name: manualOldAttendances_ManualOldAttendanceID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."manualOldAttendances_ManualOldAttendanceID_seq" OWNED BY public."manualOldAttendances"."ManualOldAttendanceID";


--


-- TOC entry 638 (class 1259 OID 36460)
-- Name: meetingPlaces; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."meetingPlaces" (
    "meetingPlaceid" integer NOT NULL,
    "meetingPlaceName" character varying(255),
    "companyMasterID" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 639 (class 1259 OID 36472)
-- Name: meetingPlaces_meetingPlaceid_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."meetingPlaces_meetingPlaceid_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9599 (class 0 OID 0)
-- Dependencies: 639
-- Name: meetingPlaces_meetingPlaceid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."meetingPlaces_meetingPlaceid_seq" OWNED BY public."meetingPlaces"."meetingPlaceid";


--


-- TOC entry 640 (class 1259 OID 36473)
-- Name: menuClicks; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."menuClicks" (
    "menuClickId" integer NOT NULL,
    "userMasterID" integer NOT NULL,
    "formMasterID" integer NOT NULL,
    counter bigint DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 641 (class 1259 OID 36485)
-- Name: menuClicks_menuClickId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."menuClicks_menuClickId_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9600 (class 0 OID 0)
-- Dependencies: 641
-- Name: menuClicks_menuClickId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."menuClicks_menuClickId_seq" OWNED BY public."menuClicks"."menuClickId";


--


-- TOC entry 642 (class 1259 OID 36486)
-- Name: minWagesMasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."minWagesMasters" (
    id integer NOT NULL,
    skilled double precision,
    "semiSkilled" double precision,
    "unSkilled" double precision,
    "applicableYYYYMM" integer NOT NULL,
    "stateMasterId" integer NOT NULL,
    "companyMasterId" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 643 (class 1259 OID 36499)
-- Name: minWagesMasters_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."minWagesMasters_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9601 (class 0 OID 0)
-- Dependencies: 643
-- Name: minWagesMasters_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."minWagesMasters_id_seq" OWNED BY public."minWagesMasters".id;


--


-- TOC entry 644 (class 1259 OID 36500)
-- Name: monthlySkillsetsforms; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."monthlySkillsetsforms" (
    "monthlySkillsetsFormID" integer NOT NULL,
    "userMasterID" integer NOT NULL,
    "YYYYMM" integer,
    "fillStatus" integer DEFAULT 0 NOT NULL,
    "questionSkillsets" character varying(255)[],
    "answerSkillsets" character varying(255)[],
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "companyMasterID" bigint,
    "skillsetsFormID" bigint,
    verified integer DEFAULT 0 NOT NULL,
    reportto integer,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    fillby integer,
    "fillDateTime" timestamp with time zone,
    verifiedby integer,
    "verifiedDateTime" timestamp with time zone
);



--


-- TOC entry 645 (class 1259 OID 36515)
-- Name: monthlySkillsetsforms_monthlySkillsetsFormID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."monthlySkillsetsforms_monthlySkillsetsFormID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9602 (class 0 OID 0)
-- Dependencies: 645
-- Name: monthlySkillsetsforms_monthlySkillsetsFormID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."monthlySkillsetsforms_monthlySkillsetsFormID_seq" OWNED BY public."monthlySkillsetsforms"."monthlySkillsetsFormID";


--


-- TOC entry 647 (class 1259 OID 36521)
-- Name: notificationCrons; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."notificationCrons" (
    id bigint NOT NULL,
    type public."enum_notificationCrons_type",
    "time" time without time zone,
    date date,
    users bigint[],
    metadata json,
    "cronExpression" character varying(255),
    status character varying(255) DEFAULT 'SCHEDULED'::character varying,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 648 (class 1259 OID 36530)
-- Name: notificationCrons_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."notificationCrons_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9603 (class 0 OID 0)
-- Dependencies: 648
-- Name: notificationCrons_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."notificationCrons_id_seq" OWNED BY public."notificationCrons".id;


--


-- TOC entry 649 (class 1259 OID 36531)
-- Name: offerLetters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."offerLetters" (
    "offerLetterID" integer NOT NULL,
    "offerLetterName" character varying(255) NOT NULL,
    "letterTemplate" text NOT NULL,
    "letterHead" character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "companyMasterID" integer,
    "setReferenceNumber" boolean DEFAULT false NOT NULL,
    prefix character varying(255),
    "refNoFormat" character varying(255),
    "startingSequence" integer,
    "currentSequence" integer
);



--


-- TOC entry 650 (class 1259 OID 36547)
-- Name: offerLetters_offerLetterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."offerLetters_offerLetterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9604 (class 0 OID 0)
-- Dependencies: 650
-- Name: offerLetters_offerLetterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."offerLetters_offerLetterID_seq" OWNED BY public."offerLetters"."offerLetterID";


--


-- TOC entry 651 (class 1259 OID 36548)
-- Name: officeExpenseAdvances; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."officeExpenseAdvances" (
    "officeExpenseAdvanceID" integer NOT NULL,
    "branchMasterID" integer,
    "siteID" integer,
    "userMasterID" integer NOT NULL,
    amount integer,
    date date,
    "transactionType" character varying(255),
    "paymentMode" character varying(255),
    "referenceNo" character varying(255),
    "referenceDate" date,
    remarks character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "deleteBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 652 (class 1259 OID 36559)
-- Name: officeExpenseAdvances_officeExpenseAdvanceID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."officeExpenseAdvances_officeExpenseAdvanceID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9605 (class 0 OID 0)
-- Dependencies: 652
-- Name: officeExpenseAdvances_officeExpenseAdvanceID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."officeExpenseAdvances_officeExpenseAdvanceID_seq" OWNED BY public."officeExpenseAdvances"."officeExpenseAdvanceID";


--


-- TOC entry 653 (class 1259 OID 36560)
-- Name: officeExpenseAuths; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."officeExpenseAuths" (
    "officeExpenseAuthRequestId" bigint NOT NULL,
    "ReferenceID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    status integer,
    authstatus integer,
    remarks text,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    viewstatus integer DEFAULT 0 NOT NULL,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 654 (class 1259 OID 36572)
-- Name: officeExpenseAuths_officeExpenseAuthRequestId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."officeExpenseAuths_officeExpenseAuthRequestId_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9606 (class 0 OID 0)
-- Dependencies: 654
-- Name: officeExpenseAuths_officeExpenseAuthRequestId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."officeExpenseAuths_officeExpenseAuthRequestId_seq" OWNED BY public."officeExpenseAuths"."officeExpenseAuthRequestId";


--


-- TOC entry 655 (class 1259 OID 36573)
-- Name: officeExpenseCategories; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."officeExpenseCategories" (
    "officeExpenseCategoryID" integer NOT NULL,
    "officeExpenseCategory" character varying(255) NOT NULL,
    "companyMasterID" integer NOT NULL,
    status bigint DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 656 (class 1259 OID 36585)
-- Name: officeExpenseCategories_officeExpenseCategoryID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."officeExpenseCategories_officeExpenseCategoryID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9607 (class 0 OID 0)
-- Dependencies: 656
-- Name: officeExpenseCategories_officeExpenseCategoryID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."officeExpenseCategories_officeExpenseCategoryID_seq" OWNED BY public."officeExpenseCategories"."officeExpenseCategoryID";


--


-- TOC entry 657 (class 1259 OID 36586)
-- Name: officeExpenseHeads; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."officeExpenseHeads" (
    "officeExpenseHeadID" integer NOT NULL,
    "officeExpenseHead" character varying(255) NOT NULL,
    "officeExpenseCategoryID" integer NOT NULL,
    status bigint DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 658 (class 1259 OID 36598)
-- Name: officeExpenseHeads_officeExpenseHeadID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."officeExpenseHeads_officeExpenseHeadID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9608 (class 0 OID 0)
-- Dependencies: 658
-- Name: officeExpenseHeads_officeExpenseHeadID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."officeExpenseHeads_officeExpenseHeadID_seq" OWNED BY public."officeExpenseHeads"."officeExpenseHeadID";


--


-- TOC entry 659 (class 1259 OID 36599)
-- Name: officeExpenseTransactions; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."officeExpenseTransactions" (
    "officeExpenseTransactionID" integer NOT NULL,
    "oldExpenseTransID" integer,
    "officeExpenseID" integer,
    "officeExpenseHeadID" integer,
    "expensePriceRuleID" integer,
    "expenseAmount" double precision,
    "attachFile" text,
    "attachFile2" text,
    "attachFile3" text,
    "attachFile4" text,
    description text,
    version integer,
    "erpJvid" character varying(255),
    "authorizationStatus" bigint,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "payment_Id" integer,
    "syncType" character varying(255),
    "deleteBy" integer,
    "deleteByIp" character varying(255),
    "AuthorizationCriteriaID" bigint,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 660 (class 1259 OID 36609)
-- Name: officeExpenseTransactions_officeExpenseTransactionID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."officeExpenseTransactions_officeExpenseTransactionID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9609 (class 0 OID 0)
-- Dependencies: 660
-- Name: officeExpenseTransactions_officeExpenseTransactionID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."officeExpenseTransactions_officeExpenseTransactionID_seq" OWNED BY public."officeExpenseTransactions"."officeExpenseTransactionID";


--


-- TOC entry 661 (class 1259 OID 36610)
-- Name: officeExpenses; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."officeExpenses" (
    "officeExpenseID" integer NOT NULL,
    "branchMasterID" integer,
    "siteID" integer,
    expense_date date,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "deleteBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 662 (class 1259 OID 36620)
-- Name: officeExpenses_officeExpenseID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."officeExpenses_officeExpenseID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9610 (class 0 OID 0)
-- Dependencies: 662
-- Name: officeExpenses_officeExpenseID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."officeExpenses_officeExpenseID_seq" OWNED BY public."officeExpenses"."officeExpenseID";


--


-- TOC entry 663 (class 1259 OID 36621)
-- Name: operations; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.operations (
    "operationID" integer NOT NULL,
    "operationName" character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 664 (class 1259 OID 36633)
-- Name: operations_operationID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."operations_operationID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9611 (class 0 OID 0)
-- Dependencies: 664
-- Name: operations_operationID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."operations_operationID_seq" OWNED BY public.operations."operationID";


--


-- TOC entry 665 (class 1259 OID 36634)
-- Name: orgAuthorizationTypes; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."orgAuthorizationTypes" (
    "orgAuthorizationTypeID" integer NOT NULL,
    "orgAuthorizationType" character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 666 (class 1259 OID 36645)
-- Name: orgAuthorizationTypes_orgAuthorizationTypeID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."orgAuthorizationTypes_orgAuthorizationTypeID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9612 (class 0 OID 0)
-- Dependencies: 666
-- Name: orgAuthorizationTypes_orgAuthorizationTypeID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."orgAuthorizationTypes_orgAuthorizationTypeID_seq" OWNED BY public."orgAuthorizationTypes"."orgAuthorizationTypeID";


--


-- TOC entry 667 (class 1259 OID 36646)
-- Name: organizationAuthorizations; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."organizationAuthorizations" (
    "organizationAuthorizationID" bigint NOT NULL,
    "orgAuthorizationTypeID" bigint NOT NULL,
    "branchMasterID" bigint,
    "siteID" bigint,
    "AuthorizedByUserMasterId" integer[] NOT NULL,
    "AuthorizationCriteriaID" bigint NOT NULL,
    "SequenceNo" integer[] NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "deleteBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 668 (class 1259 OID 36660)
-- Name: organizationAuthorizations_organizationAuthorizationID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."organizationAuthorizations_organizationAuthorizationID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9613 (class 0 OID 0)
-- Dependencies: 668
-- Name: organizationAuthorizations_organizationAuthorizationID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."organizationAuthorizations_organizationAuthorizationID_seq" OWNED BY public."organizationAuthorizations"."organizationAuthorizationID";


--


-- TOC entry 669 (class 1259 OID 36661)
-- Name: otherPaymentDetails; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."otherPaymentDetails" (
    "otherPaymentDetailsID" integer NOT NULL,
    "companyMasterID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    "salaryFieldID" integer NOT NULL,
    "YearMM" double precision NOT NULL,
    "Amount" character varying(255) NOT NULL,
    "Details" character varying(255) NOT NULL,
    "tablereferenceID" integer,
    "tableName" character varying(255),
    "AuthorizationStatus" integer,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 670 (class 1259 OID 36678)
-- Name: otherPaymentDetails_otherPaymentDetailsID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."otherPaymentDetails_otherPaymentDetailsID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9614 (class 0 OID 0)
-- Dependencies: 670
-- Name: otherPaymentDetails_otherPaymentDetailsID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."otherPaymentDetails_otherPaymentDetailsID_seq" OWNED BY public."otherPaymentDetails"."otherPaymentDetailsID";


--


-- TOC entry 671 (class 1259 OID 36679)
-- Name: outsideNotifications; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."outsideNotifications" (
    id bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    date date NOT NULL,
    "outDatetime" timestamp with time zone NOT NULL,
    "inDatetime" timestamp with time zone,
    minutes double precision,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 672 (class 1259 OID 36690)
-- Name: outsideNotifications_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."outsideNotifications_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9615 (class 0 OID 0)
-- Dependencies: 672
-- Name: outsideNotifications_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."outsideNotifications_id_seq" OWNED BY public."outsideNotifications".id;


--


-- TOC entry 673 (class 1259 OID 36691)
-- Name: overtimeAuthorizations; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."overtimeAuthorizations" (
    "AuthorizationRequestId" bigint NOT NULL,
    "ReferenceID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    status integer,
    authstatus integer,
    remarks text,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    viewstatus integer DEFAULT 0 NOT NULL
);



--


-- TOC entry 674 (class 1259 OID 36703)
-- Name: overtimeAuthorizations_AuthorizationRequestId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."overtimeAuthorizations_AuthorizationRequestId_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9616 (class 0 OID 0)
-- Dependencies: 674
-- Name: overtimeAuthorizations_AuthorizationRequestId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."overtimeAuthorizations_AuthorizationRequestId_seq" OWNED BY public."overtimeAuthorizations"."AuthorizationRequestId";


--


-- TOC entry 675 (class 1259 OID 36704)
-- Name: paySlipGenerators; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."paySlipGenerators" (
    id integer NOT NULL,
    "payrollFrequency" public."enum_paySlipGenerators_payrollFrequency" NOT NULL,
    "actualWorkingHrs" double precision,
    amount double precision NOT NULL,
    "YTD" double precision,
    "yearMonth" integer,
    "startDate" date,
    "endDate" date,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "userMasterID" integer,
    "salaryFieldID" integer
);



--


-- TOC entry 676 (class 1259 OID 36716)
-- Name: paySlipGenerators_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."paySlipGenerators_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9617 (class 0 OID 0)
-- Dependencies: 676
-- Name: paySlipGenerators_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."paySlipGenerators_id_seq" OWNED BY public."paySlipGenerators".id;


--


-- TOC entry 677 (class 1259 OID 36717)
-- Name: paySlips; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."paySlips" (
    id bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    "yearMonth" integer,
    "payrollFrequency" public."enum_paySlips_payrollFrequency" NOT NULL,
    "startDate" date,
    "endDate" date,
    path text,
    "createBy" integer,
    "updateBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 678 (class 1259 OID 36727)
-- Name: paySlips_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."paySlips_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9618 (class 0 OID 0)
-- Dependencies: 678
-- Name: paySlips_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."paySlips_id_seq" OWNED BY public."paySlips".id;


--


-- TOC entry 679 (class 1259 OID 36728)
-- Name: penalties; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.penalties (
    "penaltyID" integer NOT NULL,
    "penaltyName" character varying(255) NOT NULL,
    "penaltyAmount" integer NOT NULL,
    "deductionFromSalary" boolean NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "companyMasterID" integer
);



--


-- TOC entry 680 (class 1259 OID 36742)
-- Name: penalties_penaltyID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."penalties_penaltyID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9619 (class 0 OID 0)
-- Dependencies: 680
-- Name: penalties_penaltyID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."penalties_penaltyID_seq" OWNED BY public.penalties."penaltyID";


--


-- TOC entry 681 (class 1259 OID 36743)
-- Name: performanceReviews; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."performanceReviews" (
    id bigint NOT NULL,
    title character varying(255) NOT NULL,
    status public."enum_performanceReviews_status" DEFAULT 'Initiated'::public."enum_performanceReviews_status",
    description text,
    "startDate" date NOT NULL,
    "endDate" date NOT NULL,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "companyMasterId" integer NOT NULL,
    "reviewFormId" bigint NOT NULL
);



--


-- TOC entry 682 (class 1259 OID 36757)
-- Name: performanceReviews_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."performanceReviews_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9620 (class 0 OID 0)
-- Dependencies: 682
-- Name: performanceReviews_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."performanceReviews_id_seq" OWNED BY public."performanceReviews".id;


--


-- TOC entry 683 (class 1259 OID 36758)
-- Name: pmsPolicies; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."pmsPolicies" (
    id bigint NOT NULL,
    "goalType" public."enum_pmsPolicies_goalType" NOT NULL,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "companyMasterId" integer NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer
);



--


-- TOC entry 684 (class 1259 OID 36768)
-- Name: pmsPolicies_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."pmsPolicies_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9621 (class 0 OID 0)
-- Dependencies: 684
-- Name: pmsPolicies_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."pmsPolicies_id_seq" OWNED BY public."pmsPolicies".id;


--


-- TOC entry 685 (class 1259 OID 36769)
-- Name: pngNationalTaxSlabs; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."pngNationalTaxSlabs" (
    id integer NOT NULL,
    "applicableYYYYMM" integer NOT NULL,
    exceeding integer NOT NULL,
    "notExceeding" integer NOT NULL,
    type public."enum_pngNationalTaxSlabs_type",
    "taxDependant0" character varying(255),
    "taxDependant1" character varying(255),
    "taxDependant2" character varying(255),
    "taxDependant3" character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 686 (class 1259 OID 36782)
-- Name: pngNationalTaxSlabs_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."pngNationalTaxSlabs_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9622 (class 0 OID 0)
-- Dependencies: 686
-- Name: pngNationalTaxSlabs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."pngNationalTaxSlabs_id_seq" OWNED BY public."pngNationalTaxSlabs".id;


--


-- TOC entry 687 (class 1259 OID 36783)
-- Name: policyDocuments; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."policyDocuments" (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    description text,
    document text NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "companyMasterId" integer
);



--


-- TOC entry 688 (class 1259 OID 36793)
-- Name: policyDocuments_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."policyDocuments_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9623 (class 0 OID 0)
-- Dependencies: 688
-- Name: policyDocuments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."policyDocuments_id_seq" OWNED BY public."policyDocuments".id;


--


-- TOC entry 689 (class 1259 OID 36794)
-- Name: preboardingFormCustomizeValues; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."preboardingFormCustomizeValues" (
    "preboardingFormCustomizeValueID" integer CONSTRAINT "preboardingFormCustomizeVal_preboardingFormCustomizeVa_not_null" NOT NULL,
    "preboardingFormCustomizeID" integer CONSTRAINT "preboardingFormCustomizeVal_preboardingFormCustomizeID_not_null" NOT NULL,
    "preboardingID" integer NOT NULL,
    value text,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 690 (class 1259 OID 36804)
-- Name: preboardingFormCustomizeValue_preboardingFormCustomizeValue_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."preboardingFormCustomizeValue_preboardingFormCustomizeValue_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9624 (class 0 OID 0)
-- Dependencies: 690
-- Name: preboardingFormCustomizeValue_preboardingFormCustomizeValue_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."preboardingFormCustomizeValue_preboardingFormCustomizeValue_seq" OWNED BY public."preboardingFormCustomizeValues"."preboardingFormCustomizeValueID";


--


-- TOC entry 691 (class 1259 OID 36805)
-- Name: preboardingFormCustomizes; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."preboardingFormCustomizes" (
    "preboardingFormCustomizeID" integer NOT NULL,
    "fieldLabel" character varying(255),
    "inputType" character varying(255),
    value character varying(255)[],
    mousehovermessage character varying(255),
    "isRequired" boolean,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    sortingindex integer DEFAULT 0 NOT NULL,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "companyMasterID" integer,
    "preboardingMasterID" integer
);



--


-- TOC entry 692 (class 1259 OID 36817)
-- Name: preboardingFormCustomizes_preboardingFormCustomizeID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."preboardingFormCustomizes_preboardingFormCustomizeID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9625 (class 0 OID 0)
-- Dependencies: 692
-- Name: preboardingFormCustomizes_preboardingFormCustomizeID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."preboardingFormCustomizes_preboardingFormCustomizeID_seq" OWNED BY public."preboardingFormCustomizes"."preboardingFormCustomizeID";


--


-- TOC entry 693 (class 1259 OID 36818)
-- Name: preboardingMasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."preboardingMasters" (
    "preboardingMasterID" integer NOT NULL,
    "preboardingMasterName" character varying(255),
    "preboardingMasterDescription" character varying(255),
    "jobDescription" character varying(255),
    status bigint DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "companyMasterID" integer,
    "secretKey" character varying(255)
);



--


-- TOC entry 694 (class 1259 OID 36828)
-- Name: preboardingMasters_preboardingMasterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."preboardingMasters_preboardingMasterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9626 (class 0 OID 0)
-- Dependencies: 694
-- Name: preboardingMasters_preboardingMasterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."preboardingMasters_preboardingMasterID_seq" OWNED BY public."preboardingMasters"."preboardingMasterID";


--


-- TOC entry 695 (class 1259 OID 36829)
-- Name: preboardingRequests; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."preboardingRequests" (
    "preboardingRequestID" integer NOT NULL,
    "userMasterID" integer,
    "preboardingID" integer,
    remarks text,
    requeststatus character varying(255),
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 696 (class 1259 OID 36837)
-- Name: preboardingRequests_preboardingRequestID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."preboardingRequests_preboardingRequestID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9627 (class 0 OID 0)
-- Dependencies: 696
-- Name: preboardingRequests_preboardingRequestID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."preboardingRequests_preboardingRequestID_seq" OWNED BY public."preboardingRequests"."preboardingRequestID";


--


-- TOC entry 697 (class 1259 OID 36838)
-- Name: preboardings; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.preboardings (
    "preboardingID" integer NOT NULL,
    "firstName" character varying(255),
    "middleName" character varying(255),
    "lastName" character varying(255),
    "userNumber" bigint,
    dob date,
    "designationID" integer,
    preboardingstatus character varying(255),
    status bigint DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "companyMasterID" integer,
    "joiningDate" date,
    ctc character varying(255),
    email character varying(255),
    address character varying(255),
    "offerLetter" character varying(255),
    "offerLetterHTML" text,
    "preboardingMasterID" integer,
    "branchMasterID" integer,
    "offerLetterID" integer,
    "userNumberCountryMasterID" bigint,
    "employeeType" character varying(255) DEFAULT 'national'::character varying,
    nationality character varying(255),
    "jobApplicationID" bigint,
    "acceptanceStatus" integer DEFAULT 0 NOT NULL,
    "docUploadStatus" integer DEFAULT 0 NOT NULL
);



--


-- TOC entry 698 (class 1259 OID 36853)
-- Name: preboardings_preboardingID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."preboardings_preboardingID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9628 (class 0 OID 0)
-- Dependencies: 698
-- Name: preboardings_preboardingID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."preboardings_preboardingID_seq" OWNED BY public.preboardings."preboardingID";


--


-- TOC entry 699 (class 1259 OID 36854)
-- Name: prebordingDocuments; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."prebordingDocuments" (
    "prebordingDocID" integer NOT NULL,
    attachment text[] NOT NULL,
    "fromDate" date,
    "issueDate" date,
    "expiryDate" date,
    "identificationNumber" text,
    status integer DEFAULT 1 NOT NULL,
    "isVerify" integer DEFAULT 0 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteBy" integer,
    "deleteByIp" character varying(255),
    "deletedAt" timestamp with time zone,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "preboardingID" integer,
    "joiningDocumentMasterID" integer,
    "designationWiseDocumentID" bigint
);



--


-- TOC entry 700 (class 1259 OID 36867)
-- Name: prebordingDocuments_prebordingDocID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."prebordingDocuments_prebordingDocID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9629 (class 0 OID 0)
-- Dependencies: 700
-- Name: prebordingDocuments_prebordingDocID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."prebordingDocuments_prebordingDocID_seq" OWNED BY public."prebordingDocuments"."prebordingDocID";


--


-- TOC entry 701 (class 1259 OID 36868)
-- Name: previousSalaries; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."previousSalaries" (
    id integer NOT NULL,
    "userMasterID" integer NOT NULL,
    "yearMonth" integer NOT NULL,
    amount integer NOT NULL,
    "payheadMasterId" integer NOT NULL,
    "salaryFieldSrNo" text,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 702 (class 1259 OID 36882)
-- Name: previousSalaries_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."previousSalaries_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9630 (class 0 OID 0)
-- Dependencies: 702
-- Name: previousSalaries_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."previousSalaries_id_seq" OWNED BY public."previousSalaries".id;


--


-- TOC entry 703 (class 1259 OID 36883)
-- Name: probationPolicies; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."probationPolicies" (
    "probationPolicyID" integer NOT NULL,
    "policyName" character varying(255) NOT NULL,
    description character varying(255) NOT NULL,
    "periodDuration" integer NOT NULL,
    "durationType" character varying(255) NOT NULL,
    "extendTime" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "companyMasterID" integer
);



--


-- TOC entry 704 (class 1259 OID 36899)
-- Name: probationPolicies_probationPolicyID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."probationPolicies_probationPolicyID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9631 (class 0 OID 0)
-- Dependencies: 704
-- Name: probationPolicies_probationPolicyID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."probationPolicies_probationPolicyID_seq" OWNED BY public."probationPolicies"."probationPolicyID";


--


-- TOC entry 705 (class 1259 OID 36900)
-- Name: productMasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."productMasters" (
    "productMasterID" integer NOT NULL,
    "productName" character varying(255) NOT NULL,
    "productCode" character varying(255) NOT NULL,
    description character varying(255) NOT NULL,
    "totalUser" integer NOT NULL,
    "totalTracking" integer NOT NULL,
    "productPrice" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "createByIp" character varying(255),
    "updateBy" bigint,
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 706 (class 1259 OID 36917)
-- Name: productMasters_productMasterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."productMasters_productMasterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9632 (class 0 OID 0)
-- Dependencies: 706
-- Name: productMasters_productMasterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."productMasters_productMasterID_seq" OWNED BY public."productMasters"."productMasterID";


--


-- TOC entry 707 (class 1259 OID 36918)
-- Name: productPermissions; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."productPermissions" (
    "productPermissionID" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "formMasterID" integer,
    "productMasterID" integer,
    "operationID" integer
);



--


-- TOC entry 708 (class 1259 OID 36929)
-- Name: productPermissions_productPermissionID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."productPermissions_productPermissionID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9633 (class 0 OID 0)
-- Dependencies: 708
-- Name: productPermissions_productPermissionID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."productPermissions_productPermissionID_seq" OWNED BY public."productPermissions"."productPermissionID";


--


-- TOC entry 709 (class 1259 OID 36930)
-- Name: products; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.products (
    "productID" integer NOT NULL,
    "productName" character varying(255) NOT NULL,
    "productPhoto" character varying(255),
    "companyMasterID" integer NOT NULL,
    status bigint DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 710 (class 1259 OID 36943)
-- Name: products_productID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."products_productID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9634 (class 0 OID 0)
-- Dependencies: 710
-- Name: products_productID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."products_productID_seq" OWNED BY public.products."productID";


--


-- TOC entry 711 (class 1259 OID 36944)
-- Name: professionalTaxSetups; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."professionalTaxSetups" (
    "professionalTaxSetupID" integer NOT NULL,
    "ptStatus" boolean NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "companyMasterID" integer
);



--


-- TOC entry 712 (class 1259 OID 36956)
-- Name: professionalTaxSetups_professionalTaxSetupID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."professionalTaxSetups_professionalTaxSetupID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9635 (class 0 OID 0)
-- Dependencies: 712
-- Name: professionalTaxSetups_professionalTaxSetupID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."professionalTaxSetups_professionalTaxSetupID_seq" OWNED BY public."professionalTaxSetups"."professionalTaxSetupID";


--


-- TOC entry 713 (class 1259 OID 36957)
-- Name: professionalTaxSlabMasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."professionalTaxSlabMasters" (
    "professionalTaxID" integer NOT NULL,
    "fromAmount" integer NOT NULL,
    "toAmount" integer NOT NULL,
    "maleTax" integer NOT NULL,
    "femaleTax" integer,
    month integer,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "stateMasterID" integer,
    "applicableFromYYYYMM" character varying(255),
    "ptCalculation" public."enum_professionalTaxSlabMasters_ptCalculation" DEFAULT 'monthly'::public."enum_professionalTaxSlabMasters_ptCalculation" NOT NULL,
    "corporationId" integer
);



--


-- TOC entry 714 (class 1259 OID 36973)
-- Name: professionalTaxSlabMasters_professionalTaxID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."professionalTaxSlabMasters_professionalTaxID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9636 (class 0 OID 0)
-- Dependencies: 714
-- Name: professionalTaxSlabMasters_professionalTaxID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."professionalTaxSlabMasters_professionalTaxID_seq" OWNED BY public."professionalTaxSlabMasters"."professionalTaxID";


--


-- TOC entry 715 (class 1259 OID 36974)
-- Name: projects; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.projects (
    "projectID" bigint NOT NULL,
    "projectName" text,
    "projectDescription" text,
    "deactiveDate" date,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "companyMasterID" integer,
    display_id character varying(255),
    short_name character varying(255),
    "branchMasterID" bigint,
    "siteID" bigint
);



--


-- TOC entry 716 (class 1259 OID 36984)
-- Name: projects_projectID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."projects_projectID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9637 (class 0 OID 0)
-- Dependencies: 716
-- Name: projects_projectID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."projects_projectID_seq" OWNED BY public.projects."projectID";


--


-- TOC entry 717 (class 1259 OID 36985)
-- Name: quartertaxchallans; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.quartertaxchallans (
    "QuarterTaxChallanID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    "YearMonth" integer NOT NULL,
    "Quarters" character varying(255) NOT NULL,
    "TDSReceipt" character varying(255) NOT NULL,
    "EmpAmtCredited" numeric NOT NULL,
    "EmpAmtTaxDeducted" numeric NOT NULL,
    "EmpTaxDeposited" numeric NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "Status" integer DEFAULT 1 NOT NULL,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 718 (class 1259 OID 37003)
-- Name: quartertaxchallans_QuarterTaxChallanID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."quartertaxchallans_QuarterTaxChallanID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9638 (class 0 OID 0)
-- Dependencies: 718
-- Name: quartertaxchallans_QuarterTaxChallanID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."quartertaxchallans_QuarterTaxChallanID_seq" OWNED BY public.quartertaxchallans."QuarterTaxChallanID";


--


-- TOC entry 719 (class 1259 OID 37004)
-- Name: resigantionReasons; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."resigantionReasons" (
    "resigantionReasonID" bigint NOT NULL,
    reason character varying(255) NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 720 (class 1259 OID 37013)
-- Name: resigantionReasons_resigantionReasonID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."resigantionReasons_resigantionReasonID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9639 (class 0 OID 0)
-- Dependencies: 720
-- Name: resigantionReasons_resigantionReasonID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."resigantionReasons_resigantionReasonID_seq" OWNED BY public."resigantionReasons"."resigantionReasonID";


--


-- TOC entry 721 (class 1259 OID 37014)
-- Name: resignProcesses; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."resignProcesses" (
    "resignProcessID" integer NOT NULL,
    "companyMasterID" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "departmentID" integer NOT NULL
);



--


-- TOC entry 722 (class 1259 OID 37027)
-- Name: resignProcesses_resignProcessID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."resignProcesses_resignProcessID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9640 (class 0 OID 0)
-- Dependencies: 722
-- Name: resignProcesses_resignProcessID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."resignProcesses_resignProcessID_seq" OWNED BY public."resignProcesses"."resignProcessID";


--


-- TOC entry 723 (class 1259 OID 37028)
-- Name: resignTaskAssigns; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."resignTaskAssigns" (
    "resignTaskAssignID" bigint NOT NULL,
    "resignTaskID" bigint NOT NULL,
    "resignationID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    remarks character varying(255),
    status integer,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "isApplicable" character varying(255),
    "isRecovered" character varying(255),
    amount integer DEFAULT 0
);



--


-- TOC entry 724 (class 1259 OID 37040)
-- Name: resignTaskAssigns_resignTaskAssignID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."resignTaskAssigns_resignTaskAssignID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9641 (class 0 OID 0)
-- Dependencies: 724
-- Name: resignTaskAssigns_resignTaskAssignID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."resignTaskAssigns_resignTaskAssignID_seq" OWNED BY public."resignTaskAssigns"."resignTaskAssignID";


--


-- TOC entry 725 (class 1259 OID 37041)
-- Name: resignTasks; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."resignTasks" (
    "resignTaskID" bigint NOT NULL,
    "resignProcessID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    description character varying(255),
    status integer DEFAULT 1,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 726 (class 1259 OID 37052)
-- Name: resignTasks_resignTaskID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."resignTasks_resignTaskID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9642 (class 0 OID 0)
-- Dependencies: 726
-- Name: resignTasks_resignTaskID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."resignTasks_resignTaskID_seq" OWNED BY public."resignTasks"."resignTaskID";


--


-- TOC entry 727 (class 1259 OID 37053)
-- Name: resignationAuthorizations; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."resignationAuthorizations" (
    "AuthorizationRequestId" bigint NOT NULL,
    "ReferenceID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    status integer,
    authstatus integer,
    remarks text,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 728 (class 1259 OID 37063)
-- Name: resignationAuthorizations_AuthorizationRequestId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."resignationAuthorizations_AuthorizationRequestId_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9643 (class 0 OID 0)
-- Dependencies: 728
-- Name: resignationAuthorizations_AuthorizationRequestId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."resignationAuthorizations_AuthorizationRequestId_seq" OWNED BY public."resignationAuthorizations"."AuthorizationRequestId";


--


-- TOC entry 729 (class 1259 OID 37064)
-- Name: resignations; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.resignations (
    "resignationID" integer NOT NULL,
    "userMasterID" integer NOT NULL,
    "appliedDate" date NOT NULL,
    lastworkingdate date NOT NULL,
    "preferredLWDate" date NOT NULL,
    attachment character varying(255),
    noticeperiod integer,
    authorizationstatus integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "relievingDate" date NOT NULL,
    "employeeComment" character varying(255),
    "resigantionReasonID" bigint
);



--


-- TOC entry 730 (class 1259 OID 37081)
-- Name: resignations_resignationID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."resignations_resignationID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9644 (class 0 OID 0)
-- Dependencies: 730
-- Name: resignations_resignationID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."resignations_resignationID_seq" OWNED BY public.resignations."resignationID";


--


-- TOC entry 731 (class 1259 OID 37082)
-- Name: reviewFormAnswers; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."reviewFormAnswers" (
    id bigint NOT NULL,
    text text,
    rating integer,
    grade character varying(255),
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "reviewFormQuestionId" bigint NOT NULL,
    "employeePerformanceReviewId" bigint NOT NULL
);



--


-- TOC entry 732 (class 1259 OID 37092)
-- Name: reviewFormAnswers_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."reviewFormAnswers_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9645 (class 0 OID 0)
-- Dependencies: 732
-- Name: reviewFormAnswers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."reviewFormAnswers_id_seq" OWNED BY public."reviewFormAnswers".id;


--


-- TOC entry 733 (class 1259 OID 37093)
-- Name: reviewFormQuestionCategories; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."reviewFormQuestionCategories" (
    id bigint NOT NULL,
    title character varying(255) NOT NULL,
    description text,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "reviewFormId" bigint NOT NULL
);



--


-- TOC entry 734 (class 1259 OID 37103)
-- Name: reviewFormQuestionCategories_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."reviewFormQuestionCategories_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9646 (class 0 OID 0)
-- Dependencies: 734
-- Name: reviewFormQuestionCategories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."reviewFormQuestionCategories_id_seq" OWNED BY public."reviewFormQuestionCategories".id;


--


-- TOC entry 735 (class 1259 OID 37104)
-- Name: reviewFormQuestions; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."reviewFormQuestions" (
    id bigint NOT NULL,
    question text NOT NULL,
    "responseType" public."enum_reviewFormQuestions_responseType" NOT NULL,
    description text,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "reviewFormQuestionCategoryId" bigint NOT NULL
);



--


-- TOC entry 736 (class 1259 OID 37115)
-- Name: reviewFormQuestions_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."reviewFormQuestions_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9647 (class 0 OID 0)
-- Dependencies: 736
-- Name: reviewFormQuestions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."reviewFormQuestions_id_seq" OWNED BY public."reviewFormQuestions".id;


--


-- TOC entry 737 (class 1259 OID 37116)
-- Name: reviewForms; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."reviewForms" (
    id bigint NOT NULL,
    title character varying(255) NOT NULL,
    description text,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "companyMasterId" integer NOT NULL
);



--


-- TOC entry 738 (class 1259 OID 37126)
-- Name: reviewForms_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."reviewForms_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9648 (class 0 OID 0)
-- Dependencies: 738
-- Name: reviewForms_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."reviewForms_id_seq" OWNED BY public."reviewForms".id;


--


-- TOC entry 739 (class 1259 OID 37127)
-- Name: roleMasterBranchWises; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."roleMasterBranchWises" (
    "roleMasterBranchWiseID" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "roleMasterID" integer,
    "branchMasterID" integer
);



--


-- TOC entry 740 (class 1259 OID 37138)
-- Name: roleMasterBranchWises_roleMasterBranchWiseID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."roleMasterBranchWises_roleMasterBranchWiseID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9649 (class 0 OID 0)
-- Dependencies: 740
-- Name: roleMasterBranchWises_roleMasterBranchWiseID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."roleMasterBranchWises_roleMasterBranchWiseID_seq" OWNED BY public."roleMasterBranchWises"."roleMasterBranchWiseID";


--


-- TOC entry 741 (class 1259 OID 37139)
-- Name: roleMasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."roleMasters" (
    "roleMasterID" integer NOT NULL,
    "roleName" character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "companyMasterID" integer,
    "roleType" character varying,
    "companyAccessType" character varying,
    "deleteBy" integer,
    "deleteByIp" character varying(255),
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 742 (class 1259 OID 37151)
-- Name: roleMasters_roleMasterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."roleMasters_roleMasterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9650 (class 0 OID 0)
-- Dependencies: 742
-- Name: roleMasters_roleMasterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."roleMasters_roleMasterID_seq" OWNED BY public."roleMasters"."roleMasterID";


--


-- TOC entry 743 (class 1259 OID 37152)
-- Name: rolePermissions; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."rolePermissions" (
    "rolePermissionID" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "formMasterID" integer,
    "roleMasterID" integer,
    "operationID" integer,
    "deleteBy" integer,
    "deleteByIp" character varying(255),
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 744 (class 1259 OID 37163)
-- Name: rolePermissions_rolePermissionID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."rolePermissions_rolePermissionID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9651 (class 0 OID 0)
-- Dependencies: 744
-- Name: rolePermissions_rolePermissionID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."rolePermissions_rolePermissionID_seq" OWNED BY public."rolePermissions"."rolePermissionID";


--


-- TOC entry 745 (class 1259 OID 37164)
-- Name: salaryIncrementChildren; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."salaryIncrementChildren" (
    "salaryIncrementChildID" integer NOT NULL,
    "salaryIncrementID" integer NOT NULL,
    "gradeSalaryStructureID" integer NOT NULL,
    "salaryIncrementPercentage" integer,
    "salaryIncrementAmount" integer,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 746 (class 1259 OID 37177)
-- Name: salaryIncrementChildren_salaryIncrementChildID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."salaryIncrementChildren_salaryIncrementChildID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9652 (class 0 OID 0)
-- Dependencies: 746
-- Name: salaryIncrementChildren_salaryIncrementChildID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."salaryIncrementChildren_salaryIncrementChildID_seq" OWNED BY public."salaryIncrementChildren"."salaryIncrementChildID";


--


-- TOC entry 747 (class 1259 OID 37178)
-- Name: salaryIncrements; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."salaryIncrements" (
    "salaryIncrementID" integer NOT NULL,
    "userMasterID" integer NOT NULL,
    "incrementGrossPercentage" integer NOT NULL,
    "incrementGrossAmount" integer NOT NULL,
    "incrementStartYearMonth" integer NOT NULL,
    "authorizationStatus" bigint NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 748 (class 1259 OID 37194)
-- Name: salaryIncrements_salaryIncrementID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."salaryIncrements_salaryIncrementID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9653 (class 0 OID 0)
-- Dependencies: 748
-- Name: salaryIncrements_salaryIncrementID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."salaryIncrements_salaryIncrementID_seq" OWNED BY public."salaryIncrements"."salaryIncrementID";


--


-- TOC entry 749 (class 1259 OID 37195)
-- Name: salaryPolicies; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."salaryPolicies" (
    "salaryPolicyID" integer NOT NULL,
    "salaryPolicyName" character varying(255),
    "salaryCycleDate" integer,
    "salaryCalculationDays" integer,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "salarycalculationBasedon" character varying(255),
    "monthlyFixhours" double precision,
    "dailyFixhours" double precision,
    "holidayHours" character varying(255),
    "weekoffHours" character varying(255),
    "leaveHours" character varying(255),
    "breakHours" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "companyMasterID" integer,
    "overtimeAdded" character varying(255),
    "salaryCycleConsider" character varying(255),
    "considerTimeType" character varying(255),
    "considerTimeValue" integer,
    "payrollFrequency" public."enum_salaryPolicies_payrollFrequency" DEFAULT 'Monthly'::public."enum_salaryPolicies_payrollFrequency" NOT NULL,
    "otGiveIn" public."enum_salaryPolicies_otGiveIn",
    "MonthDaysType" public."enum_salaryPolicies_MonthDaysType",
    "fixDays" integer
);



--


-- TOC entry 750 (class 1259 OID 37208)
-- Name: salaryPolicies_salaryPolicyID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."salaryPolicies_salaryPolicyID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9654 (class 0 OID 0)
-- Dependencies: 750
-- Name: salaryPolicies_salaryPolicyID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."salaryPolicies_salaryPolicyID_seq" OWNED BY public."salaryPolicies"."salaryPolicyID";


--


-- TOC entry 751 (class 1259 OID 37209)
-- Name: salaryRegisterFormats; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."salaryRegisterFormats" (
    id integer NOT NULL,
    "companyMasterID" bigint NOT NULL,
    fields character varying(255)[] NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 752 (class 1259 OID 37219)
-- Name: salaryRegisterFormats_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."salaryRegisterFormats_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9655 (class 0 OID 0)
-- Dependencies: 752
-- Name: salaryRegisterFormats_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."salaryRegisterFormats_id_seq" OWNED BY public."salaryRegisterFormats".id;


--


-- TOC entry 753 (class 1259 OID 37220)
-- Name: sentimentPunchIns; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."sentimentPunchIns" (
    id bigint NOT NULL,
    mood public."enum_sentimentPunchIns_mood" NOT NULL,
    "createByIp" character varying(255),
    "createdAt" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "deletedAt" timestamp with time zone,
    "userMasterId" integer
);



--


-- TOC entry 754 (class 1259 OID 37226)
-- Name: sentimentPunchIns_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."sentimentPunchIns_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9656 (class 0 OID 0)
-- Dependencies: 754
-- Name: sentimentPunchIns_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."sentimentPunchIns_id_seq" OWNED BY public."sentimentPunchIns".id;


--


-- TOC entry 755 (class 1259 OID 37227)
-- Name: serviceChargeSlabs; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."serviceChargeSlabs" (
    id integer NOT NULL,
    "fromDays" double precision NOT NULL,
    "toDays" double precision NOT NULL,
    "skilledRate" double precision NOT NULL,
    "semiskilledRate" double precision NOT NULL,
    "unskilledRate" double precision NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "serviceChargeId" integer
);



--


-- TOC entry 756 (class 1259 OID 37240)
-- Name: serviceChargeSlabs_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."serviceChargeSlabs_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9657 (class 0 OID 0)
-- Dependencies: 756
-- Name: serviceChargeSlabs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."serviceChargeSlabs_id_seq" OWNED BY public."serviceChargeSlabs".id;


--


-- TOC entry 757 (class 1259 OID 37241)
-- Name: serviceCharges; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."serviceCharges" (
    id integer NOT NULL,
    "contractorId" integer NOT NULL,
    "applicableYYYYMM" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "deleteBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "deletedAt" timestamp with time zone,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 758 (class 1259 OID 37253)
-- Name: serviceCharges_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."serviceCharges_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9658 (class 0 OID 0)
-- Dependencies: 758
-- Name: serviceCharges_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."serviceCharges_id_seq" OWNED BY public."serviceCharges".id;


--


-- TOC entry 759 (class 1259 OID 37254)
-- Name: shiftRosters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."shiftRosters" (
    "shiftRosterID" bigint NOT NULL,
    "shiftRosterDate" date NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "userMasterID" integer,
    "shiftID" integer
);



--


-- TOC entry 760 (class 1259 OID 37265)
-- Name: shiftRosters_shiftRosterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."shiftRosters_shiftRosterID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9659 (class 0 OID 0)
-- Dependencies: 760
-- Name: shiftRosters_shiftRosterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."shiftRosters_shiftRosterID_seq" OWNED BY public."shiftRosters"."shiftRosterID";


--


-- TOC entry 761 (class 1259 OID 37266)
-- Name: shiftTimes; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."shiftTimes" (
    "shiftTimeID" integer NOT NULL,
    "shiftID" integer NOT NULL,
    day character varying(255),
    "statTime" character varying(255),
    firsthalfendtime character varying(255),
    secondhalfstarttime character varying(255),
    endtime character varying(255),
    totalhours double precision,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    totalhourshalfday double precision
);



--


-- TOC entry 762 (class 1259 OID 37275)
-- Name: shiftTimes_shiftTimeID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."shiftTimes_shiftTimeID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9660 (class 0 OID 0)
-- Dependencies: 762
-- Name: shiftTimes_shiftTimeID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."shiftTimes_shiftTimeID_seq" OWNED BY public."shiftTimes"."shiftTimeID";


--


-- TOC entry 763 (class 1259 OID 37276)
-- Name: shifts; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.shifts (
    "shiftID" integer NOT NULL,
    "shiftName" character varying(255),
    "shiftCode" character varying(255),
    "shiftDesc" character varying(255),
    "lateComing" integer,
    "goEarly" integer,
    "allowDays" double precision,
    "paneltyDeduction" text,
    "paneltyDays" double precision,
    "paneltyMin" integer,
    "deductionOn" text,
    recuring integer,
    "table" character varying(255),
    "referenceId" bigint,
    "branchID" bigint,
    "shiftGrace" integer DEFAULT 1 NOT NULL,
    "goEarlyallowdays" double precision,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "companyMasterID" integer,
    "paneltyAmount" integer,
    "graceIntime" integer,
    value integer[],
    slot integer[],
    "goEarlyPaneltyDeduction" character varying(255),
    "goEarlyslot" integer[],
    "goEarlyvalue" integer[]
);



--


-- TOC entry 764 (class 1259 OID 37289)
-- Name: shifts_shiftID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."shifts_shiftID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9661 (class 0 OID 0)
-- Dependencies: 764
-- Name: shifts_shiftID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."shifts_shiftID_seq" OWNED BY public.shifts."shiftID";


--


-- TOC entry 765 (class 1259 OID 37290)
-- Name: shortLeaveAuthorizations; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."shortLeaveAuthorizations" (
    id integer NOT NULL,
    authstatus integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    remarks character varying(255),
    "createBy" bigint,
    "updateBy" bigint,
    "deleteBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "userMasterID" integer,
    "referenceId" bigint
);



--


-- TOC entry 766 (class 1259 OID 37301)
-- Name: shortLeaveAuthorizations_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."shortLeaveAuthorizations_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9662 (class 0 OID 0)
-- Dependencies: 766
-- Name: shortLeaveAuthorizations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."shortLeaveAuthorizations_id_seq" OWNED BY public."shortLeaveAuthorizations".id;


--


-- TOC entry 767 (class 1259 OID 37302)
-- Name: shortLeaves; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."shortLeaves" (
    id integer NOT NULL,
    "shortLeaveName" character varying(255) NOT NULL,
    "minutesForShortLeave" integer NOT NULL,
    "noOfShortLeave" integer NOT NULL,
    "companyMasterID" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteBy" bigint,
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 768 (class 1259 OID 37316)
-- Name: shortLeaves_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."shortLeaves_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9663 (class 0 OID 0)
-- Dependencies: 768
-- Name: shortLeaves_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."shortLeaves_id_seq" OWNED BY public."shortLeaves".id;


--


-- TOC entry 769 (class 1259 OID 37317)
-- Name: sites; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.sites (
    "siteID" bigint NOT NULL,
    "siteName" character varying(255),
    "siteCode" character varying(255),
    "branchMasterID" bigint,
    "companyMasterID" bigint,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 770 (class 1259 OID 37325)
-- Name: sites_siteID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."sites_siteID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9664 (class 0 OID 0)
-- Dependencies: 770
-- Name: sites_siteID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."sites_siteID_seq" OWNED BY public.sites."siteID";


--


-- TOC entry 771 (class 1259 OID 37326)
-- Name: skillSets; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."skillSets" (
    "skillSetID" integer NOT NULL,
    "skillSet" text NOT NULL,
    "companyMasterId" bigint NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 772 (class 1259 OID 37339)
-- Name: skillSets_skillSetID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."skillSets_skillSetID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9665 (class 0 OID 0)
-- Dependencies: 772
-- Name: skillSets_skillSetID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."skillSets_skillSetID_seq" OWNED BY public."skillSets"."skillSetID";


--


-- TOC entry 773 (class 1259 OID 37340)
-- Name: skillsetsforms; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.skillsetsforms (
    "skillsetsFormID" integer NOT NULL,
    "skillSetsID" character varying(255)[] NOT NULL,
    "companyMasterId" bigint NOT NULL,
    "designationID" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 774 (class 1259 OID 37353)
-- Name: skillsetsforms_skillsetsFormID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."skillsetsforms_skillsetsFormID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9666 (class 0 OID 0)
-- Dependencies: 774
-- Name: skillsetsforms_skillsetsFormID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."skillsetsforms_skillsetsFormID_seq" OWNED BY public.skillsetsforms."skillsetsFormID";


--


-- TOC entry 775 (class 1259 OID 37354)
-- Name: skipEmpNCSLDeductions; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."skipEmpNCSLDeductions" (
    id integer NOT NULL,
    "YYYYMM" integer,
    fortnight character varying(255),
    "fStartDate" date,
    "fEndDate" date,
    "salaryStatus" boolean DEFAULT false NOT NULL,
    remarks text,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "empNCSLDeductionId" integer
);



--


-- TOC entry 776 (class 1259 OID 37366)
-- Name: skipEmpNCSLDeductions_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."skipEmpNCSLDeductions_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9667 (class 0 OID 0)
-- Dependencies: 776
-- Name: skipEmpNCSLDeductions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."skipEmpNCSLDeductions_id_seq" OWNED BY public."skipEmpNCSLDeductions".id;


--


-- TOC entry 777 (class 1259 OID 37367)
-- Name: sn_codes; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.sn_codes (
    "sn_codeID" integer NOT NULL,
    sn_code character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "userMasterID" integer,
    "partner_code" character varying(255) NOT NULL
);



--


-- TOC entry 778 (class 1259 OID 37380)
-- Name: sn_codes_sn_codeID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."sn_codes_sn_codeID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9668 (class 0 OID 0)
-- Dependencies: 778
-- Name: sn_codes_sn_codeID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."sn_codes_sn_codeID_seq" OWNED BY public.sn_codes."sn_codeID";


--


-- TOC entry 779 (class 1259 OID 37381)
-- Name: stateMasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."stateMasters" (
    "stateMasterID" integer NOT NULL,
    "stateName" character varying(255) NOT NULL,
    "stateCode" character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "countryMasterID" integer
);



--


-- TOC entry 780 (class 1259 OID 37394)
-- Name: stateMasters_stateMasterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."stateMasters_stateMasterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9669 (class 0 OID 0)
-- Dependencies: 780
-- Name: stateMasters_stateMasterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."stateMasters_stateMasterID_seq" OWNED BY public."stateMasters"."stateMasterID";


--


-- TOC entry 781 (class 1259 OID 37395)
-- Name: task_reminders; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.task_reminders (
    "taskReminderID" integer NOT NULL,
    "receiverId" bigint,
    message character varying(255),
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "user_TasksID" bigint,
    "userMasterID" bigint,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 782 (class 1259 OID 37405)
-- Name: task_reminders_taskReminderID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."task_reminders_taskReminderID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9670 (class 0 OID 0)
-- Dependencies: 782
-- Name: task_reminders_taskReminderID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."task_reminders_taskReminderID_seq" OWNED BY public.task_reminders."taskReminderID";


--


-- TOC entry 783 (class 1259 OID 37406)
-- Name: taskremarks; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.taskremarks (
    "taskremarkID" integer NOT NULL,
    remark character varying(255) NOT NULL,
    "tasks_stagesID" bigint NOT NULL,
    "user_TasksID" bigint NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    attachment character varying(255)
);



--


-- TOC entry 784 (class 1259 OID 37420)
-- Name: taskremarks_taskremarkID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."taskremarks_taskremarkID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9671 (class 0 OID 0)
-- Dependencies: 784
-- Name: taskremarks_taskremarkID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."taskremarks_taskremarkID_seq" OWNED BY public.taskremarks."taskremarkID";


--


-- TOC entry 785 (class 1259 OID 37421)
-- Name: tasks_stages; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.tasks_stages (
    "tasks_stagesID" integer NOT NULL,
    "TaskStage" character varying(255) NOT NULL,
    "companyMasterID" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 786 (class 1259 OID 37434)
-- Name: tasks_stages_tasks_stagesID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."tasks_stages_tasks_stagesID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9672 (class 0 OID 0)
-- Dependencies: 786
-- Name: tasks_stages_tasks_stagesID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."tasks_stages_tasks_stagesID_seq" OWNED BY public.tasks_stages."tasks_stagesID";


--


-- TOC entry 787 (class 1259 OID 37435)
-- Name: taxRebates; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."taxRebates" (
    id bigint NOT NULL,
    "financialYear" character varying(255) NOT NULL,
    regime public."enum_taxRebates_regime" NOT NULL,
    amount integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "createByIp" character varying(255),
    "updateBy" bigint,
    "updateByIp" character varying(255),
    "deleteBy" integer,
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 788 (class 1259 OID 37448)
-- Name: taxRebates_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."taxRebates_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9673 (class 0 OID 0)
-- Dependencies: 788
-- Name: taxRebates_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."taxRebates_id_seq" OWNED BY public."taxRebates".id;


--


-- TOC entry 789 (class 1259 OID 37449)
-- Name: taxStandardDeductions; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."taxStandardDeductions" (
    id bigint NOT NULL,
    "financialYear" character varying(255) NOT NULL,
    regime public."enum_taxStandardDeductions_regime" NOT NULL,
    amount integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "createByIp" character varying(255),
    "updateBy" bigint,
    "updateByIp" character varying(255),
    "deleteBy" integer,
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 790 (class 1259 OID 37462)
-- Name: taxStandardDeductions_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."taxStandardDeductions_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9674 (class 0 OID 0)
-- Dependencies: 790
-- Name: taxStandardDeductions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."taxStandardDeductions_id_seq" OWNED BY public."taxStandardDeductions".id;


--


-- TOC entry 791 (class 1259 OID 37463)
-- Name: taxchallanmasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.taxchallanmasters (
    "TaxChallanMasterID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    "YearMonth" integer NOT NULL,
    "SrNo" integer NOT NULL,
    "TaxDepositedAmt" numeric NOT NULL,
    "BSRCode" character varying(255) NOT NULL,
    "TaxDepositedDate" timestamp with time zone NOT NULL,
    "ChallanSerialNo" character varying(255) NOT NULL,
    "Oltas" character varying(255) NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "Status" integer DEFAULT 1 NOT NULL,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 792 (class 1259 OID 37482)
-- Name: taxchallanmasters_TaxChallanMasterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."taxchallanmasters_TaxChallanMasterID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9675 (class 0 OID 0)
-- Dependencies: 792
-- Name: taxchallanmasters_TaxChallanMasterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."taxchallanmasters_TaxChallanMasterID_seq" OWNED BY public.taxchallanmasters."TaxChallanMasterID";


--


-- TOC entry 793 (class 1259 OID 37483)
-- Name: tdsSections; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."tdsSections" (
    "tdsSectionID" bigint NOT NULL,
    "tdsSectionName" character varying(255) NOT NULL,
    "tdsSectionDescription" character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "createByIp" character varying(255),
    "updateBy" bigint,
    "updateByIp" character varying(255),
    "deleteBy" integer,
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 794 (class 1259 OID 37496)
-- Name: tdsSections_tdsSectionID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."tdsSections_tdsSectionID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9676 (class 0 OID 0)
-- Dependencies: 794
-- Name: tdsSections_tdsSectionID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."tdsSections_tdsSectionID_seq" OWNED BY public."tdsSections"."tdsSectionID";


--


-- TOC entry 795 (class 1259 OID 37497)
-- Name: tdsSubSectionCategories; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."tdsSubSectionCategories" (
    "tdsSubSectionCategoryID" integer NOT NULL,
    "categoryName" character varying(255) NOT NULL,
    description character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteBy" bigint,
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 796 (class 1259 OID 37509)
-- Name: tdsSubSectionCategories_tdsSubSectionCategoryID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."tdsSubSectionCategories_tdsSubSectionCategoryID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9677 (class 0 OID 0)
-- Dependencies: 796
-- Name: tdsSubSectionCategories_tdsSubSectionCategoryID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."tdsSubSectionCategories_tdsSubSectionCategoryID_seq" OWNED BY public."tdsSubSectionCategories"."tdsSubSectionCategoryID";


--


-- TOC entry 797 (class 1259 OID 37510)
-- Name: tdsSubSectionLimits; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."tdsSubSectionLimits" (
    id integer NOT NULL,
    "applicableYYYYMM" integer NOT NULL,
    "maxLimit" integer,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "tdsSubSectionID" bigint NOT NULL
);



--


-- TOC entry 798 (class 1259 OID 37522)
-- Name: tdsSubSectionLimits_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."tdsSubSectionLimits_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9678 (class 0 OID 0)
-- Dependencies: 798
-- Name: tdsSubSectionLimits_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."tdsSubSectionLimits_id_seq" OWNED BY public."tdsSubSectionLimits".id;


--


-- TOC entry 799 (class 1259 OID 37523)
-- Name: tdsSubSections; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."tdsSubSections" (
    "tdsSubSectionID" bigint NOT NULL,
    "tdsSubSectionName" character varying(255) NOT NULL,
    "tdsSubSectionDescription" character varying(255) NOT NULL,
    "tdsSectionID" bigint NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "createByIp" character varying(255),
    "updateBy" bigint,
    "updateByIp" character varying(255),
    "maxLimit" bigint,
    "tdsSubSectionCategoryID" bigint,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 800 (class 1259 OID 37537)
-- Name: tdsSubSections_tdsSubSectionID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."tdsSubSections_tdsSubSectionID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9679 (class 0 OID 0)
-- Dependencies: 800
-- Name: tdsSubSections_tdsSubSectionID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."tdsSubSections_tdsSubSectionID_seq" OWNED BY public."tdsSubSections"."tdsSubSectionID";


--


-- TOC entry 801 (class 1259 OID 37538)
-- Name: tdsslabmasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.tdsslabmasters (
    "TdsSlabMasterID" bigint NOT NULL,
    "YearMonth" integer NOT NULL,
    "FromAmount" numeric NOT NULL,
    "ToAmount" numeric NOT NULL,
    "TdsRate" bigint NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "Status" integer DEFAULT 1 NOT NULL,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 802 (class 1259 OID 37553)
-- Name: tdsslabmasters_TdsSlabMasterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."tdsslabmasters_TdsSlabMasterID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9680 (class 0 OID 0)
-- Dependencies: 802
-- Name: tdsslabmasters_TdsSlabMasterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."tdsslabmasters_TdsSlabMasterID_seq" OWNED BY public.tdsslabmasters."TdsSlabMasterID";


--


-- TOC entry 803 (class 1259 OID 37554)
-- Name: terminationLetters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."terminationLetters" (
    "terminationLetterID" integer NOT NULL,
    "terminationLetterName" character varying(255) NOT NULL,
    "letterTemplate" text NOT NULL,
    "letterHead" character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "companyMasterID" integer,
    "setReferenceNumber" boolean DEFAULT false NOT NULL,
    prefix character varying(255),
    "refNoFormat" character varying(255),
    "startingSequence" integer,
    "currentSequence" integer
);



--


-- TOC entry 804 (class 1259 OID 37569)
-- Name: terminationLetters_terminationLetterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."terminationLetters_terminationLetterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9681 (class 0 OID 0)
-- Dependencies: 804
-- Name: terminationLetters_terminationLetterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."terminationLetters_terminationLetterID_seq" OWNED BY public."terminationLetters"."terminationLetterID";


--


-- TOC entry 805 (class 1259 OID 37570)
-- Name: tests; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.tests (
    id integer NOT NULL,
    name numeric,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 806 (class 1259 OID 37578)
-- Name: tests_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public.tests_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9682 (class 0 OID 0)
-- Dependencies: 806
-- Name: tests_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public.tests_id_seq OWNED BY public.tests.id;


--


-- TOC entry 807 (class 1259 OID 37579)
-- Name: ticketCategories; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."ticketCategories" (
    id bigint NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "defaultAssignee" integer,
    "companyMasterId" integer
);



--


-- TOC entry 808 (class 1259 OID 37588)
-- Name: ticketCategories_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."ticketCategories_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9683 (class 0 OID 0)
-- Dependencies: 808
-- Name: ticketCategories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."ticketCategories_id_seq" OWNED BY public."ticketCategories".id;


--


-- TOC entry 809 (class 1259 OID 37589)
-- Name: ticketSubCategories; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."ticketSubCategories" (
    id bigint NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "ticketCategoryId" bigint,
    "defaultAssignee" integer
);



--


-- TOC entry 810 (class 1259 OID 37598)
-- Name: ticketSubCategories_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."ticketSubCategories_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9684 (class 0 OID 0)
-- Dependencies: 810
-- Name: ticketSubCategories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."ticketSubCategories_id_seq" OWNED BY public."ticketSubCategories".id;


--


-- TOC entry 811 (class 1259 OID 37599)
-- Name: ticketUpdates; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."ticketUpdates" (
    id bigint NOT NULL,
    message text,
    attachments text[],
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "ticketId" bigint,
    "createBy" integer,
    comment text
);



--


-- TOC entry 812 (class 1259 OID 37607)
-- Name: ticketUpdates_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."ticketUpdates_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9685 (class 0 OID 0)
-- Dependencies: 812
-- Name: ticketUpdates_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."ticketUpdates_id_seq" OWNED BY public."ticketUpdates".id;


--


-- TOC entry 813 (class 1259 OID 37608)
-- Name: tickets; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.tickets (
    id bigint NOT NULL,
    title character varying(255) NOT NULL,
    description text,
    status public.enum_tickets_status DEFAULT 'Created'::public.enum_tickets_status,
    priority public.enum_tickets_priority DEFAULT 'Medium'::public.enum_tickets_priority,
    attachments text[],
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "ticketCategoryId" bigint,
    "ticketSubCategoryId" bigint,
    "createBy" integer,
    assignee integer
);



--


-- TOC entry 814 (class 1259 OID 37619)
-- Name: tickets_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public.tickets_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9686 (class 0 OID 0)
-- Dependencies: 814
-- Name: tickets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public.tickets_id_seq OWNED BY public.tickets.id;


--


-- TOC entry 815 (class 1259 OID 37620)
-- Name: uniformDetails; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."uniformDetails" (
    "uniformDetailID" bigint NOT NULL,
    "shirtSize" character varying(255),
    "pantSize" character varying(255),
    "shoeSize" character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "userMasterID" integer
);



--


-- TOC entry 816 (class 1259 OID 37630)
-- Name: uniformDetails_uniformDetailID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."uniformDetails_uniformDetailID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9687 (class 0 OID 0)
-- Dependencies: 816
-- Name: uniformDetails_uniformDetailID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."uniformDetails_uniformDetailID_seq" OWNED BY public."uniformDetails"."uniformDetailID";


--


-- TOC entry 817 (class 1259 OID 37631)
-- Name: userActivities; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."userActivities" (
    id bigint NOT NULL,
    "activityType" public."enum_userActivities_activityType" NOT NULL,
    "activityTable" character varying(255) NOT NULL,
    "activityTablePK" bigint NOT NULL,
    "activityDetails" json NOT NULL,
    "activityTime" timestamp with time zone,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "userMasterId" integer
);



--


-- TOC entry 818 (class 1259 OID 37643)
-- Name: userActivities_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."userActivities_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9688 (class 0 OID 0)
-- Dependencies: 818
-- Name: userActivities_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."userActivities_id_seq" OWNED BY public."userActivities".id;


--


-- TOC entry 819 (class 1259 OID 37644)
-- Name: userAddresses; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."userAddresses" (
    "userAddressID" integer NOT NULL,
    "addressType" public."enum_userAddresses_addressType" NOT NULL,
    "houseNumber" character varying(255),
    "houseName" character varying(255),
    landmark character varying(255),
    area character varying(255),
    zipcode integer,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "userMasterID" integer,
    "cityMasterID" integer,
    "verifyStatus" integer DEFAULT 0 NOT NULL,
    "verifyBy" bigint,
    "rejectionRemarks" character varying(255),
    "districtID" bigint,
    "localLangAddress" text
);



--


-- TOC entry 820 (class 1259 OID 37658)
-- Name: userAddresses_userAddressID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."userAddresses_userAddressID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9689 (class 0 OID 0)
-- Dependencies: 820
-- Name: userAddresses_userAddressID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."userAddresses_userAddressID_seq" OWNED BY public."userAddresses"."userAddressID";


--


-- TOC entry 821 (class 1259 OID 37659)
-- Name: userAnnouncements; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."userAnnouncements" (
    "userAnnouncementID" integer NOT NULL,
    "announcementID" integer NOT NULL,
    "userMasterID" integer NOT NULL,
    readstatus integer DEFAULT 0 NOT NULL,
    "createBy" bigint NOT NULL,
    "createByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 822 (class 1259 OID 37670)
-- Name: userAnnouncements_userAnnouncementID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."userAnnouncements_userAnnouncementID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9690 (class 0 OID 0)
-- Dependencies: 822
-- Name: userAnnouncements_userAnnouncementID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."userAnnouncements_userAnnouncementID_seq" OWNED BY public."userAnnouncements"."userAnnouncementID";


--


-- TOC entry 823 (class 1259 OID 37671)
-- Name: userChats; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."userChats" (
    "userChatsID" integer NOT NULL,
    "senderID" integer NOT NULL,
    "receiverID" integer NOT NULL,
    message character varying(255),
    path character varying(255),
    msgstatus integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "userMasterID" integer
);



--


-- TOC entry 824 (class 1259 OID 37685)
-- Name: userChats_userChatsID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."userChats_userChatsID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9691 (class 0 OID 0)
-- Dependencies: 824
-- Name: userChats_userChatsID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."userChats_userChatsID_seq" OWNED BY public."userChats"."userChatsID";


--


-- TOC entry 825 (class 1259 OID 37686)
-- Name: userChecklists; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."userChecklists" (
    "userChecklistID" integer NOT NULL,
    "checkListID" integer NOT NULL,
    "userMasterID" integer NOT NULL,
    date date NOT NULL,
    "filledChecklistQID" integer[],
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "filledChecklistQDate" timestamp with time zone[]
);



--


-- TOC entry 826 (class 1259 OID 37700)
-- Name: userChecklists_userChecklistID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."userChecklists_userChecklistID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9692 (class 0 OID 0)
-- Dependencies: 826
-- Name: userChecklists_userChecklistID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."userChecklists_userChecklistID_seq" OWNED BY public."userChecklists"."userChecklistID";


--


-- TOC entry 827 (class 1259 OID 37701)
-- Name: userDocuments; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."userDocuments" (
    "userDocumentID" integer NOT NULL,
    document character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "userMasterID" integer,
    "documentListID" integer,
    "verifyStatus" integer DEFAULT 0 NOT NULL,
    "verifyBy" bigint,
    "rejectionRemarks" character varying(255),
    "documentNumber" character varying(255),
    "nameOnDocument" character varying(255),
    "expiryDate" date,
    "isMultiPageAadharCard" boolean DEFAULT false,
    document1 character varying(255)
);



--


-- TOC entry 828 (class 1259 OID 37715)
-- Name: userDocuments_userDocumentID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."userDocuments_userDocumentID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9693 (class 0 OID 0)
-- Dependencies: 828
-- Name: userDocuments_userDocumentID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."userDocuments_userDocumentID_seq" OWNED BY public."userDocuments"."userDocumentID";


--


-- TOC entry 829 (class 1259 OID 37716)
-- Name: userEducations; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."userEducations" (
    "userEducationID" integer NOT NULL,
    qualification character varying(255) NOT NULL,
    "yearOfPassing" character varying(255) NOT NULL,
    grade character varying(255),
    "percentageObtained" numeric,
    institute character varying(255) NOT NULL,
    university character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    degree character varying(255) NOT NULL,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "userMasterID" integer,
    "verifyStatus" integer DEFAULT 0 NOT NULL,
    "verifyBy" integer,
    "rejectionRemarks" character varying(255)
);



--


-- TOC entry 830 (class 1259 OID 37733)
-- Name: userEducations_userEducationID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."userEducations_userEducationID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9694 (class 0 OID 0)
-- Dependencies: 830
-- Name: userEducations_userEducationID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."userEducations_userEducationID_seq" OWNED BY public."userEducations"."userEducationID";


--


-- TOC entry 831 (class 1259 OID 37734)
-- Name: userExpenseTransactionDeleteData; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."userExpenseTransactionDeleteData" (
    "ExpenseTransactionDeleteDataID" integer CONSTRAINT "userExpenseTransactionDelet_ExpenseTransactionDeleteDa_not_null" NOT NULL,
    "userExpenseTransactionID" integer,
    "oldExpenseTransID" integer,
    "userExpenseID" integer,
    "expenseHeadId" integer,
    "expensePriceRuleID" integer,
    "expenseAmount" double precision,
    "attachFile" text,
    description text,
    version integer,
    "erpJvid" integer,
    "authorizationStatus" bigint,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 832 (class 1259 OID 37744)
-- Name: userExpenseTransactionDeleteD_ExpenseTransactionDeleteDataI_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."userExpenseTransactionDeleteD_ExpenseTransactionDeleteDataI_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9695 (class 0 OID 0)
-- Dependencies: 832
-- Name: userExpenseTransactionDeleteD_ExpenseTransactionDeleteDataI_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."userExpenseTransactionDeleteD_ExpenseTransactionDeleteDataI_seq" OWNED BY public."userExpenseTransactionDeleteData"."ExpenseTransactionDeleteDataID";


--


-- TOC entry 833 (class 1259 OID 37745)
-- Name: userExpenseTransactions; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."userExpenseTransactions" (
    "userExpenseTransactionID" integer NOT NULL,
    "oldExpenseTransID" integer,
    "userExpenseID" integer,
    "expenseHeadId" integer,
    "expensePriceRuleID" integer,
    "expenseAmount" double precision,
    "attachFile" text,
    description text,
    version integer,
    "erpJvid" character varying(255),
    "authorizationStatus" bigint,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "payment_Id" integer,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "syncType" character varying(255),
    "attachFile2" text,
    "attachFile3" text,
    "attachFile4" text,
    "deleteBy" integer,
    "deleteByIp" character varying(255),
    "AuthorizationCriteriaID" bigint,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 834 (class 1259 OID 37755)
-- Name: userExpenseTransactions_userExpenseTransactionID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."userExpenseTransactions_userExpenseTransactionID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9696 (class 0 OID 0)
-- Dependencies: 834
-- Name: userExpenseTransactions_userExpenseTransactionID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."userExpenseTransactions_userExpenseTransactionID_seq" OWNED BY public."userExpenseTransactions"."userExpenseTransactionID";


--


-- TOC entry 835 (class 1259 OID 37756)
-- Name: userExpenses; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."userExpenses" (
    "userExpenseID" integer NOT NULL,
    "visitID" integer,
    "userMasterID" integer,
    "ToursMasterID" integer,
    expense_date date,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "projectID" integer,
    "deleteBy" integer,
    "deleteByIp" character varying(255),
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 836 (class 1259 OID 37767)
-- Name: userExpenses_userExpenseID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."userExpenses_userExpenseID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9697 (class 0 OID 0)
-- Dependencies: 836
-- Name: userExpenses_userExpenseID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."userExpenses_userExpenseID_seq" OWNED BY public."userExpenses"."userExpenseID";


--


-- TOC entry 837 (class 1259 OID 37768)
-- Name: userExperiences; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."userExperiences" (
    "userExperienceID" integer NOT NULL,
    designation character varying(255) NOT NULL,
    "fromDate" timestamp with time zone NOT NULL,
    "toDate" timestamp with time zone NOT NULL,
    organization character varying(255) NOT NULL,
    "roleRespo" character varying(255)[] NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "userMasterID" integer,
    "verifyStatus" integer DEFAULT 0 NOT NULL,
    "verifyBy" integer,
    "rejectionRemarks" character varying(255)
);



--


-- TOC entry 838 (class 1259 OID 37786)
-- Name: userExperiences_userExperienceID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."userExperiences_userExperienceID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9698 (class 0 OID 0)
-- Dependencies: 838
-- Name: userExperiences_userExperienceID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."userExperiences_userExperienceID_seq" OWNED BY public."userExperiences"."userExperienceID";


--


-- TOC entry 839 (class 1259 OID 37787)
-- Name: userFamilies; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."userFamilies" (
    "userFamilyID" integer NOT NULL,
    "memberName" character varying(255) NOT NULL,
    dob timestamp with time zone,
    gender character varying(255),
    relation character varying(255),
    contact character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "userMasterID" integer,
    "verifyStatus" integer DEFAULT 0 NOT NULL,
    "verifyBy" integer,
    nominee integer,
    "percentForNominee" double precision,
    "rejectionRemarks" character varying(255)
);



--


-- TOC entry 840 (class 1259 OID 37801)
-- Name: userFamilies_userFamilyID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."userFamilies_userFamilyID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9699 (class 0 OID 0)
-- Dependencies: 840
-- Name: userFamilies_userFamilyID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."userFamilies_userFamilyID_seq" OWNED BY public."userFamilies"."userFamilyID";


--


-- TOC entry 841 (class 1259 OID 37802)
-- Name: userIPs; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."userIPs" (
    "useripID" bigint NOT NULL,
    ip character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "userMasterID" integer NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 842 (class 1259 OID 37814)
-- Name: userIPs_useripID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."userIPs_useripID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9700 (class 0 OID 0)
-- Dependencies: 842
-- Name: userIPs_useripID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."userIPs_useripID_seq" OWNED BY public."userIPs"."useripID";


--


-- TOC entry 843 (class 1259 OID 37815)
-- Name: userInboxes; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."userInboxes" (
    id bigint NOT NULL,
    "activityTable" character varying(255) NOT NULL,
    "activityTablePK" bigint NOT NULL,
    message text NOT NULL,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "assignedTo" integer,
    "assignedBy" integer,
    "companyMasterID" bigint
);



--


-- TOC entry 844 (class 1259 OID 37826)
-- Name: userInboxes_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."userInboxes_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9701 (class 0 OID 0)
-- Dependencies: 844
-- Name: userInboxes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."userInboxes_id_seq" OWNED BY public."userInboxes".id;


--


-- TOC entry 845 (class 1259 OID 37827)
-- Name: userIncrementLetters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."userIncrementLetters" (
    "userincrementLetterID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    "incrementLetterID" bigint NOT NULL,
    "incrementLetter" character varying(255),
    "incrementletterHTML" text,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "oldSalaryStructure" text,
    "newSalaryStructure" text,
    "referenceNumber" character varying(255)
);



--


-- TOC entry 846 (class 1259 OID 37837)
-- Name: userIncrementLetters_userincrementLetterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."userIncrementLetters_userincrementLetterID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9702 (class 0 OID 0)
-- Dependencies: 846
-- Name: userIncrementLetters_userincrementLetterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."userIncrementLetters_userincrementLetterID_seq" OWNED BY public."userIncrementLetters"."userincrementLetterID";


--


-- TOC entry 847 (class 1259 OID 37838)
-- Name: userLeaveLapses; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."userLeaveLapses" (
    "UserLeaveLapseID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    "LeaveTranId" bigint NOT NULL,
    "LapseDays" double precision NOT NULL,
    "LapseYearMonth" text NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    status integer NOT NULL,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 848 (class 1259 OID 37852)
-- Name: userLeaveLapses_UserLeaveLapseID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."userLeaveLapses_UserLeaveLapseID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9703 (class 0 OID 0)
-- Dependencies: 848
-- Name: userLeaveLapses_UserLeaveLapseID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."userLeaveLapses_UserLeaveLapseID_seq" OWNED BY public."userLeaveLapses"."UserLeaveLapseID";


--


-- TOC entry 849 (class 1259 OID 37853)
-- Name: userLeaveTransactions; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."userLeaveTransactions" (
    "userLeaveTransactionID" integer NOT NULL,
    "ReferenceID" integer,
    "leaveAuthID" integer,
    "LeaveTranId" integer,
    days double precision,
    date character varying(255),
    issandwichleave integer,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "LeaveCancelRemark" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 850 (class 1259 OID 37863)
-- Name: userLeaveTransactions_userLeaveTransactionID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."userLeaveTransactions_userLeaveTransactionID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9704 (class 0 OID 0)
-- Dependencies: 850
-- Name: userLeaveTransactions_userLeaveTransactionID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."userLeaveTransactions_userLeaveTransactionID_seq" OWNED BY public."userLeaveTransactions"."userLeaveTransactionID";


--


-- TOC entry 851 (class 1259 OID 37864)
-- Name: userLeaves; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."userLeaves" (
    "UserLeaveApplicationID" bigint NOT NULL,
    "LeaveTranId" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    "companyMasterID" bigint NOT NULL,
    "DayType" character varying(255) NOT NULL,
    "FromDate" date NOT NULL,
    "ToDate" date NOT NULL,
    "LeaveDays" numeric NOT NULL,
    "Remark" character varying(255) NOT NULL,
    "authorizationStatus" integer NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    status integer NOT NULL,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    attachment character varying(255)
);



--


-- TOC entry 852 (class 1259 OID 37883)
-- Name: userLeaves_UserLeaveApplicationID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."userLeaves_UserLeaveApplicationID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9705 (class 0 OID 0)
-- Dependencies: 852
-- Name: userLeaves_UserLeaveApplicationID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."userLeaves_UserLeaveApplicationID_seq" OWNED BY public."userLeaves"."UserLeaveApplicationID";


--


-- TOC entry 853 (class 1259 OID 37884)
-- Name: userLetters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."userLetters" (
    "userLettersID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    "offerLetter" character varying(255),
    "offerletterHTML" text,
    "createBy" bigint NOT NULL,
    "createByIp" character varying(255),
    "updateBy" bigint,
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "offerLetterID" integer,
    "joiningLetter" character varying(255),
    "joiningletterHTML" text,
    "joiningLetterID" integer,
    "experienceLetter" character varying(255),
    "experienceletterHTML" text,
    "terminationLetter" character varying(255),
    "terminationletterHTML" text,
    "experienceLetterID" integer,
    "terminationLetterID" integer,
    "appointmentLetter" character varying(255),
    "appointmentletterHTML" text,
    "appointmentLetterID" integer,
    "appointmentLetterReferenceNumber" character varying(255),
    "terminationLetterReferenceNumber" character varying(255),
    "offerLetterReferenceNumber" character varying(255),
    "experienceLetterReferenceNumber" character varying(255),
    "joiningLetterReferenceNumber" character varying(255)
);



--


-- TOC entry 854 (class 1259 OID 37894)
-- Name: userLetters_userLettersID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."userLetters_userLettersID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9706 (class 0 OID 0)
-- Dependencies: 854
-- Name: userLetters_userLettersID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."userLetters_userLettersID_seq" OWNED BY public."userLetters"."userLettersID";


--


-- TOC entry 855 (class 1259 OID 37895)
-- Name: userLogs; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."userLogs" (
    "userLogsID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    "companyMasterID" bigint,
    "functionalityUse" character varying(255) NOT NULL,
    "createBy" bigint NOT NULL,
    "createByIp" character varying(255),
    "updateBy" bigint,
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 856 (class 1259 OID 37906)
-- Name: userLogs_userLogsID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."userLogs_userLogsID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9707 (class 0 OID 0)
-- Dependencies: 856
-- Name: userLogs_userLogsID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."userLogs_userLogsID_seq" OWNED BY public."userLogs"."userLogsID";


--


-- TOC entry 857 (class 1259 OID 37907)
-- Name: userMasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."userMasters" (
    "userMasterID" integer NOT NULL,
    "firstName" character varying(255) NOT NULL,
    "middleName" character varying(255),
    "lastName" character varying(255),
    "displayName" character varying(255),
    "userNumber" character varying(255) NOT NULL,
    photo character varying(255),
    "companyMasterId" bigint NOT NULL,
    gender character varying(255),
    dob character varying(255),
    "maratialStatus" character varying(255),
    "physicalDisability" character varying(255),
    "isonBoarding" character varying(255),
    admin bigint NOT NULL,
    password character varying(255),
    "tokenVersion" integer DEFAULT 0 NOT NULL,
    email character varying(255),
    "firebaseToken" text,
    "uniqueID" text,
    "passwordToken" integer,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "facePhoto" text,
    "facePhotoArray" character varying(255)[],
    "deactiveDate" date,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    resetpassword integer DEFAULT 1 NOT NULL,
    "deviceType" text,
    "userFaces" character varying[],
    "preboardingID" integer,
    "otherContactNumber" character varying(10),
    "isPhotoLock" integer DEFAULT 0 NOT NULL,
    "userNumberCountryMasterID" bigint,
    "localFName" character varying(255),
    "localMName" character varying(255),
    "localLName" character varying(255),
    "localDisplayName" text,
    "isFNF" boolean,
    "fnfMonth" character varying(255),
    "isOnline" integer DEFAULT 0 NOT NULL,
    "passwordTokenExpiry" timestamp with time zone,
    "cugNumber" text,
    "officalEmail" character varying(255)
);



--

-- Platform Super Admin bootstrap completion singleton
--

CREATE TABLE public."platformBootstrapCompletions" (
    "bootstrapKey" character varying(64) NOT NULL,
    "companyMasterID" bigint NOT NULL,
    "userMasterID" integer NOT NULL,
    "completedAt" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT "platformBootstrapCompletions_bootstrapKey_check" CHECK ("bootstrapKey" = 'platform-super-admin-v1'::character varying)
);



--

-- TOC entry 858 (class 1259 OID 37927)
-- Name: userMasters_userMasterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."userMasters_userMasterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9708 (class 0 OID 0)
-- Dependencies: 858
-- Name: userMasters_userMasterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."userMasters_userMasterID_seq" OWNED BY public."userMasters"."userMasterID";


--


-- TOC entry 859 (class 1259 OID 37928)
-- Name: userOverTimePolicyAssigns; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."userOverTimePolicyAssigns" (
    "userOverTimePolicyAssignID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    "overTimePolicyID" bigint,
    "startDate" timestamp with time zone NOT NULL,
    "endDate" timestamp with time zone,
    "createBy" bigint NOT NULL,
    "createByIp" character varying(255) NOT NULL,
    "updateBy" bigint,
    "updateByIp" character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 860 (class 1259 OID 37942)
-- Name: userOverTimePolicyAssigns_userOverTimePolicyAssignID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."userOverTimePolicyAssigns_userOverTimePolicyAssignID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9709 (class 0 OID 0)
-- Dependencies: 860
-- Name: userOverTimePolicyAssigns_userOverTimePolicyAssignID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."userOverTimePolicyAssigns_userOverTimePolicyAssignID_seq" OWNED BY public."userOverTimePolicyAssigns"."userOverTimePolicyAssignID";


--


-- TOC entry 861 (class 1259 OID 37943)
-- Name: userRightsMasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."userRightsMasters" (
    "userRightsID" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "formMasterID" integer,
    "userMasterID" integer,
    "operationID" integer,
    "roleMasterID" integer
);



--


-- TOC entry 862 (class 1259 OID 37954)
-- Name: userRightsMasters_userRightsID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."userRightsMasters_userRightsID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9710 (class 0 OID 0)
-- Dependencies: 862
-- Name: userRightsMasters_userRightsID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."userRightsMasters_userRightsID_seq" OWNED BY public."userRightsMasters"."userRightsID";


--


-- TOC entry 863 (class 1259 OID 37955)
-- Name: userRoles; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."userRoles" (
    "userRoleID" integer NOT NULL,
    "userMasterID" integer NOT NULL,
    "roleMasterID" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 864 (class 1259 OID 37967)
-- Name: userRoles_userRoleID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."userRoles_userRoleID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9711 (class 0 OID 0)
-- Dependencies: 864
-- Name: userRoles_userRoleID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."userRoles_userRoleID_seq" OWNED BY public."userRoles"."userRoleID";


--


-- TOC entry 865 (class 1259 OID 37968)
-- Name: userShortLeaves; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."userShortLeaves" (
    "userShortLeaveId" bigint NOT NULL,
    date date NOT NULL,
    remarks character varying(255),
    "cancelRemarks" character varying(255),
    "authorizationStatus" integer DEFAULT 0 NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint,
    "updateBy" bigint,
    "deleteBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone,
    "userMasterID" integer,
    "AttendanceTransID" bigint
);



--


-- TOC entry 866 (class 1259 OID 37981)
-- Name: userShortLeaves_userShortLeaveId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."userShortLeaves_userShortLeaveId_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9712 (class 0 OID 0)
-- Dependencies: 866
-- Name: userShortLeaves_userShortLeaveId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."userShortLeaves_userShortLeaveId_seq" OWNED BY public."userShortLeaves"."userShortLeaveId";


--


-- TOC entry 867 (class 1259 OID 37982)
-- Name: userSkills; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."userSkills" (
    "userSkillsID" integer NOT NULL,
    type character varying(255) NOT NULL,
    details character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "userMasterID" integer
);



--


-- TOC entry 868 (class 1259 OID 37995)
-- Name: userSkills_userSkillsID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."userSkills_userSkillsID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9713 (class 0 OID 0)
-- Dependencies: 868
-- Name: userSkills_userSkillsID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."userSkills_userSkillsID_seq" OWNED BY public."userSkills"."userSkillsID";


--


-- TOC entry 869 (class 1259 OID 37996)
-- Name: userTasks; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."userTasks" (
    "user_TasksID" integer NOT NULL,
    "userMasterID" bigint NOT NULL,
    "TaskName" character varying(255) NOT NULL,
    "TaskDesc" character varying(255),
    attachment character varying(255),
    priority character varying(255) NOT NULL,
    tasktype character varying(255) NOT NULL,
    isrecurringtype character varying(255),
    recurringtimeline character varying(255),
    "startDate" timestamp with time zone NOT NULL,
    "startTime" character varying(255),
    "endDate" timestamp with time zone,
    "tasks_stagesID" bigint NOT NULL,
    "allTaskStage" integer[],
    "taskStatus" bigint DEFAULT 0 NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "parentuserTasksID" bigint,
    "taskWeightage" bigint,
    "hasSubTask" character varying(255)
);



--


-- TOC entry 870 (class 1259 OID 38015)
-- Name: userTasks_user_TasksID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."userTasks_user_TasksID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9714 (class 0 OID 0)
-- Dependencies: 870
-- Name: userTasks_user_TasksID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."userTasks_user_TasksID_seq" OWNED BY public."userTasks"."user_TasksID";


--


-- TOC entry 871 (class 1259 OID 38016)
-- Name: userTrackings; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."userTrackings" (
    "userTrackingID" integer NOT NULL,
    "trackingTime" character varying(255),
    "trackStatus" integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "userMasterID" integer,
    "companyMasterID" integer,
    "statusMonitoring" integer DEFAULT 0 NOT NULL,
    "notifyReportTo" integer DEFAULT 0 NOT NULL
);



--


-- TOC entry 872 (class 1259 OID 38031)
-- Name: userTrackings_userTrackingID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."userTrackings_userTrackingID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9715 (class 0 OID 0)
-- Dependencies: 872
-- Name: userTrackings_userTrackingID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."userTrackings_userTrackingID_seq" OWNED BY public."userTrackings"."userTrackingID";


--


-- TOC entry 873 (class 1259 OID 38032)
-- Name: vehicleUsages; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."vehicleUsages" (
    "vehicleUsageID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    "startingMeterImage" text NOT NULL,
    "startingDateTime" timestamp with time zone NOT NULL,
    "endingMeterImage" text,
    "endingDateTime" timestamp with time zone,
    startkilometer double precision,
    endkilometer double precision,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 874 (class 1259 OID 38046)
-- Name: vehicleUsages_vehicleUsageID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."vehicleUsages_vehicleUsageID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9716 (class 0 OID 0)
-- Dependencies: 874
-- Name: vehicleUsages_vehicleUsageID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."vehicleUsages_vehicleUsageID_seq" OWNED BY public."vehicleUsages"."vehicleUsageID";


--


-- TOC entry 875 (class 1259 OID 38047)
-- Name: visitFormCustomizeValues; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."visitFormCustomizeValues" (
    "visitFormCustomizeValueID" integer NOT NULL,
    "visitFormCustomizeID" integer,
    "visitID" integer,
    value character varying(255),
    "createBy" bigint,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 876 (class 1259 OID 38055)
-- Name: visitFormCustomizeValues_visitFormCustomizeValueID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."visitFormCustomizeValues_visitFormCustomizeValueID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9717 (class 0 OID 0)
-- Dependencies: 876
-- Name: visitFormCustomizeValues_visitFormCustomizeValueID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."visitFormCustomizeValues_visitFormCustomizeValueID_seq" OWNED BY public."visitFormCustomizeValues"."visitFormCustomizeValueID";


--


-- TOC entry 877 (class 1259 OID 38056)
-- Name: visitFormCustomizes; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."visitFormCustomizes" (
    "visitFormCustomizeID" integer NOT NULL,
    "fieldLabel" character varying(255),
    "inputType" character varying(255),
    value character varying(255)[],
    "isRequired" boolean,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "companyMasterID" integer
);



--


-- TOC entry 878 (class 1259 OID 38067)
-- Name: visitFormCustomizes_visitFormCustomizeID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."visitFormCustomizes_visitFormCustomizeID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9718 (class 0 OID 0)
-- Dependencies: 878
-- Name: visitFormCustomizes_visitFormCustomizeID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."visitFormCustomizes_visitFormCustomizeID_seq" OWNED BY public."visitFormCustomizes"."visitFormCustomizeID";


--


-- TOC entry 879 (class 1259 OID 38068)
-- Name: visitPurposes; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."visitPurposes" (
    "visitPurposeID" integer NOT NULL,
    "visitPurpose" character varying(255) NOT NULL,
    "companyMasterID" integer NOT NULL,
    status bigint DEFAULT 1 NOT NULL,
    "authorizationStatus" bigint NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 880 (class 1259 OID 38082)
-- Name: visitPurposes_visitPurposeID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."visitPurposes_visitPurposeID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9719 (class 0 OID 0)
-- Dependencies: 880
-- Name: visitPurposes_visitPurposeID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."visitPurposes_visitPurposeID_seq" OWNED BY public."visitPurposes"."visitPurposeID";


--


-- TOC entry 881 (class 1259 OID 38083)
-- Name: visitReportCustomizeValues; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."visitReportCustomizeValues" (
    "visitReportCustomizeValueID" integer NOT NULL,
    "visitReportCustomizeID" integer NOT NULL,
    "visitID" integer NOT NULL,
    value text,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 882 (class 1259 OID 38094)
-- Name: visitReportCustomizeValues_visitReportCustomizeValueID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."visitReportCustomizeValues_visitReportCustomizeValueID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9720 (class 0 OID 0)
-- Dependencies: 882
-- Name: visitReportCustomizeValues_visitReportCustomizeValueID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."visitReportCustomizeValues_visitReportCustomizeValueID_seq" OWNED BY public."visitReportCustomizeValues"."visitReportCustomizeValueID";


--


-- TOC entry 883 (class 1259 OID 38095)
-- Name: visitReportCustomizes; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."visitReportCustomizes" (
    "visitReportCustomizeID" integer NOT NULL,
    "fieldLabel" character varying(255),
    "inputType" character varying(255),
    value character varying(255)[],
    "isRequired" boolean,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "companyMasterID" integer,
    "visitReportMasterID" integer
);



--


-- TOC entry 884 (class 1259 OID 38106)
-- Name: visitReportCustomizes_visitReportCustomizeID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."visitReportCustomizes_visitReportCustomizeID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9721 (class 0 OID 0)
-- Dependencies: 884
-- Name: visitReportCustomizes_visitReportCustomizeID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."visitReportCustomizes_visitReportCustomizeID_seq" OWNED BY public."visitReportCustomizes"."visitReportCustomizeID";


--


-- TOC entry 885 (class 1259 OID 38107)
-- Name: visitReportMasters; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."visitReportMasters" (
    "visitReportMasterID" integer NOT NULL,
    "visitReportName" character varying(255) NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "companyMasterID" integer
);



--


-- TOC entry 886 (class 1259 OID 38119)
-- Name: visitReportMasters_visitReportMasterID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."visitReportMasters_visitReportMasterID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9722 (class 0 OID 0)
-- Dependencies: 886
-- Name: visitReportMasters_visitReportMasterID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."visitReportMasters_visitReportMasterID_seq" OWNED BY public."visitReportMasters"."visitReportMasterID";


--


-- TOC entry 887 (class 1259 OID 38120)
-- Name: visitors; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.visitors (
    visitorsid integer NOT NULL,
    "visitorsFirstName" character varying(255),
    "visitorsLastName" character varying(255),
    "visitorsPhone" character varying(255),
    "visitorsComapny" character varying(255),
    "companyMasterID" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "visitorPhoto" character varying(255)
);



--


-- TOC entry 888 (class 1259 OID 38132)
-- Name: visitors_visitorsid_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public.visitors_visitorsid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9723 (class 0 OID 0)
-- Dependencies: 888
-- Name: visitors_visitorsid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public.visitors_visitorsid_seq OWNED BY public.visitors.visitorsid;


--


-- TOC entry 889 (class 1259 OID 38133)
-- Name: visits; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public.visits (
    "visitID" integer NOT NULL,
    "customerID" integer,
    "assignID" integer,
    "coPersonID" character varying(255)[],
    "visitPurposeID" integer,
    "productID" integer,
    "visitDate" timestamp with time zone,
    "visitTime" character varying(255),
    "checkInDateTime" timestamp with time zone,
    "checkInLatitude" numeric,
    "checkInLongitude" numeric,
    "checkInLocation" character varying(255),
    "checkOutDateTime" timestamp with time zone,
    "checkOutLatitude" numeric,
    "checkOutLongitude" numeric,
    "checkOutLocation" character varying(255),
    "visitStatus" character varying(255),
    status bigint DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "companyMasterID" integer
);



--


-- TOC entry 890 (class 1259 OID 38144)
-- Name: visits_visitID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."visits_visitID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9724 (class 0 OID 0)
-- Dependencies: 890
-- Name: visits_visitID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."visits_visitID_seq" OWNED BY public.visits."visitID";


--


-- TOC entry 891 (class 1259 OID 38145)
-- Name: weekOffOptions; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."weekOffOptions" (
    "weekOffOptionsID" integer NOT NULL,
    "weekOffPolicyID" integer NOT NULL,
    day character varying(255) NOT NULL,
    options jsonb NOT NULL,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);



--


-- TOC entry 892 (class 1259 OID 38156)
-- Name: weekOffOptions_weekOffOptionsID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."weekOffOptions_weekOffOptionsID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9725 (class 0 OID 0)
-- Dependencies: 892
-- Name: weekOffOptions_weekOffOptionsID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."weekOffOptions_weekOffOptionsID_seq" OWNED BY public."weekOffOptions"."weekOffOptionsID";


--


-- TOC entry 893 (class 1259 OID 38157)
-- Name: weekOffPolicies; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."weekOffPolicies" (
    "weekOffPolicyID" integer NOT NULL,
    "weekOffPolicyName" character varying(255) NOT NULL,
    description character varying(255) NOT NULL,
    "companyMasterID" integer NOT NULL,
    status bigint DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "weekoffType" public."enum_weekOffPolicies_weekoffType",
    "monthlyFix" double precision,
    "presentDays" double precision,
    "isNoWeekoffPolicy" boolean
);



--


-- TOC entry 894 (class 1259 OID 38171)
-- Name: weekOffPolicies_weekOffPolicyID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."weekOffPolicies_weekOffPolicyID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9726 (class 0 OID 0)
-- Dependencies: 894
-- Name: weekOffPolicies_weekOffPolicyID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."weekOffPolicies_weekOffPolicyID_seq" OWNED BY public."weekOffPolicies"."weekOffPolicyID";


--


-- TOC entry 895 (class 1259 OID 38172)
-- Name: weekOffShuffles; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."weekOffShuffles" (
    "weekoffShuffleId" integer NOT NULL,
    "userMasterID" integer NOT NULL,
    "weekoffShuffled" date NOT NULL,
    shuffled date,
    remarks character varying(255),
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 896 (class 1259 OID 38184)
-- Name: weekOffShuffles_weekoffShuffleId_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."weekOffShuffles_weekoffShuffleId_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9727 (class 0 OID 0)
-- Dependencies: 896
-- Name: weekOffShuffles_weekoffShuffleId_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."weekOffShuffles_weekoffShuffleId_seq" OWNED BY public."weekOffShuffles"."weekoffShuffleId";


--


-- TOC entry 897 (class 1259 OID 38185)
-- Name: weekoffHolidayTrans; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."weekoffHolidayTrans" (
    "weekoffHolidayTranID" bigint NOT NULL,
    "companyMasterID" bigint NOT NULL,
    "userMasterID" bigint NOT NULL,
    "yearMonth" integer NOT NULL,
    date date NOT NULL,
    "dayName" character varying(255) NOT NULL,
    value double precision NOT NULL,
    "tableName" character varying(255) NOT NULL,
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "optionalHoliday" boolean DEFAULT false,
    "WHDayType" character varying(255)
);



--


-- TOC entry 898 (class 1259 OID 38201)
-- Name: weekoffHolidayTrans_weekoffHolidayTranID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."weekoffHolidayTrans_weekoffHolidayTranID_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9728 (class 0 OID 0)
-- Dependencies: 898
-- Name: weekoffHolidayTrans_weekoffHolidayTranID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."weekoffHolidayTrans_weekoffHolidayTranID_seq" OWNED BY public."weekoffHolidayTrans"."weekoffHolidayTranID";


--


-- TOC entry 899 (class 1259 OID 38202)
-- Name: workingAreas; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."workingAreas" (
    id integer NOT NULL,
    "workingAreaName" character varying(255) NOT NULL,
    "companyMasterID" integer NOT NULL,
    status integer DEFAULT 1 NOT NULL,
    "createBy" integer,
    "updateBy" integer,
    "deleteBy" integer,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "deleteByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "deletedAt" timestamp with time zone
);



--


-- TOC entry 900 (class 1259 OID 38214)
-- Name: workingAreas_id_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."workingAreas_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9729 (class 0 OID 0)
-- Dependencies: 900
-- Name: workingAreas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."workingAreas_id_seq" OWNED BY public."workingAreas".id;


--


-- TOC entry 901 (class 1259 OID 38215)
-- Name: workingLocations; Type: TABLE; Schema: public; Owner: musterbox_migrator
--

CREATE TABLE public."workingLocations" (
    "workingLocationID" integer NOT NULL,
    "workingLocationName" character varying(255) NOT NULL,
    "workingLocationAddress" character varying(255) NOT NULL,
    latitude character varying(255),
    longitude character varying(255),
    radius numeric(12,4),
    status integer DEFAULT 1 NOT NULL,
    "createBy" bigint NOT NULL,
    "updateBy" bigint,
    "createByIp" character varying(255),
    "updateByIp" character varying(255),
    "createdAt" timestamp with time zone NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "cityMasterID" integer,
    "companyMasterID" integer
);



--


-- TOC entry 902 (class 1259 OID 38228)
-- Name: workingLocations_workingLocationID_seq; Type: SEQUENCE; Schema: public; Owner: musterbox_migrator
--

CREATE SEQUENCE public."workingLocations_workingLocationID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;



--


-- TOC entry 9730 (class 0 OID 0)
-- Dependencies: 902
-- Name: workingLocations_workingLocationID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: musterbox_migrator
--

ALTER SEQUENCE public."workingLocations_workingLocationID_seq" OWNED BY public."workingLocations"."workingLocationID";


--


