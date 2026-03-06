DECLARE
	cnt NUMBER;
	SchemaUId VARCHAR2(38) := '{B1C1B584-6646-4697-8351-147120056217}';
	AllCompanyEmployee VARCHAR2(38) := '{A29A3BA5-4B0D-DE11-9A51-005056C00008}';
BEGIN
	SELECT COUNT(*)
	INTO cnt
	FROM "SysEntitySchemaRecordDefRight" WHERE "SubjectSchemaUId" IN (SchemaUId);
	IF (cnt = 0) THEN
		INSERT INTO "SysEntitySchemaRecordDefRight" ("AuthorSysAdminUnitId", "GranteeSysAdminUnitId", "Position", "Operation", "RightLevel", "SubjectSchemaUId")
		VALUES (AllCompanyEmployee, AllCompanyEmployee, '0', '0', '1', SchemaUId);
	END IF;
END;
