IF OBJECT_ID('dbo.VwAccountCommunicationCleanDataValues', 'V') IS NOT NULL
BEGIN
	DROP VIEW [dbo].[VwAccountCommunicationCleanDataValues]
END
GO

CREATE VIEW [dbo].[VwAccountCommunicationCleanDataValues]
WITH SCHEMABINDING AS 
SELECT
	[AC].[Id] AS [Id],
	[AC].[CommunicationTypeId] AS [CommunicationTypeId],
	[AC].[AccountId] AS [AccountId],
	CASE WHEN [AC].[CommunicationTypeId] = 'EE1C85C3-CFCB-DF11-9B2A-001D60E938C6' 
		THEN [dbo].[fn_NormalizeString]([AC].[Number], N'0-9a-zа-яא-ת@_.') 
			WHEN [AC].[CommunicationTypeId] = '6A8BA927-67CC-DF11-9B2A-001D60E938C6' 	
		THEN [dbo].[fn_ExtractDomainFromUrl]([AC].[Number])
	ELSE [AC].[Number] END AS [Number],
	SUBSTRING(AC.SearchNumber, 0 , 10) AS SearchNumber
	FROM [dbo].[AccountCommunication] AC 
	WHERE [AC].[CommunicationTypeId] IN (
		'0DA6A26B-D7BC-DF11-B00F-001D60E938C6' /*Home phone*/,
		'3DDDB3CC-53EE-49C4-A71F-E9E257F59E49' /*Business phone*/,
		'D4A2DC80-30CA-DF11-9B2A-001D60E938C6' /*Mobile phone*/,
		'E9D91E45-8D92-4E38-95A0-EF8AA28C9E7A' /*Extension phone*/,
		'6A3FB10C-67CC-DF11-9B2A-001D60E938C6' /*Primary phone*/,
		'2B387201-67CC-DF11-9B2A-001D60E938C6' /*Alternate phone*/,
		'EE1C85C3-CFCB-DF11-9B2A-001D60E938C6' /*Email*/,
		'6A8BA927-67CC-DF11-9B2A-001D60E938C6' /*Web*/
	)
GO

CREATE UNIQUE CLUSTERED INDEX [IVwAccountCommunicationCleanDataValues_ContactCommunicationId] 
	ON [dbo].[VwAccountCommunicationCleanDataValues]
(
	[AccountId], [Id]
) 

CREATE NONCLUSTERED INDEX [IVwAccountCommunicationCleanDataValues_Number] 
	ON [dbo].[VwAccountCommunicationCleanDataValues]
(
	[Number] ASC
)
INCLUDE ([AccountId]) 

CREATE NONCLUSTERED INDEX [IVwAccountCommunicationCleanDataValues_SearchNumber] 
	ON [dbo].[VwAccountCommunicationCleanDataValues]
(
	[SearchNumber] ASC
)
INCLUDE ([AccountId])