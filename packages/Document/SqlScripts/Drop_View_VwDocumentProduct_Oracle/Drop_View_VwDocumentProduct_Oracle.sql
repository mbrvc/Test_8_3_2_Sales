DECLARE
	existsObject number;
BEGIN
	SELECT COUNT(1) INTO existsObject  FROM user_views WHERE view_name = 'VwDocumentProduct';
	IF existsObject > 0 THEN
		EXECUTE IMMEDIATE 'DROP VIEW "VwDocumentProduct"';
	END IF;
END;
/

DECLARE
	existsObject number;
BEGIN
	SELECT COUNT(1) INTO existsObject  FROM user_views WHERE view_name = 'VwCompleteRemindingEntities_InvoiceParent';
	IF existsObject > 0 THEN
		EXECUTE IMMEDIATE 'DROP VIEW "VwCompleteRemindingEntities_InvoiceParent"';
	END IF;
END;
/
