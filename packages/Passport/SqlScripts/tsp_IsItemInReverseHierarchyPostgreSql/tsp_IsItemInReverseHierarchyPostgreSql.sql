CREATE OR REPLACE FUNCTION "tsp_IsItemInReverseHierarchy"(
	currentElementId      UUID,
	checkElementId        UUID,
	tableName             varchar(256),
	prevElementColumnName varchar(256))
	RETURNS BOOLEAN
LANGUAGE PLPGSQL
AS $$
DECLARE
	query_Text TEXT;
	is_Circle  BOOLEAN;
BEGIN
	query_Text := '
	WITH RECURSIVE PreviousElementHierarchy AS (
		SELECT
			spe."Id",
			spe."' || prevElementColumnName || '"
		FROM "' || tableName || '" spe
		WHERE spe."Id" = $1
		UNION
		SELECT
			spe."Id",
			spe."' || prevElementColumnName || '"
		FROM "' || tableName || '" spe
		INNER JOIN PreviousElementHierarchy prev
			ON spe."' || prevElementColumnName || '" = prev."Id"
	)
	SELECT CASE WHEN COUNT("Id") > 0 THEN 1 ELSE 0 END
	FROM PreviousElementHierarchy
	WHERE "Id" = $2;';
	EXECUTE query_Text
	INTO is_Circle
	USING
		"tsp_IsItemInReverseHierarchy".currentElementId,
		"tsp_IsItemInReverseHierarchy".checkElementId;
	RETURN is_Circle;
END;
$$;