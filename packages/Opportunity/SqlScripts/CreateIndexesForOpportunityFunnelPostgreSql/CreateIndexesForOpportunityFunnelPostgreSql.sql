DO $$
BEGIN
	CREATE INDEX IF NOT EXISTS IxOpportunityInStageDate
		ON "OpportunityInStage" ("StageId", "StartDate", "OpportunityId", "DueDate");
	CREATE INDEX IF NOT EXISTS IxOpportunityInStageHistory
		ON "OpportunityInStage" ("Historical", "StartDate", "OpportunityId", "StageId");
	CREATE INDEX IF NOT EXISTS IxOpportunityBudget
		ON "Opportunity" ("Id", "Budget");
END;
$$;
