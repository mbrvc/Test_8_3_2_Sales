-- Delete SysSettingsValue
DELETE ssv FROM SysSettingsValue ssv
LEFT JOIN SysSettings ss ON ssv.SysSettingsId = ss.Id
WHERE ss.Code IN ('DocumentVisaProcess', 'DocumentVisaEmailTemplate')
-- Delete SysSettings
DELETE ss FROM SysSettings ss WHERE ss.Code IN ('DocumentVisaProcess', 'DocumentVisaEmailTemplate')