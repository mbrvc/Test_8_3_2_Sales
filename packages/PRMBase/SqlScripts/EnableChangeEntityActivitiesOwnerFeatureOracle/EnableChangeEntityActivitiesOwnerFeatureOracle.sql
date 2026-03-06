DECLARE
	isLicensesExist NUMBER := 1;
	isFeatureAlreadyExist NUMBER := 1;
	AllPortalUsersId VARCHAR2(38) := '{720B771C-E7A7-4F31-9CFB-52CD21C3739F}';
	AllSystemUsersId VARCHAR2(38) := '{A29A3BA5-4B0D-DE11-9A51-005056C00008}';
	FeatureName VARCHAR2(50) := 'ChangeEntityActivitiesAndProcessOwner';
	FeatureId VARCHAR2(38) := SYS_GUID();

	BEGIN
		SELECT COUNT(*) INTO isLicensesExist
			FROM   "SysLic"
			WHERE ROWNUM = 1;
			SELECT COUNT(*) INTO isFeatureAlreadyExist
			FROM   "Feature"
			WHERE "Code" = FeatureName;
			
		IF isLicensesExist = 0 AND isFeatureAlreadyExist = 0
		THEN

			INSERT INTO "Feature" ("Id", "Name", "Code")
				VALUES (FeatureId, FeatureName, FeatureName);

			INSERT INTO "AdminUnitFeatureState"("FeatureId", "SysAdminUnitId", "FeatureState") 
				VALUES (FeatureId, AllSystemUsersId, 1);

			INSERT INTO "AdminUnitFeatureState"("FeatureId", "SysAdminUnitId", "FeatureState") 
				VALUES (FeatureId, AllPortalUsersId, 1);

			END IF;
		END;
/