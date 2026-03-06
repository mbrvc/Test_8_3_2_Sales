IF NOT EXISTS (SELECT
      NULL
    FROM SysEntitySchemaRecordDefRight
    WHERE SubjectSchemaUId = 'f97c7d7a-e614-4850-8ec4-98d8af22b3d0')
BEGIN
DECLARE @financeSysAdminUnitId UNIQUEIDENTIFIER;
SELECT @financeSysAdminUnitId = Id from SysAdminUnit where Name = 'Finance';
INSERT INTO SysEntitySchemaRecordDefRight (AuthorSysAdminUnitId, GranteeSysAdminUnitId, Position, Operation, RightLevel, SubjectSchemaUId)
  VALUES ('83a43ebc-f36b-1410-298d-001e8c82bcad', @financeSysAdminUnitId, 3, 0, 2, 'f97c7d7a-e614-4850-8ec4-98d8af22b3d0')
INSERT INTO SysEntitySchemaRecordDefRight (AuthorSysAdminUnitId, GranteeSysAdminUnitId, Position, Operation, RightLevel, SubjectSchemaUId)
  VALUES ('83a43ebc-f36b-1410-298d-001e8c82bcad', @financeSysAdminUnitId, 4, 2, 2, 'f97c7d7a-e614-4850-8ec4-98d8af22b3d0')
INSERT INTO SysEntitySchemaRecordDefRight (AuthorSysAdminUnitId, GranteeSysAdminUnitId, Position, Operation, RightLevel, SubjectSchemaUId)
  VALUES ('83a43ebc-f36b-1410-298d-001e8c82bcad', @financeSysAdminUnitId, 5, 1, 2, 'f97c7d7a-e614-4850-8ec4-98d8af22b3d0')
INSERT INTO SysEntitySchemaRecordDefRight (AuthorSysAdminUnitId, GranteeSysAdminUnitId, Position, Operation, RightLevel, SubjectSchemaUId)
  VALUES ('83a43ebc-f36b-1410-298d-001e8c82bcad', 'a29a3ba5-4b0d-de11-9a51-005056c00008', 1, 0, 1, 'f97c7d7a-e614-4850-8ec4-98d8af22b3d0')
INSERT INTO SysEntitySchemaRecordDefRight (AuthorSysAdminUnitId, GranteeSysAdminUnitId, Position, Operation, RightLevel, SubjectSchemaUId)
  VALUES ('8dde850b-379d-4e50-99ec-b6cc41aff2d3', @financeSysAdminUnitId, 2, 2, 2, 'f97c7d7a-e614-4850-8ec4-98d8af22b3d0')
INSERT INTO SysEntitySchemaRecordDefRight (AuthorSysAdminUnitId, GranteeSysAdminUnitId, Position, Operation, RightLevel, SubjectSchemaUId)
  VALUES ('8dde850b-379d-4e50-99ec-b6cc41aff2d3', @financeSysAdminUnitId, 3, 1, 2, 'f97c7d7a-e614-4850-8ec4-98d8af22b3d0')
INSERT INTO SysEntitySchemaRecordDefRight (AuthorSysAdminUnitId, GranteeSysAdminUnitId, Position, Operation, RightLevel, SubjectSchemaUId)
  VALUES ('8dde850b-379d-4e50-99ec-b6cc41aff2d3', 'a29a3ba5-4b0d-de11-9a51-005056c00008', 0, 0, 1, 'f97c7d7a-e614-4850-8ec4-98d8af22b3d0')
INSERT INTO SysEntitySchemaRecordDefRight (AuthorSysAdminUnitId, GranteeSysAdminUnitId, Position, Operation, RightLevel, SubjectSchemaUId)
  VALUES ('8dde850b-379d-4e50-99ec-b6cc41aff2d3', @financeSysAdminUnitId, 2, 0, 2, 'f97c7d7a-e614-4850-8ec4-98d8af22b3d0')
END

