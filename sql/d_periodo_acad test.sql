--desactivar integridad referencial
SET CONSTRAINTS ALL DEFERRED;

DELETE FROM edw.d_periodo_acad;

SELECT setval('edw.d_periodo_acad_id_periordo_seq', 0);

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
	
--activar integridad referencial
SET CONSTRAINTS ALL IMMEDIATE;