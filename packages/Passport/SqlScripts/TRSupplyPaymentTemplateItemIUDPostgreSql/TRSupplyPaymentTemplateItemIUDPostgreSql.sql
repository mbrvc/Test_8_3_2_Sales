DROP TRIGGER IF EXISTS "TRSupplyPaymentTemplateItemIUD" ON "public"."SupplyPaymentTemplateItem";
DROP FUNCTION IF EXISTS "public"."TR_SupplyPaymentTemplateItem_IUD_func";

CREATE FUNCTION "public"."TR_SupplyPaymentTemplateItem_IUD_func"()
	RETURNS TRIGGER AS $$
    DECLARE
        changedTemplateId UUID;
    BEGIN
        IF ( TG_OP = 'DELETE' OR NEW."Delay" IS DISTINCT FROM OLD."Delay" OR NEW."PreviousElementId" IS DISTINCT FROM OLD."PreviousElementId")
            THEN
                changedTemplateId = COALESCE(OLD."SupplyPaymentTemplateId", NEW."SupplyPaymentTemplateId");
                WITH RECURSIVE DateReport AS (
                    SELECT spti."Id", spti."CreatedOn", spti."SupplyPaymentTemplateId"
                    FROM "SupplyPaymentTemplateItem" spti
                    WHERE spti."PreviousElementId" IS NULL
                    UNION ALL
                    SELECT spti."Id", (pr."CreatedOn" + "spti"."Delay" * INTERVAL '1 day') AS "CreatedOn", spti."SupplyPaymentTemplateId"
                    FROM "SupplyPaymentTemplateItem" spti
                    INNER JOIN DateReport pr ON pr."Id" = spti."PreviousElementId")
                UPDATE "SupplyPaymentTemplateItem"
                SET "Position" = templateItem.Pos
                FROM (SELECT row_number() OVER (ORDER BY dr."CreatedOn") AS Pos, dr."Id" FROM DateReport dr WHERE dr."SupplyPaymentTemplateId" = changedTemplateId) templateItem
                WHERE "SupplyPaymentTemplateItem"."Id" = templateItem."Id";
            END IF;
        IF (TG_OP = 'DELETE')
        THEN
            RETURN OLD;
        END IF;
        RETURN NEW;
    END
$$ LANGUAGE PLPGSQL;

CREATE TRIGGER "TRSupplyPaymentTemplateItemIUD" AFTER INSERT OR UPDATE OR DELETE
ON "public"."SupplyPaymentTemplateItem"
FOR EACH ROW EXECUTE PROCEDURE "public"."TR_SupplyPaymentTemplateItem_IUD_func"();