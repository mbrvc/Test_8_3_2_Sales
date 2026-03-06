IF(OBJECT_ID('dbo.tsp_FindLeadSimilarRecords','P')) IS NOT NULL
	BEGIN
		DROP PROCEDURE dbo.tsp_FindLeadSimilarRecords;
	END;
GO

CREATE PROCEDURE tsp_FindLeadSimilarRecords (@primaryColumnValue uniqueidentifier, @rawXMLConfig nvarchar(MAX), @offsetLimit int = 200)
AS 
SET NOCOUNT ON

DECLARE @parsedConfig TABLE (
  	SchemaName nvarchar(128),
  	ParentShemaName nvarchar(128),
  	ColumnName nvarchar(128),
  	ColumnValue nvarchar(4000),
  	ColumnValueTypeId nvarchar(128)
 );

DECLARE @leadRulesConfig TABLE (
	RuleId uniqueidentifier, 
	SchemaName sysname,
	ColumnName sysname, 
	NormalizeFnPattern nvarchar(4000),
	UnionLevel int,
	CleanDataSchemaName sysname);

DECLARE @xmlBody xml;

DECLARE @emailRule uniqueidentifier = 'd3607fd4-8303-40ae-b66e-000000000005'	/*Email (Email)*/,
		@phoneRule uniqueidentifier = 'd3607fd4-8303-40ae-b66e-000000000006'	/*Phone (BusinesPhone OR MobilePhone)*/,
		@accountNameAndCountryRule uniqueidentifier = 'd3607fd4-8303-40ae-b66e-000000000007'	/*Account + Country (AccountName + CountryId)*/,
		@emailAndNeedTypeRule uniqueidentifier = 'd3607fd4-8303-40ae-b66e-000000000008'	/*Email + NeedType (Email + LeadTypeStatusId)*/,
		@phoneAndNeedTypeRule uniqueidentifier = 'd3607fd4-8303-40ae-b66e-000000000009'  /*Phone + NeedType ((BusinesPhone OR MobilePhone) + LeadTypeStatusId)*/,
		@accountNameAndCountryAndNeedTypeRule uniqueidentifier = 'd3607fd4-8303-40ae-b66e-000000000010'; /*Account + Country + NeedType  (AccountName + CountryId + LeadTypeStatusId)*/;

DECLARE @leadSchemaUId uniqueidentifier = '41AF89E9-750B-4EBB-8CAC-FF39B64841EC', /*Lead schema UId*/
		@leadSchemaName sysname = 'Lead',
		@leadCleanDataView sysname = 'VwLeadCleanDataValues';

DECLARE @leadAccountNameColumn sysname = 'Account',
		@leadCountryColumn sysname = 'CountryId',
		@leadNeedTypeColumn sysname = 'LeadTypeId',
		@leadEmailColumn sysname = 'Email',
		@leadBusinessPhoneColumn sysname = 'BusinesPhone',
		@leadMobilePhoneColumn sysname = 'MobilePhone';

DECLARE @resultIdsTable TABLE (Id uniqueidentifier);

DECLARE @preStmtValues TABLE (
	ColumnName sysname NOT NULL,
	ColumnValue nvarchar (4000) NULL,
	SchemaName sysname NOT NULL,
	ColumnValueTypeId NVARCHAR(128),
	ColumnAlias sysname NULL
);

DECLARE @emailNormalizePattern nvarchar(50) = N'0-9a-zа-яא-ת@_.',
		@nameNormalizePattern nvarchar(50) = N'0-9a-zа-яא-ת',
		@phoneNormalizePattern nvarchar(50) = N'0-9';

DECLARE @execStmt nvarchar(MAX),
		@baseNormalizeFn sysname = 'dbo.fn_NormalizeString';
DECLARE @phoneNormalizeFn nvarchar(MAX) = 'NULLIF(SUBSTRING(REVERSE('+ @baseNormalizeFn + '(##VALUE##,'''+ @phoneNormalizePattern + ''')),0, 10),'''')';


DECLARE @ruleId uniqueidentifier,
	    @countDetailValues int = 0;

DECLARE @inQueryConditions nvarchar(MAX),
		@equalQueryConditions nvarchar(MAX),
		@queryColumnName nvarchar(128);	

