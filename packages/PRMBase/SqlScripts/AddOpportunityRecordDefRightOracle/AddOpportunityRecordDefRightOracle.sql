DECLARE
	schemaUId VARCHAR2(38);
	allEmployees VARCHAR2(38) := '{A29A3BA5-4B0D-DE11-9A51-005056C00008}';
	allPortal VARCHAR2(38) := '{720B771C-E7A7-4F31-9CFB-52CD21C3739F}';
	administratedByRecords VARCHAR2(38) := 'True';
	canReadRecord NUMBER := 1;
	canEditRecord NUMBER := 1;
	canDeleteRecord NUMBER := 1;
BEGIN
	SELECT ss."UId"
	INTO schemaUId
	FROM "SysSchema" ss
	WHERE ss."Name" = 'Opportunity'
		AND ss."ExtendParent" = 0
		AND ROWNUM = 1;
	"tsp_AddSERecDefRights" (schemaUId, administratedByRecords, allPortal, allEmployees, canReadRecord, canEditRecord, canDeleteRecord);	
END;