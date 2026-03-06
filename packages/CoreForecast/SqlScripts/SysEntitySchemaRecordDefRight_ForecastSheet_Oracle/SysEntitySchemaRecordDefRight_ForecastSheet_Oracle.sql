DECLARE
	cnt NUMBER;
    AllCompanyEmployee VARCHAR2(38) := '{A29A3BA5-4B0D-DE11-9A51-005056C00008}';
	SysAdmin VARCHAR2(38) := '{83A43EBC-F36B-1410-298D-001E8C82BCAD}';
    ForecastrSheetSchemaUId VARCHAR2(38) := '{F97C7D7A-E614-4850-8EC4-98D8AF22B3D0}';
	Finance VARCHAR2(38) := '{8DDE850B-379D-4E50-99EC-B6CC41AFF2D3}';
BEGIN
	SELECT COUNT(*)
	INTO cnt
		FROM "SysEntitySchemaRecordDefRight" WHERE "SubjectSchemaUId" IN (ForecastrSheetSchemaUId);
	IF (cnt = 0) THEN
	INSERT INTO "SysEntitySchemaRecordDefRight" ("AuthorSysAdminUnitId", "GranteeSysAdminUnitId", "Position", "Operation", "RightLevel", "SubjectSchemaUId")
	  VALUES (SysAdmin, Finance, '3', '0', '2', ForecastrSheetSchemaUId);
	INSERT INTO "SysEntitySchemaRecordDefRight" ("AuthorSysAdminUnitId", "GranteeSysAdminUnitId", "Position", "Operation", "RightLevel", "SubjectSchemaUId")
	  VALUES (SysAdmin, Finance, '4', '2', '2', ForecastrSheetSchemaUId);
	INSERT INTO "SysEntitySchemaRecordDefRight" ("AuthorSysAdminUnitId", "GranteeSysAdminUnitId", "Position", "Operation", "RightLevel", "SubjectSchemaUId")
	  VALUES (SysAdmin, Finance, '5', '1', '2', ForecastrSheetSchemaUId);
	INSERT INTO "SysEntitySchemaRecordDefRight" ("AuthorSysAdminUnitId", "GranteeSysAdminUnitId", "Position", "Operation", "RightLevel", "SubjectSchemaUId")
	  VALUES (SysAdmin, AllCompanyEmployee, '1', '0', '1', ForecastrSheetSchemaUId);
	INSERT INTO "SysEntitySchemaRecordDefRight" ("AuthorSysAdminUnitId", "GranteeSysAdminUnitId", "Position", "Operation", "RightLevel", "SubjectSchemaUId")
	  VALUES (Finance, Finance, '2', '2', '2', ForecastrSheetSchemaUId);
	INSERT INTO "SysEntitySchemaRecordDefRight" ("AuthorSysAdminUnitId", "GranteeSysAdminUnitId", "Position", "Operation", "RightLevel", "SubjectSchemaUId")
	  VALUES (Finance, Finance, '3', '1', '2', ForecastrSheetSchemaUId);
	INSERT INTO "SysEntitySchemaRecordDefRight" ("AuthorSysAdminUnitId", "GranteeSysAdminUnitId", "Position", "Operation", "RightLevel", "SubjectSchemaUId")
	  VALUES (Finance, AllCompanyEmployee, '0', '0', '1', ForecastrSheetSchemaUId);
	INSERT INTO "SysEntitySchemaRecordDefRight" ("AuthorSysAdminUnitId", "GranteeSysAdminUnitId", "Position", "Operation", "RightLevel", "SubjectSchemaUId")
	  VALUES (Finance, Finance, '2', '0', '2', ForecastrSheetSchemaUId);
	END IF;
END;