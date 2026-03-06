CREATE OR REPLACE FUNCTION SetSupplyPaymentElementInvoiceIdToNull() RETURNS TRIGGER AS $$
BEGIN
	UPDATE "SupplyPaymentElement" SET "InvoiceId" = null WHERE "InvoiceId" = OLD."Id";
	RETURN OLD;
END$$ LANGUAGE PLPGSQL;

DO $$
BEGIN
    DROP TRIGGER IF EXISTS "TRSupplyPaymentElementInvoice" ON public."Invoice";
    CREATE TRIGGER "TRSupplyPaymentElementInvoice" BEFORE DELETE ON public."Invoice"
        FOR EACH ROW
        EXECUTE PROCEDURE public.SetSupplyPaymentElementInvoiceIdToNull();
END$$;