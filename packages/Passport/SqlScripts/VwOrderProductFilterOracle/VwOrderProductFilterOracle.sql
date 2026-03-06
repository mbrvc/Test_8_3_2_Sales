CREATE OR REPLACE VIEW "VwOrderProductFilter"
(
	"Id",
	"ProductId",
	"TypeId"
)
AS
SELECT "tspkg_Utilities"."fn_CreateGuid"() AS "Id", "op"."Id" AS "ProductId", "spt"."Id" AS "TypeId"
FROM "OrderProduct" "op", "SupplyPaymentType" "spt"
WHERE "op"."Quantity" > (
	SELECT nvl(sum("spp"."Quantity"), 0)
	FROM "SupplyPaymentProduct" "spp","SupplyPaymentElement" "spe" 
	WHERE "spe"."Id" = "spp"."SupplyPaymentElementId"
		AND "spp"."ProductId" = "op"."Id"
		AND "spe"."TypeId" = "spt"."Id")
/
exit;