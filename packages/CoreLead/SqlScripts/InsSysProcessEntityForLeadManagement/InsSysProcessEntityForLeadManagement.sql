INSERT INTO SysProcessEntity (Id, SysProcessId, EntityId, EntitySchemaUId, EntityDisplayValue)
SELECT NEWID(), Lead.QualificationProcessId, Lead.Id, '41AF89E9-750B-4EBB-8CAC-FF39B64841EC'/*Lead*/, LeadName
FROM Lead
INNER JOIN SysProcessData ON SysProcessData.Id = QualificationProcessId
INNER JOIN SysProcessLog ON SysProcessLog.Id = SysProcessData.Id
WHERE SysProcessLog.StatusId = N'ED2AE277-B6E2-DF11-971B-001D60E938C6'/*Running*/
AND NOT EXISTS (
	SELECT NULL FROM SysProcessEntity WHERE SysProcessEntity.EntityId = Lead.Id
	AND SysProcessEntity.SysProcessId = Lead.QualificationProcessId
);