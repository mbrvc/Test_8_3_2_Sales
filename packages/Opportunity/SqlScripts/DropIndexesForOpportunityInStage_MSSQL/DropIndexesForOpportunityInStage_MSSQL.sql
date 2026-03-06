IF EXISTS (SELECT 1 
FROM [sys].[indexes] 
WHERE [name]='IxOpportunityInStageDate' AND object_id = OBJECT_ID('dbo.OpportunityInStage')) BEGIN
	DROP INDEX [IxOpportunityInStageDate] ON [dbo].[OpportunityInStage];
END;

IF EXISTS (SELECT 1 
FROM [sys].[indexes] 
WHERE [name]='IxOpportunityInStageHistory' AND object_id = OBJECT_ID('dbo.OpportunityInStage')) BEGIN
	DROP INDEX [IxOpportunityInStageHistory] ON [dbo].[OpportunityInStage];
END;