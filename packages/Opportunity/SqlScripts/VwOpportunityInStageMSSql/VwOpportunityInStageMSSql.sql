/*
** Project: BPMonline
** DBMS : MSSQL 2008
** Type : View
** Name : VwOpportunityInStage
*/
IF EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[VwOpportunityInStage]'))
	DROP VIEW [dbo].[VwOpportunityInStage]
GO

CREATE VIEW [dbo].[VwOpportunityInStage]
AS 
SELECT s.[OpportunityId] AS Id,
	s.[CreatedOn],
	s.[CreatedById],
	s.[ModifiedOn],
	s.[ModifiedById],
	s.[ProcessListeners],
	s.[OpportunityId],
	s.[StageId],
	s.[StartDate],
	s.[DueDate],
	s.[OwnerId],
	s.[Comments],
	st.[Name],
	st.[Number] AS StageNumber,
	ISNULL([Opportunity].[Budget], 0) AS Amount,
	(SELECT [Symbol] FROM [Currency] WHERE [Id] =
		(SELECT GuidValue FROM SysSettingsValue
		WHERE SysSettingsId = (SELECT TOP 1 Id FROM SysSettings WHERE Code = 'PrimaryCurrency')
			AND IsDef = 1)) AS [PrimaryCurrencySymbol]
FROM [dbo].[OpportunityInStage] s WITH (NOLOCK)
	INNER JOIN [dbo].[Opportunity] WITH (NOLOCK)
		ON [Opportunity].[Id] = s.[OpportunityId]
	INNER JOIN (
				SELECT [Id] FROM (
					SELECT [Id], ROW_NUMBER() OVER(PARTITION BY [OpportunityId], [StageId] ORDER BY [StartDate] DESC, [CreatedOn] DESC, [Id]) Pos
					FROM [dbo].[OpportunityInStage] WITH (NOLOCK)
				) LastStage
				WHERE LastStage.Pos = 1
				) sub
		ON sub.[Id] = s.[Id],
	[dbo].[OpportunityStage] st WITH (NOLOCK)
	WHERE st.[Id] = s.[StageId]
GO