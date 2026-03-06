IF EXISTS (SELECT NULL FROM [Lookup] WHERE Id = N'f248ae32-c63e-4d06-9cc4-2bae1a2da641')
BEGIN
	DELETE FROM [LookupInFolder] WHERE LookupId = N'a2bfd34a-9a21-4452-8c64-69bee562ac41'/*Need types*/;
	DELETE FROM [Lookup] WHERE Id = N'a2bfd34a-9a21-4452-8c64-69bee562ac41'/*Need types*/;
END;