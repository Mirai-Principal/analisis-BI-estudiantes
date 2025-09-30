create or replace function llenar_d_titulo()
returns void
as
$$
begin
INSERT INTO edw.d_titulo(
	cod_titulo, titulo, etl_fecha_carga)
	SELECT
		strcodigo as cod_titulo,
		strnombre as titulo,
		current_timestamp at time zone 'utc' as etl_fecha_carga
	FROM dsa.titulo_carrera;
end
$$ language plpgsql;