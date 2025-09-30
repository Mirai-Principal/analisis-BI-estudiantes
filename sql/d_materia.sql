SELECT
	cod_materia || '_' || cod_carrera_programa as cod_materia,
	materia,
	current_timestamp at time zone 'utc' as etl_fecha_carga
FROM dsa.materia;
