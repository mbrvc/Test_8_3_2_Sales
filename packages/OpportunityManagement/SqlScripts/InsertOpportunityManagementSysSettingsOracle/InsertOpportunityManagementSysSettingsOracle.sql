DECLARE 
	cnt INTEGER := 0;
BEGIN
	SELECT COUNT(*)
	INTO cnt
	FROM "SysSettings"
	WHERE "Code" = 'StartOppBusinessProcess';
	IF (cnt = 0)
		THEN
			INSERT INTO "SysSettings" (
				"Id", 
				"CreatedById",
				"ModifiedById",
				"Name",
				"ValueTypeName",
				"IsPersonal",
				"IsCacheable",
				"SysFolderId",
				"Code",
				"Description",
				"ProcessListeners",
				"ReferenceSchemaUId",
				"IsSSPAvailable"
			)
			VALUES (
				N'{5D97B1BC-1120-4A8C-90BB-FDDEAF33C5F1}',
				N'{410006E1-CA4E-4502-A9EC-E54D922D2C00}',
				N'{410006E1-CA4E-4502-A9EC-E54D922D2C00}',
				N'Run opportunity process',
				N'Boolean',
				0,
				1,
				NULL,
				N'StartOppBusinessProcess',
				N'',
				0,
				NULL,
				0
			);
			INSERT INTO "SysSettingsValue" (
				"Id", 
				"CreatedById",
				"ModifiedById",
				"SysSettingsId",
				"SysAdminUnitId",
				"IsDef",
				"TextValue",
				"IntegerValue",
				"FloatValue",
				"BooleanValue",
				"DateTimeValue",
				"GuidValue",
				"BinaryValue",
				"Position",
				"ProcessListeners"
			)
			VALUES (
				N'{355D31EA-3D94-4798-8C4F-F55C94147D07}',
				NULL,
				N'{410006E1-CA4E-4502-A9EC-E54D922D2C00}',
				N'{5D97B1BC-1120-4A8C-90BB-FDDEAF33C5F1}', 
				N'{A29A3BA5-4B0D-DE11-9A51-005056C00008}', 
				1, 
				N'', 
				0, 
				CAST(0.00 AS NUMBER(18, 2)), 
				1, 
				NULL, 
				NULL, 
				NULL, 
				2147483647, 
				0
		);
	END IF;
END;