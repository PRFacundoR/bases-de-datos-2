/*
CREATE ROLE grupo1 WITH
	NOLOGIN
	NOSUPERUSER
	NOCREATEDB
	NOCREATEROLE
	INHERIT
	NOREPLICATION
	NOBYPASSRLS
	CONNECTION LIMIT -1;
	
GRANT grupo1 TO user1;

CREATE ROLE user1 WITH
	LOGIN
	NOSUPERUSER
	NOCREATEDB
	NOCREATEROLE
	INHERIT
	NOREPLICATION
	NOBYPASSRLS
	CONNECTION LIMIT -1
	PASSWORD 'xxxxxx';



CREATE SCHEMA esquema1
    AUTHORIZATION postgres;

GRANT ALL ON SCHEMA esquema1 TO user1;	
	
*/


select p.nombre as paciente, p.apellido, fecha, precio, pe.nombre as empleado, pe.apellido
from persona p
inner join paciente pa on pa.id_paciente=p.id_persona
inner join estudio_realizado er using(id_paciente)
inner join persona pe on pe.id_persona=er.id_empleado--hago asi cuando esta esta trampa de usar la misma tabla para 2 cosas
where extract( year from er.fecha)=2020;


rollback;
update public.estudio_realizado
set precio=precio*1.10
where id_estudio in(select id_estudio 
					from estudio 
					inner join tipo_estudio using(id_tipo) 
					where tipo_estudio  like '%OFTALMOLOGIA%')and
	fecha='2021-02-14'and
	id_equipo=(select id_equipo from equipo where nombre='OFTALMOSCOPIO');


delete from pago
where id_factura in (select id_factura from factura inner join paciente using(id_paciente) inner join obra_social using(id_obra_social) where sigla='OSPEA')
and fecha< '01-01-2020'

/* para poder llevar a cabo estas consultas el usuario User1
en la primera consulta necesita permiso de leer las tablas personas, paciente, estudio_realizado
en la segunda consulta necesita permiso de lectura en las tablas estudio_realizado, estudio, tipo_estudio y equipo, y permiso de edicion en estudio_realizado
en la tercer consulta necesita permsio de lectura en la tabla factura, pago, paciente y obra_social y permiso de borrado en la tabla pago

*/


begin;

insert into tratamiento(id_paciente, id_medicamento, fecha_indicacion,prescribe ,nombre, descripcion, dosis, costo)
values((select id_persona from persona where nombre='Marcial' and apellido='Cal'),662,'25-04-2022',111,'DIGESAN','FRASCO X 15 ML ',2,2*(select precio from medicamento where id_medicamento=662))

update empleado
set sueldo=sueldo*1.10
where id_especialidad in (select id_especialidad from especialidad where especialidad='SIN ESPECIALIDAD MEDICA');

update empleado
set sueldo=sueldo*1.07
where id_especialidad in (select id_especialidad from especialidad where especialidad!='SIN ESPECIALIDAD MEDICA');



delete from pago
where id_factura in (select id_factura from factura inner join paciente using(id_paciente) inner join persona on persona.id_persona=paciente.id_paciente where persona.apellido='Mateos' and persona.nombre='Nacho');

delete from factura
where id_paciente = (select id_paciente from paciente inner join persona on persona.id_persona=paciente.id_paciente where persona.apellido='Mateos' and persona.nombre='Nacho');


delete from tratamiento
where id_paciente = (select id_paciente from paciente inner join persona on persona.id_persona=paciente.id_paciente where persona.apellido='Mateos' and persona.nombre='Nacho');


delete from internacion
where id_paciente = (select id_paciente from paciente inner join persona on persona.id_persona=paciente.id_paciente where persona.apellido='Mateos' and persona.nombre='Nacho');


delete from diagnostico
where id_paciente = (select id_paciente from paciente inner join persona on persona.id_persona=paciente.id_paciente where persona.apellido='Mateos' and persona.nombre='Nacho');


delete from consulta
where id_paciente = (select id_paciente from paciente inner join persona on persona.id_persona=paciente.id_paciente where persona.apellido='Mateos' and persona.nombre='Nacho');


delete from estudio_realizado
where id_paciente = (select id_paciente from paciente inner join persona on persona.id_persona=paciente.id_paciente where persona.apellido='Mateos' and persona.nombre='Nacho');



delete from paciente
where id_paciente = (select id_persona from persona where persona.apellido='Mateos' and persona.nombre='Nacho');

delete from persona
where persona.apellido='Mateos' and persona.nombre='Nacho';

commit;