/*
** Project: BPMonline
** DBMS : MSSQL 2008
** Type : View
** Name : VwOpportFunnelData
*/
IF (OBJECT_ID('VwOpportFunnelData','V') IS NOT NULL)
BEGIN
	DROP VIEW [dbo].[VwOpportFunnelData]
END
GO

IF (OBJECT_ID('VwOpportFunnelData','U') IS NOT NULL)
BEGIN
	DROP TABLE [dbo].[VwOpportFunnelData]
END
GO

CREATE VIEW [dbo].[VwOpportFunnelData]
AS

SELECT f.[OpportunityId] Id, f.[OpportunityId] OpportunityId,
	f.[StageId] fStageId, fs.[Number] fStageNumber,
	f.[StartDate] fStartDate, f.[DueDate] fDueDate, f.[CreatedOn] fCreatedOn,
	l.[StageId] lStageId, ls.[Number] lStageNumber,
	l.[StartDate] lStartDate, l.[DueDate] lDueDate, l.[CreatedOn] lCreatedOn,
	(CASE
		WHEN ls.[Number] > fs.[Number]
			AND (ls.[End] = 0 OR ls.[Successful] = 1)
		THEN 1
		ELSE 0
	END) AS [IsInStageConversion]
FROM [dbo].[OpportunityInStage] f WITH (NOLOCK)
		INNER JOIN [dbo].[Opportunity] o WITH (NOLOCK)
			ON o.[Id] = f.[OpportunityId]
		INNER JOIN [dbo].[OpportunityStage] fs WITH (NOLOCK)
			ON f.[StageId] = fs.[Id]
	LEFT OUTER JOIN [dbo].[OpportunityInStage] l WITH (NOLOCK)
			ON f.[CreatedOn] < l.[CreatedOn] AND f.[OpportunityId] = l.[OpportunityId]
		INNER JOIN [dbo].[OpportunityStage] ls WITH (NOLOCK)
			ON l.[StageId] = ls.[Id]
WHERE NOT EXISTS (
	SELECT t.[Id]
	FROM [dbo].[OpportunityInStage] t WITH (NOLOCK)
		INNER JOIN [dbo].[OpportunityStage] ts WITH (NOLOCK)
			ON t.[StageId] = ts.[Id]
	WHERE t.[OpportunityId] = f.[OpportunityId] AND t.[CreatedOn] > f.[CreatedOn]
		AND t.[CreatedOn] < l.[CreatedOn]
)

UNION ALL

SELECT f.[OpportunityId] Id, f.[OpportunityId] OpportunityId,
	f.[StageId] fStageId, fs.[Number] fStageNumber,
	f.[StartDate] fStartDate, f.[DueDate] fDueDate, f.[CreatedOn] fCreatedOn,
	NULL lStageId, NULL lStageNumber,
	NULL lStartDate, NULL lDueDate, NULL lCreatedOn,
	0 AS [IsInStageConversion]
FROM [dbo].[OpportunityInStage] f WITH (NOLOCK)
	INNER JOIN [dbo].[Opportunity] o WITH (NOLOCK)
		ON o.[Id] = f.[OpportunityId]
	INNER JOIN [dbo].[OpportunityStage] fs WITH (NOLOCK)
		ON f.[StageId] = fs.[Id]
WHERE NOT EXISTS (
	SELECT t.[Id]
	FROM [dbo].[OpportunityInStage] t WITH (NOLOCK)
		INNER JOIN [dbo].[OpportunityStage] ts WITH (NOLOCK)
			ON t.[StageId] = ts.[Id]
	WHERE t.[OpportunityId] = f.[OpportunityId] AND t.[CreatedOn] > f.[CreatedOn]
)

GO