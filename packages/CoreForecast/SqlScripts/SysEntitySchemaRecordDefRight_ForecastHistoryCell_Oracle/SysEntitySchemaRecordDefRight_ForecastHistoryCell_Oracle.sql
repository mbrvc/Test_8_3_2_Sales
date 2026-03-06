DECLARE
	cnt NUMBER;
	SchemaUId VARCHAR2(38);
	AllCompanyEmployee VARCHAR2(38) := '{A29A3BA5-4B0D-DE11-9A51-005056C00008}';
BEGIN
	SELECT "UId" INTO SchemaUId FROM "SysSchema" WHERE "Name" = 'ForecastHistoryCell' AND "ExtendParent" = 0 AND ROWNUM = 1;
	SELECT COUNT(*)
	INTO cnt
		FROM "SysEntitySchemaRecordDefRight" WHERE "SubjectSchemaUId" IN (SchemaUId);
	IF (cnt = 0) THEN
	INSERT INTO "SysEntitySchemaRecordDefRight" ("AuthorSysAdminUnitId", "GranteeSysAdminUnitId", "Position", "Operation", "RightLevel", "SubjectSchemaUId")
	  VALUES (AllCompanyEmployee, AllCompanyEmployee, '0', '0', '1', SchemaUId);
	END IF;
END;
