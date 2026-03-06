/*
** DBMS   : Oracle
** Type   : Package
** Name   : tspkg_Passport
*/
CREATE OR REPLACE PACKAGE "tspkg_Passport"
AS
	SUBTYPE UNIQUEIDENTIFIER IS VARCHAR2(45);
	SUBTYPE SQL_STRING IS VARCHAR2(4000);
	PROCEDURE  "tsp_IsItemInReverseHierarchy" (currentElementId UNIQUEIDENTIFIER, checkElementId UNIQUEIDENTIFIER, tableName VARCHAR2, prevElementColumnName VARCHAR2, isCircleFound OUT BINARY_INTEGER);

END "tspkg_Passport";
/

CREATE OR REPLACE PACKAGE BODY "tspkg_Passport"
AS
	PROCEDURE "tsp_IsItemInReverseHierarchy" (currentElementId UNIQUEIDENTIFIER, checkElementId UNIQUEIDENTIFIER, tableName VARCHAR2, prevElementColumnName VARCHAR2, isCircleFound OUT BINARY_INTEGER)
	AS 
	Query_Text SQL_STRING;
	BEGIN
		Query_Text:= '
		SELECT CASE WHEN COUNT(PreviousElementHierarchy."Id") > 0 THEN 1 ELSE 0 END 
		FROM (
			SELECT spe."Id"
			FROM "' || tableName || '" spe
			CONNECT BY NOCYCLE PRIOR spe."Id" = spe."' || prevElementColumnName || '"
			START WITH spe."Id" = :currentElementId
		) PreviousElementHierarchy
		WHERE PreviousElementHierarchy."Id" = :checkElementId';
	EXECUTE IMMEDIATE Query_Text INTO isCircleFound USING IN currentElementId, IN checkElementId;
	END;
END "tspkg_Passport";
/
