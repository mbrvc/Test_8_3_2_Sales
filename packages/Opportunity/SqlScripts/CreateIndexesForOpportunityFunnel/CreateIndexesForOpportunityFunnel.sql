IF NOT EXISTS (SELECT i.index_id
				FROM sys.indexes i
				WHERE i.name = 'IxOpportunityInStageDate'
				AND i.[object_id] = OBJECT_ID('OpportunityInStage'))
BEGIN
	CREATE NONCLUSTERED INDEX IxOpportunityInStageDate ON OpportunityInStage (StageId, StartDate) INCLUDE (OpportunityId, DueDate)
END
GO
IF NOT EXISTS (SELECT i.index_id
				FROM sys.indexes i
				WHERE i.name = 'IxOpportunityInStageHistory'
				AND i.[object_id] = OBJECT_ID('OpportunityInStage'))
BEGIN
	CREATE NONCLUSTERED INDEX IxOpportunityInStageHistory ON OpportunityInStage (Historical, StartDate) INCLUDE (OpportunityId, StageId)
END
GO
IF NOT EXISTS (SELECT i.index_id
				FROM sys.indexes i
				WHERE i.name = 'IxOpportunityBudget'
				AND i.[object_id] = OBJECT_ID('Opportunity'))
BEGIN
	CREATE NONCLUSTERED INDEX IxOpportunityBudget ON Opportunity (Id) INCLUDE (Budget)
END
GO