IF OBJECT_ID('TRSupplyPaymentTemplateItemIUDMSSql', 'TR') IS NOT NULL BEGIN
	DROP TRIGGER TRSupplyPaymentTemplateItemIUDMSSql
END
GO

CREATE TRIGGER TRSupplyPaymentTemplateItemIUDMSSql ON SupplyPaymentTemplateItem AFTER INSERT, UPDATE, DELETE
AS BEGIN
	IF UPDATE([Delay]) OR UPDATE([PreviousElementId]) OR EXISTS (SELECT TOP 1 [Id] FROM [DELETED]) 
	BEGIN
			DECLARE @changedTemplates TABLE ([SupplyPaymentTemplateId] UNIQUEIDENTIFIER, [RowNumber] INT);
			INSERT INTO @changedTemplates
			SELECT [SupplyPaymentTemplateId], ROW_NUMBER() OVER (ORDER BY [SupplyPaymentTemplateId])
			FROM (SELECT [SupplyPaymentTemplateId]
				FROM [INSERTED] 
				UNION 
				SELECT [SupplyPaymentTemplateId] 
				FROM  [DELETED]	
				) AS [InsertedDeleted]
			GROUP BY [InsertedDeleted].[SupplyPaymentTemplateId];
			DECLARE @changedTemplatesCount INT = (SELECT COUNT([SupplyPaymentTemplateId]) FROM @changedTemplates)
			WHILE @changedTemplatesCount > 0 BEGIN
			DECLARE @currentTemplate UNIQUEIDENTIFIER = (SELECT [SupplyPaymentTemplateId] FROM @changedTemplates WHERE [RowNumber] = @changedTemplatesCount);
      SET @changedTemplatesCount = @changedTemplatesCount - 1;
			WITH DateReport AS (
				SELECT [spti].[Id], [spti].[CreatedOn]
				FROM [SupplyPaymentTemplateItem] [spti]
				WHERE [spti].[PreviousElementId] IS NULL
				UNION ALL 
				SELECT [spti].[Id], DATEADD(DAY, [spti].[Delay], [pr].[CreatedOn])
				FROM [SupplyPaymentTemplateItem] [spti]
				INNER JOIN DateReport [pr] ON [pr].[Id] = [spti].[PreviousElementId]
			)
			UPDATE [SupplyPaymentTemplateItem]
				SET Position = PositionReport.NewPosition
			FROM (SELECT [spti].[Id],  
						ROW_NUMBER() OVER (ORDER BY DateReport.[CreatedOn] ASC) NewPosition
					FROM [SupplyPaymentTemplateItem] [spti] 
					LEFT JOIN DateReport ON [spti].[Id] = DateReport.[Id]
					WHERE [spti].[SupplyPaymentTemplateId] = @currentTemplate) PositionReport
			WHERE PositionReport.[Id] = [SupplyPaymentTemplateItem].[Id]
		END
	END
END