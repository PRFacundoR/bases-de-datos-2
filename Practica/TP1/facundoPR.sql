-- 1
select 
ID_PERSONA,
NOMBRE,
APELLIDO,
DNI
from persona
INNER JOIN PACIENTE ON PACIENTE.ID_PACIENTE = PERSONA.ID_PERSONA
where id_obra_social  is null;

--2
select id_persona, nombre, apellido, sueldo, cargo, especialidad
from persona
inner join empleado on empleado.id_empleado=persona.id_persona
inner join especialidad using(id_especialidad)
inner join cargo using(id_cargo)
order by cargo asc, especialidad asc, sueldo desc;

--3
select 
ID_PERSONA,
persona.NOMBRE,
APELLIDO,
DNI,
estudio.nombre
from persona
INNER JOIN PACIENTE ON PACIENTE.ID_PACIENTE = PERSONA.ID_PERSONA
inner join estudio_realizado using(id_paciente)
inner join estudio using(id_estudio)
where id_obra_social  is null;

--4
select id_persona, nombre, apellido, sueldo, cargo, inicio, turno
from persona
inner join empleado on empleado.id_empleado=persona.id_persona
inner join cargo using(id_cargo)
inner join trabajan using(id_empleado)
inner join turno using(id_turno)
where fin is not null;

--5 
select id_persona, nombre, apellido, sueldo, cargo, inicio, turno
from persona
inner join empleado on empleado.id_empleado=persona.id_persona
inner join cargo using(id_cargo)
inner join trabajan using(id_empleado)
inner join turno using(id_turno)
where fin is null;

--6
select id_empleado, persona.nombre, apellido, count(tratamiento.prescribe) as cant_trat
from empleado
inner join persona on persona.id_persona=empleado.id_empleado
inner join tratamiento on tratamiento.prescribe=empleado.id_empleado
inner join especialidad es using(id_especialidad)
where es.especialidad='FISIATRA' 
group by id_empleado, persona.nombre, apellido
order by cant_trat desc;

-- 7
select persona.nombre,apellido,pais
from persona
inner join paciente on persona.id_persona=paciente.id_paciente
inner join ciudad using(id_ciudad)
inner join provincia using(id_provincia)
inner join pais using(id_pais)
where (pais ='Brasil' or pais = 'Uruguay') and provincia not in ('Canelones', 'Amazonas');

--8 

select laboratorio,medicamento.id_laboratorio
from laboratorio
left join medicamento using(id_laboratorio)
where medicamento.id_laboratorio is null;

-- 9 

select 
ID_PERSONA,
persona.NOMBRE,
APELLIDO,
DNI
from persona
INNER JOIN PACIENTE ON PACIENTE.ID_PACIENTE = PERSONA.ID_PERSONA
inner join internacion on internacion.ID_PACIENTE = PERSONA.ID_PERSONA
inner join cama using(id_cama)
inner join habitacion using(id_habitacion)
inner join diagnostico on diagnostico.ID_PACIENTE = PERSONA.ID_PERSONA
where id_obra_social  is not null and diagnostico.descripcion like '%psiquiátrica%' and piso =8 and internacion.fecha_inicio between '2022-01-01' and '2022-01-31'
order by internacion.fecha_inicio desc;