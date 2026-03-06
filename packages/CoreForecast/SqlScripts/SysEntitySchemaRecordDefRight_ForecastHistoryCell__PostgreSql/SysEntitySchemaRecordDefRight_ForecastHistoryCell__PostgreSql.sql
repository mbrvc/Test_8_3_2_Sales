DO $$
BEGIN
  PERFORM "tsp_AddSysEntityRecordDefaultRight"('ForecastHistoryCell', 'All employees', 'All employees', 1, 0, 0);
END;
$$
LANGUAGE plpgsql;