	DELETE FROM "SysSettingsValue"
	WHERE "GuidValue" = (
		SELECT DISTINCT 
			ss."UId" 
		FROM "SysSchema" ss 
		WHERE ss."Name" = 'LeadManagementWithOrder'
	)