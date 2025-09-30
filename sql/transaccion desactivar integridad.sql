begin;

SET CONSTRAINTS ALL DEFERRED;
	drop table edw.d_ubi_acad;
	
	create table edw.d_ubi_acad (
	   id_ubi_acad          SERIAL not null,
	   cod_facultad         VARCHAR(10)          null,
	   alias_facultad       VARCHAR(10)          null,
	   facultad             VARCHAR(100)         null,
	   cod_escuela          VARCHAR(10)          null,
	   alias_escuela        VARCHAR(10)          null,
	   escuela              VARCHAR(100)         null,
	   cod_carrera          VARCHAR(10)          null,
	   alias_carrera        VARCHAR(10)          null,
	   carrera              VARCHAR(100)         null,
	   etl_fecha_carga      timestamp without time zone null,
		constraint PK_D_UBI_ACAD primary key (id_ubi_acad)
	);

	SET CONSTRAINTS ALL IMMEDIATE;
end;