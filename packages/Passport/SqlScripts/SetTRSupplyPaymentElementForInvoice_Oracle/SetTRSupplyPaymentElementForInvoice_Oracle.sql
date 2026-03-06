/*
** Project: BPMonline
** DBMS   : Oracle
** Type   : Trigger
** Name   : TRSupplyPaymentElement
*/
CREATE OR REPLACE TRIGGER "TRSupplyPaymentElement"
BEFORE DELETE
	ON "Invoice"
	FOR EACH ROW
BEGIN
	UPDATE "SupplyPaymentElement"
		SET "InvoiceId" = NULL
	WHERE "InvoiceId" = :OLD."Id";
END "TRSupplyPaymentElement";
/