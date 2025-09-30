create schema edw;

create sequence edw.sq_id
increment 1
minvalue 0
start 0;

/*==============================================================*/
/* Table: d_estudiantes                                         */
/*==============================================================*/
create table edw.d_estudiantes (
   id_estudiante        SERIAL not null,
   cedula               VARCHAR(10)          null,
   estudiante           VARCHAR(100)         null,
   fecha_nacimineto     DATE                 null,
   cod_sexo             VARCHAR(3)           null,
   sexo                 VARCHAR(11)          null,
   discapacidad         VARCHAR(2)           null,
   etnia                VARCHAR(50)          null,
   id_ubi_geo           INT4                 null,
   etl_fecha_carga      timestamp without time zone null,
   version int,
   date_from timestamp,
   date_to timestamp,
	constraint PK_D_ESTUDIANTES primary key (id_estudiante)
);

/*==============================================================*/
/* Table: d_materia                                             */
/*==============================================================*/
create table edw.d_materia (
   id_materia           SERIAL not null,
   cod_materia          VARCHAR(10)          null,
   materia              VARCHAR(100)         null,
   etl_fecha_carga      timestamp without time zone null,
   version int,
   date_from timestamp,
   date_to timestamp,
	constraint PK_D_MATERIA primary key (id_materia)
);

/*==============================================================*/
/* Table: d_periodo_acad                                        */
/*==============================================================*/
create table edw.d_periodo_acad (
   id_periordo          SERIAL not null,
   cod_periodo          VARCHAR(10)          null,
   periodo              VARCHAR(50)          null,
   tipo_periodo         VARCHAR(50)          null,
   fecha_ini            DATE                 null,
   fecha_fin            DATE                 null,
   etl_fecha_carga      timestamp without time zone null,
   version int,
   date_from timestamp,
   date_to timestamp,
	constraint PK_D_PERIODO_ACAD primary key (id_periordo)
);

/*==============================================================*/
/* Table: d_proyecto                                            */
/*==============================================================*/
create table edw.d_proyecto (
   id_proyecto          SERIAL not null,
   cod_proyecto         varchar(20)    null,
   proyecto             TEXT           null,
   etl_fecha_carga      timestamp without time zone null,
   version int,
   date_from timestamp,
   date_to timestamp,
	constraint PK_D_PROYECTO primary key (id_proyecto)
);

/*==============================================================*/
/* Table: d_tiempo                                              */
/*==============================================================*/
create table edw.d_tiempo (
   id_tiempo            INT4          not null,
   anio                 INT4                 null,
   semestre_nombre      VARCHAR(50)          null,
   semestre_numero      INT4                 null,
   mes_nombre           VARCHAR(50)          null,
   mes_numero           INT4                 null,
   dia                  DATE                 null,
	constraint PK_D_TIEMPO primary key (id_tiempo)
);

/*==============================================================*/
/* Table: d_titulo                                              */
/*==============================================================*/
create table edw.d_titulo (
   id_titulo            SERIAL not null,
   cod_titulo           VARCHAR(10)          null,
   titulo               VARCHAR(100)         null,
   etl_fecha_carga      timestamp without time zone null,
   version int,
   date_from timestamp,
   date_to timestamp,
	constraint PK_D_TITULO primary key (id_titulo)
);

/*==============================================================*/
/* Table: d_ubi_acad                                            */
/*==============================================================*/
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
   version int,
   date_from timestamp,
   date_to timestamp,
	constraint PK_D_UBI_ACAD primary key (id_ubi_acad)
);

/*==============================================================*/
/* Table: d_ubi_geo                                             */
/*==============================================================*/
create table edw.d_ubi_geo (
   id_ubi_geo           SERIAL not null,
   cod_ubi_geo          VARCHAR(15)           null,
   cod_pais             VARCHAR(2)           null,
   pais                 VARCHAR(50)          null,
   cod_provincia        VARCHAR(10)          null,
   provincia            VARCHAR(50)          null,
   cod_canton           VARCHAR(10)          null,
   canton               VARCHAR(50)          null,
   cod_parroquia        VARCHAR(10)          null,
   parroquia            VARCHAR(50)          null,
   etl_fecha_carga      timestamp without time zone null,
   version int,
   date_from timestamp,
   date_to timestamp,
	constraint PK_D_UBI_GEO primary key (id_ubi_geo)
);

