DO $$
BEGIN
  PERFORM "tsp_AddSysEntityRecordDefaultRight"('Dimension', 'All employees', 'All employees', 1, 0, 0);
END;
$$
LANGUAGE plpgsql;