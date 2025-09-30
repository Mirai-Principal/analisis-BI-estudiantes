create or replace function llenar_d_periodo_acad()
returns void
as
$$
begin
	INSERT INTO edw.d_periodo_acad(
		cod_periodo, periodo, tipo_periodo, fecha_ini, fecha_fin, etl_fecha_carga)
		(
	select
		"﻿strcodigo" as cod_periodo, 
		INITCAP(strdescripcion) as periodo, 
		CASE
			WHEN substring ("﻿strcodigo",1,1) = 'P' then 'Oridnario'
			else 'Remedial'
		END
		as tipo_periodo, 
		dtfechainic as fecha_ini,
		dtfechafin as fecha_fin, 
		current_timestamp at time zone 'utc' as etl_fecha_carga
	from dsa.periodos as p
	);
end
$$ language plpgsql;