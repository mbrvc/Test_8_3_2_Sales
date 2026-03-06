/*
** Project: BPMonline
** DBMS   : Oracle
** Type   : Trigger
** Name   : TRSupplyPaymentElementForOrder
*/
CREATE OR REPLACE TRIGGER "TRSupplyPaymentElementForOrder"
BEFORE DELETE
	ON "Order"
	FOR EACH ROW
BEGIN
	UPDATE "SupplyPaymentElement"
	    SET "OrderId" = NULL
	WHERE "OrderId" = :OLD."Id";
END "TRSupplyPaymentElementForOrder";
/