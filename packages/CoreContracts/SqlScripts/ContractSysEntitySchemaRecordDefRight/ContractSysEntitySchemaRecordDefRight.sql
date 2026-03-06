DECLARE @TEMPTABLE table (
	AuthorSysAdminUnitId UNIQUEIDENTIFIER,
	GranteeSysAdminUnitId UNIQUEIDENTIFIER,
	Position INT,
	Operation INT,
	RightLevel INT,
	SubjectSchemaUId UNIQUEIDENTIFIER
); 

INSERT INTO @TEMPTABLE (
	AuthorSysAdminUnitId,
	GranteeSysAdminUnitId,
	Position,
	Operation,
	RightLevel,
	SubjectSchemaUId)
VALUES (
	'A29A3BA5-4B0D-DE11-9A51-005056C00008',
	'A29A3BA5-4B0D-DE11-9A51-005056C00008',
	2,
	0,
	2,
	'897BE3E4-0333-467D-88E2-B7A945C0D810'
), (
	'A29A3BA5-4B0D-DE11-9A51-005056C00008',
	'A29A3BA5-4B0D-DE11-9A51-005056C00008',
	1,
	1,
	2,
	'897BE3E4-0333-467D-88E2-B7A945C0D810'
), (
	'A29A3BA5-4B0D-DE11-9A51-005056C00008',
	'A29A3BA5-4B0D-DE11-9A51-005056C00008',
	0,
	2,
	2,
	'897BE3E4-0333-467D-88E2-B7A945C0D810'
);

INSERT INTO SysEntitySchemaRecordDefRight(
	AuthorSysAdminUnitId,
	GranteeSysAdminUnitId,
	Position,
	Operation,
	RightLevel,
	SubjectSchemaUId
)SELECT
	AuthorSysAdminUnitId,
	GranteeSysAdminUnitId,
	Position,
	Operation,
	RightLevel,
	SubjectSchemaUId
FROM @TEMPTABLE t
WHERE NOT exists(
	SELECT 1 FROM SysEntitySchemaRecordDefRight r
	WHERE t.AuthorSysAdminUnitId= r.AuthorSysAdminUnitId 
		AND t.GranteeSysAdminUnitId = r.GranteeSysAdminUnitId
		AND t.Operation = r.Operation
		AND t.RightLevel = r.RightLevel
		AND t.SubjectSchemaUId = r.SubjectSchemaUId
);