DO $$
	DECLARE
		OpportunityManagementId uuid := (SELECT "Id"
										 FROM "SysSchema"
										 where "UId" = 'A5F68BDC-2044-42C4-8830-9965E224D704');
	BEGIN
		IF ((SELECT count(*)
			 FROM "SysProcessDisabled"
			 WHERE "SysSchemaId" = OpportunityManagementId) = 0) THEN
			INSERT INTO "SysProcessDisabled" ("SysSchemaId")
			VALUES (OpportunityManagementId);
		END IF;
		IF ((SELECT count(*)
			 FROM "SysSchemaProperty"
			 WHERE "SysSchemaId" = OpportunityManagementId AND "Name" = 'Enabled') = 0) THEN
		    INSERT INTO "SysSchemaProperty" ("Name", "Value", "SysSchemaId")
			VALUES ('Enabled', 'False', OpportunityManagementId);
		END IF;
	END $$;