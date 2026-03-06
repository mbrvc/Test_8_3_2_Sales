DECLARE @table_id INT = (SELECT OBJECT_ID('Lead', 'U'))
DECLARE @column_id INT = (SELECT column_id FROM sys.columns WHERE object_id = @table_id AND name = 'DecisionPeriod')
DECLARE @constraints_name NVARCHAR (128) = (SELECT TOP 1 name FROM sys.default_constraints WHERE parent_object_id = @table_id AND parent_column_id = @column_id)

IF @constraints_name IS NOT NULL
BEGIN
	EXEC('ALTER TABLE Lead DROP CONSTRAINT ' + @constraints_name)
END