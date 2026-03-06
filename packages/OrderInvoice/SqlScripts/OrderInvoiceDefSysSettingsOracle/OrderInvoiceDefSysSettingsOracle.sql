DECLARE
	exst NUMBER;
BEGIN
	--OrderStatusDef
	select COUNT("Id") INTO exst FROM "SysSettings" WHERE "Id" = '{151643BD-A36F-4DD3-9C95-052AB79F3D07}';
	IF (exst = 0)
	THEN
		INSERT INTO "SysSettings" ("Id", "Name", "ValueTypeName", "IsPersonal", "ReferenceSchemaUId", "Code", "IsCacheable")
		VALUES ('{151643BD-A36F-4DD3-9C95-052AB79F3D07}', 'Order status', 'Lookup', 0, '{41201050-146E-47A5-8952-C3D0242E0787}', 'OrderStatusDef', 1);
	END IF;

	select COUNT("Id") INTO exst FROM "SysSettingsValue" WHERE "SysSettingsId" = '{151643BD-A36F-4DD3-9C95-052AB79F3D07}';
	IF (exst = 0)
	THEN
		INSERT INTO "SysSettingsValue" ("Id", "SysSettingsId", "SysAdminUnitId", "IsDef", "GuidValue", "Position")
		VALUES ('{E19580EA-BBF2-4EF7-8C86-C62055D6E47D}', '{151643BD-A36F-4DD3-9C95-052AB79F3D07}', '{A29A3BA5-4B0D-DE11-9A51-005056C00008}', 1, '{1F3AD326-EFFD-4AC3-A3E2-957E7DEF3684}', 2147483647);
	END IF;
	
	--InvoicePaymentStatusDef
	select COUNT("Id") INTO exst FROM "SysSettings" WHERE "Id" = '{A5E2A58A-5913-E011-900C-00155D043204}';
	IF (exst = 0)
	THEN
		INSERT INTO "SysSettings" ("Id", "Name", "ValueTypeName", "IsPersonal", "ReferenceSchemaUId", "Code", "IsCacheable")
		VALUES ('{A5E2A58A-5913-E011-900C-00155D043204}', 'Invoice payment status by default', 'Lookup', 0, '{4A75F63D-E1B2-453B-A19D-FE614C158861}', 'InvoicePaymentStatusDef', 1);
	END IF;

	select COUNT("Id") INTO exst FROM "SysSettingsValue" WHERE "Id" = '{FC12D7D1-5913-E011-900C-00155D043204}';
	IF (exst = 0)
	THEN
		INSERT INTO "SysSettingsValue" ("Id", "SysSettingsId", "SysAdminUnitId", "IsDef", "GuidValue", "Position")
		VALUES ('{FC12D7D1-5913-E011-900C-00155D043204}', '{A5E2A58A-5913-E011-900C-00155D043204}', '{A29A3BA5-4B0D-DE11-9A51-005056C00008}', 1, '{02794BF5-52E6-DF11-971B-001D60E938C6}', 2147483647);
	ELSE
		UPDATE "SysSettingsValue"
		SET "SysSettingsId" = '{A5E2A58A-5913-E011-900C-00155D043204}'
		WHERE "Id" = '{FC12D7D1-5913-E011-900C-00155D043204}';
	END IF;
END;
