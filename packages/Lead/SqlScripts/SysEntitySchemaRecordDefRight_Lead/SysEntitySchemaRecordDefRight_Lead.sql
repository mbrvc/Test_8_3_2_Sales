IF NOT EXISTS (SELECT NULL FROM [SysSchemaProperty] P LEFT JOIN [SysSchema] S ON S.Id = P.SysSchemaId WHERE S.UId = '41AF89E9-750B-4EBB-8CAC-FF39B64841EC' AND P.Name = 'AdministratedByRecords' AND P.Value = 'True')
BEGIN
	RETURN
END

IF NOT EXISTS(SELECT NULL FROM [SysEntitySchemaRecordDefRight] WHERE [AuthorSysAdminUnitId] = 'a29a3ba5-4b0d-de11-9a51-005056c00008' AND [GranteeSysAdminUnitId] = 'a29a3ba5-4b0d-de11-9a51-005056c00008' AND [Operation] = 0 AND [RightLevel] = 2 AND [SubjectSchemaUId] = '41AF89E9-750B-4EBB-8CAC-FF39B64841EC')
BEGIN
	INSERT [dbo].[SysEntitySchemaRecordDefRight] ([Id], [CreatedOn], [ModifiedOn], [CreatedById], [ModifiedById], [AuthorSysAdminUnitId], [GranteeSysAdminUnitId], [Position], [Operation], [RightLevel], [SubjectSchemaUId]) 
	VALUES (NEWID(), NULL, NULL, NULL, NULL, N'a29a3ba5-4b0d-de11-9a51-005056c00008', N'a29a3ba5-4b0d-de11-9a51-005056c00008', 0, 0, 2, N'41AF89E9-750B-4EBB-8CAC-FF39B64841EC')
END

IF NOT EXISTS(SELECT NULL FROM [SysEntitySchemaRecordDefRight] WHERE [AuthorSysAdminUnitId] = 'a29a3ba5-4b0d-de11-9a51-005056c00008' AND [GranteeSysAdminUnitId] = 'a29a3ba5-4b0d-de11-9a51-005056c00008' AND [Operation] = 1 AND [RightLevel] = 2 AND [SubjectSchemaUId] = '41AF89E9-750B-4EBB-8CAC-FF39B64841EC')
BEGIN
	INSERT [dbo].[SysEntitySchemaRecordDefRight] ([Id], [CreatedOn], [ModifiedOn], [CreatedById], [ModifiedById], [AuthorSysAdminUnitId], [GranteeSysAdminUnitId], [Position], [Operation], [RightLevel], [SubjectSchemaUId]) 
	VALUES (NEWID(), NULL, NULL, NULL, NULL, N'a29a3ba5-4b0d-de11-9a51-005056c00008', N'a29a3ba5-4b0d-de11-9a51-005056c00008', 0, 1, 2, N'41AF89E9-750B-4EBB-8CAC-FF39B64841EC')
END

IF NOT EXISTS(SELECT NULL FROM [SysEntitySchemaRecordDefRight] WHERE [AuthorSysAdminUnitId] = 'a29a3ba5-4b0d-de11-9a51-005056c00008' AND [GranteeSysAdminUnitId] = 'a29a3ba5-4b0d-de11-9a51-005056c00008' AND [Operation] = 2 AND [RightLevel] = 2 AND [SubjectSchemaUId] = '41AF89E9-750B-4EBB-8CAC-FF39B64841EC')
BEGIN
	INSERT [dbo].[SysEntitySchemaRecordDefRight] ([Id], [CreatedOn], [ModifiedOn], [CreatedById], [ModifiedById], [AuthorSysAdminUnitId], [GranteeSysAdminUnitId], [Position], [Operation], [RightLevel], [SubjectSchemaUId]) 
	VALUES (NEWID(), NULL, NULL, NULL, NULL, N'a29a3ba5-4b0d-de11-9a51-005056c00008', N'a29a3ba5-4b0d-de11-9a51-005056c00008', 0, 2, 2, N'41AF89E9-750B-4EBB-8CAC-FF39B64841EC')
END