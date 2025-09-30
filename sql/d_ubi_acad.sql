create or replace function llenar_d_ubi_acad()
returns void
as
$$
begin
	INSERT INTO edw.d_ubi_acad(
		cod_facultad, alias_facultad, facultad, cod_escuela, alias_escuela, escuela, cod_carrera, alias_carrera, carrera, etl_fecha_carga)
		(
	select
		--para el mapping
		f."﻿strcodigo" as cod_facultad,
		f."﻿strcodigo" as alias_facultad,
		f.strnombre as facultad,
		e."﻿strcodigo" as cod_escuela,
		e."﻿strcodigo" as alias_escuela,
		e.strnombre as escuela,
		c.strcodigo as cod_carrera,
		c.strcodigo as alias_carrera,
		c.strnombre as carrera,
	current_timestamp at time zone 'utc' as etl_fecha_carga
	from dsa.facultades as f 
	inner join dsa.escuelas as e on f."﻿strcodigo" = e.strcodfacultad
	join dsa.carreras as c on c.strcodescuela = e."﻿strcodigo"
	
	);
end
$$ language plpgsql;