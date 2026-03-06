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

IF EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[VwVisaOrderVisaParent]'))
DROP VIEW [dbo].[VwVisaOrderVisaParent];
GO

EXEC sp_rename 'VwVisa', 'VwVisaOrderVisaParent';
GO

CREATE VIEW [dbo].[VwVisa]
	AS
	WITH [HierarchicalSelect] AS
	(SELECT Id ,Id as sourceId,'1' AS IsFirst FROM [SysAdminUnit]
		UNION ALL
		SELECT p.Id,P2_2.sourceId, '0' AS IsFirst
		FROM  [SysAdminUnit] AS p 
		INNER JOIN [HierarchicalSelect] AS P2_2 ON p.ParentRoleId = P2_2.Id)
	select distinct
		[OrderVisa].[Id]
		,[OrderVisa].[CreatedOn]
		,[OrderVisa].[CreatedById]
		,[OrderVisa].[ModifiedOn]
		,[OrderVisa].[ModifiedById]
		,[OrderVisa].[ProcessListeners]
		,[OrderVisa].[Objective]
		,CAST(	CASE 
					WHEN [SysUserInRole].SysUserId is null THEN [OrderVisa].[VisaOwnerId]
					else [SysUserInRole].SysUserId 
				End
				AS uniqueidentifier) AS [VisaOwnerId]
		,[OrderVisa].[IsAllowedToDelegate]
		,[OrderVisa].[DelegatedFromId]
		,[OrderVisa].[StatusId]
		,[OrderVisa].[SetById]
		,[OrderVisa].[SetDate]
		,[OrderVisa].[IsCanceled]
		,[OrderVisa].[Comment]
		,'Order' AS [VisaSchemaName]
		,[Order].[Number] AS [Title]
		,[Order].[Id] AS [VisaObjectId]
		,null AS [VisaSchemaTypeId]
		,'' AS [VisaTypeName]
		,CASE  (SELECT 1 FROM [SysSchemaLcz]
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
	FROM [OrderVisa]
	INNER JOIN [Order] ON [Order].[Id] = [OrderVisa].[OrderId]
	INNER JOIN [HierarchicalSelect] ON [OrderVisa].[VisaOwnerId] = [HierarchicalSelect].sourceId
	LEFT OUTER JOIN [SysUserInRole] ON [SysUserInRole].SysRoleId = [HierarchicalSelect].Id
	INNER JOIN [SysSchema] [ss] ON [ss].[Name] = 'Order'
	INNER JOIN [SysAdminUnit] ON [SysAdminUnit].Id = [OrderVisa].VisaOwnerId
	INNER JOIN [SysCulture] ON [SysCulture].Id = [SysAdminUnit].SysCultureId
	UNION
	SELECT DISTINCT
		[InvoiceVisa].[Id]
		,[InvoiceVisa].[CreatedOn]
		,[InvoiceVisa].[CreatedById]
		,[InvoiceVisa].[ModifiedOn]
		,[InvoiceVisa].[ModifiedById]
		,[InvoiceVisa].[ProcessListeners]
		,[InvoiceVisa].[Objective]
		,CAST(	CASE 
					WHEN SysUserInRole.SysUserId IS NULL THEN [InvoiceVisa].[VisaOwnerId]
					ELSE SysUserInRole.SysUserId 
				End
				AS uniqueidentifier) AS [VisaOwnerId]
		,[InvoiceVisa].[IsAllowedToDelegate]
		,[InvoiceVisa].[DelegatedFromId]
		,[InvoiceVisa].[StatusId]
		,[InvoiceVisa].[SetById]
		,[InvoiceVisa].[SetDate]
		,[InvoiceVisa].[IsCanceled]
		,[InvoiceVisa].[Comment]
		,'Invoice' AS [VisaSchemaName]
		,[Invoice].[Number] AS [Title]
		,[Invoice].[Id] AS [VisaObjectId]
		,NULL AS [VisaSchemaTypeId]
		,'' AS [VisaTypeName]
		,CASE  (SELECT 1 FROM [SysSchemaLcz]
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
	FROM [InvoiceVisa]
	INNER JOIN [Invoice] ON [Invoice].[Id] = [InvoiceVisa].[InvoiceId]
	INNER JOIN [HierarchicalSelect] ON [InvoiceVisa].[VisaOwnerId] = [HierarchicalSelect].sourceId
	LEFT OUTER JOIN [SysUserInRole] ON [SysUserInRole].SysRoleId = [HierarchicalSelect].Id
	INNER JOIN [SysSchema] [ss] ON [ss].[Name] = 'Invoice'
	INNER JOIN [SysAdminUnit] ON [SysAdminUnit].Id = [InvoiceVisa].VisaOwnerId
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
	FROM [VwVisaOrderVisaParent]
GO