BEGIN

	--initial params
	SET @xmlBody  = CAST(@rawXMLConfig AS XML);

	-- virtual config
	INSERT INTO @leadRulesConfig (RuleId, SchemaName, ColumnName, NormalizeFnPattern, UnionLevel, CleanDataSchemaName)
	VALUES (@emailRule, @leadSchemaName, @leadEmailColumn, @baseNormalizeFn + '(##VALUE##,''' + @emailNormalizePattern + ''')', 1, @leadCleanDataView),
		(@phoneRule, @leadSchemaName, @leadBusinessPhoneColumn, @phoneNormalizeFn, 2, @leadCleanDataView),
		(@phoneRule, @leadSchemaName, @leadMobilePhoneColumn,  @phoneNormalizeFn, 2, @leadCleanDataView),
		(@accountNameAndCountryRule, @leadSchemaName, @leadAccountNameColumn, @baseNormalizeFn + '(##VALUE##,''' + @nameNormalizePattern + ''')', 1, @leadCleanDataView),
		(@accountNameAndCountryRule, @leadSchemaName, @leadCountryColumn, NULL, 1, @leadCleanDataView),
		(@emailAndNeedTypeRule, @leadSchemaName, @leadEmailColumn, @baseNormalizeFn + '(##VALUE##,''' + @emailNormalizePattern + ''')', 1, @leadCleanDataView),
		(@emailAndNeedTypeRule, @leadSchemaName, @leadNeedTypeColumn, NULL, 1, @leadCleanDataView),
		(@phoneAndNeedTypeRule, @leadSchemaName, @leadBusinessPhoneColumn, @phoneNormalizeFn, 2, @leadCleanDataView),
		(@phoneAndNeedTypeRule, @leadSchemaName, @leadMobilePhoneColumn, @phoneNormalizeFn, 2, @leadCleanDataView), 
		(@phoneAndNeedTypeRule, @leadSchemaName, @leadNeedTypeColumn, NULL, 1, @leadCleanDataView),
		(@accountNameAndCountryAndNeedTypeRule, @leadSchemaName, @leadAccountNameColumn, @baseNormalizeFn + '(##VALUE##,''' + @nameNormalizePattern + ''')', 1, @leadCleanDataView),
		(@accountNameAndCountryAndNeedTypeRule, @leadSchemaName, @leadCountryColumn, NULL, 1, @leadCleanDataView),
		(@accountNameAndCountryAndNeedTypeRule, @leadSchemaName, @leadNeedTypeColumn, NULL, 1, @leadCleanDataView)

	INSERT INTO @parsedConfig
	SELECT NULLIF(p.value('(./schemaName)[1]', 'VARCHAR(128)'),'') AS SchemaName,
		NULLIF(p.value('(./parentSchemaName)[1]', 'VARCHAR(128)'),'') AS ParentSchemaName,
		NULLIF(p.value('(./columnName)[1]', 'NVARCHAR(128)'),'') as ColumnName,
		NULLIF(p.value('(./columnValue)[1]', 'NVARCHAR(4000)'),'') as ColumnValue,
		NULLIF(p.value('(./typeId)[1]', 'NVARCHAR(128)'),'')  as ColumnValueTypeId
		FROM @xmlBody.nodes('/columns/item') t(p)
		
	DECLARE activeRuleList CURSOR
	FOR SELECT Id from DuplicatesRule
		WHERE ObjectId = @leadSchemaUId
		AND Id IN (SELECT RuleId FROM @leadRulesConfig)
		AND isActive = 1;

	OPEN activeRuleList
	FETCH NEXT
		FROM activeRuleList INTO @ruleId
	
	WHILE @@FETCH_STATUS = 0
	BEGIN
		SET @execStmt = NULL;
		SET @equalQueryConditions = NULL;
		SET @inQueryConditions = NULL;
		
		DECLARE @unionColumnList CURSOR;

		SET @unionColumnList = CURSOR FOR 
		SELECT ColumnName, SchemaName
			FROM  @leadRulesConfig
			WHERE RuleId = @ruleId
			AND UnionLevel = 2 

		/*Match to config*/
		IF EXISTS (
			SELECT NULL
				FROM @leadRulesConfig config
				LEFT JOIN @parsedConfig parsed
				ON config.ColumnName = parsed.ColumnName
				AND config.SchemaName = parsed.SchemaName
				WHERE parsed.ColumnValue IS NULL 
				AND config.RuleId = @ruleId
				AND UnionLevel = 1)
		BEGIN 
			FETCH NEXT
			FROM activeRuleList INTO @ruleId
			CONTINUE
		END
		ELSE
		BEGIN
			IF EXISTS (
				SELECT NULL 
					FROM @leadRulesConfig
					WHERE RuleId = @ruleId
					AND UnionLevel = 2) 
			AND EXISTS (
				SELECT NULL
					FROM @parsedConfig
					WHERE ColumnName IN (
						SELECT ColumnName 
							FROM @leadRulesConfig 
							WHERE RuleId = @ruleId
							AND UnionLevel = 2)
					AND ColumnValue IS NOT NULL)
			BEGIN
				DELETE FROM @preStmtValues
				SET @queryColumnName = 'Id';

				IF EXISTS (
					SELECT NULL
						FROM @parsedConfig
						WHERE ColumnName IN (SELECT ColumnName
							FROM @leadRulesConfig 
							WHERE RuleId = @ruleId
							AND UnionLevel = 1)
						AND ColumnValue IS NOT NULL)
				BEGIN
					INSERT INTO @preStmtValues (ColumnName, ColumnValue, SchemaName)
					SELECT ISNULL(rulesCfg.CleanDataSchemaName, rulesCfg.SchemaName)+'.'+rulesCfg.ColumnName, 
						CASE WHEN NormalizeFnPattern IS NOT NULL THEN 
						REPLACE(NormalizeFnPattern, '##VALUE##', dbo.fn_QuoteLongName(parsedCfg.ColumnValue))
						ELSE dbo.fn_QuoteLongName(parsedCfg.ColumnValue) END ColumnValue, 
						ISNULL(rulesCfg.CleanDataSchemaName, rulesCfg.SchemaName)
						FROM @leadRulesConfig rulesCfg,
							 @parsedConfig parsedCfg
						WHERE rulesCfg.ColumnName = parsedCfg.ColumnName
						AND rulesCfg.SchemaName = parsedCfg.SchemaName
						AND RuleId = @ruleId
						AND UnionLevel = 1

						SELECT DISTINCT @inQueryConditions = 
							' AND ' + ColumnName + ' IN (' + STUFF((SELECT ',' + ColumnValue FROM @preStmtValues f 
							WHERE f.ColumnName = t.ColumnName AND f.ColumnName IN (
								SELECT t.ColumnName 
									FROM @preStmtValues t 
								GROUP BY ColumnName HAVING COUNT(*) > 1)
							FOR XML PATH(''), TYPE).value('(./text())[1]','nvarchar(max)'), 1, 1, '') +')' FROM @preStmtValues t

						SELECT DISTINCT @equalQueryConditions = 
						STUFF((SELECT ' AND ' 
								+ ColumnName + ' LIKE ' 
								+ ColumnValue FROM @preStmtValues f
						WHERE f.ColumnName IN (
							SELECT t.ColumnName 
								FROM @preStmtValues t 
							GROUP BY ColumnName HAVING COUNT(*) = 1) 
						FOR XML PATH(''), TYPE).value('(./text())[1]','nvarchar(max)'), 1,1, '')
				END	

				DECLARE @columnName sysname,
				@columnValue NVARCHAR(4000),
				@configSchemaName sysname,
				@orQueryConditions NVARCHAR(MAX);

				OPEN @unionColumnList
				FETCH NEXT
					FROM @unionColumnList INTO @columnName, @configSchemaName
				WHILE @@FETCH_STATUS = 0
				BEGIN
					DELETE FROM @preStmtValues
					INSERT INTO @preStmtValues (ColumnName, ColumnValue, SchemaName, ColumnAlias)
					SELECT ISNULL(rulesCfg.CleanDataSchemaName, rulesCfg.SchemaName)+'.'+rulesCfg.ColumnName, 
					CASE WHEN NormalizeFnPattern IS NOT NULL THEN 
					REPLACE(NormalizeFnPattern, '##VALUE##', dbo.fn_QuoteLongName(valued.ColumnValue))
					ELSE dbo.fn_QuoteLongName(valued.ColumnValue) END ColumnValue, 
					ISNULL(rulesCfg.CleanDataSchemaName, rulesCfg.SchemaName),
					rulesCfg.ColumnName
					FROM @leadRulesConfig rulesCfg,
						(SELECT @ruleId AS RuleId, 
								parsedCfg.ColumnValue AS ColumnValue,
								parsedCfg.ColumnName AS ColumnName
								FROM @parsedConfig parsedCfg
						WHERE ColumnName = @columnName
						AND  SchemaName = @configSchemaName
						AND parsedCfg.ColumnValue IS NOT NULL) valued
					WHERE valued.RuleId = rulesCfg.RuleId
					AND rulesCfg.UnionLevel = 2
						
					IF EXISTS (SELECT TOP 1 NULL FROM @preStmtValues)
					BEGIN
					SELECT TOP 1 @configSchemaName = SchemaName FROM @preStmtValues
						SELECT DISTINCT @orQueryConditions = 
						' AND (' + STUFF((SELECT ' OR ' 
									+ ColumnName + ' LIKE ' 
									+ ColumnValue FROM @preStmtValues f
							WHERE f.ColumnName IN (
								SELECT t.ColumnName 
									FROM @preStmtValues t 
								GROUP BY ColumnName HAVING COUNT(*) = 1) 
							FOR XML PATH(''), TYPE).value('(./text())[1]','nvarchar(max)'), 1,4, '') + ')'

						SET @queryColumnName = 'Id';

						SET @execStmt = N'SELECT TOP '+CAST(@offsetLimit as NVARCHAR)+' '+@queryColumnName + CHAR(10) + 
							'FROM ' + CHAR(10) + 
							@configSchemaName + CHAR(10) +
							'WITH (NOLOCK,NOEXPAND) ' + CHAR(10) +
							'WHERE 1=1'+ CHAR(10);

						IF @equalQueryConditions IS NOT NULL
						BEGIN
							SET @execStmt = @execStmt + CHAR(10) +
							@equalQueryConditions
						END

						IF @inQueryConditions IS NOT NULL
						BEGIN
							SET @execStmt = @execStmt + CHAR(10) +
							@inQueryConditions
						END	

						IF @orQueryConditions IS NOT NULL
						BEGIN
							SET @execStmt = @execStmt + CHAR(10) +
							 @orQueryConditions 
						END
						
						INSERT INTO @resultIdsTable
						EXEC sp_executesql @execStmt;
					END	

				FETCH NEXT
					FROM @unionColumnList INTO  @columnName, @configSchemaName
				END
				CLOSE @unionColumnList
				DEALLOCATE @unionColumnList
			END
			ELSE IF NOT EXISTS (
				SELECT NULL 
					FROM @leadRulesConfig
					WHERE RuleId = @ruleId
					AND UnionLevel = 2) 
			BEGIN
				IF EXISTS (SELECT NULL
					FROM @parsedConfig
					WHERE ColumnName IN (SELECT ColumnName 
						FROM @leadRulesConfig 
						WHERE RuleId = @ruleId
						AND UnionLevel = 1)
					AND ColumnValue IS NOT NULL)
				BEGIN
					DELETE FROM @preStmtValues
					INSERT INTO @preStmtValues (ColumnName, ColumnValue, SchemaName)
					SELECT ISNULL(rulesCfg.CleanDataSchemaName, rulesCfg.SchemaName)+'.'+rulesCfg.ColumnName, 
							CASE WHEN NormalizeFnPattern IS NOT NULL THEN 
								REPLACE(NormalizeFnPattern, '##VALUE##', dbo.fn_QuoteLongName(parsedCfg.ColumnValue))
							ELSE dbo.fn_QuoteLongName(parsedCfg.ColumnValue) END ColumnValue, 
							ISNULL(rulesCfg.CleanDataSchemaName, rulesCfg.SchemaName)
						FROM @leadRulesConfig rulesCfg, 
							 @parsedConfig parsedCfg
						WHERE rulesCfg.ColumnName = parsedCfg.ColumnName
						AND rulesCfg.SchemaName = parsedCfg.SchemaName
						AND RuleId = @ruleId
						AND UnionLevel = 1	

					SET @queryColumnName = 'Id';

					SELECT TOP 1 @configSchemaName = SchemaName FROM @preStmtValues

					SELECT DISTINCT @inQueryConditions = 
						' AND ' + ColumnName + ' IN (' + STUFF((SELECT ',' + ColumnValue FROM @preStmtValues f
						WHERE f.ColumnName = t.ColumnName AND f.ColumnName IN (
							SELECT t.ColumnName 
								FROM @preStmtValues t 
							GROUP BY ColumnName HAVING COUNT(*) > 1)
						FOR XML PATH(''), TYPE).value('(./text())[1]','nvarchar(max)'), 1,1, '') +')' FROM @preStmtValues t

					SELECT DISTINCT @equalQueryConditions = 
						STUFF((SELECT ' AND ' 
								+ ColumnName + ' LIKE ' 
								+ ColumnValue FROM @preStmtValues f
						WHERE f.ColumnName IN (
							SELECT t.ColumnName 
								FROM @preStmtValues t 
							GROUP BY ColumnName HAVING COUNT(*) = 1) 
						FOR XML PATH(''), TYPE).value('(./text())[1]','nvarchar(max)'), 1,1, '')

					SET @execStmt = N'SELECT TOP '+CAST(@offsetLimit as NVARCHAR)+' '+@queryColumnName + CHAR(10) + 
						'FROM ' + CHAR(10) + 
						@configSchemaName + CHAR(10) +
						'WITH (NOLOCK,NOEXPAND) ' + CHAR(10) +
						'WHERE 1=1'+ CHAR(10);

					IF @equalQueryConditions IS NOT NULL
					BEGIN
						SET @execStmt = @execStmt + CHAR(10) +
						@equalQueryConditions
					END

					IF @inQueryConditions IS NOT NULL
					BEGIN
						SET @execStmt = @execStmt + CHAR(10) +
						@inQueryConditions
					END

					INSERT INTO @resultIdsTable
					EXEC sp_executesql @execStmt;
				END
			END
		END

	FETCH NEXT
		FROM activeRuleList INTO @ruleId
	END
	CLOSE activeRuleList
	DEALLOCATE activeRuleList

	DELETE 
		FROM @resultIdsTable 
		WHERE Id = @primaryColumnValue

	SELECT DISTINCT TOP (@offsetLimit) Id 
		FROM @resultIdsTable

END
