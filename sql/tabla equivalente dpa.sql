--capturar la ciudad y provincia de todos los estudiante
create table dsa.estudiante_ubi_geo(
	cedula int PRIMARY KEY,
	nacionalidad varchar(20),
	cod_ciudad varchar,
	ciudad varchar,
	cod_provincia varchar,
	provincia varchar
);

INSERT INTO dsa.estudiante_ubi_geo(
	cedula, nacionalidad, cod_ciudad, ciudad, cod_provincia, provincia)
select 
	"﻿cedula",
	strnacionalidad as nacionalidad,
	strcodciudadproc as cod_ciudad,
	INITCAP(ciudades.strnombre) as ciudad,
	ciudades.strcodprov as cod_provincia,
	INITCAP(provincias.strnombre) as provincia
from dsa.estudiante as estudiante
left join dsa.ciudades as ciudades on estudiante.strcodciudadproc = ciudades."﻿strcodigo"
left join dsa.provincias as provincias on ciudades.strcodprov = provincias."﻿strcodigo"
--where ciudades.strcodprov is NULL

--capturar solo ecuatorianos
create or replace view dsa.solo_ecuatorianos as
select * from dsa.estudiante_ubi_geo
where nacionalidad = 'Ecuatoriana';

--capturar solo extrangeros
create or replace view dsa.solo_extrangeros as
select * from dsa.estudiante_ubi_geo
where nacionalidad != 'Ecuatoriana';




---------------capturar la ubicacion dpa de los estudiantes ecu OK****************************
CREATE or replace view dsa.estud_ubi_dpa_con_canton as
select 
	DISTINCT cedula,
	'dpa_2023' as cod_dpa,
	'ec' as cod_pais,
	'Ecuador' as pais,
	substring(dpa_ec.dpa_canton from 1 for 2) as dpa_provin,
	dpa_ec.dpa_despro as provincia,
	substring(dpa_ec.dpa_canton from 3) as dpa_canton,
	dpa_ec.dpa_descan as ciudad,
	'ND' as dpa_parroq,
	'Desconocida' as parroquia
from dsa.solo_ecuatorianos as estud_ubi
join dsa.dpa_ec as dpa_ec on 
estud_ubi.ciudad = TRANSLATE(dpa_ec.dpa_descan, 'áéíóúÁÉÍÓÚ', 'aeiouAEIOU')
and estud_ubi.provincia = TRANSLATE(dpa_ec.dpa_despro, 'áéíóúÁÉÍÓÚ', 'aeiouAEIOU');

--capturar los estudiantes q no tiene ciudad/canton en la etapa anterior
create or replace view dsa.estudiantes_sin_canton as
select 
	DISTINCT cedula,
	substring(dpa_ec.dpa_canton from 1 for 2) as dpa_provin,
	provincia,
	substring(dpa_ec.dpa_canton from 3) as dpa_canton,
	ciudad
from dsa.solo_ecuatorianos as estud_ubi
left join dsa.dpa_ec as dpa_ec on 
estud_ubi.ciudad = TRANSLATE(dpa_ec.dpa_descan, 'áéíóúÁÉÍÓÚ', 'aeiouAEIOU')
and estud_ubi.provincia = TRANSLATE(dpa_ec.dpa_despro, 'áéíóúÁÉÍÓÚ', 'aeiouAEIOU')
where dpa_ec.dpa_canton is null;


--***************************OK**************
--capturar la ubicacion del estudiante en base a la parroquia y poniendo como ubicacion la cabecera cantonal
create or replace view dsa.estud_ubi_con_parroquia as
select 
	DISTINCT cedula,
	'dpa_2023' as cod_dpa,
	'ec' as cod_pais,
	'Ecuador' as pais,
	substring(dpa_ec.dpa_canton from 1 for 2) as dpa_provin,
	dpa_ec.dpa_despro as provincia,
	case
		when dpa_ec.dpa_despar = 'La Unión' then
			'01'
		else 
			substring(dpa_ec.dpa_canton from 3) 
	end
	as dpa_canton,
	case
		when dpa_ec.dpa_despar = 'La Unión' then
			(select distinct dpa_ec.dpa_descan from dsa.dpa_ec
			 where dpa_despro = 'Esmeraldas' and substring(dpa_ec.dpa_canton from 3) = '01')
		else 
			dpa_ec.dpa_descan
	end
	as ciudad,
	case
		when dpa_ec.dpa_despar = 'La Unión' then
			'ND'
		else 
			substring(dpa_ec.dpa_parroq from 5)
	end
	as dpa_parroq,
	case
		when dpa_ec.dpa_despar = 'La Unión' then
			'Desconocida'
		else
			dpa_ec.dpa_despar
	end
	as parroquia
from dsa.estudiantes_sin_canton as estud_ubi
join dsa.dpa_ec as dpa_ec on 
estud_ubi.ciudad = TRANSLATE(dpa_ec.dpa_despar, 'áéíóúÁÉÍÓÚ', 'aeiouAEIOU')
and estud_ubi.provincia = TRANSLATE(dpa_ec.dpa_despro, 'áéíóúÁÉÍÓÚ', 'aeiouAEIOU')

