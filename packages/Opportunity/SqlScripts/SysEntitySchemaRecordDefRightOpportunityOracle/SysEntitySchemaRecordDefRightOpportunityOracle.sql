DECLARE 
	cnt NUMBER;
BEGIN
	SELECT COUNT(*)
	INTO cnt
		FROM
			"SysEntitySchemaRecordDefRight"
		WHERE
			"AuthorSysAdminUnitId" = '{A29A3BA5-4B0D-DE11-9A51-005056C00008}'
			AND "GranteeSysAdminUnitId" = '{A29A3BA5-4B0D-DE11-9A51-005056C00008}'
			AND "Operation" = '0'
			AND "RightLevel" = '2'
			AND "SubjectSchemaUId" = '{AE46FB87-C02C-4AE8-AD31-A923CDD994CF}';
	IF (cnt = 0) THEN
		INSERT INTO "SysEntitySchemaRecordDefRight" (
			"AuthorSysAdminUnitId",
			"GranteeSysAdminUnitId",
			"Operation",
			"RightLevel",
			"Position",
			"SubjectSchemaUId"
		)
		VALUES (
			'{A29A3BA5-4B0D-DE11-9A51-005056C00008}',
			'{A29A3BA5-4B0D-DE11-9A51-005056C00008}',
			'0',
			'2',
			'0',
			'{AE46FB87-C02C-4AE8-AD31-A923CDD994CF}'
		);
	END IF;
	SELECT COUNT(*)
	INTO cnt
		FROM
			"SysEntitySchemaRecordDefRight"
		WHERE
			"AuthorSysAdminUnitId" = '{A29A3BA5-4B0D-DE11-9A51-005056C00008}'
			AND "GranteeSysAdminUnitId" = '{A29A3BA5-4B0D-DE11-9A51-005056C00008}'
			AND "Operation" = '1'
			AND "RightLevel" = '2'
			AND "SubjectSchemaUId" = '{AE46FB87-C02C-4AE8-AD31-A923CDD994CF}';
	IF (cnt = 0) THEN
		INSERT INTO "SysEntitySchemaRecordDefRight" (
			"AuthorSysAdminUnitId",
			"GranteeSysAdminUnitId",
			"Operation",
			"RightLevel",
			"Position",
			"SubjectSchemaUId"
		)
		VALUES (
			'{A29A3BA5-4B0D-DE11-9A51-005056C00008}',
			'{A29A3BA5-4B0D-DE11-9A51-005056C00008}',
			'1',
			'2',
			'0',
			'{AE46FB87-C02C-4AE8-AD31-A923CDD994CF}'
		);
	END IF;
	SELECT COUNT(*)
	INTO cnt
		FROM
			"SysEntitySchemaRecordDefRight"
		WHERE
			"AuthorSysAdminUnitId" = '{A29A3BA5-4B0D-DE11-9A51-005056C00008}'
			AND "GranteeSysAdminUnitId" = '{A29A3BA5-4B0D-DE11-9A51-005056C00008}'
			AND "Operation" = '2'
			AND "RightLevel" = '2'
			AND "SubjectSchemaUId" = '{AE46FB87-C02C-4AE8-AD31-A923CDD994CF}';
	IF (cnt = 0) THEN
		INSERT INTO "SysEntitySchemaRecordDefRight" (
			"AuthorSysAdminUnitId",
			"GranteeSysAdminUnitId",
			"Operation",
			"RightLevel",
			"Position",
			"SubjectSchemaUId"
		)
		VALUES (
			'{A29A3BA5-4B0D-DE11-9A51-005056C00008}',
			'{A29A3BA5-4B0D-DE11-9A51-005056C00008}',
			'2',
			'2',
			'0',
			'{AE46FB87-C02C-4AE8-AD31-A923CDD994CF}'
		);
	END IF;
END;