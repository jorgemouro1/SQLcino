
CREATE TABLE Modelo
(
cod_modelo char (2) NOT NULL,
nome_modelo varchar (20) NOT NULL,
marca varchar (20) NOT NULL,
potencia smallint,

CONSTRAINT PKMODELO Primary Key (cod_modelo),
);

CREATE TABLE Taxi
(
matricula char(7) NOT NULL,
data_merca date,
prezo smallmoney,
cod_modelo char(2) NOT NULL,

CONSTRAINT PKTAXI Primary Key (matricula),
CONSTRAINT FKMODELO Foreign Key (cod_modelo) references Modelo on UPDATE CASCADE ON DELETE CASCADE,
CONSTRAINT CHKMATRICULA CHECK(matricula LIKE'[0-9][0-9][0-9][0-9][A-Z][A-Z][A-Z]'),
CONSTRAINT DATA2000TAXI CHECK(data_merca>='[2000-01-01]' and data_merca <= GETDATE()),
);

CREATE TABLE Garaxe
(
cod_garaxe char(2) NOT NULL,
enderezo varchar(30) DEFAULT 'DESCOÑECIDO' NOT NULL,
num_prazas smallint,

CONSTRAINT PKGARAXE Primary Key (cod_garaxe),
);

CREATE TABLE Chofer
(
NIF char(9) NOT NULL,
nome varchar(20) NOT NULL,
apelidos varchar (30) NOT NULL,

CONSTRAINT PKCHOFER Primary Key (NIF),
CONSTRAINT CHKNIF CHECK(NIF LIKE'[0-9][0-9][0-9][0-9][0-9][0-9][A-Z][A-Z][A-Z]'),

);

CREATE TABLE Incidente
(
matricula char(7) NOT NULL,
data_ date NOT NULL,
hora time NOT NULL,
tipo varchar(20) NOT NULL,
concepto varchar(30) ,
custe smallmoney,

CONSTRAINT PKINCIDENTE Primary Key (matricula,data_,hora,tipo),
CONSTRAINT FKINCIDENTEMATRICULA Foreign Key (matricula) references Taxi on UPDATE CASCADE ON DELETE CASCADE,
CONSTRAINT DATA2000INCIDENTE CHECK(data_>='[2000-01-01]' and data_ <= GETDATE()),

);

CREATE TABLE Gardase
(
matricula char(7) NOT NULL,
cod_garaxe char(2) NOT NULL,
data_inicio datetime2 NOT NULL,
data_fin datetime2 NOT NULL,
praza smallint NOT NULL,
horas as DATEDIFF(hour,data_inicio,data_fin) ,

CONSTRAINT DATA2000GARDASE CHECK(data_inicio>='[2000-01-01]' and data_inicio <= GETDATE()),
CONSTRAINT DATA2000GARDASE2 CHECK(data_fin>=data_inicio and data_inicio <= GETDATE()),
CONSTRAINT PKGARDASE Primary Key (matricula, cod_garaxe, data_inicio),
CONSTRAINT FKGARDASEMATRICULA Foreign Key(matricula) references Taxi on UPDATE CASCADE ON DELETE CASCADE,
CONSTRAINT FKGARDASEGARAXE Foreign Key(cod_garaxe) references Garaxe ON UPDATE CASCADE ON DELETE CASCADE,
);


CREATE TABLE Servizo
(
matricula char(7) NOT NULL,
NIF char(9) NOT NULL,
data_ini date NOT NULL,
hora_ini time NOT NULL,
data_fin date,
hora_fin time,
lugar_ini varchar(20) NOT NULL,
lugar_fin varchar(20),
prezo smallmoney,

CONSTRAINT DATA2000SERVIZO1 CHECK(data_ini>='[2000-01-01]' and data_ini <= GETDATE()),
CONSTRAINT DATA2000SERVIZO2 CHECK(data_fin>=data_ini),
CONSTRAINT PKSERVIZO Primary Key (matricula,NIF,data_ini,hora_ini),
CONSTRAINT FKSERVIZOMATRICULA Foreign Key (matricula) references Taxi on UPDATE CASCADE ON DELETE CASCADE,
CONSTRAINT FKSERVIZOCHOFER Foreign Key (NIF) references Chofer on UPDATE CASCADE ON DELETE CASCADE,
);


CREATE TABLE Acidente
(
matricula char(7) NOT NULL,
NIF char(9) NOT NULL,
data_ date NOT NULL,
hora time NOT NULL,
lugar varchar(20),
custe smallmoney,

CONSTRAINT DATA2000ACIDENTE CHECK(data_>='[2000-01-01]' and data_<= GETDATE()),
CONSTRAINT PKACIDENTE Primary Key (matricula, NIF,data_,hora),
CONSTRAINT FKACIDENTETAXI Foreign Key (matricula) references Taxi on UPDATE CASCADE ON DELETE CASCADE,
CONSTRAINT FKACIDENTECHOFER Foreign Key (NIF) references Chofer on UPDATE CASCADE ON DELETE CASCADE,
);

INSERT INTO Modelo(cod_modelo, nome_modelo, marca, potencia)
VALUES(1A, )
