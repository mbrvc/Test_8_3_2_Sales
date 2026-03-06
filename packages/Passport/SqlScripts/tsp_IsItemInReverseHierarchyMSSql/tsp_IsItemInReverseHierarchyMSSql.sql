/*
** DBMS   : MSSQL 2008
** Type   : Stored Procedure
** Name   : tsp_IsItemInReverseHierarchy
*/
IF OBJECT_ID('[dbo].[tsp_IsItemInReverseHierarchy]', 'P') IS NOT NULL BEGIN
  DROP PROCEDURE [dbo].[tsp_IsItemInReverseHierarchy]
END GO
CREATE PROCEDURE dbo.tsp_IsItemInReverseHierarchy (
  @currentElementId UNIQUEIDENTIFIER,
  @checkElementId UNIQUEIDENTIFIER,
  @tableName NVARCHAR(50),
  @prevElementColumnName NVARCHAR(50),
  @isCircleFound BIT OUTPUT
)
AS BEGIN
  DECLARE @SQLString NVARCHAR(MAX);
  DECLARE @ParmDefinition NVARCHAR(MAX);

  SET @ParmDefinition = N'@isCircleFoundOut BIT OUTPUT, @currentElementId UNIQUEIDENTIFIER
    , @checkElementId UNIQUEIDENTIFIER';
  
  SET @SQLString = N'
    DECLARE @isCircleFound BIT;
    WITH PreviousElementHierarchy AS (
      SELECT
        spe.Id,
        spe.[' + @prevElementColumnName + ']
      FROM [' + @tableName + '] spe
      WHERE spe.Id = @currentElementId
      UNION ALL
      SELECT
        spe.Id,
        spe.[' + @prevElementColumnName + ']
      FROM [' + @tableName + '] spe
      INNER JOIN PreviousElementHierarchy prev
        ON spe.[' + @prevElementColumnName + '] = prev.Id
    )
    SELECT @isCircleFoundOut = CASE WHEN COUNT(Id) > 0 THEN 1 ELSE 0 END
    FROM PreviousElementHierarchy
    WHERE Id = @checkElementId;
    ';
  
  EXECUTE sp_executesql @SQLString,
                        @ParmDefinition,
                        @isCircleFoundOut = @isCircleFound OUTPUT,
                        @currentElementId = @currentElementId,
                        @checkElementId = @checkElementId;
END

GO
