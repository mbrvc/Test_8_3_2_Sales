DO $$
BEGIN
	PERFORM "tsp_AddSysEntityRecordDefaultRight"('Lead', 'All employees', 'All employees', 2, 2, 2);
END;
$$;