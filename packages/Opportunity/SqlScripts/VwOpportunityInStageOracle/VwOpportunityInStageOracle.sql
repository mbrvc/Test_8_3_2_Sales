/*
** Project: BPMonline
** DBMS : Oracle
** Type : View
** Name : VwOpportunityInStage
*/

CREATE OR REPLACE FORCE VIEW "VwOpportunityInStage"
(
	"Id",
	"CreatedOn",
	"CreatedById",
	"ModifiedOn",
	"ModifiedById",
	"ProcessListeners",
	"OpportunityId",
	"StageId",
	"StartDate",
	"DueDate",
	"OwnerId",
	"Comments",
	"Name",
	"StageNumber",
	"Amount",
	"PrimaryCurrencySymbol"
)
AS
SELECT "OpportunityInStage"."OpportunityId" AS "Id",
		"OpportunityInStage"."CreatedOn",
		"OpportunityInStage"."CreatedById",
		"OpportunityInStage"."ModifiedOn",
		"OpportunityInStage"."ModifiedById",
		"OpportunityInStage"."ProcessListeners",
		"OpportunityInStage"."OpportunityId",
		"OpportunityInStage"."StageId",
		"OpportunityInStage"."StartDate",
		"OpportunityInStage"."DueDate",
		"OpportunityInStage"."OwnerId",
		"OpportunityInStage"."Comments",
		"OpportunityStage"."Name",
		"OpportunityStage"."Number" AS "StageNumber",
		NVL("Opportunity"."Budget", 0) AS "Amount",
		(SELECT "Currency"."Symbol" FROM "Currency" WHERE "Currency"."Id" =
			(SELECT "SysSettingsValue"."GuidValue" FROM "SysSettingsValue"
				WHERE "SysSettingsValue"."SysSettingsId" = (SELECT "SysSettings"."Id" FROM "SysSettings" WHERE "SysSettings"."Code" = 'PrimaryCurrency')
					AND "SysSettingsValue"."IsDef" = 1)) AS "PrimaryCurrencySymbol"
FROM "OpportunityInStage"
	INNER JOIN "Opportunity" ON "Opportunity"."Id" = "OpportunityInStage"."OpportunityId"
	INNER JOIN (
			  SELECT "Id" FROM (
					SELECT "Id", ROW_NUMBER() OVER(PARTITION BY "OpportunityId", "StageId" ORDER BY "StartDate" DESC, "CreatedOn" DESC, "Id") "Pos"
					FROM "OpportunityInStage"
				) "LastStage"
				WHERE "LastStage"."Pos" = 1
			  ) sub
	ON sub."Id" = "OpportunityInStage"."Id",
	"OpportunityStage"
WHERE "OpportunityInStage"."StageId" = "OpportunityStage"."Id"
/
