-- ALMACEN_24
-- Tenemos un almac?n de material y productos de Oficina repartida en varias localidades.
-- Dada la siguiente base de datos realiza las consultas y modificaciones que se proponen


CREATE DATABASE a25jorgemc_ALMACEN_25;
GO
USE a25jorgemc_ALMACEN_25;


CREATE TABLE DEPARTAMENTOS
( IDDepartamento TINYINT,
  Nombre 		 VARCHAR(30),
  Localidad 	 VARCHAR(10),
 PRIMARY KEY (IDDepartamento)
 );
 
CREATE TABLE EMPLEADOS
( IDEmpleado	 INT,
  Nombre 		 VARCHAR(30),
  Oficio 		 VARCHAR(10),
  Director		 INT,
  FechaAlta 	 DATE,
  Salario 		 SmallMoney,
  Comision 		 DECIMAL(4,2),
  IDDepartamento TINYINT,  
  PRIMARY KEY (IDEmpleado),
  CONSTRAINT IDDirector FOREIGN KEY (DIRECTOR) REFERENCES EMPLEADOS(IDEmpleado),
  FOREIGN KEY (IDDepartamento) REFERENCES DEPARTAMENTOS(IDDepartamento)  ON DELETE SET NULL
);
 
CREATE TABLE CLIENTES
(IDCliente		INT,
 Nombre 		VARCHAR(25),
 Localidad      VARCHAR(14),
 IDComercial    INT,
 Debe			Money,
 Haber			Money,
 Credito    	SmallMoney,
 PRIMARY KEY (IDCliente),
 FOREIGN KEY (IDComercial) REFERENCES EMPLEADOS(IDEmpleado) ON DELETE SET NULL
);
 
CREATE TABLE PRODUCTOS
(IDProducto  		INT,
 Descripcion  		VARCHAR(30),
 PrecioActual 		MONEY,
 Stock				INT,
 PRIMARY KEY (IDProducto) 
);
 
CREATE TABLE PEDIDOS
(IDPedido      	INT IDENTITY(1000,1),
 IDProducto		INT,
 IDCliente 		INT,
 Unidades 	    INT,
 Fecha_pedido   DATE,
 PRIMARY KEY (IDPedido),
 FOREIGN KEY (IDProducto) REFERENCES PRODUCTOS(IDProducto) ON DELETE CASCADE,
 FOREIGN KEY (IDCliente) REFERENCES CLIENTES(IDCliente) ON DELETE CASCADE 
);
 
-- DEPARTAMENTOS
INSERT INTO DEPARTAMENTOS VALUES(10, 'CONTABILIDAD', 'BARCELONA');
INSERT INTO DEPARTAMENTOS VALUES(20, 'INVESTIGACION', 'VALENCIA');
INSERT INTO DEPARTAMENTOS VALUES(30, 'COMERCIAL',     'MADRID'); 
INSERT INTO DEPARTAMENTOS VALUES(40, 'PRODUCCION',    'SEVILLA');
INSERT INTO DEPARTAMENTOS VALUES(50, 'MONTAJE',    'SEVILLA');

-- EMPLEADOS
INSERT INTO EMPLEADOS VALUES (7839,'REY FRANCISCO', 'PRESIDENTE', NULL, '1981-11-17',6000,   NULL, NULL);
INSERT INTO EMPLEADOS VALUES (7698,'GARRIDO MARIA', 'DIRECTOR',  7839, '1984-05-01',3850.12,NULL, 30);
INSERT INTO EMPLEADOS VALUES (7782,'MARTINEZ ANA',  'DIRECTOR',  7839, '1985-06-09',2450,   NULL, 10);
INSERT INTO EMPLEADOS VALUES (7499,'ALONSO JOS?',   'VENDEDOR',  7698, '1982-02-23',1400,   0.04,30);
INSERT INTO EMPLEADOS VALUES (7521,'LOPEZ PACO',    'EMPLEADO',  7782, '1981-05-08',1350.50,NULL,10);      
INSERT INTO EMPLEADOS VALUES (7654,'PAZ MARTIN',    'VENDEDOR',  7698, '1984-09-28',1500,   0.16, 30);
INSERT INTO EMPLEADOS VALUES (7844,'CALVO JUAN',    'VENDEDOR',  7698, '1985-09-08',1800,   0,    30);
INSERT INTO EMPLEADOS VALUES (7876,'GIL ROCIO',     'ANALISTA',  7782, '1987-05-06',3350,   NULL, 20);
INSERT INTO EMPLEADOS VALUES (7900,'JIMENEZ MARIO', 'EMPLEADO',  7782, '1983-03-24',1400,   NULL, 20);	
INSERT INTO EMPLEADOS VALUES (7901,'PEREZ JUAN', 'DIRECTOR',  7839, '1978-11-23', 3850.12, NULL, 30);

