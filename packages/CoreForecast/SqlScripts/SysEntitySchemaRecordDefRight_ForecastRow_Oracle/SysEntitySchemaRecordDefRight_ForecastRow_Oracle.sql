DECLARE
	cnt NUMBER;
	AllCompanyEmployee VARCHAR2(38) := '{A29A3BA5-4B0D-DE11-9A51-005056C00008}';
	SysAdmin VARCHAR2(38) := '{83A43EBC-F36B-1410-298D-001E8C82BCAD}';
	ForecastrRowSchemaUId VARCHAR2(38) := '{01FB1058-F049-48AB-96FB-CBE5989EFE01}';
	Finance VARCHAR2(38) := '{8DDE850B-379D-4E50-99EC-B6CC41AFF2D3}';
BEGIN
	SELECT COUNT(*)
	INTO cnt
		FROM "SysEntitySchemaRecordDefRight" WHERE "SubjectSchemaUId" IN (ForecastrRowSchemaUId);
	IF (cnt = 0) THEN
	INSERT INTO "SysEntitySchemaRecordDefRight" ("AuthorSysAdminUnitId", "GranteeSysAdminUnitId", "Position", "Operation", "RightLevel", "SubjectSchemaUId")
	  VALUES (SysAdmin, Finance, '4', '2', '2', ForecastrRowSchemaUId);
	INSERT INTO "SysEntitySchemaRecordDefRight" ("AuthorSysAdminUnitId", "GranteeSysAdminUnitId", "Position", "Operation", "RightLevel", "SubjectSchemaUId")
	  VALUES (SysAdmin, Finance, '5', '1', '2', ForecastrRowSchemaUId);
	INSERT INTO "SysEntitySchemaRecordDefRight" ("AuthorSysAdminUnitId", "GranteeSysAdminUnitId", "Position", "Operation", "RightLevel", "SubjectSchemaUId")
	  VALUES (SysAdmin, AllCompanyEmployee, '1', '0', '1', ForecastrRowSchemaUId);
	INSERT INTO "SysEntitySchemaRecordDefRight" ("AuthorSysAdminUnitId", "GranteeSysAdminUnitId", "Position", "Operation", "RightLevel", "SubjectSchemaUId")
	  VALUES (SysAdmin, Finance, '3', '0', '2', ForecastrRowSchemaUId);
	INSERT INTO "SysEntitySchemaRecordDefRight" ("AuthorSysAdminUnitId", "GranteeSysAdminUnitId", "Position", "Operation", "RightLevel", "SubjectSchemaUId")
	  VALUES (Finance, Finance, '2', '0', '2', ForecastrRowSchemaUId);
	INSERT INTO "SysEntitySchemaRecordDefRight" ("AuthorSysAdminUnitId", "GranteeSysAdminUnitId", "Position", "Operation", "RightLevel", "SubjectSchemaUId")
	  VALUES (Finance, Finance, '2', '2', '2', ForecastrRowSchemaUId);
	INSERT INTO "SysEntitySchemaRecordDefRight" ("AuthorSysAdminUnitId", "GranteeSysAdminUnitId", "Position", "Operation", "RightLevel", "SubjectSchemaUId")
	  VALUES (Finance, Finance, '3', '1', '2', ForecastrRowSchemaUId);
	INSERT INTO "SysEntitySchemaRecordDefRight" ("AuthorSysAdminUnitId", "GranteeSysAdminUnitId", "Position", "Operation", "RightLevel", "SubjectSchemaUId")
	  VALUES (Finance, AllCompanyEmployee, '0', '0', '1', ForecastrRowSchemaUId);
	END IF;
END;
