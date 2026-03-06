DECLARE @AdminRootId char(36)
	, @RightSourceId char(36)
;
-- ######### #### ####### ### #### ########### ########
set @AdminRootId = 'A29A3BA5-4B0D-DE11-9A51-005056C00008'
;
SELECT @RightSourceId = CONVERT(char(36), [Id])
	FROM [SysEntitySchemaRecRightSource]
	WHERE [Code] = N'Default'
;
INSERT INTO [SysDashboardRight]
	([RecordId], [SysAdminUnitId], [Operation], [RightLevel], [Position], [SourceId])
(SELECT [Id], @AdminRootId, 0, 2, 0, @RightSourceId
	FROM [SysDashboard] t
WHERE NOT EXISTS (SELECT 1 FROM [SysDashboardRight] tr
		WHERE tr.[RecordId] = t.[Id] AND tr.[SysAdminUnitId] = @AdminRootId
			AND tr.[SourceId] = @RightSourceId
			AND tr.[RightLevel] = 2 AND tr.[Operation] = 0))
