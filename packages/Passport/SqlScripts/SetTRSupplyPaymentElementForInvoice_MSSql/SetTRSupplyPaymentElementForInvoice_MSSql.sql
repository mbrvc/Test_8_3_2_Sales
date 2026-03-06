/*
** Project: BPMonline
** DBMS   : MSSQL 2008
** Type   : Trigger
** Name   : TRSupplyPaymentElementInvoice
*/

IF EXISTS (SELECT * FROM sys.triggers WHERE object_id = OBJECT_ID(N'[dbo].[TRSupplyPaymentElementInvoice]'))
	DROP TRIGGER [dbo].[TRSupplyPaymentElementInvoice]
GO
DECLARE @cascadeConnectionsCount INT;
SET @cascadeConnectionsCount =
(
	SELECT COUNT(*)
	FROM [sys].[foreign_keys] [fk]
	JOIN [sys].[objects] [o] ON [o].[object_id] = [fk].[parent_object_id]
	WHERE [o].[name] = 'Invoice'
		AND ([fk].[delete_referential_action_desc] = 'CASCADE' OR [fk].[update_referential_action_desc] = 'CASCADE')
)
IF @cascadeConnectionsCount = 0
	EXEC sp_executesql
	N'CREATE TRIGGER [dbo].[TRSupplyPaymentElementInvoice] ON [dbo].[Invoice]
	INSTEAD OF DELETE
	AS
	BEGIN
		UPDATE [SupplyPaymentElement]
			SET [InvoiceId] = null
		WHERE [InvoiceId] IN (SELECT [DELETED].[Id] FROM [DELETED]);
		DELETE FROM [Invoice]
		WHERE [Id] IN (SELECT [DELETED].[Id] FROM [DELETED]);
	END';
GO
