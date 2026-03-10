CREATE TABLE Amigo
(
cod_ami char(2) NOT NULL,
Nome varchar(30) NOT NULL,
Enderezo varchar(40),
Telefono char(9) NOT NULL,
Presta char NOT NULL,
Regala char NOT NULL,

CONSTRAINT PKAMIGO Primary Key (cod_ami),
CONSTRAINT PRESTASN CHECK(Presta in('S','N')),
CONSTRAINT REGALASN CHECK(Regala in('S','N')),
CONSTRAINT CHKTLFN CHECK(Telefono LIKE'[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]' ),
);

CREATE TABLE Libreria
(
cod_lib char(2) NOT NULL,
Nome varchar(30) NOT NULL,
Enderezo varchar(40),
Telefono char(9) NOT NULL,
Persoa_cont varchar (30) NOT NULL,

CONSTRAINT PKLIBR Primary Key (cod_lib),
);

CREATE TABLE Editorial
(
cod_edi char(2) NOT NULL,
Nome varchar(30) NOT NULL,

CONSTRAINT PKEDITORIAL Primary Key (cod_edi),
);

CREATE TABLE Libro
(
cod_libro char(2) NOT NULL,
Titulo varchar(30) NOT NULL,
Data_adq DATETIME,
Año_edc SMALLINT,
Cod_Edi char (2) NOT NULL,
Prezo smallmoney,
Fot_ORI char NOT NULL,
Mer_REG char NOT NULL,
Esp_Can char,
cod_ami char(2),
cod_lib char(2),

CONSTRAINT PKLIBRO Primary Key (cod_libro),
CONSTRAINT FKLIBROEDIT Foreign Key (cod_edi) references Editorial on UPDATE CASCADE ON DELETE NO ACTION,
CONSTRAINT FOTMR CHECK(Fot_ORI in('M','R')),
CONSTRAINT MERREG CHECK(Mer_REG in('M','R')),
CONSTRAINT ESPEC CHECK(Esp_Can in('E','C')),
CONSTRAINT FKLIBROAMI Foreign Key (cod_ami) references Amigo ON UPDATE CASCADE ON DELETE NO ACTION,
CONSTRAINT FKLIBROLIBRE Foreign Key (cod_lib) references Libreria ON UPDATE CASCADE ON DELETE NO ACTION,
);

CREATE TABLE Autor
(
cod_autor char(2) NOT NULL,
Nome varchar(30) NOT NULL,

CONSTRAINT PKAUTOR Primary Key (cod_autor),
);

CREATE TABLE Libro_Autor
(
cod_autor char(2) NOT NULL,
cod_libro char(2) NOT NULL,

CONSTRAINT PKLIBROAUTOR Primary Key(cod_autor, cod_libro),
CONSTRAINT FKLIBRO_AUTORAUTOR Foreign Key(cod_autor) references Autor on UPDATE CASCADE ON DELETE NO ACTION,
CONSTRAINT FKLIBRO_AUTORLIBRO Foreign Key(cod_libro) references Libro on UPDATE CASCADE ON DELETE CASCADE,
);

CREATE TABLE Prestamo
(
cod_ami_pre char(2) NOT NULL,
cod_libro char(2) NOT NULL,
Data_Pre date,
Data_Dev date,

CONSTRAINT PKPRESTAMO Primary Key (cod_ami_pre, cod_libro),
CONSTRAINT FKPRESTAMIGO Foreign Key (cod_ami_pre) references Amigo on UPDATE CASCADE ON DELETE CASCADE,
CONSTRAINT FKPRESTAMOLIBRO Foreign Key (cod_libro) references Libro ,
);

CREATE TABLE Indice
(
cod_libro char (2) NOT NULL,
cod_tit char (2) NOT NULL,
Texto_tit varchar(30) NOT NULL,
Paxina varchar(4) NOT NULL,
cod_LPai char(2),
cod_Tpai char(2),

CONSTRAINT PKINDICE Primary Key (cod_libro, cod_tit),
CONSTRAINT FKINDICEPAI Foreign Key (cod_LPai, cod_Tpai) references Indice,
CONSTRAINT FKINDICELIBRO Foreign Key (cod_libro) references Libro,
);