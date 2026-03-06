/*
** Project: BPMonline
** DBMS   : Oracle
** Type   : Package
** Name   : tspkg_Forecast
*/

CREATE OR REPLACE PACKAGE "tspkg_Forecast" 
AS
	PROCEDURE "tsp_RecalculateForecastFact"  (p_ForecastId IN VARCHAR2 DEFAULT NULL,
		p_CurrentUserContactId IN VARCHAR2 DEFAULT NULL);

END "tspkg_Forecast";
/

CREATE OR REPLACE PACKAGE BODY "tspkg_Forecast" 
AS
	PROCEDURE "tsp_RecalculateForecastFact" (p_ForecastId IN VARCHAR2 DEFAULT NULL,
		p_CurrentUserContactId IN VARCHAR2 DEFAULT NULL)
	AS
	BEGIN
		IF p_ForecastId IS NULL
		THEN
			RETURN;
		END IF;
		DECLARE
			v_PlanIndicatorId VARCHAR2 (38) := '{CBD311C7-6E1B-4324-BF21-192681349DDF}';
			v_FactIndicatorId VARCHAR2 (38) := '{52CAE26F-84F6-42A0-AAEF-97790AF3B8D9}'; 
			v_FactPercentIndicatorId VARCHAR2 (38) := '{E0D66FFB-A3E3-4DA9-BCB7-95D27033286E}';
			v_PotentialIndicatorId VARCHAR2 (38) := '{A004FC7A-D63D-4E3C-9356-0AD77B2600F3}';
			v_CompletedId VARCHAR2 (38) := '{60D5310C-5BE6-DF11-971B-001D60E938C6}';
			v_ForecastItemId VARCHAR2 (38);
			v_DimensionId VARCHAR2 (38);
			v_DimensionValueId VARCHAR2 (38);
			v_PeriodId VARCHAR2 (38);
			v_StartDate DATE;
			v_DueDate DATE;
			v_MaxDueDate DATE;
			v_ColumnName VARCHAR2(100);
			v_SQLText VARCHAR2(4000);
			v_SQL1 VARCHAR2(4000);
			v_SQL2 VARCHAR2(4000);
			v_SQL3 VARCHAR2(4000);
			v_PlanAmount NUMBER(18,2);
			v_FactAmount NUMBER(18,2);
			v_PotentialAmount NUMBER(18,2);
			v_count NUMBER(10) := 0;

		BEGIN
			BEGIN
				SELECT COUNT(*) INTO v_count FROM USER_OBJECTS uo WHERE uo.OBJECT_NAME = 'FactPotentialAmountTable';
				EXCEPTION WHEN NO_DATA_FOUND THEN v_count := 0;
			END;
			IF (v_count > 0)
			THEN
				EXECUTE IMMEDIATE 'DROP TABLE "FactPotentialAmountTable" PURGE';
			END IF;
			EXECUTE IMMEDIATE 'CREATE GLOBAL TEMPORARY TABLE "FactPotentialAmountTable" (PlanAmount NUMBER(18,2), FactAmount NUMBER(18,2), PotentialAmount NUMBER(18,2)) ON COMMIT DELETE ROWS';

			DELETE FROM "ForecastItemValue"
			WHERE "ForecastIndicatorId" IN (v_FactIndicatorId, v_FactPercentIndicatorId, v_PotentialIndicatorId)
				AND EXISTS (SELECT 1 
					FROM "ForecastItem" fi 
					WHERE "ForecastItemValue"."ForecastItemId" = fi."Id"
						AND fi."ForecastId" = p_ForecastId 
					); 
			BEGIN
				SELECT MAX("DueDate") INTO v_MaxDueDate FROM "Opportunity" o WHERE o."StageId" = v_CompletedId;
				EXCEPTION WHEN NO_DATA_FOUND THEN v_MaxDueDate := TO_DATE('01.01.1970', 'DD.MM.YYYY');
			END;
			DECLARE CURSOR emp_cur IS 
				SELECT
					fi."Id" ForecastItemId,
					d."Id" DimensionId, 
					fi."DimensionValueId" DimensionValueId,
					p."Id" PeriodId,
					p."StartDate" StartDate,
					p."DueDate" DueDate,
					d."Path" || 'Id'
				FROM "ForecastItem" fi
				INNER JOIN "Forecast" f ON f."Id" = fi."ForecastId"
				INNER JOIN "ForecastDimension" fd ON fd."Id" = fi."ForecastDimensionId"
				INNER JOIN "Dimension" d ON d."Id" = fd."DimensionId"
				INNER JOIN "Period" p ON p."PeriodTypeId" = f."PeriodTypeId"
				WHERE f."Id" = p_ForecastId
					AND NVL(d."Path",'0') <> '0'
					AND p."StartDate" <= v_MaxDueDate;
			BEGIN
				OPEN emp_cur;
				LOOP
					FETCH emp_cur INTO v_ForecastItemId, v_DimensionId, v_DimensionValueId, v_PeriodId, v_StartDate, v_DueDate, v_ColumnName;
					EXIT WHEN emp_cur%NOTFOUND;
					v_DueDate := v_DueDate + INTERVAL '5' DAY;
					v_SQLText := 'INSERT INTO "FactPotentialAmountTable"
						SELECT * FROM
						(SELECT NVL(SUM(fiv."Value"), 0) PlanAmount
						FROM "ForecastItemValue" fiv
						  WHERE fiv."ForecastItemId" = '|| '''' || v_ForecastItemId || '''' ||' 
							AND fiv."PeriodId" = '|| '''' || v_PeriodId || '''' ||'
							AND fiv."ForecastIndicatorId" = '|| '''' || v_PlanIndicatorId || '''' ||' 
						),
						(SELECT NVL(SUM(o."Amount"), 0) FactAmount
						FROM "Opportunity" o
						WHERE o."StageId" = '|| '''' || v_CompletedId || '''' ||' 
							AND o."DueDate" >=  '|| '''' || v_StartDate || '''' ||' 
							AND o."DueDate" <   '|| '''' || v_DueDate || '''' ||' 
					  AND o.'|| '"' || v_ColumnName || '"' ||' = '|| '''' || v_DimensionValueId || '''' ||' 
						),
						(SELECT NVL(SUM(NVL(o."Amount", 0) * NVL(o."Probability", 0) / 100), 0) PotentialAmount
						FROM "Opportunity" o
						INNER JOIN "OpportunityInStage" ois ON ois."OpportunityId" = o."Id"
						INNER JOIN "OpportunityStage" os ON os."Id" = ois."StageId"
						WHERE os."End" = 1
							AND ois."DueDate" >= '|| '''' || v_StartDate || '''' ||' 
							AND ois."DueDate" <  '|| '''' || v_DueDate || '''' ||' 
							AND ois."Historical" = 0
							AND o.'|| '"' || v_ColumnName || '"' ||' = '|| '''' || v_DimensionValueId || '''' ||' 
							)';
					EXECUTE IMMEDIATE 'DELETE FROM "FactPotentialAmountTable"';
					EXECUTE IMMEDIATE v_SQLText;
					EXECUTE IMMEDIATE 'SELECT PlanAmount FROM "FactPotentialAmountTable"' INTO v_PlanAmount;
					EXECUTE IMMEDIATE 'SELECT FactAmount FROM "FactPotentialAmountTable"' INTO v_FactAmount;
					EXECUTE IMMEDIATE 'SELECT PotentialAmount FROM "FactPotentialAmountTable"' INTO v_PotentialAmount;


					IF (v_FactAmount <> 0)
					THEN 
						v_SQL1 := 'INSERT INTO "ForecastItemValue"
							(
								"Id",
								"CreatedOn",
								"CreatedById",
								"ModifiedOn",
								"ModifiedById",
								"ProcessListeners",
								"ForecastIndicatorId",
								"Value",
								"PeriodId",
								"ForecastItemId"
							)
							VALUES
							(
								"tspkg_Utilities"."fn_CreateGuid"(),
								SYS_EXTRACT_UTC(SYSTIMESTAMP),
								'|| '''' || p_CurrentUserContactId || '''' ||',
								SYS_EXTRACT_UTC(SYSTIMESTAMP),
								'|| '''' || p_CurrentUserContactId || '''' ||',
								0,
								'|| '''' || v_FactIndicatorId || '''' ||',
								'|| '''' || v_FactAmount || '''' ||',
								'|| '''' || v_PeriodId || '''' ||',
								'|| '''' || v_ForecastItemId || '''' ||'
							)';
						EXECUTE IMMEDIATE v_SQL1;
					END IF;

					IF (v_PlanAmount <> 0)
					THEN
						v_SQL2 := 'INSERT INTO "ForecastItemValue"
							(
								"Id",
								"CreatedOn",
								"CreatedById",
								"ModifiedOn",
								"ModifiedById",
								"ProcessListeners",
								"ForecastIndicatorId",
								"Value",
								"PeriodId",
								"ForecastItemId"
							)
							VALUES
							(
								"tspkg_Utilities"."fn_CreateGuid"(),
								SYS_EXTRACT_UTC(SYSTIMESTAMP),
								'|| '''' || p_CurrentUserContactId || '''' ||',
								SYS_EXTRACT_UTC(SYSTIMESTAMP),
								'|| '''' || p_CurrentUserContactId || '''' ||',
								0,
								'|| '''' || v_FactPercentIndicatorId || '''' ||',
								CAST(('|| v_FactAmount ||' * 100 / '|| v_PlanAmount ||') AS NUMBER(18, 2)),
								'|| '''' || v_PeriodId || '''' ||',
								'|| '''' || v_ForecastItemId || '''' ||'
							)';
						EXECUTE IMMEDIATE v_SQL2;
					END IF;
					
					IF (v_PotentialAmount <> 0)
					THEN
						v_SQL3 := 'INSERT INTO "ForecastItemValue"
							(
								"Id",
								"CreatedOn",
								"CreatedById",
								"ModifiedOn",
								"ModifiedById",
								"ProcessListeners",
								"ForecastIndicatorId",
								"Value",
								"PeriodId",
								"ForecastItemId"
							)
						VALUES
						(
							"tspkg_Utilities"."fn_CreateGuid"(),
							SYS_EXTRACT_UTC(SYSTIMESTAMP),
							'|| '''' || p_CurrentUserContactId || '''' ||',
							SYS_EXTRACT_UTC(SYSTIMESTAMP),
							'|| '''' || p_CurrentUserContactId || '''' ||',
							0,
							'|| '''' || v_PotentialIndicatorId || '''' ||',
							'|| '''' || v_PotentialAmount || '''' ||',
							'|| '''' || v_PeriodId || '''' ||',
							'|| '''' || v_ForecastItemId || '''' ||'		
						)';
						EXECUTE IMMEDIATE v_SQL3;
					END IF;

				FETCH emp_cur INTO v_ForecastItemId, v_DimensionId, v_DimensionValueId, v_PeriodId, v_StartDate, v_DueDate, v_ColumnName;
			END LOOP;
			END;
		END;
		EXECUTE IMMEDIATE 'DROP TABLE "FactPotentialAmountTable" PURGE';
	END;

END "tspkg_Forecast";
/
