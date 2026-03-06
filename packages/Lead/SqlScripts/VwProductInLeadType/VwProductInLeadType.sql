/*
** Project: BPMonline
** DBMS : MSSQL 2008
** Type : View
** Name : [VwProductInLeadType]
*/
IF EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[VwProductInLeadType]'))
DROP VIEW [dbo].VwProductInLeadType
GO
CREATE VIEW [dbo].[VwProductInLeadType]
AS
	SELECT [ProductInLeadType].[Id]
		  ,[ProductInLeadType].[CreatedOn]
		  ,[ProductInLeadType].[CreatedById]
		  ,[ProductInLeadType].[ModifiedOn]
		  ,[ProductInLeadType].[ModifiedById]
		  ,[ProductInLeadType].[ProcessListeners]
		  ,[ProductInLeadType].[ProductId]
		  ,[ProductInLeadType].[LeadTypeId]
		  ,[ProductInLeadType].[ProductFolderId]
			,CASE 
				WHEN [ProductInLeadType].[ProductId] IS NOT NULL THEN [Product].[Name]
				WHEN [ProductInLeadType].[ProductFolderId] IS NOT NULL THEN [ProductFolder].[Name]
				ELSE ''
			END [Name]
			,CASE 
				WHEN [ProductInLeadType].[ProductId] IS NOT NULL THEN CAST('121D5BE0-C966-4609-A921-224DC988F35B' AS UNIQUEIDENTIFIER) --#######
				WHEN [ProductInLeadType].[ProductFolderId] IS NOT NULL THEN CAST('459925E3-3792-413F-9487-4013B7DC0A4D' AS UNIQUEIDENTIFIER) -- ###### #########
				ELSE CAST(NULL AS UNIQUEIDENTIFIER)
			END [ProductTypeInLeadTypeId]
	FROM [ProductInLeadType]
	LEFT JOIN [Product] ON [Product].[Id] = [ProductInLeadType].[ProductId]
	LEFT JOIN [ProductFolder] ON [ProductFolder].[Id] = [ProductInLeadType].[ProductFolderId]
GO