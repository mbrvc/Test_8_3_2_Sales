/*
** DBMS   : Oracle 10g 
** Type   : View
** Name   : VwSupplyPaymentProduct
*/
CREATE OR REPLACE VIEW "VwSupplyPaymentProduct"
AS
SELECT "op"."Id",
    "op"."CreatedOn",
    "op"."CreatedById",
    "op"."ModifiedOn",
    "op"."ModifiedById",
    0 "ProcessListeners",
    "cross_spe"."SpeId" "SupplyPaymentElementId",
    "spp"."Id" "SupplyPaymentProductId",
    "op"."Id" "OrderProductId",
    "spp"."Quantity" "UsedQuantity",
    "spp"."Amount" "UsedAmount",
    "op"."Quantity" - (SELECT NVL(SUM("all_spp"."Quantity"), 0)
                    FROM "SupplyPaymentProduct" "all_spp"
                    INNER JOIN "SupplyPaymentElement" "all_spe" ON "all_spp"."SupplyPaymentElementId" = "all_spe"."Id"
                    WHERE "all_spp"."ProductId" = "op"."Id"
                      AND "all_spe"."TypeId" = "spe"."TypeId"
                      AND "all_spe"."Id" <> "cross_spe"."SpeId") "MaxQuantity",
    (CASE WHEN (("op"."Quantity" - (SELECT NVL(SUM("all_spp"."Quantity"), 0)
                                FROM "SupplyPaymentProduct" "all_spp"
                                INNER JOIN "SupplyPaymentElement" "all_spe" ON "all_spp"."SupplyPaymentElementId" = "all_spe"."Id"
                                WHERE "all_spp"."ProductId" = "op"."Id"
                                    AND "all_spe"."TypeId" = "spe"."TypeId"
                                    AND "all_spe"."Id" <> "cross_spe"."SpeId") - NVL("spp"."Quantity", 0)) = 0)
        THEN 1
        ELSE 0
    END) "IsDistributed",
    "op"."Price",
    "op"."DiscountPercent",
    "op"."DiscountAmount" * "spp"."Quantity" /
		(
			SELECT NVL(SUM("all_spp"."Quantity"), 0)
			FROM "SupplyPaymentProduct" "all_spp"
			INNER JOIN "SupplyPaymentElement" "all_spe" ON "all_spp"."SupplyPaymentElementId" = "all_spe"."Id"
			WHERE "all_spp"."ProductId" = "op"."Id"
				AND "all_spe"."TypeId" = "spe"."TypeId"
				AND "all_spe"."Id" <> "cross_spe"."SpeId"
		) AS "DiscountAmount"
FROM "OrderProduct" "op"
INNER JOIN (SELECT DISTINCT "op"."Id" "OrderProductId", "spe"."Id" "SpeId"
            FROM "OrderProduct" "op"
            CROSS JOIN "SupplyPaymentElement" "spe"
            WHERE "op"."OrderId" = "spe"."OrderId") "cross_spe"
    ON "cross_spe"."OrderProductId" = "op"."Id"
INNER JOIN "SupplyPaymentElement" "spe" ON "cross_spe"."SpeId" = "spe"."Id"
LEFT JOIN "SupplyPaymentProduct" "spp" ON "cross_spe"."SpeId" = "spp"."SupplyPaymentElementId" AND "spp"."ProductId" = "op"."Id"
/
exit;