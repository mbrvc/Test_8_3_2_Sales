/*
** Project: BPMonline
** DBMS   : MSSQL 2008
** Type   : Trigger
** Name   : TRSupplyPaymentElementForOrder
*/

IF EXISTS (SELECT * FROM sys.triggers WHERE object_id = OBJECT_ID(N'[dbo].[TRSupplyPaymentElementForOrder]'))
	DROP TRIGGER [dbo].[TRSupplyPaymentElementForOrder]
GO
DECLARE @cascadeConnectionsCount INT;
SET @cascadeConnectionsCount =
(
	SELECT COUNT(*)
	FROM [sys].[foreign_keys] [fk]
	JOIN [sys].[objects] [o] ON [o].[object_id] = [fk].[parent_object_id]
	WHERE [o].[name] = 'Order'
		AND ([fk].[delete_referential_action_desc] = 'CASCADE' OR [fk].[update_referential_action_desc] = 'CASCADE')
)
IF @cascadeConnectionsCount = 0
	EXEC sp_executesql
	N'CREATE TRIGGER [dbo].[TRSupplyPaymentElementForOrder] ON [dbo].[Order]
	INSTEAD OF DELETE
	AS
	BEGIN
		DELETE FROM [SupplyPaymentElement]
		WHERE [OrderId] IN (SELECT [DELETED].[Id] FROM [DELETED]);
		DELETE FROM [Order]
		WHERE [Id] IN (SELECT [DELETED].[Id] FROM [DELETED]);
	END';
GO
