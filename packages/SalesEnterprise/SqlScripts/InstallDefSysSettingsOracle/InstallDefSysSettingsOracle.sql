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

	--OrderPaymentStatusDef
	select COUNT("Id") INTO exst FROM "SysSettings" WHERE "Id" = '{3211FF98-A84E-4423-9F2F-B39BCDB1FEBF}';
	IF (exst = 0)
	THEN
		INSERT INTO "SysSettings" ("Id", "Name", "ValueTypeName", "IsPersonal", "ReferenceSchemaUId", "Code", "IsCacheable")
		VALUES ('{3211FF98-A84E-4423-9F2F-B39BCDB1FEBF}', 'Order payment status', 'Lookup', 0, '{C121173E-9034-4066-AEDE-682A4CE8FA88}', 'OrderPaymentStatusDef', 1);
	END IF;

	select COUNT("Id") INTO exst FROM "SysSettingsValue" WHERE "SysSettingsId" = '{3211FF98-A84E-4423-9F2F-B39BCDB1FEBF}';
	IF (exst = 0)
	THEN
		INSERT INTO "SysSettingsValue" ("Id", "SysSettingsId", "SysAdminUnitId", "IsDef", "GuidValue", "Position")
		VALUES ('{62164415-3357-4ADF-8DBF-6EDC1FB9F52D}', '{3211FF98-A84E-4423-9F2F-B39BCDB1FEBF}', '{A29A3BA5-4B0D-DE11-9A51-005056C00008}', 1, '{BFE38D3D-BD57-48D7-A2D7-82435CD274CA}', 2147483647);
	END IF;
	
	--ProjectStateDef
	select COUNT("Id") INTO exst FROM "SysSettings" WHERE "Id" = '{DC7F84E4-D74D-4418-BC67-48CED68C9385}';
	IF (exst = 0)
	THEN
		INSERT INTO "SysSettings" ("Id", "Name", "ValueTypeName", "IsPersonal", "ReferenceSchemaUId", "Code", "IsCacheable")
		VALUES ('{DC7F84E4-D74D-4418-BC67-48CED68C9385}', 'Project status by default', 'Lookup', 0, '{8BAFD341-8AE7-4703-BCA6-8DE07C992D37}', 'ProjectStateDef', 1);
	END IF;

	select COUNT("Id") INTO exst FROM "SysSettingsValue" WHERE "SysSettingsId" = '{DC7F84E4-D74D-4418-BC67-48CED68C9385}';
	IF (exst = 0)
	THEN
		INSERT INTO "SysSettingsValue" ("Id", "SysSettingsId", "SysAdminUnitId", "IsDef", "GuidValue", "Position")
		VALUES ('{7DF27B87-9824-40B7-A345-74861B786C50}', '{DC7F84E4-D74D-4418-BC67-48CED68C9385}', '{A29A3BA5-4B0D-DE11-9A51-005056C00008}', 1, '{FC3E5BED-BBDC-429D-90B7-0E41C0443E54}', 2147483647);
	END IF;

	--OrderDeliveryStatusDef
	select COUNT("Id") INTO exst FROM "SysSettings" WHERE "Id" = '{4F4BD97D-ACF3-43C4-A30E-8D6CCBD379C3}';
	IF (exst = 0)
	THEN
		INSERT INTO "SysSettings" ("Id", "Name", "ValueTypeName", "IsPersonal", "ReferenceSchemaUId", "Code", "IsCacheable")
		VALUES ('{4F4BD97D-ACF3-43C4-A30E-8D6CCBD379C3}', 'Order delivery status', 'Lookup', 0, '{40955B77-5EF4-480C-95FB-49DFBD502C09}', 'OrderDeliveryStatusDef', 1);
	END IF;

	select COUNT("Id") INTO exst FROM "SysSettingsValue" WHERE "SysSettingsId" = '{4F4BD97D-ACF3-43C4-A30E-8D6CCBD379C3}';
	IF (exst = 0)
	THEN
		INSERT INTO "SysSettingsValue" ("Id", "SysSettingsId", "SysAdminUnitId", "IsDef", "GuidValue", "Position")
		VALUES ('{D935490E-421C-4727-935E-BCBB64048D92}', '{4F4BD97D-ACF3-43C4-A30E-8D6CCBD379C3}', '{A29A3BA5-4B0D-DE11-9A51-005056C00008}', 1, '{867CA155-BFA5-4AAA-9172-7813DD4E85F5}', 2147483647);
	END IF;

END;