--capturar estudiantes solo con la provincia
create or replace view dsa.estud_solo_provincia as
select 
	DISTINCT cedula,
	substring(dpa_ec.dpa_canton from 1 for 2) as dpa_provin,
	provincia,
	case
		when dpa_ec.dpa_despar = 'La Unión' then
			'01'
		else 
			substring(dpa_ec.dpa_canton from 3) 
	end
	as dpa_canton,
	case
		when dpa_ec.dpa_despar = 'La Unión' then
			(select distinct dpa_ec.dpa_descan from dsa.dpa_ec
			 where dpa_despro = 'Esmeraldas' and substring(dpa_ec.dpa_canton from 3) = '01')
		else 
			dpa_ec.dpa_descan
	end
	as ciudad,
	case
		when dpa_ec.dpa_despar = 'La Unión' then
			'ND'
		else 
			substring(dpa_ec.dpa_parroq from 5)
	end
	as dpa_parroq,
	case
		when dpa_ec.dpa_despar = 'La Unión' then
			'Desconocida'
		else
			dpa_ec.dpa_despar
	end
	as parroquia
from dsa.estudiantes_sin_canton as estud_ubi
left join dsa.dpa_ec as dpa_ec on 
estud_ubi.ciudad = TRANSLATE(dpa_ec.dpa_despar, 'áéíóúÁÉÍÓÚ', 'aeiouAEIOU')
and estud_ubi.provincia = TRANSLATE(dpa_ec.dpa_despro, 'áéíóúÁÉÍÓÚ', 'aeiouAEIOU')
where dpa_ec.dpa_canton is null;

--*********************OK******************
--estudiantes q solo tienen la provincia, aniadiendo la cabecera catonal
create or replace view dsa.estud_ubi_solo_provincia as
select 
	DISTINCT cedula,
	'dpa_2023' as cod_dpa,
	'ec' as cod_pais,
	'Ecuador' as pais,
	substring(dpa_ec.dpa_canton from 1 for 2) as dpa_provin,
	dpa_ec.dpa_despro as provincia,
	substring(dpa_ec.dpa_canton from 3) as dpa_canton,
	dpa_ec.dpa_descan as ciudad,
	'ND' as dpa_parroq,
	'Desconocida' as parroquia
from dsa.estud_solo_provincia as estud_ubi
join dsa.dpa_ec as dpa_ec on estud_ubi.provincia = TRANSLATE(dpa_ec.dpa_despro, 'áéíóúÁÉÍÓÚ', 'aeiouAEIOU')
where substring(dpa_ec.dpa_canton from 3) = '01'

--*********************OK*********
--deconocidos
create or replace view dsa.estud_ubi_desconocida as
select 
	DISTINCT cedula,
	'dpa_2023' as cod_dpa,
	'ec' as cod_pais,
	'Ecuador' as pais,
	'06' as dpa_provin,
	'Chimborazo' as provincia,
	'01' as dpa_canton,
	'Riobamba' as ciudad,
	'ND' as dpa_parroq,
	'Desconocida' as parroquia
from dsa.estud_solo_provincia as estud_ubi
where provincia not in(select distinct TRANSLATE(dpa_despro, 'áéíóúÁÉÍÓÚ', 'aeiouAEIOU') from dsa.dpa_ec)
or provincia is null

--extrangeros
create or replace view dsa.estu_ubi_extranjeros as
select
	DISTINCT cedula,
	cod_dpa,
	cod_pais,
	pais,
	TRIM(TRAILING '.0' FROM CAST(dpa.cod_provincia AS VARCHAR)) as dpa_provin,
	dpa.provincia,
	dpa.cod_ciudad as dpa_canton,
	dpa.ciudad,
	dpa.cod_parroquia as dpa_parroq,
	dpa.parroquia as parroquia
from dsa.solo_extrangeros as extranjeros
inner join dsa.dpa_extranjeros as dpa on extranjeros.nacionalidad = dpa.nacionalidad

--d_ubi_geo
create or replace view dsa.ubi_geo as
select * from dsa.estud_ubi_dpa_con_canton
union
select * from dsa.estud_ubi_con_parroquia
union 
select * from dsa.estud_ubi_solo_provincia
union
select * from dsa.estud_ubi_desconocida
union
select * from  dsa.estu_ubi_extranjeros 
order by cedula


--carga
select
	cedula,
	cod_dpa,
	cod_pais,
	pais,
	dpa_provin,
	provincia,
	dpa_canton,
	ciudad,
	dpa_parroq,
	parroquia,
	current_timestamp at time zone 'utc' as etl_fecha_carga
from dsa.ubi_geo


INSERT INTO edw.d_estudiantes(
	cedula, estudiante, fecha_nacimineto, sexo, discapacidad, etnia, id_ubi_geo, etl_fecha_carga, version, date_from, date_to)
	select
	estud."﻿cedula"::varchar,
	estud.strnombres || ' ' || estud.strapellidos as estudiante,
	estud.dtfechanac as fecha_nacimineto,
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
	limit 100