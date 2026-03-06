BEGIN
	DECLARE @SchemaUId UNIQUEIDENTIFIER = 'B1C1B584-6646-4697-8351-147120056217';
	DECLARE @All_Employees UNIQUEIDENTIFIER = 'A29A3BA5-4B0D-DE11-9A51-005056C00008';
	DECLARE @AdministratedByRecords nvarchar(5) = 'True';
	DECLARE @CanReadRecord BIT = 1;
	DECLARE @CanEditRecord BIT = 0;
	DECLARE @CanDeleteRecord BIT = 0;
	EXEC [dbo].[tsp_AddSysEntityRecordDefaultRights] @SchemaUId, @AdministratedByRecords, @All_Employees, @All_Employees, @CanReadRecord, @CanEditRecord, @CanDeleteRecord;
END;