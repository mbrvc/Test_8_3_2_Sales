DO $$
DECLARE
	subjectSchemaUId uuid = '{6c7394db-06ff-4050-91ef-8278e21dce15}';
	sysAdminUnitId uuid = '{720B771C-E7A7-4F31-9CFB-52CD21C3739F}';
BEGIN
	DELETE FROM
		"SysEntitySchemaOperationRight"
	WHERE
		"SubjectSchemaUId" = subjectSchemaUId
		AND
		"SysAdminUnitId" = sysAdminUnitId;
END;
$$ LANGUAGE plpgsql;