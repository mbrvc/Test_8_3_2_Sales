DO $$
BEGIN
	PERFORM "tsp_AddChatInWorkplace"('Sales', 17);
END;
$$ LANGUAGE plpgsql;