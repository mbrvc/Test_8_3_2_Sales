/*
** Project: BPMonline
** DBMS   : Oracle
** Type   : Global temporary table
** Name   : TmpSupplyPaymentTplItem
*/
DECLARE
	existsObject number;
BEGIN
	SELECT COUNT(1) INTO existsObject  FROM user_objects WHERE object_name = 'TmpSupplyPaymentTplItem' AND object_type = 'TABLE';
	IF existsObject > 0 THEN
		EXECUTE IMMEDIATE 'DROP TABLE "TmpSupplyPaymentTplItem"';
	END IF;
END;
/
CREATE GLOBAL TEMPORARY TABLE "TmpSupplyPaymentTplItem"
(
  "SupplyPaymentTemplateId" VARCHAR(38)
) ON COMMIT DELETE ROWS
/
CREATE OR REPLACE TRIGGER "TRSupplyPaymentTplItem_fer"
  AFTER INSERT OR UPDATE OR DELETE
  ON "SupplyPaymentTemplateItem"
  FOR EACH ROW
DECLARE
  SupplyPaymentTemplateId "SupplyPaymentTemplateItem"."SupplyPaymentTemplateId"%TYPE;
  Cnt INT;
BEGIN
  IF (DELETING OR UPDATING('Delay') OR UPDATING('PreviousElementId')) THEN
    SupplyPaymentTemplateId := COALESCE(:OLD."SupplyPaymentTemplateId", :NEW."SupplyPaymentTemplateId");
    BEGIN
      SELECT COUNT(*) INTO Cnt FROM "TmpSupplyPaymentTplItem" WHERE "SupplyPaymentTemplateId" = SupplyPaymentTemplateId;
      EXCEPTION WHEN NO_DATA_FOUND THEN
        Cnt:=0;
    END;
    IF(Cnt = 0) THEN
      INSERT INTO "TmpSupplyPaymentTplItem"("SupplyPaymentTemplateId") VALUES(SupplyPaymentTemplateId);
    END IF;
  END IF;
END;
/
CREATE OR REPLACE TRIGGER "TRSupplyPaymentTplItem_st"
  AFTER INSERT OR UPDATE OR DELETE
  ON "SupplyPaymentTemplateItem"
DECLARE
  CURSOR Template_cur IS SELECT * FROM "TmpSupplyPaymentTplItem";
  SupplyPaymentTemplateId "SupplyPaymentTemplateItem"."SupplyPaymentTemplateId"%TYPE;
BEGIN
  IF(DELETING OR UPDATING('Delay') OR UPDATING('PreviousElementId')) THEN
    OPEN Template_cur;
    LOOP
      FETCH Template_cur INTO SupplyPaymentTemplateId;
      EXIT WHEN Template_cur%NOTFOUND;
      MERGE INTO "SupplyPaymentTemplateItem"
        USING (
          WITH "DateReport" ("Id","CreatedOn") AS (
            SELECT spti."Id" "Id", spti."CreatedOn" "CreatedOn"
            FROM "SupplyPaymentTemplateItem" spti
            WHERE spti."PreviousElementId" IS NULL
            UNION ALL
            SELECT spti."Id" "Id", (dr."CreatedOn" + numtodsinterval(spti."Delay",'day')) "CreatedOn"
            FROM "SupplyPaymentTemplateItem" spti
            INNER JOIN "DateReport" dr ON dr."Id" = spti."PreviousElementId"
          )
          SELECT "Id", "NewPosition"
          FROM (
            SELECT spti."Id",
            ROW_NUMBER() OVER (ORDER BY "DateReport"."CreatedOn" ASC) "NewPosition"
            FROM "SupplyPaymentTemplateItem" spti
            LEFT JOIN "DateReport" ON spti."Id" = "DateReport"."Id"
            WHERE spti."SupplyPaymentTemplateId" = SupplyPaymentTemplateId)
          ) PositionReport
        ON ("SupplyPaymentTemplateItem"."Id" = PositionReport."Id")
        WHEN MATCHED THEN UPDATE SET
          "SupplyPaymentTemplateItem"."Position" = PositionReport."NewPosition";
      END LOOP;
    END IF;
END;
/