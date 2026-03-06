
IF EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[VwInvoiceProduct]'))
DROP VIEW [dbo].[VwInvoiceProduct]
GO
CREATE VIEW [dbo].[VwInvoiceProduct]
AS
SELECT [InvoiceProduct].[Id],
	[InvoiceProduct].[CreatedOn],
	[InvoiceProduct].[CreatedById],
	[InvoiceProduct].[ModifiedOn],
	[InvoiceProduct].[ModifiedById],
	[InvoiceProduct].[Notes],
	[InvoiceProduct].[ProductId],
	[InvoiceProduct].[CustomProduct],
	[InvoiceProduct].[DeliveryDate],
	[InvoiceProduct].[Quantity],
	[InvoiceProduct].[UnitId],
	[InvoiceProduct].[PrimaryPrice],
	[InvoiceProduct].[Price],
	[InvoiceProduct].[PrimaryAmount],
	[InvoiceProduct].[Amount],
	[InvoiceProduct].[PrimaryDiscountAmount],
	[InvoiceProduct].[DiscountAmount],
	[InvoiceProduct].[DiscountPercent],
	[InvoiceProduct].[TaxId],
	[InvoiceProduct].[PrimaryTaxAmount],
	[InvoiceProduct].[TaxAmount],
	[InvoiceProduct].[PrimaryTotalAmount],
	[InvoiceProduct].[TotalAmount],
	[InvoiceProduct].[DiscountTax],
	[InvoiceProduct].[InvoiceId],
	[InvoiceProduct].[ProcessListeners],
	[InvoiceProduct].[BaseQuantity],
	CASE WHEN [Product].[Name] IS NULL
		THEN [InvoiceProduct].[CustomProduct]
		ELSE [Product].[Name]
	END [Name]
FROM [InvoiceProduct]
LEFT JOIN [Product] ON [Product].[Id] = [InvoiceProduct].[ProductId]
GO
CREATE TRIGGER [dbo].[TRVwInvoiceProductID]
ON [dbo].[VwInvoiceProduct]
	INSTEAD OF DELETE
AS
BEGIN
SET NOCOUNT ON;
DELETE FROM [InvoiceProduct]
WHERE EXISTS(SELECT * FROM [DELETED] WHERE [InvoiceProduct].[Id] = [DELETED].[Id])
END
GO
CREATE TRIGGER [dbo].[TRVwInvoiceProductInsert]
ON [dbo].[VwInvoiceProduct]
	INSTEAD OF INSERT
AS
BEGIN
SET NOCOUNT ON;
INSERT INTO [InvoiceProduct](
	[Id]
	,[CreatedOn]
	,[CreatedById]
	,[ModifiedOn]
	,[ModifiedById]
	,[Name]
	,[Notes]
	,[ProductId]
	,[CustomProduct]
	,[DeliveryDate]
	,[Quantity]
	,[UnitId]
	,[PrimaryPrice]
	,[Price]
	,[PrimaryAmount]
	,[Amount]
	,[PrimaryDiscountAmount]
	,[DiscountAmount]
	,[DiscountPercent]
	,[TaxId]
	,[PrimaryTaxAmount]
	,[TaxAmount]
	,[PrimaryTotalAmount]
	,[TotalAmount]
	,[InvoiceId]
	,[DiscountTax]
	,[ProcessListeners]
	,[BaseQuantity])
SELECT [Id]
	,[CreatedOn]
	,[CreatedById]
	,[ModifiedOn]
	,[ModifiedById]
	,[Name]
	,[Notes]
	,[ProductId]
	,[CustomProduct]
	,[DeliveryDate]
	,[Quantity]
	,[UnitId]
	,[PrimaryPrice]
	,[Price]
	,[PrimaryAmount]
	,[Amount]
	,[PrimaryDiscountAmount]
	,[DiscountAmount]
	,[DiscountPercent]
	,[TaxId]
	,[PrimaryTaxAmount]
	,[TaxAmount]
	,[PrimaryTotalAmount]
	,[TotalAmount]
	,[InvoiceId]
	,[DiscountTax]
	,[ProcessListeners]
	,[BaseQuantity]
FROM [INSERTED]
END
GO
CREATE TRIGGER [dbo].[TRVwInvoiceProductUpdate]
ON [dbo].[VwInvoiceProduct]
	INSTEAD OF UPDATE
AS
BEGIN
SET NOCOUNT ON;
UPDATE [InvoiceProduct]
SET [InvoiceProduct].[CreatedOn] = [INSERTED].[CreatedOn]
	,[InvoiceProduct].[CreatedById] = [INSERTED].[CreatedById]
	,[InvoiceProduct].[ModifiedOn] = [INSERTED].[ModifiedOn]
	,[InvoiceProduct].[ModifiedById] = [INSERTED].[ModifiedById]
	,[InvoiceProduct].[Name] = [INSERTED].[Name]
	,[InvoiceProduct].[Notes] = [INSERTED].[Notes]
	,[InvoiceProduct].[ProductId] = [INSERTED].[ProductId]
	,[InvoiceProduct].[CustomProduct] = [INSERTED].[CustomProduct]
	,[InvoiceProduct].[DeliveryDate] = [INSERTED].[DeliveryDate]
	,[InvoiceProduct].[Quantity] = [INSERTED].[Quantity]
	,[InvoiceProduct].[UnitId] = [INSERTED].[UnitId]
	,[InvoiceProduct].[PrimaryPrice] = [INSERTED].[PrimaryPrice]
	,[InvoiceProduct].[Price] = [INSERTED].[Price]
	,[InvoiceProduct].[PrimaryAmount] = [INSERTED].[PrimaryAmount]
	,[InvoiceProduct].[Amount] = [INSERTED].[Amount]
	,[InvoiceProduct].[PrimaryDiscountAmount] = [INSERTED].[PrimaryDiscountAmount]
	,[InvoiceProduct].[DiscountAmount] = [INSERTED].[DiscountAmount]
	,[InvoiceProduct].[DiscountPercent] = [INSERTED].[DiscountPercent]
	,[InvoiceProduct].[TaxId] = [INSERTED].[TaxId]
	,[InvoiceProduct].[PrimaryTaxAmount] = [INSERTED].[PrimaryTaxAmount]
	,[InvoiceProduct].[TaxAmount] = [INSERTED].[TaxAmount]
	,[InvoiceProduct].[PrimaryTotalAmount] = [INSERTED].[PrimaryTotalAmount]
	,[InvoiceProduct].[TotalAmount] = [INSERTED].[TotalAmount]
	,[InvoiceProduct].[InvoiceId] = [INSERTED].[InvoiceId]
	,[InvoiceProduct].[DiscountTax] = [INSERTED].[DiscountTax]
	,[InvoiceProduct].[ProcessListeners] = [INSERTED].[ProcessListeners]
	,[InvoiceProduct].[BaseQuantity] = [INSERTED].[BaseQuantity]
FROM [InvoiceProduct]
INNER JOIN [INSERTED] ON [INSERTED].[Id] = [InvoiceProduct].[Id]
END
GO
