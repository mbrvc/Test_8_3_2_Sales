DECLARE @AllEmployees UNIQUEIDENTIFIER = 'A29A3BA5-4B0D-DE11-9A51-005056C00008';
DECLARE @DocumentSchemaUId UNIQUEIDENTIFIER =
		(SELECT TOP 1 [Uid] FROM [SysSchema] WHERE [Name] = 'Document' AND [ExtendParent] = 0);
 
IF (SELECT TOP (1) 1 FROM [SysLic]) IS NOT NULL
	RETURN;
 
IF NOT EXISTS (SELECT
	NULL
	FROM [SysSchemaProperty] P
	LEFT JOIN [SysSchema] S ON S.[Id] = P.[SysSchemaId]
	WHERE S.[UId] = @DocumentSchemaUId
	AND P.[Name] = 'AdministratedByRecords'
	AND P.[Value] = 'True')
BEGIN
	RETURN;
END

IF NOT EXISTS (SELECT
	NULL
	FROM [SysEntitySchemaRecordDefRight]
	WHERE [AuthorSysAdminUnitId] = @AllEmployees
	AND [GranteeSysAdminUnitId] = @AllEmployees
	AND [SubjectSchemaUId] = @DocumentSchemaUId)
BEGIN
	INSERT [SysEntitySchemaRecordDefRight] ([AuthorSysAdminUnitId], [GranteeSysAdminUnitId], [Position], [Operation], [RightLevel], [SubjectSchemaUId])
	VALUES (@AllEmployees, @AllEmployees, 0, 0, 2, @DocumentSchemaUId);
	INSERT [SysEntitySchemaRecordDefRight] ([AuthorSysAdminUnitId], [GranteeSysAdminUnitId], [Position], [Operation], [RightLevel], [SubjectSchemaUId])
	VALUES (@AllEmployees, @AllEmployees, 0, 1, 2, @DocumentSchemaUId);
	INSERT [SysEntitySchemaRecordDefRight] ([AuthorSysAdminUnitId], [GranteeSysAdminUnitId], [Position], [Operation], [RightLevel], [SubjectSchemaUId])
	VALUES (@AllEmployees, @AllEmployees, 0, 2, 2, @DocumentSchemaUId)
END
	