DO $$
BEGIN
  PERFORM "tsp_AddSysEntityRecordDefaultRight"('ForecastSheet', 'System administrators', 'Finance', 2, 2, 2);
  PERFORM "tsp_AddSysEntityRecordDefaultRight"('ForecastSheet', 'System administrators', 'All employees', 1, 0, 0);
  PERFORM "tsp_AddSysEntityRecordDefaultRight"('ForecastSheet', 'Finance', 'All employees', 1, 0, 0);
  PERFORM "tsp_AddSysEntityRecordDefaultRight"('ForecastSheet', 'Finance', 'Finance', 2, 2, 2);
END;
$$
LANGUAGE plpgsql;
