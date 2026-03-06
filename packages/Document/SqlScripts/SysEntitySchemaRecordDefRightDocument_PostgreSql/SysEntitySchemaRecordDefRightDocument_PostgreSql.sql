DO $$
DECLARE
AllEmployees UUID := 'a29a3ba5-4b0d-de11-9a51-005056c00008';
DocumentSchemaUId UUID := 
		(SELECT "UId" FROM "SysSchema" WHERE "Name" = 'Document' AND "ExtendParent" = false LIMIT 1);
BEGIN
	IF EXISTS(SELECT NULL FROM "SysLic" LIMIT 1) THEN
		RETURN;
	END If;

	IF NOT EXISTS (SELECT
		  NULL
		FROM "SysSchemaProperty" P
		LEFT JOIN "SysSchema" S
		  ON S."Id" = P."SysSchemaId"
		WHERE S."UId" = DocumentSchemaUId
		AND P."Name" = 'AdministratedByRecords'
		AND P."Value" = 'True') THEN
	  RETURN;
	END If;

	IF NOT EXISTS (SELECT
		  NULL
		FROM "SysEntitySchemaRecordDefRight"
		WHERE "AuthorSysAdminUnitId" = AllEmployees
		AND "GranteeSysAdminUnitId" = AllEmployees
		AND "SubjectSchemaUId" = DocumentSchemaUId) THEN
	  INSERT INTO "SysEntitySchemaRecordDefRight" ("AuthorSysAdminUnitId", "GranteeSysAdminUnitId", "Position", "Operation", "RightLevel", "SubjectSchemaUId")
		VALUES (AllEmployees, AllEmployees, 0, 0, 2, DocumentSchemaUId);
	  INSERT INTO "SysEntitySchemaRecordDefRight" ("AuthorSysAdminUnitId", "GranteeSysAdminUnitId", "Position", "Operation", "RightLevel", "SubjectSchemaUId")
		VALUES (AllEmployees, AllEmployees, 0, 1, 2, DocumentSchemaUId);
	  INSERT INTO "SysEntitySchemaRecordDefRight" ("AuthorSysAdminUnitId", "GranteeSysAdminUnitId", "Position", "Operation", "RightLevel", "SubjectSchemaUId")
		VALUES (AllEmployees, AllEmployees, 0, 2, 2, DocumentSchemaUId);
	END IF;
END

$$ LANGUAGE plpgsql;