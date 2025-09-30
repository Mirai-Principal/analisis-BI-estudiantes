--num de estudiantes por estado y ubi acad
--drop table if exists ddm.agg_rollup;

--canitdad estud por ubi acad
--create table ddm.agg_rollup as
select 
	case
		when grouping(d_ubi_acad.facultad) = 1 then 'Total: '
		else coalesce(d_ubi_acad.facultad, 'ND')
	end
	as facultad,
	case
		when grouping(d_ubi_acad.escuela) = 1 then 'Total: '
		else coalesce(d_ubi_acad.escuela, 'ND')
	end
	as escuela,
	case
		when grouping(d_ubi_acad.carrera) = 1 then 'Total: '
		else coalesce(d_ubi_acad.carrera, 'ND')
	end
	as carrera,
	case
		when grouping(matricula.evaluacion) = 1 then 'Total: '
		else coalesce(matricula.evaluacion, 'ND')
	end
	as evaluacion,
	count(d_estud.id_estudiante) as cantidad_estudiante
from edw.d_estudiantes as d_estud
join edw.h_matricula_evaluacion as matricula ON matricula.id_estudiante = d_estud.id_estudiante
join edw.d_ubi_acad ON d_ubi_acad.id_ubi_acad = matricula.id_ubi_acad
group by 
	--cube( d_ubi_acad.facultad,  d_ubi_acad.escuela, d_ubi_acad.carrera, matricula.evaluacion)
	rollup( d_ubi_acad.facultad,  d_ubi_acad.escuela, d_ubi_acad.carrera, matricula.evaluacion)
order by d_ubi_acad.facultad,  d_ubi_acad.escuela, d_ubi_acad.carrera;


--cantidad de estudiantes por ubicacion geografica
create table ddm.agg_estud_por_ubi_geo as
select
	case
		when grouping(d_ubi_geo.pais) = 1 then 'Total: '
		else coalesce(d_ubi_geo.pais, 'ND')
	end
	as pais,
	case
		when grouping(d_ubi_geo.provincia) = 1 then 'Total: '
		else coalesce(d_ubi_geo.provincia, 'ND')
	end
	as provincia,
	case
		when grouping(d_ubi_geo.canton) = 1 then 'Total: '
		else coalesce(d_ubi_geo.canton, 'ND')
	end
	as canton,
	case
		when grouping(d_ubi_geo.parroquia) = 1 then 'Total: '
		else coalesce(d_ubi_geo.parroquia, 'ND')
	end
	as parroquia,
	count(d_estud.id_estudiante) as cantidad_estudiantes
from edw.d_estudiantes as d_estud
join edw.d_ubi_geo ON d_ubi_geo.id_ubi_geo = d_estud.id_ubi_geo
join edw.h_matricula_evaluacion as matricula ON matricula.id_estudiante = d_estud.id_estudiante
group by rollup(d_ubi_geo.pais, d_ubi_geo.provincia, d_ubi_geo.canton, d_ubi_geo.parroquia)
order by d_ubi_geo.pais, d_ubi_geo.provincia, d_ubi_geo.canton, d_ubi_geo.parroquia

--estudiantes reprobados por materia
select 
	d_materia.materia,
	count(d_estud.id_estudiante) as cantidad_estudiantes
from edw.d_estudiantes as d_estud
join edw.h_matricula_evaluacion as matricula ON matricula.id_estudiante = d_estud.id_estudiante
join edw.d_materia ON d_materia.id_materia = matricula.id_materia
WHERE matricula.evaluacion = 'Reprobado'
group by d_materia.materia


--cantidad de graduados por ubicacion geografica
create table ddm.agg_graduados_por_ubi_geo as
select
	case
		when grouping(d_ubi_geo.pais) = 1 then 'Total: '
		else coalesce(d_ubi_geo.pais, 'ND')
	end
	as pais,
	case
		when grouping(d_ubi_geo.provincia) = 1 then 'Total: '
		else coalesce(d_ubi_geo.provincia, 'ND')
	end
	as provincia,
	case
		when grouping(d_ubi_geo.canton) = 1 then 'Total: '
		else coalesce(d_ubi_geo.canton, 'ND')
	end
	as canton,
	case
		when grouping(d_ubi_geo.parroquia) = 1 then 'Total: '
		else coalesce(d_ubi_geo.parroquia, 'ND')
	end
	as parroquia,
	count(d_estud.id_estudiante) as cantidad_estudiantes
from edw.d_estudiantes as d_estud
join edw.d_ubi_geo ON d_ubi_geo.id_ubi_geo = d_estud.id_ubi_geo
join edw.h_graduados as graduados ON graduados.id_estudiante = d_estud.id_estudiante
group by rollup(d_ubi_geo.pais, d_ubi_geo.provincia, d_ubi_geo.canton, d_ubi_geo.parroquia)
order by d_ubi_geo.pais, d_ubi_geo.provincia, d_ubi_geo.canton, d_ubi_geo.parroquia

--requisito
--indicador
--poner por perspectiva
--taza de repitencia por ubicacion academica

--pregunta
--cual es la taza de repitencia por ubicacion academica?
create table ddm.agg_taza_repitencia as
select
	case
		when grouping(d_ubi_acad.facultad) = 1 then 'Total: '
		else coalesce(d_ubi_acad.facultad, 'ND')
	end
	as facultad,
	case
		when grouping(d_ubi_acad.escuela) = 1 then 'Total: '
		else coalesce(d_ubi_acad.escuela, 'ND')
	end
	as escuela,
	case
		when grouping(d_ubi_acad.carrera) = 1 then 'Total: '
		else coalesce(d_ubi_acad.carrera, 'ND')
	end
	as carrera,
	ROUND(count(matricula.id_estudiante) * 100.0 /(select count(*) from edw.h_matricula_evaluacion), 2) || ' %' as taza_repitencia
from edw.d_estudiantes as d_estud
join edw.h_matricula_evaluacion as matricula ON matricula.id_estudiante = d_estud.id_estudiante
join edw.d_ubi_acad ON d_ubi_acad.id_ubi_acad = matricula.id_ubi_acad 
WHERE matricula.evaluacion = 'Reprobado'
group by rollup(d_ubi_acad.facultad, d_ubi_acad.escuela, d_ubi_acad.carrera)
order by d_ubi_acad.facultad, d_ubi_acad.escuela, d_ubi_acad.carrera
