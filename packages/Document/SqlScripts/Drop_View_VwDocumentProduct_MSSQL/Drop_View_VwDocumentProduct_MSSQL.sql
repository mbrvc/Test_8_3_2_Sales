IF(OBJECT_ID(N'VwDocumentProduct')) IS NOT NULL
BEGIN
	DROP VIEW [dbo].[VwDocumentProduct]
END
GO 

IF(OBJECT_ID(N'VwCompleteRemindingEntities_InvoiceParent')) IS NOT NULL
BEGIN
	DROP VIEW [dbo].[VwCompleteRemindingEntities_InvoiceParent]
END
GO 