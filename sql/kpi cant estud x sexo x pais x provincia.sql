--cantidad de estudiantes matriculuados por sexo y ubicacion geo (procedencia
select sexo, pais, provincia, count(id_estudiante) as cantidad_estudiante
from edw.d_estudiantes as d_estud
join edw.d_ubi_geo d_ubi ON d_ubi.id_ubi_geo = d_estud.id_ubi_geo 
group by sexo, pais, provincia