/*1)
Usuarios:

	CREATE ROLE usuario1j_informe WITH
		LOGIN
		NOSUPERUSER
		NOCREATEDB
		NOCREATEROLE
		INHERIT
		NOREPLICATION
		NOBYPASSRLS
		CONNECTION LIMIT -1
		PASSWORD 'xxxxxx';
	
	CREATE ROLE usuario2l_admision WITH
		LOGIN
		NOSUPERUSER
		NOCREATEDB
		NOCREATEROLE
		INHERIT
		NOREPLICATION
		NOBYPASSRLS
		CONNECTION LIMIT -1
		PASSWORD 'xxxxxx';
	
	CREATE ROLE usuario3k_rrhh WITH
		LOGIN
		NOSUPERUSER
		NOCREATEDB
		NOCREATEROLE
		INHERIT
		NOREPLICATION
		NOBYPASSRLS
		CONNECTION LIMIT -1
		PASSWORD 'xxxxxx';
	
	
	CREATE ROLE usuario4h_medico WITH
		LOGIN
		NOSUPERUSER
		NOCREATEDB
		NOCREATEROLE
		INHERIT
		NOREPLICATION
		NOBYPASSRLS
		CONNECTION LIMIT -1
		PASSWORD 'xxxxxx';
	
	
	CREATE ROLE usuario5g_compras WITH
		LOGIN
		NOSUPERUSER
		NOCREATEDB
		NOCREATEROLE
		INHERIT
		NOREPLICATION
		NOBYPASSRLS
		CONNECTION LIMIT -1
		PASSWORD 'xxxxxx';
	
	CREATE ROLE usuario6f_facturacion WITH
		LOGIN
		NOSUPERUSER
		NOCREATEDB
		NOCREATEROLE
		INHERIT
		NOREPLICATION
		NOBYPASSRLS
		CONNECTION LIMIT -1
		PASSWORD 'xxxxxx';
	
	
	
	CREATE ROLE usuario7d_mantenimiento WITH
		LOGIN
		NOSUPERUSER
		NOCREATEDB
		NOCREATEROLE
		INHERIT
		NOREPLICATION
		NOBYPASSRLS
		CONNECTION LIMIT -1
		PASSWORD 'xxxxxx';
	
	
	CREATE ROLE usuario8d_sistemas WITH
		LOGIN
		NOSUPERUSER
		NOCREATEDB
		NOCREATEROLE
		INHERIT
		NOREPLICATION
		NOBYPASSRLS
		CONNECTION LIMIT -1
		PASSWORD 'xxxxxx';
	
	
	CREATE ROLE equis WITH
		LOGIN
		NOSUPERUSER
		NOCREATEDB
		NOCREATEROLE
		INHERIT
		NOREPLICATION
		NOBYPASSRLS
		CONNECTION LIMIT -1
		PASSWORD 'xxxxxx';

	GRANT medicos, admision, mantenimiento TO equis;



GRUPOS:

	CREATE ROLE informes WITH
	NOLOGIN
	NOSUPERUSER
	NOCREATEDB
	NOCREATEROLE
	INHERIT
	NOREPLICATION
	NOBYPASSRLS
	CONNECTION LIMIT -1;

	GRANT informes TO usuario1j_informe;

	
	
	CREATE ROLE admision WITH
		NOLOGIN
		NOSUPERUSER
		NOCREATEDB
		NOCREATEROLE
		INHERIT
		NOREPLICATION
		NOBYPASSRLS
		CONNECTION LIMIT -1;
	
	GRANT admision TO usuario2l_admision;



	
	CREATE ROLE rrhh WITH
		NOLOGIN
		NOSUPERUSER
		NOCREATEDB
		NOCREATEROLE
		INHERIT
		NOREPLICATION
		NOBYPASSRLS
		CONNECTION LIMIT -1;
	
	GRANT rrhh TO usuario3k_rrhh;



	
	CREATE ROLE medicos WITH
		NOLOGIN
		NOSUPERUSER
		NOCREATEDB
		NOCREATEROLE
		INHERIT
		NOREPLICATION
		NOBYPASSRLS
		CONNECTION LIMIT -1;
	
	GRANT medicos TO usuario4h_medico;
	GRANT admision, informes TO medicos;


	
	CREATE ROLE compras WITH
		NOLOGIN
		NOSUPERUSER
		NOCREATEDB
		NOCREATEROLE
		INHERIT
		NOREPLICATION
		NOBYPASSRLS
		CONNECTION LIMIT -1;
	
	GRANT compras TO usuario5g_compras;


	
	CREATE ROLE facturacion WITH
		NOLOGIN
		NOSUPERUSER
		NOCREATEDB
		NOCREATEROLE
		INHERIT
		NOREPLICATION
		NOBYPASSRLS
		CONNECTION LIMIT -1;
	
	GRANT facturacion TO usuario6f_facturacion;

	
	
	CREATE ROLE mantenimiento WITH
		NOLOGIN
		NOSUPERUSER
		NOCREATEDB
		NOCREATEROLE
		INHERIT
		NOREPLICATION
		NOBYPASSRLS
		CONNECTION LIMIT -1;
	
	GRANT mantenimiento TO usuario7d_mantenimiento;
	

	
	CREATE ROLE sistemas WITH
		NOLOGIN
		NOSUPERUSER
		NOCREATEDB
		NOCREATEROLE
		INHERIT
		NOREPLICATION
		NOBYPASSRLS
		CONNECTION LIMIT -1;
	
	GRANT sistemas TO usuario8d_sistemas;

PERMISOS:

	INFORME:
	
		GRANT SELECT ON TABLE public.cama TO informes;

		GRANT SELECT ON TABLE public.ciudad TO informes;
		
		GRANT SELECT ON TABLE public.consulta TO informes;
		
		GRANT SELECT ON TABLE public.consultorio TO informes;
		
		GRANT SELECT ON TABLE public.diagnostico TO informes;
		
		GRANT SELECT ON TABLE public.empleado TO informes;
		
		GRANT SELECT ON TABLE public.equipo TO informes;
		
		GRANT SELECT ON TABLE public.estudio TO informes;
		
		GRANT SELECT ON TABLE public.estudio_realizado TO informes;
		
		GRANT SELECT ON TABLE public.habitacion TO informes;
		
		GRANT SELECT ON TABLE public.internacion TO informes;
		
		GRANT SELECT ON TABLE public.obra_social TO informes;
		
		GRANT SELECT ON TABLE public.paciente TO informes;
		
		GRANT SELECT ON TABLE public.pais TO informes;
		
		GRANT SELECT ON TABLE public.patologia TO informes;
		
		GRANT SELECT ON TABLE public.persona TO informes;
		
		GRANT SELECT ON TABLE public.provincia TO informes;
		
		GRANT SELECT ON TABLE public.tipo_estudio TO informes;



	ADMISIÓN:
		
		GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE public.paciente TO admision;
		
		GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE public.persona TO admision;

		GRANT SELECT ON TABLE public.obra_social TO admision;

		GRANT SELECT ON TABLE public.ciudad TO admision;
		
		
		GRANT INSERT, SELECT ON TABLE public.consulta TO admision;

		GRANT SELECT ON TABLE public.empleado TO admision;
		
		GRANT SELECT ON TABLE public.consultorio TO admision;
	

		GRANT INSERT, SELECT ON TABLE public.estudio_realizado TO admision;

		GRANT SELECT ON TABLE public.equipo TO admision;
		
		GRANT SELECT ON TABLE public.estudio TO admision;


		GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE public.internacion TO admision;
		
		GRANT SELECT ON TABLE public.cama TO admision;
		
		GRANT SELECT ON TABLE public.habitacion TO admision;
		

	RRHH:
	
		GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE public.empleado TO rrhh;

		GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE public.persona TO rrhh;
		
		GRANT SELECT, UPDATE ON TABLE public.cargo TO rrhh;
		
		GRANT SELECT, UPDATE ON TABLE public.especialidad TO rrhh;
		
		GRANT SELECT, UPDATE ON TABLE public.trabajan TO rrhh;
		
		GRANT SELECT ON TABLE public.turno TO rrhh;


	MEDICOS:

		GRANT INSERT, SELECT ON TABLE public.consulta TO medicos;

		GRANT SELECT ON TABLE public.consultorio TO medicos;
		
		GRANT SELECT ON TABLE public.empleado TO medicos;
		
		GRANT SELECT ON TABLE public.paciente TO medicos;
		
		GRANT SELECT ON TABLE public.persona TO medicos;


		GRANT SELECT ON TABLE public.medicamento TO medicos;

		GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE public.tratamiento TO medicos;


		GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE public.diagnostico TO medicos;

		GRANT SELECT ON TABLE public.patologia TO medicos;


		GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE public.estudio_realizado TO medicos;

		GRANT SELECT ON TABLE public.equipo TO medicos;
		
		GRANT SELECT ON TABLE public.estudio TO medicos;
		

	COMPRAS:

		GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE public.clasificacion TO compras;

		GRANT INSERT, SELECT, UPDATE ON TABLE public.compra TO compras;
		
		GRANT SELECT ON TABLE public.empleado TO compras;
		
		GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE public.laboratorio TO compras;
		
		GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE public.medicamento TO compras;
		
		GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE public.proveedor TO compras;


	FACTURACION:

		GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE public.factura TO facturacion;

		GRANT SELECT ON TABLE public.paciente TO facturacion;
		
		GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE public.pago TO facturacion;
		
		GRANT SELECT ON TABLE public.persona TO facturacion;



		
	MANTENIMIENTO:

		GRANT INSERT, SELECT ON TABLE public.cama TO mantenimiento;

		GRANT INSERT, SELECT ON TABLE public.equipo TO mantenimiento;

		GRANT SELECT ON TABLE public.habitacion TO mantenimiento;

		GRANT INSERT, SELECT ON TABLE public.mantenimiento_cama TO mantenimiento;

		GRANT INSERT, SELECT ON TABLE public.mantenimiento_equipo TO mantenimiento;
		
		GRANT SELECT ON TABLE public.persona TO mantenimiento;

		GRANT SELECT ON TABLE public.empleado TO mantenimiento;


	SISTEMAS:

		GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE public.cargo TO sistemas;

		GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE public.consultorio TO sistemas;
		
		GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE public.especialidad TO sistemas;
		
		GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE public.estudio TO sistemas;
		
		GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE public.obra_social TO sistemas;
		
		GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE public.tipo_estudio TO sistemas;
		
		GRANT INSERT, SELECT, UPDATE, DELETE ON TABLE public.turno TO sistemas;
	

	
	
*/


