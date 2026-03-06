DO $$
	DECLARE 
		AllPortalUsersId uuid = '720B771C-E7A7-4F31-9CFB-52CD21C3739F';
		AllSystemUsersId uuid = 'A29A3BA5-4B0D-DE11-9A51-005056C00008';
		FeatureId uuid;
		FeatureName VARCHAR(50) = 'ChangeEntityActivitiesAndProcessOwner';
		isLicensesExist INT = 1;
		isFeatureAlreadyExist INT = 1;
		BEGIN
			SELECT COUNT(*) INTO isLicensesExist
				FROM "SysLic";

			SELECT COUNT(*) INTO isFeatureAlreadyExist
				FROM "Feature" WHERE "Code" = FeatureName;

			IF isLicensesExist = 0 AND isFeatureAlreadyExist = 0
				THEN

					INSERT INTO "Feature" ("Name", "Code") VALUES (FeatureName, FeatureName);

					SELECT "Id" INTO FeatureId FROM "Feature" WHERE "Code" = 'ChangeEntityActivitiesAndProcessOwner' LIMIT 1;

					INSERT INTO "AdminUnitFeatureState"("FeatureId", "SysAdminUnitId", "FeatureState") 
						VALUES 
						(FeatureId, AllSystemUsersId, 1),
						(FeatureId, AllPortalUsersId, 1);
			END IF;
		END;
$$ LANGUAGE plpgsql;