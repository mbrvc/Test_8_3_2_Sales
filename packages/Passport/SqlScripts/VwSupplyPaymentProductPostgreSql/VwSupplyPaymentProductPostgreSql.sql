DROP VIEW IF EXISTS "VwSupplyPaymentProduct";

CREATE VIEW "VwSupplyPaymentProduct"
AS
	WITH "dist" AS
	(
		SELECT
			"op"."OrderId",
			"op"."Id" AS "OrderProductId",
			"spe"."Id" AS "SupplyPaymentElementId",
			"spe"."TypeId" AS "speTypeId",
			"spp"."Quantity" AS "sppQuantity"
		FROM "public"."OrderProduct" "op"
		INNER JOIN "public"."SupplyPaymentElement" "spe" ON "spe"."OrderId" = "op"."OrderId"
		INNER JOIN "public"."SupplyPaymentProduct" "spp" ON
				"spp"."SupplyPaymentElementId" = "spe"."Id"
			AND "spp"."ProductId" = "op"."Id"
	),
	"speDist" AS
	(
		SELECT
			   "spe"."OrderId" AS "OrderId",
			   "dist"."OrderProductId" AS "OrderProductId",
			   "spe"."Id" AS "SupplyPaymentElementId",
			   "spe"."TypeId" AS "SupplyPaymentElementTypeId",
			   COALESCE(SUM("sppQuantity"), 0) AS "distQuantity"
		FROM "public"."SupplyPaymentElement" "spe"
		LEFT JOIN "dist" ON
				"dist"."OrderId" = "spe"."OrderId"
			AND "dist"."speTypeId" = "spe"."TypeId"
			AND "dist"."SupplyPaymentElementId" <> "spe"."Id"
		GROUP BY "spe"."OrderId", "dist"."OrderProductId", "spe"."Id", "spe"."TypeId"
	)
	SELECT
		"op"."Id" AS "Id",
		"op"."CreatedOn" AS "CreatedOn",
		"op"."CreatedById" AS "CreatedById",
		"op"."ModifiedOn" AS "ModifiedOn",
		"op"."ModifiedById" AS "ModifiedById",
		0 AS "ProcessListeners",
		"spe"."Id" AS "SupplyPaymentElementId",
		"spp"."Id" AS "SupplyPaymentProductId",
		"op"."Id" AS "OrderProductId",
		"spp"."Quantity" AS "UsedQuantity",
		"spp"."Amount" AS "UsedAmount",
		(CASE
			WHEN "op"."Quantity" - COALESCE("speDist"."distQuantity", 0) < 0 THEN "op"."Quantity"
			ELSE "op"."Quantity" - COALESCE("speDist"."distQuantity", 0)
		END) AS "MaxQuantity",
		(CASE
			WHEN "op"."Quantity" - COALESCE("speDist"."distQuantity", 0) > COALESCE("spp"."Quantity", 0) THEN 0
			ELSE 1
		END) AS "IsDistributed",
		"op"."Price" AS "Price",
		"op"."DiscountPercent" AS "DiscountPercent",
	    "op"."DiscountAmount" * "spp"."Quantity" /
		    (CASE
			     WHEN "op"."Quantity" - COALESCE("speDist"."distQuantity", 0) < 0 THEN "op"."Quantity"
			     ELSE "op"."Quantity" - COALESCE("speDist"."distQuantity", 0)
			    END) AS "DiscountAmount"
	FROM "OrderProduct" "op"
	INNER JOIN "SupplyPaymentElement" "spe" ON "op"."OrderId" = "spe"."OrderId"
	LEFT JOIN "speDist" ON
			"speDist"."SupplyPaymentElementId" = "spe"."Id"
		AND "spe"."TypeId" = "speDist"."SupplyPaymentElementTypeId"
		AND "speDist"."OrderProductId" = "op"."Id"
	LEFT JOIN "SupplyPaymentProduct" "spp" ON
			"spp"."ProductId" = "op"."Id"
		AND "spp"."SupplyPaymentElementId" = "spe"."Id";