-- CLIENTES
INSERT INTO CLIENTES VALUES (101, 'DISTRIBUCIONES GOMEZ', 'MADRID', 7499, 0,0,5000);
INSERT INTO CLIENTES VALUES (102, 'LOGITRONICA S.L', 'BARCELONA', 7654,0,0,5000);
INSERT INTO CLIENTES VALUES (103, 'INDUSTRIAS LACTEAS S.A.', 'LAS ROZAS', 7844,0,0, 10000);
INSERT INTO CLIENTES VALUES (104, 'TALLERES ESTESO S.A.', 'SEVILLA', 7654, 0, 0, 5000);
INSERT INTO CLIENTES VALUES (105, 'EDICIONES SANZ', 'BARCELONA', 7499, 0,0,5000);
INSERT INTO CLIENTES VALUES (106, 'SIGNOLOGIC S.A.', 'MADRID', 7654,0,0,5000);
INSERT INTO CLIENTES VALUES (107, 'MARTIN Y ASOCIADOS S.L.', 'ARAVACA' , 7844,0,0, 10000);
INSERT INTO CLIENTES VALUES (108, 'MANUFACTURAS ALI S.A.', 'SEVILLA', 7654, 0, 0, 5000);
INSERT INTO CLIENTES VALUES (109, 'EDICIONES PEREZ', NULL, 7499, 0,0,4000);
INSERT INTO CLIENTES VALUES (110, 'TALLERES ARAUJO', NULL, 7499, 0,0,2000);

-- PRODUCTOS
INSERT INTO PRODUCTOS VALUES (10,'MESA DESPACHO MOD. GAVIOTA', 550, 50);
INSERT INTO PRODUCTOS VALUES (20, 'SILLA DIRECTOR MOD. BUFALO', 670, 25);
INSERT INTO PRODUCTOS VALUES (30, 'ARMARIO NOGAL DOS PUERTAS', 460, 20);
INSERT INTO PRODUCTOS VALUES (40, 'MESA MODELO UNI?N',340, 15);
INSERT INTO PRODUCTOS VALUES (50, 'ARCHIVADOR CEREZO',1050, 20);
INSERT INTO PRODUCTOS VALUES (60, 'CAJA SEGURIDAD MOD B222', 280, 15);
INSERT INTO PRODUCTOS VALUES (70, 'DESTRUCTORA DE PAPEL A3',450, 25);
INSERT INTO PRODUCTOS VALUES (80, 'MODULO ORDENADOR MOD. ERGOS', 550, 25);

--PEDIDOS
INSERT INTO PEDIDOS VALUES( 20, 103, 3, '2017-10-06');
INSERT INTO PEDIDOS VALUES( 50, 106, 2, '2017-10-06');
INSERT INTO PEDIDOS VALUES( 10, 101, 4, '2016-10-07');
INSERT INTO PEDIDOS VALUES( 20, 105, 4, '2015-10-16');
INSERT INTO PEDIDOS VALUES( 40, 106, 8, '2016-10-20');
INSERT INTO PEDIDOS VALUES( 30, 105, 2, '2017-10-20');
INSERT INTO PEDIDOS VALUES( 70, 103, 3, '2016-11-03');
INSERT INTO PEDIDOS VALUES( 50, 101, 2, '2016-11-06');
INSERT INTO PEDIDOS VALUES( 10, 106, 6, '2017-11-16');
INSERT INTO PEDIDOS VALUES( 20, 105, 2, '2016-11-26');
INSERT INTO PEDIDOS VALUES( 40, 102, 3, '2016-12-08');
INSERT INTO PEDIDOS VALUES( 30, 106, 2, '2017-12-15');
INSERT INTO PEDIDOS VALUES( 10, 105, 3, '2017-12-06');
INSERT INTO PEDIDOS VALUES( 30, 106, 2, '2017-12-06');
INSERT INTO PEDIDOS VALUES( 20, 101, 4, '2017-01-07');
INSERT INTO PEDIDOS VALUES( 70, 105, 4, '2018-01-16');
INSERT INTO PEDIDOS VALUES( 20, 105, 6, '2018-01-20');
;

