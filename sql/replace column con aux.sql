alter table dsa.estudiante add column fechanac TIMESTAMP;
update dsa.estudiante set fechanac = (dtfechanac)::TIMESTAMP;
alter table dsa.estudiante drop column dtfechanac;
alter table dsa.estudiante rename column fechanac to dtfechanac;