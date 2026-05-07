--1

SELECT * FROM consultorio ORDER BY interno;

update consultorio
set interno=100 
where nombre='GINECOLOGIA';

--c) oberservo que ginecologia se pone primero

update tratamiento
set dosis=dosis+2
where id_paciente=71387;

--d) No me deja actualizarlo por ser datos distintos


alter table consultorio alter column interno type integer USING interno::integer;
alter table tratamiento alter column dosis type smallint using dosis::smallint;


--2) a) 

create index indiceC on consulta(fecha,resultado);
create index indiceC1 on consulta(resultado,fecha);
explain analyze SELECT * FROM public.consulta
where fecha='2019-01-02' and resultado='SE DIAGNOSTICA FIEBRE AMARILLA';
 --es mejor resultado y fecha porque es mas restrictivo por ende hace que la consulta sea mas rapido
 drop index indiceC;
 
 
 --b) SI lo crearia ya que hace que la consulta sea mas rapida
 create index id_fkInt on internacion(id_paciente);
 create index fechaNac on persona(fecha_nacimiento);
 explain analyze select* 
 from persona
 inner join internacion on internacion.id_paciente=persona.id_persona
 where EXTRACT(YEAR FROM AGE(fecha_nacimiento))>=65;
 
 --c) No hace falta ya que son pocas filas y el motor no los usa
 
 create index habitacionIndex on habitacion(numero,piso);
 create index habitacionIndex1 on habitacion(piso,numero);
 
 explain analyze select *
 from habitacion
 where piso=2 or numero=03;
 
 drop index habitacionIndex;
 drop index habitacionIndex1;
 
 
 --d) no crearia un indece ya que son muy pocos datos.
 
 --e) crearia el indice del where para hallar mas rapido a la persona y en la fk

 
 --f) crearia el indice del where para hallar mas rapido las facturas y en la fk
 
 --g) Si ya que optimiza la consulta
 
 create index perId on persona(id_persona);
 create index carId on cargo(id_cargo);
 create index cargoo on cargo(cargo);
 explain analyze select * 
 from empleado
 join persona on persona.id_persona=empleado.id_empleado
 inner join cargo using(id_cargo)
 where cargo='SECRETARIA';
 
-- h) NO ya que filtrar por fecha ya usa el indice propio de ser PK



--3)a) "Execution Time: 63.484 ms"  "Planning Time: 0.355 ms"
 --c) "Execution Time: 56.030 ms" "Planning Time: 0.583 ms"
 
create index fechaindex on factura(fecha); 
explain analyze select*
from factura
where pagada ='N' and fecha between '2021-01-01'and '2021-06-30';

drop index fechaindex;

--d) 
select pg_size_pretty(pg_total_relation_size('factura')) as "tabla + indice",
pg_size_pretty(pg_table_size('factura')) as "tabla", pg_size_pretty(pg_indexes_size( 'factura')) as "indices";


/*4)a)

Tabla beneficio
idBeneficio: integer
beneficio: varchar
stock: integer
stockIlimitado: float4


Tabla personaBeneficio
fechaAud: TIMESTAMP
idPersona: integer
idBeneficio: integer
idSolicitante: integer
cantidad: float4

Tabla grupoFamiliares
idGrupoFamiliar: integer
materialCasa: varchar
tieneBanio: boolean
tipoBanio: varchar
tieneAgua: boolean
tieneLuz: boolean

Tabla persona
idPersona: integer
idBarrio: integer
nombre: varchar
apellidos: varchar
documento: integer
fechaNacimiento: DateTime
sexo: varchar
tieneDiscapacidad: boolean
tieneObraSocial: boolean
esJubilado: boolean
salarioUniversal: float4
cuil: integer
telefono: varchar
domicilio: varchar
baja: boolean
idNivelEscolar: integer 
idEnfermedad: integer

Tabla personasGruposFamiliares
idPersona: integer
idGrupoFamiliar: integer
desde: DateTime
hasta: DateTime

Tabla nivelesEscolares
idNivelEscolar: integer
nivelEscolar: varchar

Tabla barrios
idBarrio: integer
barrio: varchar

Tabla enfermedades
idEnferdad: integer
enfermedad: varchar

b) creo que los indices que se deberian crear serian por las siguientes cosas enfermedad, barrio, nivelEscolar, cantidad, beneficio, fechaNacimiento, domicilio, telefono

*/
