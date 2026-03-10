CREATE DATABASE a25jorgemc_VIDEOTECA;
go
use a25jorgemc_VIDEOTECA;

--Informacion de la BD:
--SYS.DATABASES:Contiene una fila con metadatos por cada base de datos de la instancia de SQL Server
--con algunas de sus propiedades.

		SELECT  * 
		FROM sys.databases

-- El siguiente SELECT nos da metadatos de la BD Videoteca

		SELECT  * 
		FROM sys.databases
		WHERE name = 'videoteca'; 

--Consultar solo la collation de la BD

		SELECT  name, collation_name  
		FROM sys.databases  
		WHERE name = 'videoteca'; 

-- Da VIDEOTECA	Modern_Spanish_CI_AS

--Cambiar la collation de la BD a acent insensitive.
--Esto incumbe a todos los elemnteos de BD.



		alter  database videoteca
		collate  Modern_Spanish_100_CI_AI;

--Creamos las tablas:

CREATE TABLE 	videos 
	(registro 			smallint, 
	signatura 			char(20),
	titulo 				varchar(50),
	iddirector 			smallint,
	productora 			varchar(29),
	fechaentrada 		datetime2,
	cantidad			smallint
	primary key(registro)
	);


CREATE TABLE  	directores
	(iddirector 		smallint,
	nombredirector 		varchar(50) collate Modern_Spanish_100_CI_AI,
	nacionalidad		varchar(20)
	primary key(iddirector)
	);

CREATE TABLE 	 socios
	(idsocio 			smallint,
	nombresocio 		varchar(50),
	edad 				smallint,
	direccion 			varchar(20),
	telefono 			varchar(10)
	primary key(idsocio)
	);

CREATE TABLE 	prestamos 
	(idprestamos 	smallint,
	idvideo			smallint,
	idsocio 		smallint,
	k				datetime2,
	primary key(idprestamos),
	foreign key (idvideo) references videos,
	foreign key (idsocio) references socios
	);

Datos:	

insert into videos values(1,'A3145FT','El Coleccionista',1 ,'Suevia Films','05/06/84 13:00',3)
insert into videos values(2,'A3245FT','El Submarino',2 ,'Anatema','07/06/90 12:00',1)
insert into videos values(3,'A3345FT','La Caba�a',3 ,'Clepsidra','05/12/00 13:00',2)
insert into videos values(4,'A3445FT','En la Catedral',4 ,'Anatema','05/06/09 13:00',6)
insert into videos values(5,'A3545FT','El Chimpin',2 ,'Clepsidra','02/09/96 12:00',3)

insert into directores values (1,'Javier Rodriguez','Espa�ola')
insert into directores values (2,'Luis Perez','Mejicana')
insert into directores values (3,'Jose Rodriguez','Venezolana')
insert into directores values (4,'Juan Lopez','Argentina')

insert into socios values (1,'Pepe Lopez',18,'Rua Aberta 18 Vigo', '981234567')
insert into socios values (2,'Pepe Ruiz',21,'Rua Cerrada 28 Vigo', '981123456')
insert into socios values (3,'Luis Lopez',28,'Rua Lobrega 38 Vigo', '981237321')
insert into socios values (4,'Pepe Ruiz',38,'Rua Pasada 48 Vigo', '983334567')

insert into prestamos values (1,1,1,'07/06/09 12:00')
insert into prestamos values (2,1,3,'07/07/09 12:00')
insert into prestamos values (3,4,2,'07/08/09 12:00')
select * from videos


-- Obtener informaci�n de las columnas de una tabla:

-- INFORMATION_SCHEMA es uno de los m�todos que SQL Server 
-- proporciona para obtener metadatos de los elementos de una BD.
-- Este esquema se incluye en cada base de datos con informacion sobre sus datos. 


			SELECT column_name, collation_name
			FROM INFORMATION_SCHEMA.COLUMNS
			WHERE TABLE_NAME = 'socios';

-- cambiar la collation a la columna nombre socio

			alter table socios 
			alter column nombresocio varchar(50) collate Modern_Spanish_100_CI_AS;

-- Tabla de las Collations

			SELECT name, description
			FROM fn_helpcollations();




--Prueba acentos:

			SELECT column_name, collation_name
			FROM VIDEOTECA.INFORMATION_SCHEMA.COLUMNS
			WHERE TABLE_NAME = 'socios';

--Esto da como resultado:
--nombresocio Modern_Spanish_CI_AS
-- Es decir que es sensible a los acentos



-- Con acento, no lo reconoce 
			select * 
			from socios
			where nombresocio  = 'Pepe López';

-- Sin acento, si lo reconoce, ya que lo tiene guardado as�. 
			select * 
			from socios
			where nombresocio  = 'Pepe Lopez';

--Si cambiamos la collation a acent insensitive:

			alter table SOCIOS
				alter column nombresocio varchar(50) collate Modern_Spanish_100_CI_AI;

--volvemos a probarlo:
--AHORA:



select * 
from socios
where nombresocio  = 'Pepe L�pez';

select * 
from socios
where nombresocio  = 'Pepe Lopez';

--lo reconoce en los dos casos.















--B)
-- Consultar datos de los objetos de la BD
-- SYS.OBJECTS Contiene una fila para cada objeto definido
-- por el usuario o el sistema que se crean dentro
-- de una base de datos.

			SELECT  *
			FROM sys.objects
			; 

			SELECT *
			FROM sys.objects 
			WHERE name = 'socios'; 


			
