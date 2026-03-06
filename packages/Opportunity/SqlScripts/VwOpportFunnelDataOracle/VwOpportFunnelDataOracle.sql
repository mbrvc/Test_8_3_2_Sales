/*
** Project: BPMonline
** DBMS : Oracle
** Type : View
** Name : VwOpportFunnelData
*/

CREATE OR REPLACE FORCE VIEW "VwOpportFunnelData"
(
	"Id",
	"OpportunityId",
	"fStageId",
	"fStageNumber",
	"fStartDate",
	"fDueDate",
	"fCreatedOn",
	"lStageId",
	"lStageNumber",
	"lStartDate",
	"lDueDate",
	"lCreatedOn",
	"IsInStageConversion"
)
AS
SELECT "f"."OpportunityId" "Id",
	"f"."OpportunityId" "OpportunityId",
	"f"."StageId" "fStageId",
	"fs"."Number" "fStageNumber",
	"f"."StartDate" "fStartDate",
	"f"."DueDate" "fDueDate",
	"f"."CreatedOn" "fCreatedOn",
	"l"."StageId" "lStageId",
	"ls"."Number" "lStageNumber",
	"l"."StartDate" "lStartDate",
	"l"."DueDate" "lDueDate",
	"l"."CreatedOn" "lCreatedOn",
	(CASE
		WHEN "ls"."Number" > "fs"."Number"
			AND ("ls"."End" = 0 OR "ls"."Successful" = 1)
		THEN 1
		ELSE 0
	END) AS "IsInStageConversion"
FROM "OpportunityInStage" "f"
		INNER JOIN "Opportunity" "o"
			ON "o"."Id" = "f"."OpportunityId"
		INNER JOIN "OpportunityStage" "fs"
			ON "f"."StageId" = "fs"."Id"
	LEFT OUTER JOIN "OpportunityInStage" "l"
			ON "f"."CreatedOn" < "l"."CreatedOn" AND "f"."OpportunityId" = "l"."OpportunityId"
		INNER JOIN "OpportunityStage" "ls"
			ON "l"."StageId" = "ls"."Id"
WHERE NOT EXISTS (
	SELECT "t"."Id"
	FROM "OpportunityInStage" "t"
		INNER JOIN "OpportunityStage" "ts"
			ON "t"."StageId" = "ts"."Id"
	WHERE "t"."OpportunityId" = "f"."OpportunityId" AND "t"."CreatedOn" > "f"."CreatedOn"
		AND "t"."CreatedOn" < "l"."CreatedOn"
)

UNION ALL

SELECT "f"."OpportunityId" "Id",
	"f"."OpportunityId" "OpportunityId",
	"f"."StageId" "fStageId",
	"fs"."Number" "fStageNumber",
	"f"."StartDate" "fStartDate",
	"f"."DueDate" "fDueDate",
	"f"."CreatedOn" "fCreatedOn",
	NULL AS "lStageId",
	NULL AS "lStageNumber",
	NULL AS "lStartDate",
	NULL AS "lDueDate",
	NULL AS "lCreatedOn",
	0 AS "IsInStageConversion"
FROM "OpportunityInStage" "f"
	INNER JOIN "Opportunity" "o"
		ON "o"."Id" = "f"."OpportunityId"
	INNER JOIN "OpportunityStage" "fs"
		ON "f"."StageId" = "fs"."Id"
WHERE NOT EXISTS (
	SELECT "t"."Id"
	FROM "OpportunityInStage" "t"
		INNER JOIN "OpportunityStage" "ts"
			ON "t"."StageId" = "ts"."Id"
	WHERE "t"."OpportunityId" = "f"."OpportunityId" AND "t"."CreatedOn" > "f"."CreatedOn"
)
/