DECLARE
	@SubjectSchemaUId UNIQUEIDENTIFIER = '{6C7394DB-06FF-4050-91EF-8278E21DCE15}',
	@SysAdminUnitId UNIQUEIDENTIFIER = '{720B771C-E7A7-4F31-9CFB-52CD21C3739F}';
	
DELETE FROM
	"SysEntitySchemaOperationRight"
WHERE
	"SubjectSchemaUId" = @SubjectSchemaUId
	AND
	"SysAdminUnitId" = @SysAdminUnitId;