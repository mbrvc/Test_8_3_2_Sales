DO $$
DECLARE
	SysAdminUnit_PRMPortalUsers_Id UUID = '{3017AE20-8E3C-40F6-A465-1920F7143C0F}';
	SysAdminUnit_Partners_Id UUID = '{9827231b-d14a-4a41-b6bd-876ae68b7381}';
BEGIN
	ALTER TABLE public."SysAdminUnit" DISABLE TRIGGER "TRSysAdminUnitRoot";

	IF NOT EXISTS (SELECT "Id" FROM "SysAdminUnit" WHERE "Id" = SysAdminUnit_PRMPortalUsers_Id)
	THEN
		INSERT INTO "SysAdminUnit" ("Id", "Name", "ParentRoleId", "SysAdminUnitTypeValue",  "Active", "ConnectionType")
		VALUES (SysAdminUnit_PRMPortalUsers_Id, 'PRM portal users', '{720B771C-E7A7-4F31-9CFB-52CD21C3739F}', 0, true, 1);
	END IF;

	IF NOT EXISTS (SELECT "Id" FROM "SysAdminUnit" WHERE "Id" = SysAdminUnit_Partners_Id)
	THEN
		INSERT INTO "SysAdminUnit" ("Id", "Name", "ParentRoleId", "SysAdminUnitTypeValue", "Active", "ConnectionType")
			SELECT SysAdminUnit_Partners_Id, 'Partners', "ParentRoleId", "SysAdminUnitTypeValue", "Active", "ConnectionType" 
			FROM "SysAdminUnit" "sau" WHERE "sau"."Id" = SysAdminUnit_PRMPortalUsers_Id;
		UPDATE "SysAdminUnit" SET "SysAdminUnitTypeValue" = 6 WHERE "Id" = SysAdminUnit_PRMPortalUsers_Id;
		UPDATE "SysAdminUnit" SET "ParentRoleId" = SysAdminUnit_Partners_Id WHERE "ParentRoleId" = SysAdminUnit_PRMPortalUsers_Id;
		UPDATE "SysUserInRole" SET "SysRoleId" = SysAdminUnit_Partners_Id WHERE "SysRoleId" = SysAdminUnit_PRMPortalUsers_Id;
		INSERT INTO "SysFuncRoleInOrgRole" ("OrgRoleId", "FuncRoleId") VALUES (SysAdminUnit_Partners_Id, SysAdminUnit_PRMPortalUsers_Id);
		UPDATE "SysAdminUnitInWorkplace" SET "SysAdminUnitId" = SysAdminUnit_Partners_Id WHERE "SysAdminUnitId" = SysAdminUnit_PRMPortalUsers_Id;
		PERFORM "tsp_ActualizeAdminUnitInRole"();
	END IF;

	ALTER TABLE public."SysAdminUnit" ENABLE TRIGGER "TRSysAdminUnitRoot";
END;
$$ LANGUAGE plpgsql;