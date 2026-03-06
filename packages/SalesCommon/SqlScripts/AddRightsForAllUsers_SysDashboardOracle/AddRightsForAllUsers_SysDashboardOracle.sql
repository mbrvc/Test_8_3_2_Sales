DECLARE
	adminRootId VARCHAR2(38) := '{A29A3BA5-4B0D-DE11-9A51-005056C00008}';
	rightSourceId VARCHAR2(38);
BEGIN
	SELECT "Id" INTO rightSourceId
	FROM "SysEntitySchemaRecRightSource"
	WHERE "Code" = N'Default';

	INSERT INTO "SysDashboardRight" (
		"RecordId",
		"SysAdminUnitId",
		"Operation",
		"RightLevel",
		"Position",
		"SourceId"
	) SELECT 
		"SysDashboard"."Id",
		adminRootId,
		0,
		2,
		0,
		rightSourceId
	FROM "SysDashboard"
	WHERE NOT EXISTS (
		SELECT 1
		FROM "SysDashboardRight"
		WHERE "RecordId" = "SysDashboard"."Id"
			AND "SysAdminUnitId" = adminRootId
			AND "SourceId" = rightSourceId
			AND "RightLevel" = 2
			AND "Operation" = 0
	);
END;
/