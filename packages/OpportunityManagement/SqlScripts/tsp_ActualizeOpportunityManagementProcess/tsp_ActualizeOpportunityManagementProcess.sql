IF OBJECT_ID('dbo.tsp_ActualizeOpportunityManagementProcess') IS NOT NULL
	SET NOEXEC ON
GO
CREATE PROCEDURE dbo.tsp_ActualizeOpportunityManagementProcess
AS RETURN;
GO
SET NOEXEC OFF
GO
ALTER PROCEDURE dbo.tsp_ActualizeOpportunityManagementProcess (@fetchProcessesInfo BIT = 0, @actualizeStages BIT = 1, @disableAllProcesses BIT = 0)
AS BEGIN
	SET NOCOUNT ON;
	
	DECLARE @disabledTagPrefix NVARCHAR(MAX) = 'Disabled opportunity management';
	DECLARE @ProcessSchemas TABLE (SchemaName NVARCHAR(MAX), SchemaId UNIQUEIDENTIFIER, ToBeEnabled BIT)

	DECLARE @doNotUseNewVersion BIT = CASE WHEN (
			SELECT TOP 1 aufs.FeatureState
			FROM AdminUnitFeatureState aufs
			INNER JOIN Feature f ON aufs.FeatureId = f.Id
			WHERE f.Code = 'UseOldOpportunityManagementProcess'
			ORDER BY aufs.FeatureState DESC
		) = 1 THEN 1 ELSE 0 END;

	DECLARE @useNewVersion BIT = ~@doNotUseNewVersion;
	
	DECLARE @newQualificationProvessSchemaUId UNIQUEIDENTIFIER = 'd9478b09-7ffe-45d6-a020-ada822382894';

	INSERT INTO @ProcessSchemas (SchemaName, SchemaId, ToBeEnabled)
	SELECT ss.Name, ss.Id, @useNewVersion
	FROM SysSchema ss
	LEFT JOIN SysPackage sp ON ss.SysPackageId = sp.Id
	WHERE sp.Name = 'OpportunityManagement'
		AND (ss.UId = @newQualificationProvessSchemaUId
			OR EXISTS (SELECT Id FROM SysSchemaProperty ssp 
				WHERE ss.Id = ssp.SysSchemaId 
				AND ssp.Name = 'Tag' 
				AND ssp.Value = 'OpportunityManagement780'))
	
	INSERT INTO @ProcessSchemas (SchemaName, SchemaId, ToBeEnabled)
	SELECT s.Name, s.Id, @doNotUseNewVersion
	FROM SysSettings ss
	INNER JOIN SysSettingsValue ssv ON ss.Id = ssv.SysSettingsId
	INNER JOIN SysSchema s ON s.[UId] = ssv.GuidValue
	WHERE ss.Code = 'OpportunityManagementProcess';
	
	IF (@disableAllProcesses = 1) BEGIN
		UPDATE @ProcessSchemas
		SET ToBeEnabled = 0
	END
	
	MERGE INTO SysSchemaProperty ssp 
	USING (
		SELECT ps.SchemaId,  CASE WHEN ps.ToBeEnabled = 0 THEN 'False' ELSE 'True' END Value
		FROM @ProcessSchemas ps	
	) ProcessSchemas
	ON (ssp.Name = N'Enabled' AND ssp.SysSchemaId = ProcessSchemas.SchemaId)
	WHEN MATCHED THEN UPDATE  SET Value = ProcessSchemas.Value
	WHEN NOT MATCHED THEN INSERT (Name, Value, SysSchemaId) 
	VALUES (N'Enabled', ProcessSchemas.Value, ProcessSchemas.SchemaId);

	UPDATE SysSchemaProperty
	SET Value = CASE @useNewVersion WHEN 1 THEN REPLACE(Value, @disabledTagPrefix, '') ELSE @disabledTagPrefix + Value END
	FROM SysSchema ss
	WHERE ss.Id = SysSchemaId
		AND ss.UId = @newQualificationProvessSchemaUId
		AND SysSchemaProperty.Name = 'Tag'
		AND Value LIKE CASE @useNewVersion WHEN 1 THEN @disabledTagPrefix + '%' ELSE '%%' END

	IF (@actualizeStages = 1) BEGIN
    	UPDATE OpportunityStage
		SET ShowInProgressBar = 1

		IF (@useNewVersion = 1) BEGIN
			UPDATE OpportunityStage
			SET ShowInProgressBar = 0
			
			UPDATE OpportunityStage
			SET ShowInProgressBar = 1
			WHERE Id IN (
				'60d5310c-5be6-df11-971b-001d60e938c6',
				'fb563df2-5ae6-df11-971b-001d60e938c6',
				'325f0619-0ee0-df11-971b-001d60e938c6',
				'423774cb-5ae6-df11-971b-001d60e938c6',
				'c2067b11-0ee0-df11-971b-001d60e938c6',
				'a9aafdfe-2242-4f42-8cd5-2ae3b9556d79'
			)
		END
    END

	IF @fetchProcessesInfo = 0 BEGIN
		DELETE FROM SysProcessDisabled
		WHERE SysSchemaId IN (SELECT SchemaId FROM @ProcessSchemas)
		
		INSERT INTO SysProcessDisabled (CreatedOn, ModifiedOn, SysSchemaId)
		SELECT GETUTCDATE(), GETUTCDATE(), ps.SchemaId
		FROM @ProcessSchemas ps
		WHERE ps.ToBeEnabled = 0
	END 
	ELSE BEGIN
		SELECT 	SchemaName,
				SchemaId,
				ToBeEnabled
		FROM @ProcessSchemas
	END
	RETURN 0;
END