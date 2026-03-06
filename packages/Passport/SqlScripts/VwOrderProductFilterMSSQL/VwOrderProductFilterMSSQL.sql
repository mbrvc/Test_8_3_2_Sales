IF EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[VwOrderProductFilter]'))
	DROP VIEW [dbo].[VwOrderProductFilter]
GO
CREATE VIEW [dbo].[VwOrderProductFilter]
as
select newid() Id, op.Id ProductId, spt.Id TypeId
from OrderProduct op
	cross join SupplyPaymentType spt
where op.Quantity > (
	select IsNull(sum(spp.Quantity), 0)
	from SupplyPaymentProduct spp
		join SupplyPaymentElement spe on spe.Id = spp.SupplyPaymentElementId
	where spp.ProductId = op.Id
		and spe.TypeId = spt.Id)
GO