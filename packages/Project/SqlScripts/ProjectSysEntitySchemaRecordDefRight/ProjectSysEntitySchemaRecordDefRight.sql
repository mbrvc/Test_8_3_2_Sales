IF NOT EXISTS (SELECT
    1
  FROM [SysEntitySchemaRecordDefRight]
  WHERE [AuthorSysAdminUnitId] = 'A29A3BA5-4B0D-DE11-9A51-005056C00008'
	  AND [GranteeSysAdminUnitId] = 'A29A3BA5-4B0D-DE11-9A51-005056C00008'
	  AND [Operation] = 0
	  AND [RightLevel] = 1
	  AND [SubjectSchemaUId] = 'A11D7FA4-9946-494C-AE41-2169844D29BE')
  INSERT INTO [SysEntitySchemaRecordDefRight] ([AuthorSysAdminUnitId], [GranteeSysAdminUnitId], [Position], [Operation], [RightLevel], [SubjectSchemaUId])
    VALUES ('A29A3BA5-4B0D-DE11-9A51-005056C00008', 'A29A3BA5-4B0D-DE11-9A51-005056C00008', 2, 0, 1, 'A11D7FA4-9946-494C-AE41-2169844D29BE');

IF NOT EXISTS (SELECT
    1
  FROM [SysEntitySchemaRecordDefRight]
  WHERE [AuthorSysAdminUnitId] = 'A29A3BA5-4B0D-DE11-9A51-005056C00008'
	  AND [GranteeSysAdminUnitId] = 'A29A3BA5-4B0D-DE11-9A51-005056C00008'
	  AND [Operation] = 1
	  AND [RightLevel] = 1
	  AND [SubjectSchemaUId] = 'A11D7FA4-9946-494C-AE41-2169844D29BE')
  INSERT INTO [SysEntitySchemaRecordDefRight] ([AuthorSysAdminUnitId], [GranteeSysAdminUnitId], [Position], [Operation], [RightLevel], [SubjectSchemaUId])
    VALUES ('A29A3BA5-4B0D-DE11-9A51-005056C00008', 'A29A3BA5-4B0D-DE11-9A51-005056C00008', 1, 1, 1, 'A11D7FA4-9946-494C-AE41-2169844D29BE');

IF NOT EXISTS (SELECT
    1
  FROM [SysEntitySchemaRecordDefRight]
  WHERE [AuthorSysAdminUnitId] = 'A29A3BA5-4B0D-DE11-9A51-005056C00008'
	  AND [GranteeSysAdminUnitId] = 'A29A3BA5-4B0D-DE11-9A51-005056C00008'
	  AND [Operation] = 2
	  AND [RightLevel] = 1
	  AND [SubjectSchemaUId] = 'A11D7FA4-9946-494C-AE41-2169844D29BE')
  INSERT INTO [SysEntitySchemaRecordDefRight] ([AuthorSysAdminUnitId], [GranteeSysAdminUnitId], [Position], [Operation], [RightLevel], [SubjectSchemaUId])
    VALUES ('A29A3BA5-4B0D-DE11-9A51-005056C00008', 'A29A3BA5-4B0D-DE11-9A51-005056C00008', 0, 2, 1, 'A11D7FA4-9946-494C-AE41-2169844D29BE');