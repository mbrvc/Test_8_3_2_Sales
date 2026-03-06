CREATE OR REPLACE FUNCTION DeleteFromSupplyPaymentElementByOrderId() RETURNS TRIGGER AS $$
BEGIN
    DELETE FROM "SupplyPaymentElement" WHERE "OrderId" = OLD."Id";
    RETURN OLD;
END$$ LANGUAGE PLPGSQL;

DO $$
BEGIN
    DROP TRIGGER IF EXISTS "TRSupplyPaymentElementForOrder" ON public."Order";
    CREATE TRIGGER "TRSupplyPaymentElementForOrder" BEFORE DELETE ON public."Order"
        FOR EACH ROW
        EXECUTE PROCEDURE public.DeleteFromSupplyPaymentElementByOrderId();
END $$;