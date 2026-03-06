DO $$
DECLARE
orderSchemaUId UUID;
allSystemUsersId UUID := '{A29A3BA5-4B0D-DE11-9A51-005056C00008}';
partnerPortalUsers UUID := '{3017AE20-8E3C-40F6-A465-1920F7143C0F}';
administratedByRecords VARCHAR(5) = 'True';
canReadRecord BOOL = TRUE;
canEditRecord BOOL = TRUE;
canDeleteRecord BOOL = TRUE;

BEGIN
	SELECT "UId" INTO orderSchemaUId FROM "SysSchema" WHERE "Name" = 'Order' AND "ExtendParent" = FALSE LIMIT 1;
	PERFORM "tsp_AddSysEntityRecordDefaultRights"(orderSchemaUId, administratedByRecords, partnerPortalUsers,
		allSystemUsersId, canReadRecord, canEditRecord, canDeleteRecord);
END;
$$ LANGUAGE plpgsql;
