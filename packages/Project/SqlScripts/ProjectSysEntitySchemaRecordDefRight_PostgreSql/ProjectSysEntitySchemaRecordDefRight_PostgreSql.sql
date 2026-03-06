DO $$
BEGIN
	PERFORM "tsp_AddSysEntityRecordDefaultRight"('Project', 'All employees', 'All employees', 1, 1, 1);
END;
$$
LANGUAGE plpgsql;
