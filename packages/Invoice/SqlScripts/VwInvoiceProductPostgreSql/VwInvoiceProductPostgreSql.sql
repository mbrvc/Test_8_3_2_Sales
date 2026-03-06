/*
** Project: BPMonline
** DBMS   : PostgreSql
** Type   : View
** Name   : VwInvoiceProduct
*/
DROP TRIGGER IF EXISTS "ITR_VwInvoiceProduct_I"
ON "public"."VwInvoiceProduct";
DROP TRIGGER IF EXISTS "ITR_VwInvoiceProduct_U"
ON "public"."VwInvoiceProduct";
DROP TRIGGER IF EXISTS "ITR_VwInvoiceProduct_D"
ON "public"."VwInvoiceProduct";
DROP FUNCTION IF EXISTS "public"."ITR_VwInvoiceProduct_I_Func";
DROP FUNCTION IF EXISTS "public"."ITR_VwInvoiceProduct_U_Func";
DROP FUNCTION IF EXISTS "public"."ITR_VwInvoiceProduct_D_Func";
DROP VIEW IF EXISTS "public"."VwInvoiceProduct";

CREATE VIEW "VwInvoiceProduct" AS
	SELECT "InvoiceProduct"."Id",
	       "InvoiceProduct"."CreatedOn",
	       "InvoiceProduct"."CreatedById",
	       "InvoiceProduct"."ModifiedOn",
	       "InvoiceProduct"."ModifiedById",
	       "InvoiceProduct"."Notes",
	       "InvoiceProduct"."ProductId",
	       "InvoiceProduct"."CustomProduct",
	       "InvoiceProduct"."DeliveryDate",
	       "InvoiceProduct"."Quantity",
	       "InvoiceProduct"."UnitId",
	       "InvoiceProduct"."PrimaryPrice",
	       "InvoiceProduct"."Price",
	       "InvoiceProduct"."PrimaryAmount",
	       "InvoiceProduct"."Amount",
	       "InvoiceProduct"."PrimaryDiscountAmount",
	       "InvoiceProduct"."DiscountAmount",
	       "InvoiceProduct"."DiscountPercent",
	       "InvoiceProduct"."TaxId",
	       "InvoiceProduct"."PrimaryTaxAmount",
	       "InvoiceProduct"."TaxAmount",
	       "InvoiceProduct"."PrimaryTotalAmount",
	       "InvoiceProduct"."TotalAmount",
	       "InvoiceProduct"."DiscountTax",
	       "InvoiceProduct"."InvoiceId",
	       "InvoiceProduct"."ProcessListeners",
	       "InvoiceProduct"."BaseQuantity",
	       CASE
		       WHEN "Product"."Name" IS NULL
			         THEN "InvoiceProduct"."CustomProduct"
		       ELSE "Product"."Name"
		       END "Name"
	FROM "InvoiceProduct"
		     LEFT JOIN "Product" ON "Product"."Id" = "InvoiceProduct"."ProductId";

CREATE FUNCTION "public"."ITR_VwInvoiceProduct_D_Func"()
	RETURNS TRIGGER AS $$
BEGIN
	DELETE FROM "public"."InvoiceProduct" WHERE "InvoiceProduct"."Id" = OLD."Id";
	RETURN OLD;
END;
$$
LANGUAGE plpgsql;

CREATE TRIGGER "ITR_VwInvoiceProduct_D"
	INSTEAD OF DELETE
	ON "public"."VwInvoiceProduct"
	FOR EACH ROW EXECUTE PROCEDURE "public"."ITR_VwInvoiceProduct_D_Func"();

CREATE FUNCTION "public"."ITR_VwInvoiceProduct_I_Func"()
	RETURNS TRIGGER AS $$
