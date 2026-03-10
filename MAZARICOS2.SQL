CREATE TABLE Departamento
(
cod_departamento tinyint PRIMARY KEY IDENTITY (1,1) NOT NULL,
nome_departamento varchar(30) NOT NULL,
);

SELECT * FROM Departamento;

CREATE TABLE Categoria 
(
cod_categoria tinyint PRIMARY KEY IDENTITY (1,1) NOT NULL,
nome_categoria varchar(30) NOT NULL,
soldo smallmoney NOT NULL,
desconto decimal(4,2) NOT NULL CONSTRAINT CHKDESCONTO CHECK(Desconto <=25),
prezo_h_extra smallmoney NOT NULL,
CONSTRAINT CHKH_EXTRA CHECK(prezo_h_extra <=90),
);

SELECT * FROM Categoria;

CREATE TABLE Cliente
(
CIF char(9) PRIMARY KEY NOT NULL,
nome_cliente varchar(40) NOT NULL,
enderezo varchar(50),
telefono char(9),
);

SELECT * FROM Cliente;

CREATE TABLE Aplicacion
(
cod_aplicacion tinyint PRIMARY KEY IDENTITY (1,1) NOT NULL,
nome_aplicacion varchar(30),
CIF char(9) NOT NULL,
CONSTRAINT FKCIF Foreign key(CIF) references Cliente(CIF) on update cascade on delete no action,
);

SELECT * FROM Aplicacion;

CREATE TABLE Empregado
(
DNI char(9) PRIMARY KEY NOT NULL,
NSS char(9) NOT NULL,
Nome_empregado varchar(40) NOT NULL,
Enderezo varchar(50),
Telefono char(9),
Horas_extra tinyint,
CONSTRAINT dni_unq UNIQUE (dni),
cod_departamento tinyint NOT NULL,
cod_categoria tinyint NOT NULL,
CONSTRAINT FKDEPEMP Foreign key (cod_departamento) references Departamento(cod_departamento) on update cascade on delete no action,
CONSTRAINT FKCATEMP Foreign key (cod_categoria) references Categoria(cod_categoria) on update cascade on delete no action,
);

SELECT * FROM Empregado;

CREATE TABLE Proxecto
(
cod_proxecto tinyint IDENTITY (1,1) NOT NULL,
cod_aplicacion tinyint NOT NULL,
nome_proxecto varchar(30),
horas_asinadas tinyint ,
horas_reais tinyint,
PRIMARY KEY(cod_proxecto, cod_aplicacion),
CONSTRAINT FKAPPROX Foreign Key(cod_aplicacion) references Aplicacion(cod_aplicacion) on update cascade on delete cascade,

);

SELECT * FROM Proxecto;

CREATE TABLE Traballa
(
cod_aplicacion tinyint NOT NULL,
cod_proxecto tinyint NOT NULL, 
DNI char(9) NOT NULL,
PRIMARY KEY(cod_aplicacion, cod_proxecto,DNI),
CONSTRAINT FKPROXECTAPL_TRAB Foreign Key (cod_proxecto, cod_aplicacion) references Proxecto(cod_proxecto, cod_aplicacion) on update cascade on delete cascade,
CONSTRAINT FKDNITRAB Foreign Key (DNI) references Empregado(DNI) on update cascade on delete cascade,
);

SELECT * FROM Traballa;