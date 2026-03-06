CREATE OR REPLACE VIEW "VwInvoiceProduct" AS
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
	CASE WHEN "Product"."Name" IS NULL
		THEN "InvoiceProduct"."CustomProduct"
		ELSE "Product"."Name"
	END "Name"
FROM "InvoiceProduct"
LEFT JOIN "Product" ON "Product"."Id" = "InvoiceProduct"."ProductId"
/
CREATE OR REPLACE TRIGGER "TRVwInvoiceProductID"
  INSTEAD OF DELETE
ON "VwInvoiceProduct"
BEGIN
  DELETE FROM "InvoiceProduct"
  WHERE "InvoiceProduct"."Id" = :OLD."Id";
END;
/
CREATE OR REPLACE TRIGGER "TRVwInvoiceProductInsert"
  INSTEAD OF INSERT
ON "VwInvoiceProduct"
BEGIN
  INSERT INTO "InvoiceProduct"(
	"Id"
	,"CreatedOn"
	,"CreatedById"
	,"ModifiedOn"
	,"ModifiedById"
	,"Name"
	,"Notes"
	,"ProductId"
	,"CustomProduct"
	,"DeliveryDate"
	,"Quantity"
	,"UnitId"
	,"PrimaryPrice"
	,"Price"
	,"PrimaryAmount"
	,"Amount"
	,"PrimaryDiscountAmount"
	,"DiscountAmount"
	,"DiscountPercent"
	,"TaxId"
	,"PrimaryTaxAmount"
	,"TaxAmount"
	,"PrimaryTotalAmount"
	,"TotalAmount"
	,"InvoiceId"
	,"DiscountTax"
	,"ProcessListeners"
	,"BaseQuantity")
  VALUES ( :NEW."Id"
	,:NEW."CreatedOn"
	,:NEW."CreatedById"
	,:NEW."ModifiedOn"
	,:NEW."ModifiedById"
	,:NEW."Name"
	,:NEW."Notes"
	,:NEW."ProductId"
	,:NEW."CustomProduct"
	,:NEW."DeliveryDate"
	,:NEW."Quantity"
	,:NEW."UnitId"
	,:NEW."PrimaryPrice"
	,:NEW."Price"
	,:NEW."PrimaryAmount"
	,:NEW."Amount"
	,:NEW."PrimaryDiscountAmount"
	,:NEW."DiscountAmount"
	,:NEW."DiscountPercent"
	,:NEW."TaxId"
	,:NEW."PrimaryTaxAmount"
	,:NEW."TaxAmount"
	,:NEW."PrimaryTotalAmount"
	,:NEW."TotalAmount"
	,:NEW."InvoiceId"
	,:NEW."DiscountTax"
	,:NEW."ProcessListeners"
	,:NEW."BaseQuantity");
END;
/
CREATE OR REPLACE TRIGGER "TRVwInvoiceProductUpdate"
  INSTEAD OF UPDATE
ON "VwInvoiceProduct"
BEGIN
  UPDATE "InvoiceProduct"
  SET "InvoiceProduct"."CreatedOn" = :NEW."CreatedOn"
	,"InvoiceProduct"."CreatedById" = :NEW."CreatedById"
	,"InvoiceProduct"."ModifiedOn" = :NEW."ModifiedOn"
	,"InvoiceProduct"."ModifiedById" = :NEW."ModifiedById"
	,"InvoiceProduct"."Name" = :NEW."Name"
	,"InvoiceProduct"."Notes" = :NEW."Notes"
	,"InvoiceProduct"."ProductId" = :NEW."ProductId"
	,"InvoiceProduct"."CustomProduct" = :NEW."CustomProduct"
	,"InvoiceProduct"."DeliveryDate" = :NEW."DeliveryDate"
	,"InvoiceProduct"."Quantity" = :NEW."Quantity"
	,"InvoiceProduct"."UnitId" = :NEW."UnitId"
	,"InvoiceProduct"."PrimaryPrice" = :NEW."PrimaryPrice"
	,"InvoiceProduct"."Price" = :NEW."Price"
	,"InvoiceProduct"."PrimaryAmount" = :NEW."PrimaryAmount"
	,"InvoiceProduct"."Amount" = :NEW."Amount"
	,"InvoiceProduct"."PrimaryDiscountAmount" = :NEW."PrimaryDiscountAmount"
	,"InvoiceProduct"."DiscountAmount" = :NEW."DiscountAmount"
	,"InvoiceProduct"."DiscountPercent" = :NEW."DiscountPercent"
	,"InvoiceProduct"."TaxId" = :NEW."TaxId"
	,"InvoiceProduct"."PrimaryTaxAmount" = :NEW."PrimaryTaxAmount"
	,"InvoiceProduct"."TaxAmount" = :NEW."TaxAmount"
	,"InvoiceProduct"."PrimaryTotalAmount" = :NEW."PrimaryTotalAmount"
	,"InvoiceProduct"."TotalAmount" = :NEW."TotalAmount"
	,"InvoiceProduct"."InvoiceId" = :NEW."InvoiceId"
	,"InvoiceProduct"."DiscountTax" = :NEW."DiscountTax"
	,"InvoiceProduct"."ProcessListeners" = :NEW."ProcessListeners"
	,"InvoiceProduct"."BaseQuantity" = :NEW."BaseQuantity"
  WHERE "Id"=:New."Id";
END;
/
