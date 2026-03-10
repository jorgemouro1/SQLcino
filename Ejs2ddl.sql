CREATE DATABASE a25jorgemcex2;
go
use a25jorgemcex2;
use master;
CREATE TABLE TFNO_PROFE(
	codprof smallint,
	numero char(9),
	principal char(1) ,
	
	CONSTRAINT PKTFNO Primary Key (codprof, numero),
	CONSTRAINT FKTFNO Foreign Key (codprof) references PROFESOR ON UPDATE CASCADE ON DELETE CASCADE,
	CONSTRAINT CHKPRINCIPAL Check(principal in('S','N')),
);
--PRIMEIRO CREO A TABLA PROFESOR
CREATE TABLE PROFESOR(
	codprof smallint IDENTITY(1,1),
	DNI char(9) UNIQUE,
	nombre char(30),
	direccion char(40),
	tipocarnet char(2),

	CONSTRAINT PKPROF Primary Key (codprof),
	CONSTRAINT DNILIKE CHECK(DNI like('[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][A-Z]')),
	CONSTRAINT CHKCARNET CHECK(tipocarnet in ('A1','A2','B1','B2')),

);
--DE TERCEIRO A TABLA MODULO
CREATE TABLE MODULO(
	codmod smallint IDENTITY(1,1),
	nombre char(30),
	codprof smallint,
	coddelegado smallint,
	ciclo char(30),

	CONSTRAINT PKMOD Primary Key (codmod),
	CONSTRAINT FKMODPROF Foreign Key (codprof) references PROFESOR on update cascade on delete set null,
	CONSTRAINT FKDELEGADOMOD Foreign Key (coddelegado) references  ALUMNO on update cascade on delete set null,
	CONSTRAINT CHKCICLO CHECK(ciclo in ('SMIR','ASIR','DAM','DAW')),
);

CREATE TABLE MATRICULA(
	codmod smallint,
	codalumno smallint,
	fecmatricula datetime,

	CONSTRAINT PKMATRICULA Primary Key (codmod),
	CONSTRAINT FKMATALUMNO FOREIGN KEY (codalumno) references ALUMNO,
	CONSTRAINT FKMODMATRICULA Foreign Key (codmod) references MODULO
	
);
--DE SEGUNDA A TABLA ALUMNO
CREATE TABLE ALUMNO(
	numexp smallint IDENTITY(1,1),
	nombre char(30),
	apellidos char(30),
	fecnac date,

	CONSTRAINT PKALUMNO Primary Key (numexp),
);

-- Añade los campos “apellido1” y “apellido2” a la tabla PROFESOR.
ALTER TABLE PROFESOR ADD apellido1 char(30);
ALTER TABLE PROFESOR ADD apellido2 char(30);
select * from profesor;

-- Modifica el campo “fecnac” de la tabla ALUMNO para que pase a llamarse “fechanac”
ALTER TABLE ALUMNO 
DROP COLUMN fecnac;
go
alter table ALUMNO add fechanac date;
select * from alumno;

-- Por otros motivos , nos han pedido que el número de teléfono del profesor lo guardemos como un texto en lugar de como número. 
alter table TFNO_PROFE ALTER COLUMN numero char(9);

--- Cambia el nombre de la tabla TFNO_PROFE  from TELEFONOS. Busca en internet.
EXEC sp_rename 'TFNO_PROFE', 'TELEFONOS';
select * from TELEFONOS;

--- Elimina la FK que tiene el campo “coddelegado”
ALTER TABLE MODULO DROP CONSTRAINT FKDELEGADOMOD;
select CONSTRAINT_NAME, TABLE_NAME, CONSTRAINT_TYPE  from information_schema.TABLE_CONSTRAINTS ORDER BY CONSTRAINT_NAME;

--- Añade en la tabla MODULO un campo llamado “seguimiento”, que será un número entero de tamaño máximo 999.999.
ALTER TABLE MODULO ADD seguimiento smallint;
select * from modulo;
ALTER TABLE MODULO ADD CONSTRAINT CHKSEGUI CHECK(seguimiento<999.999);

-- Modifica el campo MODULO.codprof para que no pueda ser nulo.
ALTER TABLE MODULO ALTER COLUMN codprof smallint NOT NULL;

-- Nos interesa emplear la tabla de TFNO_PROFE para guardar teléfonos también de los alumnos, 
--por lo que necesitamos añadir un nuevo campo a la tabla que indique el tipo de teléfono (podrá ser ‘ALUMNO’ o ‘PROFESOR’) 
--y eliminar la foreign key que teníamos en el campo codprof.
ALTER TABLE TELEFONOS ADD tipo_tlf char(1);
ALTER TABLE TELEFONOS ADD CONSTRAINT CHKTLF CHECK(tipo_tlf in('A','P'));
ALTER TABLE TELEFONOS DROP CONSTRAINT FKTFNO;