SELECT 
    grantee AS usuario,
    table_catalog AS base_de_datos,
    table_name AS tabla,
    privilege_type AS tipo_permiso
FROM 
    information_schema.role_table_grants
WHERE 
    grantee = 'equis' 
    OR grantee IN ('admision', 'medicos', 'mantenimiento');



/*
2)

A)El usuario del grupo Informes, el de Admisión o el de Médicos (por herencia).

*/
set role usuario1j_informe;

select persona.nombre, apellido, obra_social.nombre
from public.persona
inner join public.paciente on persona.id_persona=paciente.id_paciente
left join public.obra_social using(id_obra_social);




/*

B) El de rrhh ya que tiene acceso a las tablas cargo, especialidad, trabajan y turno.

*/
set role usuario3k_rrhh;

select persona.nombre, apellido, especialidad, sueldo
from public.persona
inner join public.empleado on empleado.id_empleado=persona.id_persona
inner join public.trabajan using(id_empleado)
inner join public.turno using(id_turno)
inner join public.especialidad using(id_especialidad)
where turno='Noche';



/*

C)Ninguno podria

*/

select medicamento.nombre,presentacion,clasificacion,descripcion
from public.tratamiento
inner join medicamento using(id_medicamento)
inner join clasificacion using(id_clasificacion)
where dosis>'4';

