IF(OBJECT_ID('dbo.tsp_FindAccountSimilarRecords','P')) IS NOT NULL
	BEGIN
		DROP PROCEDURE dbo.tsp_FindAccountSimilarRecords;
	END;
GO

CREATE PROCEDURE tsp_FindAccountSimilarRecords (@primaryColumnValue uniqueidentifier, @rawXMLConfig nvarchar(MAX), @offsetLimit int = 200)
AS 
BEGIN
	-- inner declarations
	DECLARE @parsedConfig TABLE (
		SchemaName nvarchar(128),
		ParentShemaName nvarchar(128) NULL,
		ColumnName nvarchar(128),
		ColumnValue nvarchar(4000),
		ColumnValueTypeId nvarchar(128)
	);

	DECLARE @accountRulesConfig TABLE (
		RuleId uniqueidentifier, 
		SchemaName sysname,
		ParentSchemaName sysname NULL,
		ColumnName sysname, 
		NormalizeFnPattern nvarchar(4000),
		CleanDataSchemaName sysname NULL);

	DECLARE @xmlBody xml;

	DECLARE @webAndAccountNameRule uniqueidentifier = 'd3607fd4-8303-40ae-b66e-000000000013'	/* Name + Web */,
			@phoneAndAccountNameRule uniqueidentifier = 'd3607fd4-8303-40ae-b66e-000000000014'	/* Name + Phone */,
			@cityAndAccountNameRule uniqueidentifier = 'd3607fd4-8303-40ae-b66e-000000000015'	/* Name + City */,
			@countryAndAccountNameRule uniqueidentifier = 'd3607fd4-8303-40ae-b66e-000000000016'	/* Name + Country */,
			@AccountNameRule uniqueidentifier = 'd3607fd4-8303-40ae-b66e-000000000017'	/* Name + City */;

	DECLARE @leadSchemaUId uniqueidentifier = '41AF89E9-750B-4EBB-8CAC-FF39B64841EC' /*Lead schema UId. CoreLead Pkg*/;

	DECLARE @accountSchemaName sysname = 'Account',
			@accountCleanDataSchemaName sysname = 'VwAccountCleanDataValues',
			@accountCommunicationSchemaName sysname = 'AccountCommunication',
			@accountCommunicationCleanDataSchemaName sysname = 'VwAccountCommunicationCleanDataValues',
			@accountAddressSchemaName sysname = 'AccountAddress';

	DECLARE @accountNameColumn sysname = 'Name',
			@accountCommunicationColumn sysname = 'Number',
			@accountCommunicationPhoneColumn sysname = 'SearchNumber',
			@accountCountryColumn sysname = 'CountryId',
			@accountCityColumn sysname = 'CityId',
			@communicationTypeIdColumn sysname = 'CommunicationTypeId';

	DECLARE @resultIdsTable TABLE (Id uniqueidentifier NOT NULL);

	DECLARE @phoneCommunicationTypeTable TABLE (Id uniqueidentifier);

	DECLARE @preStmtValues TABLE (
		ColumnName sysname NOT NULL,
		ColumnValue nvarchar (4000) NULL,
		SchemaName sysname NOT NULL,
		ColumnValueTypeId NVARCHAR(128)
	);


	DECLARE @emailNormalizePattern nvarchar(50) = N'0-9a-zа-яא-ת@_.',
			@nameNormalizePattern nvarchar(50) = N'0-9a-zа-яא-ת',
			@normalizedFnSelectStmt nvarchar(250),
			@normalizedFnValueStmt nvarchar(250);

	DECLARE @execStmt nvarchar(MAX),
			@detailsSelectQuery nvarchar(MAX),
			@baseNormalizeFn sysname = 'dbo.fn_NormalizeString',
			@phoneNormalizeFn sysname = 'dbo.fn_ExtractDigitLimitFromNumber',
			@webNormalizeFn sysname = 'dbo.fn_ExtractDomainFromUrl';

	DECLARE @ruleId uniqueidentifier,
			@countDetailValues int = 0;

	DECLARE @inQueryConditions nvarchar(MAX),
			@equalQueryConditions nvarchar(MAX),
			@schemaName sysname,
			@queryColumnName nvarchar(128);

	BEGIN

		--initial params
		SET @xmlBody  = CAST(@rawXMLConfig AS XML);
		
		INSERT INTO @phoneCommunicationTypeTable
		VALUES('0DA6A26B-D7BC-DF11-B00F-001D60E938C6'), /*Home phone*/
			('3DDDB3CC-53EE-49C4-A71F-E9E257F59E49'), /*Business phone*/
			('D4A2DC80-30CA-DF11-9B2A-001D60E938C6'), /*Mobile phone*/ 
			('2B387201-67CC-DF11-9B2A-001D60E938C6'), /*Alternate phone*/
			('6A3FB10C-67CC-DF11-9B2A-001D60E938C6'), /*Primary phone*/
			('E9D91E45-8D92-4E38-95A0-EF8AA28C9E7A'); /*Extension phone*/

		/* virtual config. Move to object in 7.8*/
		INSERT INTO @accountRulesConfig (RuleId, SchemaName, ParentSchemaName, ColumnName, NormalizeFnPattern, CleanDataSchemaName)
		VALUES 	(@webAndAccountNameRule, @accountCommunicationSchemaName, @accountSchemaName, @accountCommunicationColumn,  @webNormalizeFn + '(N##VALUE##)', @accountCommunicationCleanDataSchemaName),
				(@webAndAccountNameRule, @accountSchemaName, NULL, @accountNameColumn,  @baseNormalizeFn + '(N##VALUE##,N''' + @nameNormalizePattern + ''')',  @accountCleanDataSchemaName),
				(@phoneAndAccountNameRule, @accountCommunicationSchemaName, @accountSchemaName, @accountCommunicationPhoneColumn,  @phoneNormalizeFn + '(##VALUE##)', @accountCommunicationCleanDataSchemaName),
				(@phoneAndAccountNameRule, @accountSchemaName, NULL, @accountNameColumn,  @baseNormalizeFn + '(N##VALUE##,N''' + @nameNormalizePattern + ''')', @accountCleanDataSchemaName),
				(@cityAndAccountNameRule, @accountAddressSchemaName, @accountSchemaName, @accountCityColumn, NULL, NULL),
				(@cityAndAccountNameRule, @accountSchemaName, NULL, @accountNameColumn, @baseNormalizeFn + '(N##VALUE##,N''' + @nameNormalizePattern + ''')', @accountCleanDataSchemaName),
				(@countryAndAccountNameRule, @accountAddressSchemaName, @accountSchemaName, @accountCountryColumn, NULL,NULL),
				(@countryAndAccountNameRule, @accountSchemaName, NULL, @accountNameColumn, @baseNormalizeFn + '(N##VALUE##,N''' + @nameNormalizePattern + ''')', @accountCleanDataSchemaName),
				(@AccountNameRule, @accountSchemaName, NULL, @accountNameColumn, @baseNormalizeFn + '(N##VALUE##,N''' + @nameNormalizePattern + ''')', @accountCleanDataSchemaName);

		INSERT INTO @parsedConfig
		SELECT NULLIF(p.value('(./schemaName)[1]', 'VARCHAR(128)'),'') AS SchemaName,
			NULLIF(p.value('(./parentSchemaName)[1]', 'VARCHAR(128)'),'') AS ParentSchemaName,
			NULLIF(p.value('(./columnName)[1]', 'NVARCHAR(128)'),'') AS ColumnName,
			NULLIF(p.value('(./columnValue)[1]', 'NVARCHAR(4000)'),'') AS ColumnValue,
			NULLIF(p.value('(./typeId)[1]', 'NVARCHAR(128)'),'') AS ColumnValueTypeId
			FROM @xmlBody.nodes('/columns/item') t(p);

		UPDATE	@parsedConfig 
		SET ColumnValue = dbo.fn_GetPhoneNumberSearchForm(ColumnValue)
		WHERE ColumnName = @accountCommunicationPhoneColumn;
	
		DECLARE activeRuleList CURSOR
		FOR SELECT Id from DuplicatesRule
			WHERE ObjectId = @leadSchemaUId
			AND Id IN (SELECT RuleId FROM @accountRulesConfig)
			AND isActive = 1;

		OPEN activeRuleList
		FETCH NEXT
			FROM activeRuleList INTO @ruleId;

		WHILE @@FETCH_STATUS = 0
		BEGIN

			SET @execStmt = NULL;
			SET @countDetailValues = 0;
			SET @equalQueryConditions = NULL;
			SET @inQueryConditions = NULL;

			/*Match to config*/
			IF EXISTS (SELECT NULL
				FROM @accountRulesConfig config
				LEFT JOIN @parsedConfig parsed
				ON config.ColumnName = parsed.ColumnName
				AND config.SchemaName = parsed.SchemaName
				WHERE parsed.ColumnName IS NULL 
				AND config.RuleId = @ruleId)
			BEGIN 
				FETCH NEXT
				FROM activeRuleList INTO @ruleId
				CONTINUE
			END;
			ELSE
			BEGIN	
				IF EXISTS (
					SELECT NULL
						FROM @parsedConfig parsed, @accountRulesConfig config
						WHERE parsed.ColumnName =config.ColumnName
						AND parsed.SchemaName = config.SchemaName
						AND config.ParentSchemaName IS NULL
						AND parsed.ColumnValue IS NULL
						AND config.RuleId = @ruleId)
				BEGIN
					FETCH NEXT
						FROM activeRuleList INTO @ruleId
					CONTINUE;
				END;
				ELSE
				BEGIN
					DELETE FROM @preStmtValues;
					INSERT INTO @preStmtValues (ColumnName, ColumnValue, SchemaName)
					SELECT ISNULL(rulesCfg.CleanDataSchemaName, rulesCfg.SchemaName)+'.'+rulesCfg.ColumnName,
							CASE WHEN NormalizeFnPattern IS NOT NULL THEN 
								REPLACE(NormalizeFnPattern, '##VALUE##', dbo.fn_QuoteLongName(parsedCfg.ColumnValue))
							ELSE dbo.fn_QuoteLongName(parsedCfg.ColumnValue) END ColumnValue, 
							ISNULL(rulesCfg.CleanDataSchemaName, rulesCfg.SchemaName)
						FROM @accountRulesConfig rulesCfg, 
							@parsedConfig parsedCfg
						WHERE rulesCfg.ColumnName = parsedCfg.ColumnName
						AND rulesCfg.SchemaName = parsedCfg.SchemaName
						AND rulesCfg.ParentSchemaName IS NULL
						AND RuleId = @ruleId;

					SET @queryColumnName = 'Id';

					SELECT TOP(1) @schemaName = SchemaName FROM @preStmtValues;

					SELECT DISTINCT @inQueryConditions = 
						' AND ' + ColumnName + ' IN (' + STUFF((SELECT ',' + ColumnValue FROM @preStmtValues f 
						WHERE f.ColumnName = t.ColumnName AND f.ColumnName IN (
							SELECT t.ColumnName 
								FROM @preStmtValues t 
							GROUP BY ColumnName HAVING COUNT(*) > 1)
						FOR XML PATH(''), TYPE).value('(./text())[1]','nvarchar(max)'), 1,1, '') +')' FROM @preStmtValues t;

					SELECT DISTINCT @equalQueryConditions = 
						STUFF((SELECT ' AND ' 
								+ ColumnName + ' LIKE ' 
								+ ColumnValue FROM @preStmtValues f
						WHERE f.ColumnName IN (
							SELECT t.ColumnName 
								FROM @preStmtValues t 
							GROUP BY ColumnName HAVING COUNT(*) = 1) 
						FOR XML PATH(''), TYPE).value('(./text())[1]','nvarchar(max)'), 1,1, '');

					SET @execStmt = 
						N'SELECT TOP '+CAST(@offsetLimit as NVARCHAR)+' '+@queryColumnName + CHAR(10) + 
						'FROM '+ CHAR(10) +
						@schemaName + CHAR(10) +
						'WITH (NOLOCK) ' + CHAR(10) +
						'WHERE 1=1'+ CHAR(10);

					IF @equalQueryConditions IS NOT NULL
					BEGIN
						SET @execStmt = @execStmt + CHAR(10) + @equalQueryConditions;
					END;
			
					IF @inQueryConditions IS NOT NULL
					BEGIN
						SET @execStmt = @execStmt + CHAR(10) + @inQueryConditions;
					END;

					-- check for detail values
					IF EXISTS (SELECT NULL FROM @accountRulesConfig 
									WHERE RuleId = @ruleId
									AND ParentSchemaName IS NOT NULL)
					BEGIN
						IF EXISTS (
							SELECT NULL
							FROM @parsedConfig parsed, @accountRulesConfig config
								WHERE parsed.ColumnName =config.ColumnName
									AND parsed.SchemaName = config.SchemaName
									AND parsed.ParentShemaName = config.ParentSchemaName
									AND parsed.ColumnValue IS NOT NULL
									AND config.RuleId = @ruleId)
						BEGIN
							/* single detail realization */
							DELETE FROM @preStmtValues;
							INSERT INTO @preStmtValues (ColumnName, ColumnValue, SchemaName, ColumnValueTypeId)
							SELECT ISNULL(rulesCfg.CleanDataSchemaName, rulesCfg.SchemaName)+'.'+rulesCfg.ColumnName, 
								CASE WHEN NormalizeFnPattern IS NOT NULL THEN 
								REPLACE(NormalizeFnPattern, '##VALUE##', dbo.fn_QuoteLongName(parsedCfg.ColumnValue))
								ELSE dbo.fn_QuoteLongName(parsedCfg.ColumnValue) END ColumnValue, 
								ISNULL(rulesCfg.CleanDataSchemaName, rulesCfg.SchemaName),
								ColumnValueTypeId
								FROM @accountRulesConfig rulesCfg, 
									@parsedConfig parsedCfg
								WHERE rulesCfg.ColumnName = parsedCfg.ColumnName
								AND rulesCfg.ParentSchemaName = parsedCfg.ParentShemaName
								AND rulesCfg.SchemaName = parsedCfg.SchemaName
								AND RuleId = @ruleId;

							-- getting info from info schema to slow
							SET @queryColumnName = 'AccountId';
						
							IF EXISTS (
								SELECT NULL 
									FROM @phoneCommunicationTypeTable 
									WHERE Id in (SELECT ColumnValueTypeId FROM @preStmtValues f))
							BEGIN 
								INSERT INTO @preStmtValues (ColumnName, ColumnValue, SchemaName)
								SELECT @communicationTypeIdColumn, 
								'''' + CAST(Id AS NVARCHAR(50)) + '''', 
								(SELECT TOP(1) SchemaName FROM @preStmtValues)
								FROM @phoneCommunicationTypeTable;
							END;
							ELSE 
							BEGIN
								INSERT INTO @preStmtValues (ColumnName, ColumnValue, SchemaName)
								SELECT @communicationTypeIdColumn, 
								'''' + ColumnValueTypeId + '''',
								SchemaName FROM @preStmtValues
								WHERE ColumnValueTypeId IS NOT NULL;
							END;

							SELECT TOP(1) @schemaName = SchemaName FROM @preStmtValues;

							SELECT DISTINCT @inQueryConditions = 
								' AND ' + ColumnName + ' IN (' + STUFF((SELECT ',' + ColumnValue FROM @preStmtValues f 
								WHERE f.ColumnName = t.ColumnName AND f.ColumnName IN (
									SELECT t.ColumnName 
										FROM @preStmtValues t 
									GROUP BY ColumnName HAVING COUNT(*) > 1)
								FOR XML PATH(''), TYPE).value('(./text())[1]','nvarchar(max)'), 1,1, '') +')' FROM @preStmtValues t;

							SELECT DISTINCT @equalQueryConditions = 
								STUFF((SELECT ' AND ' 
										+ ColumnName + ' LIKE ' 
										+ ColumnValue FROM @preStmtValues f
								WHERE f.ColumnName IN (
									SELECT t.ColumnName 
										FROM @preStmtValues t 
									GROUP BY ColumnName HAVING COUNT(*) = 1) 
								FOR XML PATH(''), TYPE).value('(./text())[1]','nvarchar(max)'), 1,1, '');

							SET @detailsSelectQuery = N'SELECT TOP '+ CAST(@offsetLimit as NVARCHAR) +
								' ' + @queryColumnName + CHAR(10) + 
								'FROM ' + CHAR(10) + @schemaName + CHAR(10) +
								'WITH (NOLOCK) ' + CHAR(10) +
								'WHERE 1=1 ';

							IF @execStmt IS NOT NULL
							BEGIN
								SET @detailsSelectQuery = 
								@detailsSelectQuery + CHAR(10) + 'AND' + CHAR(10) + @queryColumnName + CHAR(10) + 
								' IN ('	+ @execStmt + ')';
							END;

							IF @equalQueryConditions IS NOT NULL
							BEGIN
								SET @detailsSelectQuery = @detailsSelectQuery + CHAR(10) + @equalQueryConditions;
							END;

							IF @inQueryConditions IS NOT NULL
							BEGIN
								SET @detailsSelectQuery = @detailsSelectQuery + CHAR(10) + @inQueryConditions;
							END;

							IF @detailsSelectQuery IS NOT NULL
							BEGIN
								INSERT INTO @resultIdsTable
								EXEC sp_executesql @detailsSelectQuery;
							END;
							
						END;
					END;
					ELSE
					BEGIN
						INSERT INTO @resultIdsTable
						EXEC sp_executesql @execStmt;
					END;
				END;
			END;

		FETCH NEXT
			FROM activeRuleList INTO @ruleId;
		END;
		CLOSE activeRuleList;
		DEALLOCATE activeRuleList;

		DELETE
			FROM @resultIdsTable
			WHERE Id = @primaryColumnValue;

		SELECT DISTINCT TOP (@offsetLimit) Id 
			FROM @resultIdsTable;

	END;
END;