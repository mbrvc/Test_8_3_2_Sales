DECLARE
	orderSchemaUId VARCHAR2(38);
	allEmployees VARCHAR2(38) := '{A29A3BA5-4B0D-DE11-9A51-005056C00008}';
	partnerPortalUsers VARCHAR2(38) := '{3017AE20-8E3C-40F6-A465-1920F7143C0F}';
	administratedByRecords VARCHAR2(38) := 'True';
	canReadRecord NUMBER := 1;
	canEditRecord NUMBER := 1;
	canDeleteRecord NUMBER := 1;
BEGIN
	SELECT ss."UId"
	INTO orderSchemaUId
	FROM "SysSchema" ss
	WHERE ss."Name" = 'Order'
		AND ss."ExtendParent" = 0
		AND ROWNUM = 1;
	"tsp_AddSERecDefRights" (orderSchemaUId, administratedByRecords, partnerPortalUsers,
		allEmployees, canReadRecord, canEditRecord, canDeleteRecord);
END;