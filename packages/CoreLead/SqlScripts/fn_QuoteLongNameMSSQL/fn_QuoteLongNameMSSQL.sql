IF EXISTS (SELECT * FROM sys.objects 
		WHERE object_id = OBJECT_ID(N'[dbo].[fn_QuoteLongName]') 
			AND type IN (N'FN', N'IF', N'TF', N'FS', N'FT'))
	BEGIN
		DROP FUNCTION [dbo].[fn_QuoteLongName];
	END;
GO

CREATE FUNCTION [dbo].[fn_QuoteLongName](@name NVARCHAR(max))
RETURNS NVARCHAR(max) 
AS
BEGIN
	DECLARE @quotedName NVARCHAR(max);
	DECLARE @quote char(1) = '''';
	SET @quotedName = REPLACE(@name, @quote, @quote + @quote);
	RETURN @quote + @quotedName + @quote;
END;
