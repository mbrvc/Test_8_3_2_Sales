IF NOT EXISTS(
	SELECT 
		NULL 
	FROM 
		[SysEntitySchemaRecordDefRight] 
	WHERE 
		[AuthorSysAdminUnitId] = 'A29A3BA5-4B0D-DE11-9A51-005056C00008' 
		AND [GranteeSysAdminUnitId] = 'A29A3BA5-4B0D-DE11-9A51-005056C00008' 
		AND [Operation] = 0 
		AND [RightLevel] = 2 
		AND [SubjectSchemaUId] = 'AE46FB87-C02C-4AE8-AD31-A923CDD994CF'
)
BEGIN
	INSERT [SysEntitySchemaRecordDefRight] (
		[Id], 
		[CreatedOn], 
		[ModifiedOn],
		[CreatedById], 
		[ModifiedById], 
		[AuthorSysAdminUnitId], 
		[GranteeSysAdminUnitId], 
		[Position],
		[Operation],
		[RightLevel], 
		[SubjectSchemaUId]) 
	VALUES (
		NEWID(),
		NULL, 
		NULL, 
		NULL,
		NULL, 
		N'A29A3BA5-4B0D-DE11-9A51-005056C00008',
		N'A29A3BA5-4B0D-DE11-9A51-005056C00008',
		0,
		0, 
		2, 
		N'AE46FB87-C02C-4AE8-AD31-A923CDD994CF')
END

IF NOT EXISTS(
	SELECT 
		NULL 
	FROM 
		[SysEntitySchemaRecordDefRight]
	WHERE 
		[AuthorSysAdminUnitId] = 'A29A3BA5-4B0D-DE11-9A51-005056C00008' 
		AND [GranteeSysAdminUnitId] = 'A29A3BA5-4B0D-DE11-9A51-005056C00008' 
		AND [Operation] = 1 
		AND [RightLevel] = 2
		AND [SubjectSchemaUId] = 'AE46FB87-C02C-4AE8-AD31-A923CDD994CF')
BEGIN
	INSERT 
		[SysEntitySchemaRecordDefRight] (
		[Id], 
		[CreatedOn],
		[ModifiedOn],
		[CreatedById],
		[ModifiedById], 
		[AuthorSysAdminUnitId], 
		[GranteeSysAdminUnitId], 
		[Position],
		[Operation], 
		[RightLevel], 
		[SubjectSchemaUId]) 
	VALUES (
		NEWID(), 
		NULL, 
		NULL,
		NULL, 
		NULL, 
		N'A29A3BA5-4B0D-DE11-9A51-005056C00008', 
		N'A29A3BA5-4B0D-DE11-9A51-005056C00008',
		0, 
		1, 
		2, 
		N'AE46FB87-C02C-4AE8-AD31-A923CDD994CF'
)
END
IF NOT EXISTS(
	SELECT 
		NULL 
	FROM
		[SysEntitySchemaRecordDefRight] 
	WHERE 
		[AuthorSysAdminUnitId] = 'A29A3BA5-4B0D-DE11-9A51-005056C00008' 
		AND [GranteeSysAdminUnitId] = 'A29A3BA5-4B0D-DE11-9A51-005056C00008' 
		AND [Operation] = 2 
		AND [RightLevel] = 2 
		AND [SubjectSchemaUId] = 'AE46FB87-C02C-4AE8-AD31-A923CDD994CF')
BEGIN
	INSERT 
		[SysEntitySchemaRecordDefRight] (
			[Id],
			[CreatedOn], 
			[ModifiedOn], 
			[CreatedById], 
			[ModifiedById],
			[AuthorSysAdminUnitId],
			[GranteeSysAdminUnitId], 
			[Position], 
			[Operation], 
			[RightLevel], 
			[SubjectSchemaUId]
	) 
	VALUES (
		NEWID(), 
		NULL, 
		NULL, 
		NULL, 
		NULL, 
		N'A29A3BA5-4B0D-DE11-9A51-005056C00008', 
		N'A29A3BA5-4B0D-DE11-9A51-005056C000088', 
		0,
		2, 
		2, 
		N'AE46FB87-C02C-4AE8-AD31-A923CDD994CF'
	)
END