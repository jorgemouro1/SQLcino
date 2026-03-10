CREATE TABLE ONG
(
cod_aso char(2) NOT NULL,
CIF char(9) NOT NULL,
Nombre varchar(30),
Direccion varchar(50),
Provincia varchar (30),
Tipo char,
Utilidad_Pub char,

CONSTRAINT PKONG Primary Key(cod_aso)
);
SELECT * FROM ONG
CREATE TABLE Socio
(
cod_socio char(2) NOT NULL,
DNI char(9) NOT NULL, 
Nombre varchar(30),
Direccion varchar(50),
Telefono char(9),
Provincia varchar (30)

CONSTRAINT PKSOCIO Primary Key (cod_socio)
);

CREATE TABLE Trabajador
(
cod_traba char(2) NOT NULL,
DNI char(9) NOT NULL,
Nombre varchar(30),
Fech_ingreso DATE,

CONSTRAINT PKTRABA Primary Key (cod_traba)
);

CREATE TABLE Asalariado
(
cod_traba char(2) NOT NULL,
Cargo varchar(30),
Sueldo SMALLMONEY ,
IRPF SMALLMONEY, 
cod_aso char(2),

CONSTRAINT PKASAL Primary Key (cod_traba),
CONSTRAINT FKTRABASAL Foreign Key (cod_traba) references Trabajador on update cascade ,
CONSTRAINT FKASOASAL Foreign Key (cod_aso) references ONG on update cascade ,
);

CREATE TABLE Voluntario
(
cod_traba char(2) NOT NULL,
Fec_nac DATE,
Profesion varchar(20),
Num_horas smallint,
cod_aso char(2),

CONSTRAINT PKVOLUN Primary Key (cod_traba),
CONSTRAINT FKTRABVOLUN Foreign Key (cod_traba) references Trabajador on update cascade ,
CONSTRAINT FKASOVOLUN Foreign Key (cod_aso) references ONG on update cascade ,
);

CREATE TABLE Proyecto
(
cod_aso char(2) NOT NULL,
cod_pro char(2) NOT NULL,
Pais varchar (20),
Zona varchar (20),
Objetivo varchar(20),
Num_Ben smallint,
cod_SubAso char(2),
cod_SubPro char(2),

CONSTRAINT PKPROXECT Primary Key (cod_aso,cod_pro),
CONSTRAINT FKASOPROY Foreign Key (cod_aso) references ONG on update cascade ,
CONSTRAINT FKSUB Foreign Key (cod_SubAso, cod_SubPro) references Proyecto,
);

CREATE TABLE Colabora
(

cod_aso char(2) NOT NULL,
cod_socio char(2) NOT NULL,
Fec_alta DATETIME,
Cuota_Men SMALLMONEY,

CONSTRAINT PKCOLAB Primary Key (cod_socio,cod_aso),
CONSTRAINT FKASOCOLAB Foreign Key (cod_aso) references ONG on update cascade ,
CONSTRAINT FKSOCIOCOLAB Foreign Key (cod_socio) references Socio on update cascade ,
);

CREATE TABLE Trabaja
(
cod_traba char(2) NOT NULL,
cod_aso char(2) NOT NULL,
cod_pro char(2) NOT NULL,

CONSTRAINT PKTRABAJA Primary Key (cod_traba, cod_aso, cod_pro),
CONSTRAINT FKTRABAJADORTRABAJA Foreign Key (cod_traba) references Trabajador on update cascade ,
CONSTRAINT FKPROYECTOTRABAJA Foreign Key (cod_aso, cod_pro) references Proyecto on update cascade ,
);