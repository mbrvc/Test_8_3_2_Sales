/*
** Project: BPMonline
** DBMS : Oracle
** Type : View
** Name : VwProductInLeadType
*/
CREATE OR REPLACE VIEW "VwProductInLeadType"
AS
	SELECT "ProductInLeadType"."Id"
		,"ProductInLeadType"."CreatedOn"
		,"ProductInLeadType"."CreatedById"
		,"ProductInLeadType"."ModifiedOn"
		,"ProductInLeadType"."ModifiedById"
		,"ProductInLeadType"."ProcessListeners"
		,"ProductInLeadType"."ProductId"
		,"ProductInLeadType"."LeadTypeId"
		,"ProductInLeadType"."ProductFolderId"
			,CASE 
				WHEN "ProductInLeadType"."ProductId" IS NOT NULL THEN "Product"."Name"
				WHEN "ProductInLeadType"."ProductFolderId" IS NOT NULL THEN "ProductFolder"."Name"
				ELSE ''
			END "Name"
			,CASE 
				WHEN "ProductInLeadType"."ProductId" IS NOT NULL THEN '{121D5BE0-C966-4609-A921-224DC988F35B}'--#######
				WHEN "ProductInLeadType"."ProductFolderId" IS NOT NULL THEN '{459925E3-3792-413F-9487-4013B7DC0A4D}' -- ###### #########
				ELSE NULL
			END "ProductTypeInLeadTypeId"
	FROM "ProductInLeadType"
	LEFT JOIN "Product" ON "Product"."Id" = "ProductInLeadType"."ProductId"
	LEFT JOIN "ProductFolder" ON "ProductFolder"."Id" = "ProductInLeadType"."ProductFolderId"
/