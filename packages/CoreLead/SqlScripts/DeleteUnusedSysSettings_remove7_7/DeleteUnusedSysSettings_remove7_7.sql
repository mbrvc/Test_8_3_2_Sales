DELETE FROM SysSettingsInFolder WHERE SysSettingsId IN (
	SELECT Id FROM SysSettings WHERE Code = N'LeadStatusDef'
);
DELETE FROM SysSettingsValue WHERE SysSettingsId IN (
	SELECT Id FROM SysSettings WHERE Code = N'LeadStatusDef'
);
DELETE FROM SysSettings WHERE Code = N'LeadStatusDef';