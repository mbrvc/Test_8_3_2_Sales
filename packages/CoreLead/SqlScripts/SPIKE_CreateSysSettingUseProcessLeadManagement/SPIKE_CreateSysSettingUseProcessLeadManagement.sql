IF (SELECT Id FROM SysSettings WHERE Code = 'UseProcessLeadManagement') IS NULL
BEGIN
	INSERT INTO SysSettings (Id, Name, Code, ValueTypeName, IsPersonal, IsCacheable, [Description], ProcessListeners)
	VALUES ('26FCB52E-ABE1-4B0F-821A-661880C4FD04', N'Использовать бизнес-процесс управления лидом', N'UseProcessLeadManagement', N'Boolean', '0', '1','', '0');
END;