INSERT INTO edw.h_matricula_evaluacion(
	id_estudiante, id_materia, id_tiempo, id_ubi_acad, id_periordo, evaluacion, cantidad_matricula_estudiante)
select
	 distinct d_estud.id_estudiante,
	 coalesce(d_mate.id_materia, 0) as id_materia,
	 coalesce(to_char(d_periodo.fecha_ini, 'YYYYMMDD')::integer, 19000101) as d_tiempo,
	 coalesce(d_ubi.id_ubi_acad, 0) as id_ubi_acad,
	 coalesce(d_periodo.id_periodo, 0) as id_periodo,
	 case
	 	when matricula.strcodformaaprob = 'CON' then
			'Convalidado'
	 	when matricula.strcodformaaprob = 'REP' then
			'Reprobado'
		when matricula.strcodformaaprob = 'PRI' then
			'Primera'
		else
			'Desconocido'
	 end
	 as evaluacion,
	 1 as cantidad_matricula_estudiante
from dsa.matricula_aprb_repr as matricula
join edw.d_estudiantes as d_estud on matricula.strcodestud = d_estud.cedula
left join edw.d_materia as d_mate on (matricula.strcodmateria || '_' || matricula."﻿cod_carrera_programa") = d_mate.cod_materia
left join edw.d_periodo_acad as d_periodo on matricula.strcodperiodo = d_periodo.cod_periodo
left join edw.d_ubi_acad as d_ubi on matricula."﻿cod_carrera_programa" = d_ubi.cod_carrera
where d_estud.id_estudiante != 0 --los estudiantes con clave cero no  entran