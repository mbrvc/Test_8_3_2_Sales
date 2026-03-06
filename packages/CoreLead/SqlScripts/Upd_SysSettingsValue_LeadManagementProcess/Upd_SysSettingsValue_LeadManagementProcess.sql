UPDATE SysSettingsValue
SET GuidValue = N'003B59B2-441F-44B9-B696-2B94CE2ACBB5'/*LeadManagement78*/
WHERE SysSettingsId = (SELECT Id FROM SysSettings WHERE Code = N'LeadManagementProcess')
AND GuidValue = N'D46CF489-214A-4B65-9521-9D01138F2EA6'/*LeadManagement*/