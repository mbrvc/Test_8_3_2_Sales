MERGE SysProfileData dest 
USING (
  SELECT Keys.[New_Key], spd.[Key], spd.ContactId, spd.SysCultureId, spd.ObjectData
  FROM SysProfileData spd
  CROSS JOIN (
    SELECT 'OpportunityPageV2OpportunityHistoryActivityDetail' AS [New_Key] 
    UNION ALL 
      SELECT 'OpportunityPageV2ContactHistoryActivityDetail' 
    UNION ALL 
    SELECT 'OpportunityPageV2AccountHistoryActivityDetail'
  ) AS Keys
  WHERE spd.[Key] = 'OpportunityPageV2ActivityDetailV2'
) AS src
ON (dest.ContactId = src.ContactId OR (dest.ContactId IS NULL AND src.ContactId IS NULL)) 
  AND (dest.SysCultureId = src.SysCultureId OR (dest.SysCultureId IS NULL AND src.SysCultureId IS NULL))
  AND dest.[Key] = src.New_Key
WHEN MATCHED THEN
  UPDATE SET ObjectData = src.ObjectData
WHEN NOT MATCHED THEN
  INSERT ([Key], ContactId, ObjectData, SysCultureId) VALUES (src.[New_Key], src.ContactId, src.ObjectData, src.SysCultureId);
