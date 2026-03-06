IF EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[VwVisa]'))
DROP VIEW dbo.[VwVisa];
GO

CREATE VIEW dbo.[VwVisa]
AS
SELECT TOP 0
	'' AS [Id]
	, getdate() AS [CreatedOn]
	, '' AS [CreatedById]
	, getdate() AS [ModifiedOn]
	, '' AS [ModifiedById]
	, 0 AS [ProcessListeners]
	, '' AS [Objective]
	, '' AS [VisaOwnerId]
	, 0 AS [IsAllowedToDelegate]
	, '' AS [DelegatedFromId]
	, '' AS [StatusId]
	, '' AS [SetById]
	, getdate() AS [SetDate]
	, 0 AS [IsCanceled]
	, '' AS [Comment]
	, '' AS [VisaSchemaName]
	, '' AS [Title]
	, '' AS [VisaObjectId]
	, '' AS [VisaSchemaTypeId]
	, '' AS [VisaTypeName]
	, '' AS [VisaSchemaCaption];
GO

IF EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[VwVisaContractVisaParent]'))
DROP VIEW [dbo].[VwVisaContractVisaParent];
GO

EXEC sp_rename 'VwVisa', 'VwVisaContractVisaParent';
GO

CREATE VIEW [dbo].[VwVisa]
	AS
	WITH [HierarchicalSelect] AS
	(SELECT Id ,Id AS sourceId,'1' AS IsFirst FROM [SysAdminUnit]
	UNION ALL
	SELECT p.Id,P2_2.sourceId, '0' AS IsFirst
	FROM  [SysAdminUnit] AS p 
	INNER JOIN [HierarchicalSelect] AS P2_2 ON p.ParentRoleId = P2_2.Id)
	SELECT DISTINCT
		[ContractVisa].[Id]
		,[ContractVisa].[CreatedOn]
		,[ContractVisa].[CreatedById]
		,[ContractVisa].[ModifiedOn]
		,[ContractVisa].[ModifiedById]
		,[ContractVisa].[ProcessListeners]
		,[ContractVisa].[Objective]
		,CAST(	CASE 
				WHEN [SysUserInRole].SysUserId IS NULL THEN [ContractVisa].[VisaOwnerId]
				ELSE [SysUserInRole].SysUserId 
			End
			AS uniqueidentifier) AS [VisaOwnerId]
		,[ContractVisa].[IsAllowedToDelegate]
		,[ContractVisa].[DelegatedFromId]
		,[ContractVisa].[StatusId]
		,[ContractVisa].[SetById]
		,[ContractVisa].[SetDate]
		,[ContractVisa].[IsCanceled]
		,[ContractVisa].[Comment]
		,'Contract' AS [VisaSchemaName]
		,[Contract].[Number] AS [Title]
		,[Contract].[Id] AS [VisaObjectId]
		,NULL AS [VisaSchemaTypeId]
		,'' AS [VisaTypeName]
		,CASE  (SELECT 1 
				FROM [SysSchemaLcz]
				WHERE SysCultureId = [SysAdminUnit].SysCultureId
				AND RecordId = [ss].Id)
			WHEN 1
			THEN (	SELECT Caption 
					FROM [SysSchemaLcz]	
					WHERE RecordId = [ss].Id)
			ELSE (	SELECT Caption 
					FROM [SysSchema]		
					WHERE Id = [ss].Id)
		END AS [VisaSchemaCaption]
	FROM [ContractVisa]
	INNER JOIN [Contract] ON [Contract].[Id] = [ContractVisa].[ContractId]
	INNER JOIN [HierarchicalSelect] ON [ContractVisa].[VisaOwnerId] = [HierarchicalSelect].sourceId
	LEFT OUTER JOIN [SysUserInRole] ON [SysUserInRole].SysRoleId = [HierarchicalSelect].Id
	INNER JOIN [SysSchema] [ss] ON [ss].[Name] = 'Contract'
	INNER JOIN [SysAdminUnit] ON [SysAdminUnit].Id = [ContractVisa].VisaOwnerId
	INNER JOIN [SysCulture] ON [SysCulture].Id = [SysAdminUnit].SysCultureId
	UNION
	SELECT 
		[Id]
		,[CreatedOn]
		,[CreatedById]
		,[ModifiedOn]
		,[ModifiedById]
		,[ProcessListeners]
		,[Objective]
		,[VisaOwnerId]
		,[IsAllowedToDelegate]
		,[DelegatedFromId]
		,[StatusId]
		,[SetById]
		,[SetDate]
		,[IsCanceled]
		,[Comment]
		,[VisaSchemaName]
		,[Title]
		,[VisaObjectId]
		,[VisaSchemaTypeId]
		,[VisaTypeName]
		,[VisaSchemaCaption] 
	FROM [VwVisaContractVisaParent]
GO