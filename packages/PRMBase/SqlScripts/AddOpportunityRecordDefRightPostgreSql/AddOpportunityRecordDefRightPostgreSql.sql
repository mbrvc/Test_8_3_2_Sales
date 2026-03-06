DO $$
DECLARE
	entitySchemaUId UUID;
	allEmployeesId UUID := 'A29A3BA5-4B0D-DE11-9A51-005056C00008';
	allPortalUsersId UUID := '720B771C-E7A7-4F31-9CFB-52CD21C3739F';
	administratedByRecords VARCHAR(10) := 'True';
	canReadRecord BOOL := true;
	canEditRecord BOOL := true;
	canDeleteRecord BOOL := true;
BEGIN
	entitySchemaUId := (SELECT "UId" FROM "SysSchema" WHERE "Name" = 'Opportunity' AND "ExtendParent" = false);
	PERFORM "tsp_AddSysEntityRecordDefaultRights"(entitySchemaUId, administratedByRecords, allPortalUsersId, allEmployeesId, canReadRecord, canEditRecord, canDeleteRecord);
END;
$$ LANGUAGE plpgsql;