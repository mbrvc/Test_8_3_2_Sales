/*
** DBMS   : MSSQL 2008
** Type   : View
** Name   : VwSupplyPaymentProduct
*/
IF (OBJECT_ID('VwSupplyPaymentProduct', 'V ')) IS NOT NULL BEGIN
	DROP VIEW VwSupplyPaymentProduct;
END 
GO
CREATE VIEW VwSupplyPaymentProduct
AS
	WITH [dist]([OrderId], [OrderProductId], [SupplyPaymentElementId], [speTypeId], [sppQuantity])
	AS
	(
		SELECT 
			[op].[OrderId], [op].[Id], [spe].[Id], [spe].[TypeId], [spp].[Quantity]
		FROM [dbo].[OrderProduct] [op]
		INNER JOIN [dbo].[SupplyPaymentElement] [spe] ON [spe].[OrderId] = [op].[OrderId]
		INNER JOIN [dbo].[SupplyPaymentProduct] [spp] ON 
				[spp].[SupplyPaymentElementId] = [spe].[Id] 
			AND [spp].[ProductId] = [op].[Id]
	),
	[speDist]([OrderId], [OrderProductId], [SupplyPaymentElementId], [SupplyPaymentElementTypeId] ,[distQuantity])
	AS
	(
		SELECT [spe].[OrderId], [dist].[OrderProductId], [spe].[Id], [spe].[TypeId], ISNULL(SUM([sppQuantity]), 0)
		FROM [dbo].[SupplyPaymentElement] [spe]
		LEFT JOIN [dist] [dist] ON 
				[dist].[OrderId] = [spe].[OrderId] 
			AND [dist].[speTypeId] = [spe].[TypeId] 
			AND [dist].[SupplyPaymentElementId] <> [spe].[Id]
		GROUP BY [spe].[OrderId], [dist].[OrderProductId], [spe].[Id], [spe].[TypeId]
	)
	SELECT 	
		[Id] = [op].[Id],
		[CreatedOn] = [op].[CreatedOn],
		[CreatedById] = [op].[CreatedById],
		[ModifiedOn] = [op].[ModifiedOn],
		[ModifiedById] = [op].[ModifiedById],
		[ProcessListeners] = 0,
		[SupplyPaymentElementId] = [spe].[Id],
		[SupplyPaymentProductId] = [spp].[Id],
		[OrderProductId] = [op].[Id],
		[UsedQuantity] = [spp].[Quantity],
		[UsedAmount] = [spp].[Amount],
		[MaxQuantity] = CASE
			WHEN [op].[Quantity] - ISNULL([speDist].[distQuantity], 0) < 0 THEN [op].[Quantity]
			ELSE [op].[Quantity] - ISNULL([speDist].[distQuantity], 0)
		END,
		[IsDistributed] = CASE
			WHEN [op].[Quantity] - ISNULL([speDist].[distQuantity], 0) > ISNULL([spp].[Quantity], 0) THEN 0
			ELSE 1
		END,
		[Price] = [op].[Price],
		[DiscountPercent] = [op].[DiscountPercent],
		[DiscountAmount] = [op].[DiscountAmount] * [spp].[Quantity] / 
			(CASE
				WHEN [op].[Quantity] - ISNULL([speDist].[distQuantity], 0) < 0 THEN [op].[Quantity]
				ELSE [op].[Quantity] - ISNULL([speDist].[distQuantity], 0)
			END)
	FROM [OrderProduct] [op]
	INNER JOIN [SupplyPaymentElement] [spe] ON [op].[OrderId] = [spe].[OrderId]
	LEFT JOIN [speDist] ON 
			[speDist].[SupplyPaymentElementId] = [spe].[Id] 
		AND [spe].[TypeId] = [speDist].[SupplyPaymentElementTypeId] 
		AND [speDist].[OrderProductId] = [op].[Id]
	LEFT JOIN [SupplyPaymentProduct] [spp] ON 
			[spp].[ProductId] = [op].[Id] 
		AND [spp].[SupplyPaymentElementId] = [spe].[Id]
GO