/*==============================================================*/
/* Table: h_graduados                                           */
/*==============================================================*/
create table edw.h_graduados (
   id_titulo            INT4                 not null,
   id_ubi_acad          INT4                 not null,
   id_proyecto          INT4                 not null,
   id_tiempo            INT4          not null,
   id_estudiante        INT4                 not null,
   cantidad_graduados   INT4                 null default 1,
	constraint PK_H_GRADUADOS primary key (id_titulo, id_ubi_acad, id_proyecto, id_tiempo, id_estudiante)
);

/*==============================================================*/
/* Table: h_matricula_evaluacion                                */
/*==============================================================*/
create table edw.h_matricula_evaluacion (
   evaluacion           VARCHAR(50)          not null,
   id_estudiante        INT4                 not null,
   id_materia           INT4                 not null,
   id_tiempo            INT4         not null,
   id_ubi_acad          INT4                 not null,
   id_periordo          INT4                 not null,
   cantidad_matricula_estudiante INT2                 null default 1,
	constraint PK_H_MATRICULA_EVALUACION primary key (evaluacion, id_estudiante, id_materia, id_tiempo, id_ubi_acad, id_periordo)
);

alter table edw.d_estudiantes
   add constraint FK_D_ESTUDI_REFERENCE_D_UBI_GE foreign key (id_ubi_geo)
      references edw.d_ubi_geo (id_ubi_geo)
      on delete cascade on update restrict;

alter table edw.h_graduados
   add constraint FK_H_GRADUA_REFERENCE_D_ESTUDI foreign key (id_estudiante)
      references edw.d_estudiantes (id_estudiante)
      on delete cascade on update restrict;

alter table edw.h_graduados
   add constraint FK_H_GRADUA_REFERENCE_D_TIEMPO foreign key (id_tiempo)
      references edw.d_tiempo (id_tiempo)
      on delete cascade on update restrict;

alter table edw.h_graduados
   add constraint FK_H_GRADUA_REFERENCE_D_TITULO foreign key (id_titulo)
      references edw.d_titulo (id_titulo)
      on delete cascade on update restrict;

alter table edw.h_graduados
   add constraint FK_H_GRADUA_REFERENCE_D_PROYEC foreign key (id_proyecto)
      references edw.d_proyecto (id_proyecto)
      on delete cascade on update restrict;

alter table edw.h_graduados
   add constraint FK_H_GRADUA_REFERENCE_D_UBI_AC foreign key (id_ubi_acad)
      references edw.d_ubi_acad (id_ubi_acad)
      on delete cascade on update restrict;

alter table edw.h_matricula_evaluacion
   add constraint FK_H_MATRIC_REFERENCE_D_UBI_AC foreign key (id_ubi_acad)
      references edw.d_ubi_acad (id_ubi_acad)
      on delete cascade on update restrict;

alter table edw.h_matricula_evaluacion
   add constraint FK_H_MATRIC_REFERENCE_D_PERIOD foreign key (id_periordo)
      references edw.d_periodo_acad (id_periordo)
      on delete cascade on update restrict;

alter table edw.h_matricula_evaluacion
   add constraint FK_H_MATRIC_REFERENCE_D_ESTUDI foreign key (id_estudiante)
      references edw.d_estudiantes (id_estudiante)
      on delete cascade on update restrict;

alter table edw.h_matricula_evaluacion
   add constraint FK_H_MATRIC_REFERENCE_D_MATERI foreign key (id_materia)
      references edw.d_materia (id_materia)
      on delete cascade on update restrict;

alter table edw.h_matricula_evaluacion
   add constraint FK_H_MATRIC_REFERENCE_D_TIEMPO foreign key (id_tiempo)
      references edw.d_tiempo (id_tiempo)
      on delete cascade on update restrict;