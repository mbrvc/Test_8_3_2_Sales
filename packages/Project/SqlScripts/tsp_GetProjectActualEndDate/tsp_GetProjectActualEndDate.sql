IF NOT OBJECT_ID('[dbo].[tsp_GetProjectActualEndDate]') IS NULL
BEGIN
	DROP PROCEDURE [dbo].[tsp_GetProjectActualEndDate]
END
GO
Create PROCEDURE [dbo].[tsp_GetProjectActualEndDate] 
	@projectId uniqueidentifier, 
	@return_value DateTime OUT	
AS
BEGIN
	SET NOCOUNT ON

	;
	with [HierarchicalSelect] AS
	(SELECT Id, Id AS sourceId
		FROM Project
	UNION ALL
	SELECT p. Id, P2_2 .sourceId
		FROM  project AS p 
		INNER JOIN [HierarchicalSelect] AS P2_2 ON p.ParentProjectId = P2_2. Id)
	select top 1 @return_value = Activity.DueDate
	from [HierarchicalSelect]
	inner join Activity on Activity.ProjectId = [HierarchicalSelect].Id
	inner join ActivityStatus on Activity.StatusId = [ActivityStatus].Id
	where SourceId = @projectId
		and ActivityStatus.Finish = '1'
	order by Activity.DueDate desc
END
