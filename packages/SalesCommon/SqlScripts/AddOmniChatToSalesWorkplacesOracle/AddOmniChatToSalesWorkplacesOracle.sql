DECLARE
	object_exists INT;
BEGIN
	SELECT COUNT(*)
	INTO object_exists
	FROM user_procedures
	WHERE object_type = 'PROCEDURE'
	AND object_name = 'tsp_AddChatInWorkplace';
	IF object_exists = 1 THEN
		"tsp_AddChatInWorkplace" ('Sales', 17);
	END IF;
END;
/