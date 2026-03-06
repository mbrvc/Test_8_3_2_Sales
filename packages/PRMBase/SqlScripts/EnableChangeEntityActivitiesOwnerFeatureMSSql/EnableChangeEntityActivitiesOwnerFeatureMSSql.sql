	IF ((SELECT TOP (1) 1 FROM [SysLic]) IS NULL) AND 
		((SELECT TOP (1) 1 FROM [Feature] WHERE code = 'ChangeEntityActivitiesAndProcessOwner') IS NULL)
 	 		BEGIN
			 DECLARE @AllPortalUsersId uniqueidentifier = '720B771C-E7A7-4F31-9CFB-52CD21C3739F';
 	 		        DECLARE @AllSystemUsersId uniqueidentifier = 'A29A3BA5-4B0D-DE11-9A51-005056C00008';
 	 		        DECLARE @FeatureId uniqueidentifier = NEWID();
 	 		        DECLARE @FeatureName nvarchar(50) = 'ChangeEntityActivitiesAndProcessOwner';
 	 		
 	 		        INSERT INTO [Feature] ([Id], [Name], [Code]) VALUES (@FeatureId, @FeatureName, @FeatureName)
 	 		
 	 		        INSERT INTO [AdminUnitFeatureState]([FeatureId], [SysAdminUnitId], [FeatureState]) 
 	 			        VALUES 
 	 		                (@FeatureId, @AllSystemUsersId, 1),
 	 		                (@FeatureId, @AllPortalUsersId, 1);
 	 		END;