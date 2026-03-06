MERGE dbo.SysProcessDisabled as p
USING (
	SELECT Id 
	FROM dbo.SysSchema 
	WHERE [UId]=N'6034BF20-3F99-4E89-95D3-98D9BA74A6F3' --LeadManagementDisqualification
) AS s (Id)
ON (s.Id=p.SysSchemaId)
WHEN not matched
THEN INSERT (SysSchemaId) VALUES (s.Id);
