IF OBJECT_ID('dbo.VwContactCleanDataValues', 'V') IS NOT NULL
BEGIN
	DROP VIEW dbo.VwContactCleanDataValues
END
GO

CREATE VIEW [dbo].[VwContactCleanDataValues]
WITH SCHEMABINDING AS 
SELECT
	[C].[Id] AS [Id],	
	dbo.fn_NormalizeFullName([C].[Name]) AS Name
	FROM [dbo].[Contact] C
	
GO

CREATE UNIQUE CLUSTERED INDEX [IVwContactCleanDataValues_Name_Id] 
ON [dbo].[VwContactCleanDataValues]
(
	[Name], [Id]
)