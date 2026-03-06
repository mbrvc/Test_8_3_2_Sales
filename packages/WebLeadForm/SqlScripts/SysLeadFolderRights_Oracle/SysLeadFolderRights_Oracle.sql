DECLARE 
  AllUsersSysAdminUnitId VARCHAR2(38 BYTE) := '{A29A3BA5-4B0D-DE11-9A51-005056C00008}';
  DefRecordRightSourceId VARCHAR2(38 BYTE) := '{4220CFBA-0514-44CE-ADD0-109B54B52084}'; 
  ExistTable INTEGER;
  UTCDate TIMESTAMP;
BEGIN 
  SELECT COUNT(*)
  INTO   ExistTable
  FROM   user_tables
  WHERE  table_name = 'SysLeadFolderRight';

  SELECT SYS_EXTRACT_UTC(SYSTIMESTAMP) INTO UTCDate FROM DUAL;

  IF ExistTable > 0 THEN 
  	MERGE INTO "SysLeadFolderRight"  t
  	USING (SELECT 
          "Id",
		      "ModifiedOn",
      		"CreatedOn",
      		"RecordId",
      		"SysAdminUnitId",
      		"Operation",
      		"RightLevel",
      		"Position",
      		"SourceId" 
          FROM
    			(SELECT SYS_GUID() "Id",
    				UTCDate "ModifiedOn", 
    				UTCDate "CreatedOn", 
    				"Id" "RecordId",
    				AllUsersSysAdminUnitId "SysAdminUnitId",
    				0 "Operation",
    				2 "RightLevel",
    				0 "Position",
    				DefRecordRightSourceId "SourceId"
    				FROM "LeadFolder"
    		UNION
    			SELECT SYS_GUID() "Id",
    				UTCDate "ModifiedOn", 
    				UTCDate "CreatedOn",
    				"Id" "RecordId",
    				AllUsersSysAdminUnitId "SysAdminUnitId",
    				1 "Operation",
    				2 "RightLevel",
    				0 "Position",
    				DefRecordRightSourceId "SourceId"
    				FROM "LeadFolder"
    		UNION
    		SELECT SYS_GUID() "Id",
    				UTCDate "ModifiedOn", 
    				UTCDate "CreatedOn", 
    				"Id" "RecordId",
    				AllUsersSysAdminUnitId "SysAdminUnitId",
    				2 "Operation",
    				2 "RightLevel",
    				0 "Position",
    				DefRecordRightSourceId "SourceId"
    				FROM "LeadFolder") i )  s 
  		ON (t."RecordId" = s."RecordId"
  		AND t."SysAdminUnitId" = s."SysAdminUnitId")
  	WHEN NOT MATCHED THEN
  	INSERT 	("Id",
  		"ModifiedOn",
  		"CreatedOn",
  		"RecordId",
  		"SysAdminUnitId",
  		"Operation",
  		"RightLevel",
  		"Position",
  		"SourceId")
  	VALUES (s."Id",
  		s."ModifiedOn",
  		s."CreatedOn",
  		s."RecordId",
  		s."SysAdminUnitId",
  		s."Operation",
  		s."RightLevel",
  		s."Position",
  		s."SourceId");
    COMMIT;
  END IF;
EXCEPTION
  WHEN OTHERS THEN ROLLBACK;
END;