--drop table dsa.d_tiempo

--truncate cascade table edw.d_tiempo
--SET lc_time TO 'es_ES';

--get fecha minima y maxima
select min(fecha_min), max(fecha_max)  from (
	select min(dtfechainic)::date as fecha_min, max(dtfechainic)::date as fecha_max from dsa.periodos
	union
	select min(dtfechagrado)::date as fecha_min, max(dtfechagrado)::date as fecha_max from dsa.graduados
);

create or replace function llenar_d_tiempo(anio_inicio int, anio_fin int)
returns void
as
$$
begin
	-- Rellenar la dimensión de tiempo con datos
	INSERT INTO edw.d_tiempo (id_tiempo, anio, semestre_nombre, semestre_numero, mes_nombre, mes_numero, dia)
	SELECT
		to_char(fecha::DATE, 'YYYYMMDD')::INTEGER as id_tiempo,
		EXTRACT(YEAR FROM fecha) AS anio,
		case
			when extract(month from fecha) >= 1 and extract(month from fecha) <= 6 then 'Primer semestre del año'
			when extract(month from fecha) >= 7 and extract(month from fecha) <= 12 then 'Segundo semestre del año'
		end 
		as semestre_nombre,
		case
			when extract(month from fecha) >= 1 and extract(month from fecha) <= 6 then 1
			when extract(month from fecha) >= 7 and extract(month from fecha) <= 12 then 2
		end 
		as semestre_numero,
		case 
			when TRIM(TO_CHAR(fecha, 'Month')) = 'January' then 'Enero'
			when TRIM(TO_CHAR(fecha, 'Month')) = 'February' then 'Febrero'
			when TRIM(TO_CHAR(fecha, 'Month')) = 'March' then 'Marzo'
			when TRIM(TO_CHAR(fecha, 'Month')) = 'April' then 'Abril'
			when TRIM(TO_CHAR(fecha, 'Month')) = 'May' then 'Mayo'
			when TRIM(TO_CHAR(fecha, 'Month')) = 'June' then 'Junio'
			when TRIM(TO_CHAR(fecha, 'Month')) = 'July' then 'Julio'
			when TRIM(TO_CHAR(fecha, 'Month')) = 'August' then 'Agosto'
			when TRIM(TO_CHAR(fecha, 'Month')) = 'September' then 'Septiembre'
			when TRIM(TO_CHAR(fecha, 'Month')) = 'October' then 'Octubre'
			when TRIM(TO_CHAR(fecha, 'Month')) = 'November' then 'Noviembre'
			when TRIM(TO_CHAR(fecha, 'Month')) = 'December' then 'Diciembre'
		end
		AS mes_nombre,
		EXTRACT(MONTH FROM fecha) AS mes_numero,
		fecha::DATE AS dia
	FROM
		generate_series( (anio_inicio ||'-01-01')::date, (anio_fin || '-12-31')::date, interval '1 day') fecha;
end
$$ language plpgsql;
