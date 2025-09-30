truncate edw.d_estudiantes cascade;
truncate edw.d_materia cascade;
truncate edw.d_periodo_acad cascade;
truncate edw.d_proyecto cascade;
truncate edw.d_tiempo cascade;
truncate edw.d_titulo cascade;
truncate edw.d_ubi_acad cascade;
truncate edw.d_ubi_geo cascade;
truncate edw.h_graduados;
truncate edw.h_matricula_evaluacion;

-- Establecer el valor actual a cero
SELECT setval('edw.d_estudiantes_id_estudiante_seq', 0);
SELECT setval('edw.d_materia_id_materia_seq', 0);
SELECT setval('edw.d_periodo_acad_id_periordo_seq', 0);
SELECT setval('edw.d_proyecto_id_proyecto_seq', 0);
SELECT setval('edw.d_titulo_id_titulo_seq', 0);
SELECT setval('edw.d_ubi_acad_id_ubi_acad_seq', 0);
SELECT setval('edw.d_ubi_geo_id_ubi_geo_seq', 0);