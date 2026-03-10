--CREATE DATABASE database_pruebajorge;

/* CREATE TABLE tabla_1
(
	Nombre char,
	Apellido1 char,
	Apellido2 char,
	Edad int,
); */

/*
CREATE TABLE Ventas(
	idVenta int NOT NULL,
	idProducto int NOT NULL,
	cantidad int DEFAULT 1,
	fechaVenta datetime, 
CONSTRAINT PK_venta PRIMARY KEY (idventa) --esto sería unha restricción
); */

/*
CREATE TABLE Event (
	event_type int IDENTITY,
	event_time datetime, 
	event_site char(50),
	event_desc char(1024),
	CONSTRAINT event_Key PRIMARY KEY (event_type, event_time)
);
*/

/*
CREATE TABLE Alumnos (
	Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
	dni CHAR(9) NOT NULL,
	Nombre VARCHAR(40) NOT NULL,
	Apellido VARCHAR(40) NOT NULL, 
	Domicilio TEXT,
	Fecha_nacimiento DATETIME
	CONSTRAINT dni_unq UNIQUE (dni)
	);
*/


