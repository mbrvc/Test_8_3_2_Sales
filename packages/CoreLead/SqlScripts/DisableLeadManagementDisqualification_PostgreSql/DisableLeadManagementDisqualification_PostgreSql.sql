DO $$
	DECLARE
		LeadManagementDisqualificationId uuid := (SELECT "Id"
												  FROM "SysSchema"
												  where "UId" = '6034BF20-3F99-4E89-95D3-98D9BA74A6F3');
	BEGIN
		IF ((SELECT count(*) FROM "SysProcessDisabled" 
			WHERE "SysSchemaId" = LeadManagementDisqualificationId) = 0) THEN
				INSERT INTO "SysProcessDisabled" ("SysSchemaId")
				VALUES (LeadManagementDisqualificationId);
		END IF;
		IF ((SELECT count(*)
			 FROM "SysSchemaProperty"
			 WHERE "SysSchemaId" = LeadManagementDisqualificationId AND "Name" = 'Enabled') = 0) THEN
		    INSERT INTO "SysSchemaProperty" ("Name", "Value", "SysSchemaId")
			VALUES ('Enabled', 'False', LeadManagementDisqualificationId);
		END IF;
END $$;