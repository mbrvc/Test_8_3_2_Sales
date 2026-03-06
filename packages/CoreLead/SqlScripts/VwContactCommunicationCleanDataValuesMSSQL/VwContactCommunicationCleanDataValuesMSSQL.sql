IF OBJECT_ID('dbo.VwContactCommunicationCleanDataValues', 'V') IS NOT NULL
BEGIN
	DROP VIEW [dbo].[VwContactCommunicationCleanDataValues]
END
GO

CREATE VIEW [dbo].[VwContactCommunicationCleanDataValues]
WITH SCHEMABINDING AS 
SELECT
	[CC].[Id],
	[CC].[CommunicationTypeId] AS [CommunicationTypeId],
	[CC].[ContactId] AS [ContactId],
	CASE WHEN [CC].[CommunicationTypeId] = 'EE1C85C3-CFCB-DF11-9B2A-001D60E938C6'
		THEN [dbo].[fn_NormalizeString]([CC].[Number], N'0-9a-zа-яא-ת@_.')
			WHEN [CC].[CommunicationTypeId] = '6A8BA927-67CC-DF11-9B2A-001D60E938C6'
		THEN [dbo].[fn_ExtractDomainFromUrl]([CC].[Number])
	ELSE [CC].[Number] END AS [Number],
	SUBSTRING(CC.SearchNumber, 0 , 10) AS SearchNumber
	FROM [dbo].[ContactCommunication] CC 
	WHERE [CC].[CommunicationTypeId] IN (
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

CREATE UNIQUE CLUSTERED INDEX [IVwContactCommunicationCleanDataValues_ContactCommunicationId] 
	ON [dbo].[VwContactCommunicationCleanDataValues]
(
	[ContactId], [Id]
) 

CREATE NONCLUSTERED INDEX [IVwContactCommunicationCleanDataValues_Number] 
	ON [dbo].[VwContactCommunicationCleanDataValues]
(
	[Number] ASC
)
INCLUDE ([ContactId]) 

CREATE NONCLUSTERED INDEX [IVwContactCommunicationCleanDataValues_SearchNumber] 
	ON [dbo].[VwContactCommunicationCleanDataValues]
(
	[SearchNumber] ASC
)
INCLUDE ([ContactId])