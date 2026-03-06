DECLARE @AllUsersSysAdminUnitId UNIQUEIDENTIFIER = 'A29A3BA5-4B0D-DE11-9A51-005056C00008' -- ### ########## ########
DECLARE @DefRecordRightSourceId UNIQUEIDENTIFIER = '4220CFBA-0514-44CE-ADD0-109B54B52084' 

IF OBJECT_ID(N'SysLeadFolderRight') IS NOT NULL
BEGIN 
	MERGE SysLeadFolderRight AS t
	USING (SELECT * FROM
			(SELECT NEWID() Id,
				GETUTCDATE() ModifiedOn, 
				GETUTCDATE() CreatedOn, 
				Id RecordId,
				@AllUsersSysAdminUnitId SysAdminUnitId,
				0 Operation,
				2 RightLevel,
				0 Position,
				@DefRecordRightSourceId SourceId
				FROM LeadFolder
		UNION
			SELECT NEWID() Id,
				GETUTCDATE() ModifiedOn, 
				GETUTCDATE() CreatedOn, 
				Id RecordId,
				@AllUsersSysAdminUnitId SysAdminUnitId,
				1 Operation,
				2 RightLevel,
				0 Position,
				@DefRecordRightSourceId SourceId
				FROM LeadFolder
		UNION
		SELECT NEWID() Id,
				GETUTCDATE() ModifiedOn, 
				GETUTCDATE() CreatedOn, 
				Id RecordId,
				@AllUsersSysAdminUnitId SysAdminUnitId,
				2 Operation,
				2 RightLevel,
				0 Position,
				@DefRecordRightSourceId SourceId
				FROM LeadFolder) i ) AS s 
		ON (t.RecordId = s.RecordId 
		AND t.SysAdminUnitId = s.SysAdminUnitId)
	WHEN NOT MATCHED THEN
	INSERT 	(Id,
		ModifiedOn,
		CreatedOn,
		RecordId,
		SysAdminUnitId,
		Operation,
		RightLevel,
		Position,
		SourceId)
	VALUES (s.Id,
		s.ModifiedOn,
		s.CreatedOn,
		s.RecordId,
		s.SysAdminUnitId,
		s.Operation,
		s.RightLevel,
		s.Position,
		s.SourceId);
END