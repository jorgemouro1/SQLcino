CREATE DATABASE a25jorgemc_empregados
go
use a25jorgemc_empregados
go

CREATE TABLE Empregado(
codemp smallint identity(1,1) NOT NULL,
nombre char(20) NOT NULL,
apellido1 char(20) NOT NULL,
apellido2 char(20) NOT NULL,
dirección char(40),
provincia char(30) default 'Pontevedra',
dni char(9) UNIQUE,
coddepto smallint NOT NULL,
salario MONEY default 800,
fecalta char(10),
dto smallint,

CONSTRAINT PKEMPREGADO Primary Key (codemp),
CONSTRAINT DNILIKE CHECK(dni like('[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][A-Z]')),
CONSTRAINT DATACHK CHECK(fecalta like('[0-3][0-9]/[0-1][0-9]/[1-2][0-9][0-9][0-9]'))
);

CREATE TABLE Departamento(
coddepto smallint identity (1,1),
depto char(30),
codjefe smallint,
presupuesto MONEY default 0,

CONSTRAINT PKDEPARTAMENTO Primary Key (coddepto),

);

CREATE TABLE Horas_extra(
codemp smallint,
fecha DATE,
num_horas smallint,

CONSTRAINT PKHORAS Primary Key (codemp, fecha),
);

DROP TABLE Horas_extra
ALTER TABLE Empregado ADD CONSTRAINT FKEMPRDEPT Foreign Key (coddepto) references Departamento
ALTER TABLE Departamento ADD CONSTRAINT FKDEPEMPR Foreign Key (codjefe) references Empregado(codemp)
ALTER TABLE Horas_extra ADD CONSTRAINT HEXTRAEMP Foreign Key (codemp) references Empregado
ALTER TABLE Empregado ALTER COLUMN coddepto smallint

SELECT * FROM Empregado;
SELECT * FROM Departamento;
SELECT * FROM Horas_extra;

INSERT INTO Empregado (nombre,apellido1,apellido2,dirección,provincia,dni,coddepto,salario,fecalta,dto) 
values ('pepe','sigma','feijoo','miraflores 22','pontevedra','47861231A',NULL,default,'12/10/2006',15);


delete from Empregado where nombre = 'pepe'
delete from Departamento where depto = 'RRHH'


INSERT INTO Departamento (depto,codjefe,presupuesto)
values ('RRHH',3,default);

alter table empregado add importe decimal(4,2);
select * from Empregado;
alter table empregado alter column  fecalta date
alter table empregado drop DATACHK 
alter table empregado add constraint fecha_actual_df  default GETDATE() for fecalta;