SELECT * FROM DEPARTAMENTOS;
SELECT * FROM EMPLEADOS;
SELECT * FROM CLIENTES;
SELECT * FROM PRODUCTOS;
SELECT * FROM PEDIDOS;
 

/****************************************************/
/******* FUNCIONES AGREGADO Y AGRUPACION ************/
/****************************************************/


-- 1. Visualizar todos los Oficios y el número de EMPLEADOS de la empresa que los desempeñan
select * from empleados

select oficio, count(IDEmpleado) as num_empleados
from empleados 
group by Oficio;

-- 2. Visualizar todos los Oficios y el n?mero de EMPLEADOS de la empresa que lo desempeñan,
-- siempre que sean más de uno
select * from empleados

select oficio, count(IDEmpleado) as num_empleados
from empleados 
group by Oficio
having count(IDEmpleado)>1;

-- 3. Hallar el gasto salarial (salario + comision) anual de la empresa, suponiendo 14 pagas
select * from EMPLEADOS

select sum((salario+salario*comision)*14) as gasto_anual
from empleados 

-- 4. Obtener el número de EMPLEADOS que hay por cada Oficio en cada departamento de la empresa
select * from EMPLEADOS
select * from DEPARTAMENTOS

select oficio, count(IDEmpleado) as num_empleados, IDDepartamento
from empleados
group by IDDepartamento, Oficio
order by IDDepartamento

-- 5. Calcular el n?mero de Oficios distintos que hay en el departamento 30 de la tabla de EMPLEADOS
 
 select * from empleados
 select * from DEPARTAMENTOS

select count(distinct(oficio))as num_oficios
from empleados
group by IDDepartamento
having IDDepartamento = 30;


-- 6. Obtener los salarios medios por departamento
 
 select * from DEPARTAMENTOS
 select * from empleados

 select IDDepartamento, AVG(salario) as salario_medio
 from EMPLEADOS
 group by IDDepartamento
 having IDDepartamento is not null
 
-- 7. Obtener para cada departamento, cuantos DIRECTORES hay.
 select * from empleados
 select * from DEPARTAMENTOS
 
select IDDepartamento, count(Oficio) as num_directores
from EMPLEADOS
group by Oficio, IDDepartamento
having Oficio = 'DIRECTOR'

-- 8. Obtener, para cada departamento, cuantos DIRECTORES hay en ese departamento y cual es su salario medio.

select * from DEPARTAMENTOS
select * from EMPLEADOS

select IDDepartamento, count(Oficio) as num_directores, avg(Salario) as salario_medio
from empleados
group by IDDepartamento, Oficio
having Oficio = 'DIRECTOR'
 
-- 9. Obtener el total de euros que hay invertidos entre todos los productos disponibles
select * from PRODUCTOS

select sum(PrecioActual*Stock) as total_invertido
from PRODUCTOS

--10. Visualizar las unidades totales vendidas de cada producto a cada cliente, 
--mostrando el n?mero de producto, el n?mero de cliente y la suma de las unidades

select * from productos
select * from clientes
select * from pedidos

select IDProducto, IDCliente, sum(Unidades) as unidades_totales
from PEDIDOS
group by IDProducto, IDCliente
order by IDProducto

--11. Obtener las fechas de pedido de los productos, del pedido más antiguo y el más reciente de cada producto, 
--mostrando también el n?mero de producto correspondiente
select * from pedidos
select * from PRODUCTOS

select Distinct IDProducto, max(Fecha_pedido) as fecha_maxima, min(Fecha_pedido) as fecha_minima
from pedidos
group by IDProducto
order by IDProducto


--12. Obtener los n?meros de cliente de los dos clientes con mayor n?mero de pedidos, 
--indicando tambi?n cuantos pedidos han hecho.
 select * from CLIENTES
 select * from PEDIDOS

select top(2) IDCliente, sum(unidades) as unidades_totales
from PEDIDOS
group by IDCliente
order by unidades_totales desc

--13. Obtener las localidades en las que haya m?s de un cliente, visulizando cuantos clientes hay.

select * from CLIENTES

