DO $$
BEGIN
	PERFORM "tsp_AddSysEntityRecordDefaultRight"('Opportunity', 'All employees', 'All employees', 2, 2, 2);
END;
$$
LANGUAGE plpgsql;
