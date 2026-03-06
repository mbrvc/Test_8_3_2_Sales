DECLARE
	subjectSchemaUId VARCHAR2(38) := '{6C7394DB-06FF-4050-91EF-8278E21DCE15}';
	sysAdminUnitId VARCHAR2(38) := '{720B771C-E7A7-4F31-9CFB-52CD21C3739F}';
BEGIN
	DELETE FROM
		"SysEntitySchemaOperationRight"
	WHERE
		"SubjectSchemaUId" = subjectSchemaUId
		AND
		"SysAdminUnitId" = sysAdminUnitId;
END;
/