select Localidad, count(IDCliente) as total_clientes
from CLIENTES
group by Localidad
having Localidad is not null
and count(IDCliente)>1

--14. Listar los n?meros de cliente que tengan m?s de dos pedidos, ordenado por cantidad de pedidos
select * from pedidos

select IDCliente, count(IDPedido) as pedidos_totales
from PEDIDOS
group by IDCliente
having count(IDPedido)>2
order by pedidos_totales

--15. Obtener los datos de los 4 productos de los que m?s unidades se han vendido, 
--visualizando el n?mero de producto y las unidades vendidas
select * from PRODUCTOS
select * from pedidos

select top(4) IDProducto, sum(Unidades) as unidades_totales
from PEDIDOS
group by IDProducto
order by unidades_totales desc

--16. Obtener el total de unidades por producto que hay entre todos los pedidos, 
-- visualizando el n?mero de producto, la descripci?n y la suma de todas las unidades.
select * from productos
select * from pedidos

select Pedidos.IDProducto, sum(unidades) as unidades_totales, descripcion
from pedidos left join PRODUCTOS
on pedidos.IDProducto = productos.IDProducto
group by pedidos.IDProducto, Descripcion
order by IDProducto

--17. Obtener los salarios medios por departamento, ordenados descendentemente por dicho importe, 
-- cuando dichos salarios medios sean inferiores a 3000 euros
 
 select * from DEPARTAMENTOS
 select * from EMPLEADOS

select IDDepartamento, avg(salario) as salario_medio
from EMPLEADOS
group by IDDepartamento
having avg(salario)<3000
order by salario_medio desc

--18. Obtener los salarios medios por DEPARTAMENTOS de los vendedores y cu?ntos hay en cada departamento, 
--siempre que ese salario medio sea mayor de 1.200
 select * from DEPARTAMENTOS
 select * from EMPLEADOS

 select IDDepartamento, AVG(salario) as salario_medio, count(IDEmpleado) as num_vendedores
 from EMPLEADOS
 group by IDDepartamento, Oficio
 having avg(Salario)>1200 and
 Oficio = 'Vendedor'

--19. Obtener el n?mero de departamento con mayor salario medio de sus EMPLEADOS, 
--visualizando tambi?n el valor del salario medio correspondiente.
select * from DEPARTAMENTOS
select * from EMPLEADOS

select top(1) IDDepartamento, avg(salario) as salario_medio 
from EMPLEADOS
group by IDDepartamento
having IDDepartamento is not null
order by salario_medio desc

--20. Obtener aquellos IDs de productos de los que se ha realizado más de un pedido 
--con la fecha de pedido anterior a 1 de enero del 2017.

select * from PEDIDOS

select IDProducto, count(IDProducto) as num_veces_pedido
from PEDIDOS
group by IDProducto, Fecha_pedido
having count(IDProducto)>1 and
Fecha_pedido<'2017-01-01'

/****************************************************/
/*************** SUBCONSULTAS ***********************/
/****************************************************/

--1. Listar los nombres y c?digos de los DEPARTAMENTOS en los que haya EMPLEADOS.
 select * from DEPARTAMENTOS
 select * from EMPLEADOS

 select distinct IDDepartamento, Nombre
 from DEPARTAMENTOS
 where IDDepartamento in (select IDDepartamento
						from EMPLEADOS
						where Oficio = 'Empleado')
						
--2. Listar los nombres y c?digos de los DEPARTAMENTOS en los que no haya EMPLEADOS.
 select * from DEPARTAMENTOS
 select * from EMPLEADOS

 select distinct IDDepartamento, Nombre
 from DEPARTAMENTOS
 where IDDepartamento not in (select IDDepartamento
						from EMPLEADOS
						where Oficio = 'Empleado')


--3-. Obtener los datos del pedido m?s reciente.
 select * from PEDIDOS

 select *
 from PEDIDOS
 where Fecha_pedido = (select max(Fecha_pedido) as fecha_reciente
						from PEDIDOS)

--4. Pare el departamento de COMERCIAL, visualizar para cada Oficio la suma de los salarios de los EMPLEADOS
 select * from EMPLEADOS
 select * from DEPARTAMENTOS

	select IDdepartamento, oficio, sum(Salario) as salario_total
	from EMPLEADOS
	group by IDDepartamento, Oficio
	having IDDepartamento =(select IDDepartamento
							from DEPARTAMENTOS
							where Nombre = 'Comercial')


