DECLARE @SysAdminUnit_PRMPortalUsers_Id UNIQUEIDENTIFIER = '{3017ae20-8e3c-40f6-a465-1920f7143c0f}';
DECLARE @SysAdminUnit_Partners_Id UNIQUEIDENTIFIER = '{9827231b-d14a-4a41-b6bd-876ae68b7381}';

ALTER TABLE [SysAdminUnit] DISABLE TRIGGER [TRSysAdminUnitRoot];
IF NOT EXISTS (SELECT NULL FROM [SysAdminUnit] WHERE Id = @SysAdminUnit_PRMPortalUsers_Id)
BEGIN
	INSERT INTO [SysAdminUnit] (Id, Name, ParentRoleId, SysAdminUnitTypeValue,  Active, ConnectionType)
	VALUES (@SysAdminUnit_PRMPortalUsers_Id, 'PRM portal users', '{720B771C-E7A7-4F31-9CFB-52CD21C3739F}', 0, 1, 1);
END

IF NOT EXISTS (SELECT NULL FROM [SysAdminUnit] WHERE Id = @SysAdminUnit_Partners_Id)
BEGIN
	INSERT INTO [SysAdminUnit] ([Id], [Name], [ParentRoleId], [SysAdminUnitTypeValue], [Active], [ConnectionType])
		SELECT @SysAdminUnit_Partners_Id, N'Partners', [ParentRoleId], [SysAdminUnitTypeValue], [Active], [ConnectionType] FROM [SysAdminUnit] [sau] WHERE [sau].[Id] = @SysAdminUnit_PRMPortalUsers_Id
	UPDATE [SysAdminUnit] SET [SysAdminUnitTypeValue] = 6 WHERE [Id] = @SysAdminUnit_PRMPortalUsers_Id
	UPDATE [SysAdminUnit] SET [ParentRoleId] = @SysAdminUnit_Partners_Id WHERE [ParentRoleId] = @SysAdminUnit_PRMPortalUsers_Id
	UPDATE [SysUserInRole] SET [SysRoleId] = @SysAdminUnit_Partners_Id WHERE [SysRoleId] = @SysAdminUnit_PRMPortalUsers_Id
	INSERT INTO [SysFuncRoleInOrgRole] ([OrgRoleId], [FuncRoleId]) VALUES (@SysAdminUnit_Partners_Id, @SysAdminUnit_PRMPortalUsers_Id);
	UPDATE [SysAdminUnitInWorkplace] SET [SysAdminUnitId] = @SysAdminUnit_Partners_Id WHERE [SysAdminUnitId] = @SysAdminUnit_PRMPortalUsers_Id
	EXEC [tsp_ActualizeAdminUnitInRole];
END
ALTER TABLE [SysAdminUnit] ENABLE TRIGGER [TRSysAdminUnitRoot];