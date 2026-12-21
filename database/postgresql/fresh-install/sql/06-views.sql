-- Existing dump view and repository view definitions for fresh-install planning.
-- This file is not runtime-validated. Review duplicate or conflicting definitions
-- before applying.
SET search_path TO public;
-- From schema-only dump: public.ms_view_monthnamelist
CREATE VIEW public.ms_view_monthnamelist AS
 SELECT to_char(to_timestamp((date_part('month'::text, '2022-01-01 20:38:40'::timestamp without time zone))::text, 'MM'::text), 'Month'::text) AS month,
    1 AS number
UNION ALL
 SELECT to_char(to_timestamp((date_part('month'::text, '2022-02-01 20:38:40'::timestamp without time zone))::text, 'MM'::text), 'Month'::text) AS month,
    2 AS number
UNION ALL
 SELECT to_char(to_timestamp((date_part('month'::text, '2022-03-01 20:38:40'::timestamp without time zone))::text, 'MM'::text), 'Month'::text) AS month,
    3 AS number
UNION ALL
 SELECT to_char(to_timestamp((date_part('month'::text, '2022-04-01 20:38:40'::timestamp without time zone))::text, 'MM'::text), 'Month'::text) AS month,
    4 AS number
UNION ALL
 SELECT to_char(to_timestamp((date_part('month'::text, '2022-05-01 20:38:40'::timestamp without time zone))::text, 'MM'::text), 'Month'::text) AS month,
    5 AS number
UNION ALL
 SELECT to_char(to_timestamp((date_part('month'::text, '2022-06-01 20:38:40'::timestamp without time zone))::text, 'MM'::text), 'Month'::text) AS month,
    6 AS number
UNION ALL
 SELECT to_char(to_timestamp((date_part('month'::text, '2022-07-01 20:38:40'::timestamp without time zone))::text, 'MM'::text), 'Month'::text) AS month,
    7 AS number
UNION ALL
 SELECT to_char(to_timestamp((date_part('month'::text, '2022-08-01 20:38:40'::timestamp without time zone))::text, 'MM'::text), 'Month'::text) AS month,
    8 AS number
UNION ALL
 SELECT to_char(to_timestamp((date_part('month'::text, '2022-09-01 20:38:40'::timestamp without time zone))::text, 'MM'::text), 'Month'::text) AS month,
    9 AS number
UNION ALL
 SELECT to_char(to_timestamp((date_part('month'::text, '2022-10-01 20:38:40'::timestamp without time zone))::text, 'MM'::text), 'Month'::text) AS month,
    10 AS number
UNION ALL
 SELECT to_char(to_timestamp((date_part('month'::text, '2022-11-11 20:38:40'::timestamp without time zone))::text, 'MM'::text), 'Month'::text) AS month,
    11 AS number
UNION ALL
 SELECT to_char(to_timestamp((date_part('month'::text, '2022-12-01 20:38:40'::timestamp without time zone))::text, 'MM'::text), 'Month'::text) AS month,
    12 AS number;

-- Repository source: controllers/views.controller.js
DROP VIEW IF EXISTS countrylist;
CREATE OR REPLACE VIEW countrylist AS
SELECT "countryName" FROM public."countryMasters";

-- Repository source: controllers/views.controller.js
DROP VIEW IF EXISTS Ms_View_GetForm16;
CREATE OR REPLACE VIEW Ms_View_GetForm16 AS
SELECT F1."Form16ID", F1."SalaryDetails", F1."Series", F1."ParentForm16ID",
       FC1."Form16ChildID", FC1."Form16ID" AS LinkFormno16id,
       FC1."GrossAmount", FC1."QualifyingAmount", FC1."StartDate", FC1."EndDate",
       (SELECT "SalaryDetails" FROM public."form16s"
        WHERE "Form16ID" = F1."ParentForm16ID") AS UnderDetailsofSalary
FROM "form16s" AS F1
LEFT JOIN "form16children" AS FC1 ON F1."Form16ID" = FC1."Form16ID"
WHERE F1."status" = 1
ORDER BY "Form16ID" ASC;

-- Repository source: controllers/views.controller.js
DROP VIEW IF EXISTS Ms_View_GetMenuList;
CREATE OR REPLACE VIEW Ms_View_GetMenuList AS
SELECT F1."icon", F1."formName" AS Lable, F1."formName" AS Menu,
       F1."path", F1."formMasterID", F1."parentFormMasterID",
       F1."formName" AS MainMenu
FROM public."formMasters" AS F1
WHERE F1."parentFormMasterID" IS NULL
  AND F1."status" = 1
UNION ALL
SELECT F2."icon", F2."formName" AS Lable, F2."formName" AS Menu,
       F2."path", F2."formMasterID", F2."parentFormMasterID",
       F1."formName" AS MainMenu
FROM public."formMasters" AS F1
INNER JOIN public."formMasters" AS F2
  ON F1."formMasterID" = F2."parentFormMasterID"
WHERE F2."status" = 1;

-- Authoritative package choice: controllers/views.controller.js.
-- controllers/storedprocedure.controller.js contains an identical SELECT
-- duplicate; use only this version unless application-owner review changes it.
DROP VIEW IF EXISTS userlist;
CREATE OR REPLACE VIEW userlist AS
SELECT "firstName", "lastName" FROM public."userMasters";
