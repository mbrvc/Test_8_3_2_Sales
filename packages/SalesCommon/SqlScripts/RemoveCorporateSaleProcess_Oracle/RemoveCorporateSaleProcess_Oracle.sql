DECLARE
	packageName VARCHAR2(50) := 'OpportunityManagement';
	processName VARCHAR2(50) := 'OpportunityManagement';
	processManagerName VARCHAR2(50) := 'ProcessSchemaManager';
	packageId VARCHAR2(50);
	processSysSchemaId VARCHAR2(50);
BEGIN
	SELECT 
		sp."Id" 
	INTO packageId
	FROM "SysPackage" sp 
	WHERE sp."Name" = packageName 
	AND ROWNUM <= 1;

	SELECT 
		ss."Id" 
	INTO processSysSchemaId
	FROM "SysSchema" ss
	WHERE ss."Name"  = packageName 
	AND ss."ManagerName" = processManagerName
	AND ss."SysPackageId" = packageId
	AND ROWNUM <= 1;

	DELETE FROM "SysPackageResourceChecksum" 
	WHERE "SysSchemaId" = processSysSchemaId;

	DELETE FROM "SysLocalizableValue" 
	WHERE "SysSchemaId" = processSysSchemaId;

	DELETE FROM "SysSchema" 
	WHERE "Id" = processSysSchemaId;
EXCEPTION 
	WHEN NO_DATA_FOUND
		THEN RETURN;
	WHEN OTHERS 
		THEN raise_application_error(-20001,'An error was encountered - '||SQLCODE||' -ERROR- '||SQLERRM);
END;