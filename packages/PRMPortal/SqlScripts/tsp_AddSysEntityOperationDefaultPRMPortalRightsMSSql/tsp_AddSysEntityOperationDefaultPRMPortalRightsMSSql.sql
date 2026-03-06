IF NOT OBJECT_ID('[dbo].[tsp_AddSysEntityOperationDefaultPRMPortalRights]') IS NULL
BEGIN
	DROP PROCEDURE [dbo].[tsp_AddSysEntityOperationDefaultPRMPortalRights];
END
GO
CREATE PROCEDURE [dbo].[tsp_AddSysEntityOperationDefaultPRMPortalRights]
	@EntitySchemaUId UNIQUEIDENTIFIER,
	@canRead BIT, 
	@canAppend BIT, 
	@canEdit BIT, 
	@canDelete BIT,
	@SysAdminUnitUsersId UNIQUEIDENTIFIER
AS
BEGIN
	SET NOCOUNT ON
	DECLARE @Supervisor UNIQUEIDENTIFIER = '410006E1-CA4E-4502-A9EC-E54D922D2C00';
	IF EXISTS (SELECT NULL FROM [SysEntitySchemaOperationRight] WHERE [SubjectSchemaUId] = @EntitySchemaUId AND [SysAdminUnitId] = @SysAdminUnitUsersId)
		UPDATE SysEntitySchemaOperationRight
		SET [CanRead] = @canRead,
			[CanAppend] = @canAppend,
			[CanEdit]  = @canEdit,
			[CanDelete] = @canDelete
		WHERE [SubjectSchemaUId] = @EntitySchemaUId and [SysAdminUnitId] = @SysAdminUnitUsersId;
	ELSE 
		INSERT INTO [SysEntitySchemaOperationRight] ([Id], [CreatedById], [SysAdminUnitId], [CanRead], [CanAppend], [CanEdit], [CanDelete], [SubjectSchemaUId])
		VALUES (NEWID(), @Supervisor, @SysAdminUnitUsersId, @canRead, @canAppend, @canEdit, @canDelete, @EntitySchemaUId);
	END
GO