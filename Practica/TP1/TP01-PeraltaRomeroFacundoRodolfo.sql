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

-- 10

select count(id_tipo) as cant_de_estudio, tipo_estudio
from estudio
inner join tipo_estudio using(id_tipo)
group by tipo_estudio
order by cant_de_estudio desc
limit 5;

--11

select persona.nombre, persona.apellido, cargo
from persona
inner join empleado on empleado.id_empleado=persona.id_persona
inner join cargo using(id_cargo)
WHERE id_empleado NOT IN (
    SELECT prescribe
    FROM tratamiento
    WHERE fecha_indicacion BETWEEN '2020-01-01' AND '2020-12-31'
)
ORDER BY persona.nombre asc, persona.apellido ASC;

-- 12
select p.nombre,p.apellido, sum(saldo)+ sum(monto) as total
from persona p
inner join paciente pa on pa.id_paciente=p.id_persona
inner join factura using(id_paciente)
where  fecha>='2022-05-15'
group by p.nombre,p.apellido
having sum(saldo)+ sum(monto)>(
select sum(saldo)+ sum(monto) as total
from persona p
inner join paciente pa on pa.id_paciente=p.id_persona
inner join factura using(id_paciente)
where p.nombre = 'Severo' and apellido ='Jover' and  fecha>='2022-05-15');

-- 13
select p.nombre,p.apellido, count(id_estudio) as cant_estudios
from persona p
inner join paciente pa on pa.id_paciente=p.id_persona
inner join estudio_realizado using(id_paciente)
where fecha<'2020-01-01'
group by p.nombre,p.apellido
having count(id_estudio)>(
select count(id_estudio)
from persona p
inner join paciente pa on pa.id_paciente=p.id_persona
inner join estudio_realizado using(id_paciente)
where p.nombre = 'Horacio' and apellido ='Palacio' and  fecha<'2020-01-01');

--14

SELECT p.apellido, p.nombre, t.fecha_indicacion AS fecha, t.costo, 'TRATAMIENTO' AS tipo
FROM persona p
JOIN paciente pa ON pa.id_paciente = p.id_persona
JOIN tratamiento t ON t.id_paciente = pa.id_paciente
WHERE t.fecha_indicacion = '2021-08-14'

UNION


SELECT p.apellido, p.nombre, e.fecha, e.precio, 'ESTUDIO' AS tipo
FROM persona p
JOIN paciente pa ON pa.id_paciente = p.id_persona
JOIN estudio_realizado e ON e.id_paciente = pa.id_paciente
WHERE e.fecha = '2021-08-14'

ORDER BY apellido, nombre;


--15

update empleado
set sueldo=sueldo+sueldo*1.10
where id_cargo in (select id_cargo
from cargo
where cargo like '%FARMACEUTICO%');
/*
UPDATE empleado
SET sueldo = sueldo * 1.10
FROM empleado e
INNER JOIN especialidad esp ON e.id_especialidad = esp.id_especialidad
WHERE esp.especialidad = 'FARMACEUTICO';
sin subconsulta
*/

--16

UPDATE cama
SET estado = 'EN REPARACION'
WHERE id_cama NOT IN (
    SELECT id_cama
    FROM internacion
    WHERE fecha_inicio >= CURRENT_DATE - 1365
);

--17

delete from estudio
where id_estudio in(select id_estudio
from paciente
inner join estudio_realizado using(id_paciente)
full join estudio using(id_estudio)
where id_paciente is null)


--18
delete from compra
where fecha between '2009-03-01' and '2009-03-15' and id_medicamento in(
select id_medicamento
from medicamento
inner join clasificacion using(id_clasificacion)
where clasificacion='ENERGETICOS');

