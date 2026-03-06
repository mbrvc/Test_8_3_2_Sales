BEGIN
	DECLARE @OrderSchemaUId UNIQUEIDENTIFIER = 
		(SELECT TOP 1 Uid FROM SysSchema WHERE Name = 'Order' AND ExtendParent = 0);
	DECLARE @AllEmployees UNIQUEIDENTIFIER = 'A29A3BA5-4B0D-DE11-9A51-005056C00008';
	DECLARE @PartnerPortalUsers UNIQUEIDENTIFIER = '3017AE20-8E3C-40F6-A465-1920F7143C0F';
	DECLARE @AdministratedByRecords nvarchar(5) = 'True';
	DECLARE @CanReadRecord BIT = 1;
	DECLARE @CanEditRecord BIT = 1;
	DECLARE @CanDeleteRecord BIT = 1;
	EXEC [dbo].[tsp_AddSysEntityRecordDefaultRights] @OrderSchemaUId, @AdministratedByRecords, @PartnerPortalUsers,
		@AllEmployees, @CanReadRecord, @CanEditRecord, @CanDeleteRecord;
END;