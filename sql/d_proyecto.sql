create or replace function llenar_d_proyecto()
returns void
as
$$
begin
	INSERT INTO edw.d_proyecto(
		cod_proyecto, proyecto, etl_fecha_carga)
	(
		select 
			intcodproyecto || '_' || cod_carrera_programa as cod_proyecto,
			txttema as proyecto,
			current_timestamp at time zone 'utc' as etl_fecha_carga
		from dsa.proyectos
	);
end
$$ language plpgsql;