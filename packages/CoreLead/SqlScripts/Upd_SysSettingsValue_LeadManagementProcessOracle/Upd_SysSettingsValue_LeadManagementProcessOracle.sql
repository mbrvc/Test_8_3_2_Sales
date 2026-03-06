UPDATE "SysSettingsValue"
SET "GuidValue" = '{003B59B2-441F-44B9-B696-2B94CE2ACBB5}'
WHERE "SysSettingsId" = (SELECT "Id" FROM "SysSettings" WHERE "Code" = 'LeadManagementProcess')
AND "GuidValue" = '{D46CF489-214A-4B65-9521-9D01138F2EA6}'