/*

D)El usuario del grupo Facturación, que tiene control sobre factura y pago.

*/
select *
from facturacion.factura
where saldo>0;


/*

E)El usuario del grupo Facturación, que puede vincular pago, paciente y persona.

*/

select *
from facturacion.factura
inner join facturacion.pago using(id_factura)
inner join public.paciente using(id_paciente)
inner join public.persona on paciente.id_paciente=persona.id_persona
where persona.nombre='Sara' and apellido ='Rosell';


/*

F)El usuario del grupo Informes o el de Médicos (por herencia). Ambos tienen acceso de lectura (SELECT) a todas las tablas clínicas involucradas (consulta, tratamiento, estudio_realizado, internacion, paciente, persona).

*/


/*

G)El usuario del grupo Compras,ya que tiene los permisos de INSERT sobre la tabla laboratorio.

*/
INSERT INTO public.laboratorio (id_laboratorio, laboratorio, direccion, telefono)
VALUES (206, 'LABUNT', 'AV. INDEPENDENCIA 1800', '54-381-123-4444');


/*

H)El usuario del grupo Mantenimiento. Este usuario tiene los privilegios de INSERT sobre la tabla mantenimiento_equipo

*/
INSERT INTO public.mantenimiento_equipo (id_equipo, fecha_ingreso, observacion, estado, fecha_egreso, demora, id_empleado)
VALUES (43, '2021-09-28', 'A la espera de repuestos', 'En reparacion', NULL, 26, 460);


/*

I)El usuario del grupo RRHH. Tiene permisos de UPDATE sobre la tabla trabajan y SELECT sobre persona y turno.

*/
UPDATE public.trabajan
SET id_turno = (SELECT id_turno FROM public.turno WHERE turno = 'Tarde')
WHERE id_empleado = (
    SELECT e.id_empleado
    FROM public.empleado e
    INNER JOIN public.persona p ON e.id_empleado = p.id_persona
    WHERE p.nombre = 'Santiago' AND p.apellido = 'Serna'
)
AND id_turno = (SELECT id_turno FROM public.turno WHERE turno = 'Mañana');


/*

J)El usuario del grupo Compras, cuenta con el permiso DELETE sobre la tabla proveedor.

*/
DELETE FROM public.proveedor
WHERE proveedor = 'BIOPLIX';





/*

3)
CREATE SCHEMA facturacion
    AUTHORIZATION postgres;

GRANT CREATE ON SCHEMA facturacion TO facturacion WITH GRANT OPTION;
GRANT USAGE ON SCHEMA facturacion TO facturacion;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA facturacion
GRANT DELETE, INSERT, SELECT, UPDATE ON TABLES TO facturacion;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA facturacion
GRANT SELECT, UPDATE ON SEQUENCES TO facturacion WITH GRANT OPTION;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA facturacion
GRANT EXECUTE ON FUNCTIONS TO facturacion WITH GRANT OPTION;

*/

SET ROLE usuario6f_facturacion;

SELECT*
from facturacion.pago
inner join facturacion.factura using(id_factura)
inner join public.paciente using(id_paciente)
inner join public.persona on public.persona.id_persona=public.paciente.id_paciente
where nombre='Sara'and apellido='Rosell';
/*Si la pude ejecutar indicando el esquema en el que estamos*/
RESET ROLE;



SELECT TABLE_NAME, COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'facturacion';