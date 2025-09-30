INSERT INTO edw.h_graduados(
	id_titulo, id_ubi_acad, id_proyecto, id_tiempo, id_estudiante, cantidad_graduados)
select
	case
	 	when d_titulo.id_titulo is null then 0
		else d_titulo.id_titulo
	 end
	 as id_titulo,
	 case
	 	when d_ubi.id_ubi_acad is null then 0
		else d_ubi.id_ubi_acad
	 end
	 as id_ubi_acad,
	 case
	 	when d_proy.id_proyecto is null then 0
		else d_proy.id_proyecto
	 end
	 as id_proyecto,
	 case
	 	when graduados.dtfechagrado is null then 19000101
		else to_char(graduados.dtfechagrado, 'YYYYMMDD')::integer 
	 end
	 as d_tiempo,
	 d_estud.id_estudiante,
	 1 as cantidad_graduados
from dsa.graduados as graduados
join edw.d_estudiantes as d_estud on graduados.strcodestud::varchar = d_estud.cedula
left join edw.d_ubi_acad as d_ubi on graduados.cod_carrera_programa = d_ubi.cod_carrera
left join edw.d_titulo as d_titulo on (graduados.strcodtitulo || '_' || graduados.cod_carrera_programa) = d_titulo.cod_titulo
left join edw.d_proyecto as d_proy on (graduados.intcodproyecto || '_' || graduados.cod_carrera_programa	) = d_proy.cod_proyecto