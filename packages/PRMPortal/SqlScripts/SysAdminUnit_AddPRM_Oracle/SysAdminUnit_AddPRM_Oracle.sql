DECLARE
	isRoleExists NUMBER := 1;
	SysAdminUnit_PRMPortalUsers_Id VARCHAR2(38) := '{3017AE20-8E3C-40F6-A465-1920F7143C0F}';
	SysAdminUnit_Partners_Id VARCHAR2(38) := '{9827231B-D14A-4A41-B6BD-876AE68B7381}';

BEGIN
	EXECUTE IMMEDIATE 'ALTER TRIGGER "TRSysAdminUnitRoot" DISABLE';

	SELECT COUNT(*) INTO isRoleExists
	FROM "SysAdminUnit" WHERE "Id" = SysAdminUnit_PRMPortalUsers_Id
	AND ROWNUM = 1;
	IF isRoleExists = 0 
	THEN
		INSERT INTO "SysAdminUnit" ("Id", "Name", "ParentRoleId", "SysAdminUnitTypeValue",  "Active", "ConnectionType")
		VALUES (SysAdminUnit_PRMPortalUsers_Id, 'PRM portal users', '{720B771C-E7A7-4F31-9CFB-52CD21C3739F}', 0, 1, 1);
	END IF;

	SELECT COUNT(*) INTO isRoleExists
	FROM "SysAdminUnit" WHERE "Id" = SysAdminUnit_Partners_Id
	AND ROWNUM = 1;
	IF isRoleExists = 0 
	THEN
		INSERT INTO "SysAdminUnit" ("Id", "Name", "ParentRoleId", "SysAdminUnitTypeValue", "Active", "ConnectionType")
			SELECT SysAdminUnit_Partners_Id, 'Partners', "ParentRoleId", "SysAdminUnitTypeValue", "Active", "ConnectionType" 
			FROM "SysAdminUnit" "sau" WHERE "sau"."Id" = SysAdminUnit_PRMPortalUsers_Id;
		UPDATE "SysAdminUnit" SET "SysAdminUnitTypeValue" = 6 WHERE "Id" = SysAdminUnit_PRMPortalUsers_Id;
		UPDATE "SysAdminUnit" SET "ParentRoleId" = SysAdminUnit_Partners_Id WHERE "ParentRoleId" = SysAdminUnit_PRMPortalUsers_Id;
		UPDATE "SysUserInRole" SET "SysRoleId" = SysAdminUnit_Partners_Id WHERE "SysRoleId" = SysAdminUnit_PRMPortalUsers_Id;
		INSERT INTO "SysFuncRoleInOrgRole" ("OrgRoleId", "FuncRoleId") VALUES (SysAdminUnit_Partners_Id, SysAdminUnit_PRMPortalUsers_Id);
		UPDATE "SysAdminUnitInWorkplace" SET "SysAdminUnitId" = SysAdminUnit_Partners_Id WHERE "SysAdminUnitId" = SysAdminUnit_PRMPortalUsers_Id;
		"tspkg_CoreUtilities"."tsp_ActualizeAdminUnitInRole"();
	END IF;

	EXECUTE IMMEDIATE 'ALTER TRIGGER "TRSysAdminUnitRoot" ENABLE';
END;