BEGIN
	INSERT INTO "public"."InvoiceProduct" ("Id",
	                                       "CreatedOn",
	                                       "CreatedById",
	                                       "ModifiedOn",
	                                       "ModifiedById",
	                                       "Name",
	                                       "Notes",
	                                       "ProductId",
	                                       "CustomProduct",
	                                       "DeliveryDate",
	                                       "Quantity",
	                                       "UnitId",
	                                       "PrimaryPrice",
	                                       "Price",
	                                       "PrimaryAmount",
	                                       "Amount",
	                                       "PrimaryDiscountAmount",
	                                       "DiscountAmount",
	                                       "DiscountPercent",
	                                       "TaxId",
	                                       "PrimaryTaxAmount",
	                                       "TaxAmount",
	                                       "PrimaryTotalAmount",
	                                       "TotalAmount",
	                                       "InvoiceId",
	                                       "DiscountTax",
	                                       "ProcessListeners",
	                                       "BaseQuantity")
	SELECT NEW."Id",
	       NEW."CreatedOn",
	       NEW."CreatedById",
	       NEW."ModifiedOn",
	       NEW."ModifiedById",
	       NEW."Name",
	       NEW."Notes",
	       NEW."ProductId",
	       NEW."CustomProduct",
	       NEW."DeliveryDate",
	       NEW."Quantity",
	       NEW."UnitId",
	       NEW."PrimaryPrice",
	       NEW."Price",
	       NEW."PrimaryAmount",
	       NEW."Amount",
	       NEW."PrimaryDiscountAmount",
	       NEW."DiscountAmount",
	       NEW."DiscountPercent",
	       NEW."TaxId",
	       NEW."PrimaryTaxAmount",
	       NEW."TaxAmount",
	       NEW."PrimaryTotalAmount",
	       NEW."TotalAmount",
	       NEW."InvoiceId",
	       NEW."DiscountTax",
	       NEW."ProcessListeners",
	       NEW."BaseQuantity";
	RETURN NEW;
END;
$$
LANGUAGE plpgsql;

CREATE TRIGGER "ITR_VwInvoiceProduct_I"
	INSTEAD OF INSERT
	ON "public"."VwInvoiceProduct"
	FOR EACH ROW EXECUTE PROCEDURE "public"."ITR_VwInvoiceProduct_I_Func"();

CREATE FUNCTION "public"."ITR_VwInvoiceProduct_U_Func"()
	RETURNS TRIGGER AS $$
BEGIN
	UPDATE "public"."InvoiceProduct"
	SET "CreatedOn"             = NEW."CreatedOn",
	    "CreatedById"           = NEW."CreatedById",
	    "ModifiedOn"            = NEW."ModifiedOn",
	    "ModifiedById"          = NEW."ModifiedById",
	    "Name"                  = NEW."Name",
	    "Notes"                 = NEW."Notes",
	    "ProductId"             = NEW."ProductId",
	    "CustomProduct"         = NEW."CustomProduct",
	    "DeliveryDate"          = NEW."DeliveryDate",
	    "Quantity"              = NEW."Quantity",
	    "UnitId"                = NEW."UnitId",
	    "PrimaryPrice"          = NEW."PrimaryPrice",
	    "Price"                 = NEW."Price",
	    "PrimaryAmount"         = NEW."PrimaryAmount",
	    "Amount"                = NEW."Amount",
	    "PrimaryDiscountAmount" = NEW."PrimaryDiscountAmount",
	    "DiscountAmount"        = NEW."DiscountAmount",
	    "DiscountPercent"       = NEW."DiscountPercent",
	    "TaxId"                 = NEW."TaxId",
	    "PrimaryTaxAmount"      = NEW."PrimaryTaxAmount",
	    "TaxAmount"             = NEW."TaxAmount",
	    "PrimaryTotalAmount"    = NEW."PrimaryTotalAmount",
	    "TotalAmount"           = NEW."TotalAmount",
	    "InvoiceId"             = NEW."InvoiceId",
	    "DiscountTax"           = NEW."DiscountTax",
	    "ProcessListeners"      = NEW."ProcessListeners",
	    "BaseQuantity"          = NEW."BaseQuantity"
	WHERE "Id" = NEW."Id";
	RETURN NEW;
END;
$$
LANGUAGE plpgsql;

CREATE TRIGGER "ITR_VwInvoiceProduct_U"
	INSTEAD OF UPDATE
	ON "public"."VwInvoiceProduct"
	FOR EACH ROW EXECUTE PROCEDURE "public"."ITR_VwInvoiceProduct_U_Func"();