--5. Obtener un listado con el n?mero y nombre de los clientes atendidos por el vendedor con nombre 'CALVO'.
 select * from CLIENTES
 select * from EMPLEADOS

 select IDCliente, Nombre
 from CLIENTES
 where IDComercial in (select IDEmpleado
						from EMPLEADOS
						where Nombre = 'CALVO JUAN');

--6. Obtener un listado con los n?meros de pedido, n?meros de producto y fecha de los pedidos 
--realizados por el cliente con nombre 'EDICIONES SANZ'.
 
select * from PEDIDOS
select * from PRODUCTOS
select * from CLIENTES

select IDPedido, IDProducto, Fecha_pedido
from PEDIDOS
where IDCliente in (select IDCliente
					from CLIENTES
					where Nombre = 'EDICIONES SANZ');

--7. Visualizar los datos del producto m?s caro.
select * from PRODUCTOS

select * 
from PRODUCTOS
where PrecioActual = (select max(PrecioActual)
						from PRODUCTOS
						);
 
--8. Obtener los vendedores(comerciales) con dos o m?s clientes asignados.


--9. Seleccionar aquellos EMPLEADOS cuyo salario sea menor a la media de los salarios de su departamento.


--10. Obtener los nombres y las localidades de los clientes que tengan realizado pedidos.
 

--11. Visualizar los vendedores con clientes que no tengan ning?n pedido.
 


--12. Conseguir el nombre y Oficios de los EMPLEADOS del departamento 10 cuyo Oficio sea id?ntico al de cualquiera de los EMPLEADOS 
-- del departamento de COMERCIAL.


	
--13. Seleccionar el departamento en el que trabaja el empleado con mayor salario, visualizando el nombre del departamento.



--14. Obtener los datos del producto con m?s unidades en los pedidos de los clientes.
 

/****************************************************/
/********** CONSULTAS MULTITABLA ********************/
/****************************************************/

--1. Obtener un listado de clientes, indicando el n?mero de cliente y su nombre, y el n?mero y nombre de sus vendedores.
 

--2. Listar todos los pedidos realizados con la descripci?n del producto y el nombre del cliente en lugar de sus n?meros.
 

--3. Obtener una lista de los pedidos con la descripci?n del producto y el nombre del cliente de los clientes de MADRID.
 

--4. Visualizar el nombre del departamento, la fecha de alta, el apellido, el oficio y el nombre de localidad de aquellos trabajadores 
--que est?n en un departamento ubicado en una localidad que no contenga ninguna C en su nombre.
 

--5. Obtener una lista de los nombres de los clientes con el importe acumulado de sus pedidos.



--6. Obtener una lista de los pedidos con la descripci?n del producto y el nombre del cliente clasificados por el n?mero del cliente.



--7. Obtener los nombres de los EMPLEADOS y los nombres de sus DEPARTAMENTOS, 
--para aquellos EMPLEADOS que no son del departamento COMERCIALES y que entraron en la empresa despu?s del 1 de enero de 82.


--8. Obtener una lista de los apellidos de los vendedores con el importe acumulado de sus pedidos.


--9. Realizar un listado de los EMPLEADOS cuyo oficio es EMPLEADO, que incluir? su id de empleado, el nombre y el salario anual,
-- sabiendo que el salario anual es el salario multiplicado por 14, e incluyendo en este listado el nombre del director del empleado.


--10. Visualizar los productos con el n?mero total de pedidos, las unidades totales vendidas, y el precio unidad de cada uno de ellos incluyendo los que no tienen pedidos (en este caso se mostrar? un 0 en el total unidades vendidas)


--11. Obtener el n?mero de pedidos por producto, visualizando el n?mero de producto, su descripci?n y el n?mero de pedidos correspondiente.


--12. Visualizar los nombres de los clientes y la cantidad de pedidos realizados, incluyendo los que no hayan realizado ning?n pedido.



--13. Realizar un listado de todos los productos con su descripci?n y el importe total (unidades totales por el precio unidad) de cada uno de ellos. Deben mostrarse todos los productos incluidos los que no tiene pedidos y en este caso en importe total se mostrar? un 0.


--14. Visualizar los apellidos de los EMPLEADOS y el n?mero de clientes que tienen, visualizando todos los EMPLEADOS de la empresa tengan o no clientes asignados


 