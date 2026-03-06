DO $$
BEGIN
  PERFORM "tsp_AddSysEntityRecordDefaultRight"('ForecastRow', 'System administrators', 'Finance', 2, 2, 2);
  PERFORM "tsp_AddSysEntityRecordDefaultRight"('ForecastRow', 'System administrators', 'All employees', 1, 0, 0);
  PERFORM "tsp_AddSysEntityRecordDefaultRight"('ForecastRow', 'Finance', 'All employees', 1, 0, 0);
  PERFORM "tsp_AddSysEntityRecordDefaultRight"('ForecastRow', 'Finance', 'Finance', 2, 2, 2);
END;
$$
LANGUAGE plpgsql;

