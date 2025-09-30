--matriculas q no tienen un estudiante
select
	estudiante.id_estudiante
from dsa.matricula_aprb_repr as matricula
left join edw.d_estudiantes as estudiante on matricula.strcodestud = estudiante.cedula
where estudiante.id_estudiante is null

--h_matricula_evaluacion
select
	 d_estud.id_estudiante,
	 d_mate.id_materia,
	 to_char(d_periodo.fecha_ini, 'YYYYMMDD')::integer as id_tiempo,
	 d_periodo.id_periodo,
	 d_ubi.id_ubi_acad,
	 case
	 	when matricula.strcodformaaprob = 'CON' then
			'Convalidado'
	 	when matricula.strcodformaaprob = 'REP' then
			'Reprobado'
		when matricula.strcodformaaprob = 'TRI' then
			'PRI'
		else
			'Desconocido'
	 end
	 as evaluacion,
	 1 as cantidad_matricula_estudiante
from dsa.matricula_aprb_repr as matricula
join edw.d_estudiantes as d_estud on matricula.strcodestud = d_estud.cedula
join edw.d_materia as d_mate on matricula.strcodmateria = d_mate.cod_materia
join edw.d_periodo_acad as d_periodo on matricula.strcodperiodo = d_periodo.cod_periodo
join edw.d_ubi_acad as d_ubi on matricula."﻿cod_carrera_programa" = d_ubi.cod_carrera


--h_graduados
select
	 d_estud.id_estudiante,
	 case
	 	when d_ubi.id_ubi_acad is null then 0
		else d_ubi.id_ubi_acad
	 end
	 as id_ubi_acad,
	 d_titulo.id_titulo,
	 d_proy.id_proyecto,
	 to_char(graduados.dtfechagrado, 'YYYYMMDD')::integer as d_tiempo,
	 1 as cantidad_graduados
from dsa.graduados as graduados
join edw.d_estudiantes as d_estud on graduados.strcodestud::varchar = d_estud.cedula
left join edw.d_ubi_acad as d_ubi on graduados.cod_carrera_programa = d_ubi.cod_carrera
join edw.d_titulo as d_titulo on (graduados.strcodtitulo || '_' || graduados.cod_carrera_programa) = d_titulo.cod_titulo
join edw.d_proyecto as d_proy on (graduados.intcodproyecto || '_' || graduados.cod_carrera_programa	) = d_proy.cod_proyecto
ORDER BY d_estud.id_estudiante