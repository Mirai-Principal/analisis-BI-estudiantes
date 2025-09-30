select
	estud."﻿cedula"::varchar,
	estud.strnombres || ' ' || estud.strapellidos as estudiante,
	estud.dtfechanac as fecha_nacimineto,
	sx.codigo  as cod_sexo,
	sx.nombre as sexo,
	'ND' as discapacidad,
	'Desconocida' as etnia,
	dim.id_ubi_geo,
	current_timestamp at time zone 'utc' as etl_fecha_carga
	from dsa.estudiante as estud
	inner join dsa.sexo as sx on estud.strcodsexo = sx.codigo 
	inner join dsa.ubi_geo as ubi on estud."﻿cedula" = ubi.cedula
	inner join edw.d_ubi_geo as dim on 
	ubi.cod_pais = dim.cod_pais and
	ubi.dpa_provin = dim.cod_provincia and
	ubi.dpa_canton = dim.cod_canton and
	ubi.dpa_parroq = dim.cod_parroquia