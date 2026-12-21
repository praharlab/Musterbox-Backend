-- Triggers, rules, comments, permissions, and fresh-install integrity safeguards.

CREATE FUNCTION public.enforce_company_creator_before_commit()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = pg_catalog
AS $function$
DECLARE
    final_create_by bigint;
BEGIN
    SELECT company."createBy"
      INTO final_create_by
      FROM public."companyMasters" AS company
     WHERE company."companyMasterID" = NEW."companyMasterID";

    IF FOUND AND final_create_by IS NULL THEN
        RAISE EXCEPTION 'companyMasters.createBy must be set before transaction commit'
            USING ERRCODE = '23502',
                  CONSTRAINT = 'companyMasters_createBy_commit_check',
                  TABLE = 'companyMasters',
                  COLUMN = 'createBy',
                  SCHEMA = 'public';
    END IF;

    RETURN NULL;
END;
$function$;

CREATE CONSTRAINT TRIGGER companyMasters_createBy_commit_check
AFTER INSERT OR UPDATE ON public."companyMasters"
DEFERRABLE INITIALLY DEFERRED
FOR EACH ROW
EXECUTE FUNCTION public.enforce_company_creator_before_commit();

REVOKE EXECUTE ON FUNCTION public.enforce_company_creator_before_commit()
    FROM PUBLIC;

GRANT SELECT ("companyMasterID", "createBy")
    ON TABLE public."companyMasters"
    TO musterbox_integrity_owner;

ALTER FUNCTION public.enforce_company_creator_before_commit()
    OWNER TO musterbox_integrity_owner;

REVOKE ALL PRIVILEGES ON TABLE public."SequelizeMeta"
    FROM PUBLIC, musterbox_app;


