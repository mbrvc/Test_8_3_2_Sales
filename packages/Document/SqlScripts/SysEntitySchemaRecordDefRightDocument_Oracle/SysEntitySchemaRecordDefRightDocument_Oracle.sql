DECLARE
	AllEmployees VARCHAR2(38) := '{A29A3BA5-4B0D-DE11-9A51-005056C00008}';
	DocumentSchemaUId VARCHAR2(38);
	SysLicCount NUMBER := 0;
	AdministratedByRecordsCount NUMBER := 0;
	DefRightsCount NUMBER := 0;
BEGIN
	SELECT "UId" INTO DocumentSchemaUId 
	FROM "SysSchema" 
	WHERE "Name" = 'Document' 
	AND "ExtendParent" = 0 
	AND ROWNUM = 1;

	SELECT Count(*) INTO SysLicCount FROM "SysLic" WHERE ROWNUM = 1;
	IF SysLicCount > 0 THEN
		RETURN;
	END IF;

	SELECT
		Count(*) INTO AdministratedByRecordsCount
	FROM "SysSchemaProperty" P
	LEFT JOIN "SysSchema" S
		ON S."Id" = P."SysSchemaId"
	WHERE S."UId" = DocumentSchemaUId
	AND P."Name" = 'AdministratedByRecords'
	AND P."Value" = 'True';

	IF AdministratedByRecordsCount = 0 THEN
		RETURN;
	END IF;

	SELECT
		Count(*) INTO DefRightsCount
	FROM "SysEntitySchemaRecordDefRight"
	WHERE "AuthorSysAdminUnitId" = AllEmployees
	AND "GranteeSysAdminUnitId" = AllEmployees
	AND "SubjectSchemaUId" = DocumentSchemaUId;

	IF DefRightsCount > 0 THEN
		RETURN;
	END IF;
	INSERT INTO "SysEntitySchemaRecordDefRight" ("AuthorSysAdminUnitId", "GranteeSysAdminUnitId", "Position", "Operation", "RightLevel", "SubjectSchemaUId")
	VALUES (AllEmployees, AllEmployees, 0, 0, 2, DocumentSchemaUId);
	INSERT INTO "SysEntitySchemaRecordDefRight" ("AuthorSysAdminUnitId", "GranteeSysAdminUnitId", "Position", "Operation", "RightLevel", "SubjectSchemaUId")
	VALUES (AllEmployees, AllEmployees, 0, 1, 2, DocumentSchemaUId);
	INSERT INTO "SysEntitySchemaRecordDefRight" ("AuthorSysAdminUnitId", "GranteeSysAdminUnitId", "Position", "Operation", "RightLevel", "SubjectSchemaUId")
	VALUES (AllEmployees, AllEmployees, 0, 2, 2, DocumentSchemaUId);
END;
	