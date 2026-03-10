--Descricion:
	--Os Campos son os seguintes:
	
	--Taboa  TCENTR(Centro)

	--NUMCE (N?mero do Centro de traballo)
	--NOMCE (Nome do Centro de traballo)
	--SE�AS (Direcci?n do Centro de traballo)


	--T?boa TDEPTO (Departamento)

	--	NUMDE (N?mero de departamento)
	--	NUMCE (N?mero de centro ? que esta asignado)
	--	DIREC (N?mero de empregado que o dirixe)
	--	TIDIR (Tipo de director codificado P:Permanente, F:En Funci?ns)
	--	PRESU (Presuposto anual do departamento, millones de pesetas)
	--	DEPDE (N?mero do departamento do que depende)
	--	NOMDE (Nome enteiro do departamento)


	--T?boa TEMPLE(empregados)

	--	NUMEM (N?mero de empregado)
	--	NUMDE (N?mero de departamento ao que pertence)
	-- 	EXTEL (Extensi?n telef?nica)
	-- 	FECNA (Fecha de Nacemento)
	-- 	FECIN (Fecha de inicio na empresa)
	-- 	SALAR (Salario, miles de pesetas)
	-- 	COMIS (Comisi?ns, miles de pesetas)
	-- 	NUMHI (N?mero de fillos)
	-- 	NOMEM (Nome do empregado)

--O SALARIO ref?rese a columna SALAR, mentres que o SOLDO ou SALARIO TOTAL, ? suma de SALAR m?is COMIS.


--Creaci?n:


-- DataBase
		DROP DATABASE IF EXISTS empleados_2025;
		GO
		CREATE DATABASE a25jorgemc_empleados_2025;
		GO
		USE a25jorgemc_empleados_2025;


-- Tables



		CREATE TABLE TCENTR (
		  NUMCE INT			NOT NULL,
		  NOMCE VARCHAR(255)	NULL,
		  SEÑAS VARCHAR(255)	NULL,
		  PRIMARY KEY (NUMCE)
		);


		CREATE TABLE TDEPTO (
		  NUMDE INT			NOT NULL,
		  NUMCE INT			NULL,
		  DIREC INT			NULL,    ---Es una FK, que no pongo pues aun no tengo creada la tabla.
		  TIDIR VARCHAR(1)	NULL,
		  PRESU DECIMAL(19, 4)	NULL,
		  DEPDE INT			NULL,
		  NOMDE VARCHAR(50)	NULL,
		  PRIMARY KEY (NUMDE),
		  Foreign key (NUMCE) references TCENTR(NUMCE),
		  Foreign key (DEPDE) references TDEPTO(NUMDE)
		);





		CREATE TABLE TEMPLE (
		  NUMEM INT				NOT NULL,
		  NUMDE INT				NULL,
		  EXTEL INT				NULL,
		  FECNA DATE		NULL,
		  FECIN DATE		NULL,
		  SALAR DECIMAL(19, 4)	NULL,
		  COMIS DECIMAL(19, 4)	NULL,
		  NUMHI TINYINT			NULL,
		  NOMEM VARCHAR(255)	NULL,
		  PRIMARY KEY (NUMEM),
		  Foreign key (NUMDE) references TDEPTO(NUMDE)
		  );


 
-- INSERT


-- CENTROS			      NUMCE  NOMCE 					    SE?AS 
--------------------------------------------------------------------------------------------
INSERT INTO TCENTR VALUES (10, 	'SEDE CENTRAL',				'C. ALCALA, 820, MADRID');
INSERT INTO TCENTR VALUES (20, 	'RELACION CON CLIENTES', 	'C. ATOCHA, 405, MADRID');

select * from tcentr

-- DEPARTAMENTOS	     NUMDE NUMCE DIREC TIDIR PRESU    DEPDE   NOMDE
--------------------------------------------------------------------------------------------
INSERT INTO TDEPTO VALUES (110,  20, 180,  'P',   15,	   100,  'DIRECC. COMERCIAL');
INSERT INTO TDEPTO VALUES (122,  10, 350,  'P',   6, 	   120,  'PROCESO DE DATOS');
INSERT INTO TDEPTO VALUES (100,  20, 260,  'P',   12,      NULL, 'DIRECCION GENERAL');
INSERT INTO TDEPTO VALUES (111,  20, 180,  'F',   11,	   110,  'SECTOR INDUSTRIAL');
INSERT INTO TDEPTO VALUES (112,  20, 270,  'P',   9, 	   110,  'SECTOR SERVICIOS');
INSERT INTO TDEPTO VALUES (120,  10, 150,  'F',   3, 	   100,  'ORGANIZACI?N');
INSERT INTO TDEPTO VALUES (121,  10, 150,  'P',   2, 	   120,  'PERSONAL');
INSERT INTO TDEPTO VALUES (130,  10, 310,  'P',   2, 	   100,  'FINANZAS');
INSERT INTO TDEPTO VALUES (140,  10, NULL,  NULL, NULL,	   100,	 'MARKETING');

-- Cuidado al insertar la Direccion General primero y luego todos sus dependientes.
select * from TDEPTO


-- EMPREGADOS	           NUMEM NUMDE EXTEL FECNA		 FECIN		  SALAR COMIS	NUMHI	NOMEM
-----------------------------------------------------------------------------------------------------------
INSERT INTO TEMPLE VALUES (110, 112,  350, '10-11-1929', '15-02-1950', 987,  NULL,   3,     'PONS, CESAR');
INSERT INTO TEMPLE VALUES (120, 112,  840, '09-06-1935', '01-10-1968', 350,  110,    2,     'LASA, MAYO');
INSERT INTO TEMPLE VALUES (130, 112,  810, '09-09-1945', '01-02-1969', 290,  110,    2,     'TEROL, LUCIANO');
INSERT INTO TEMPLE VALUES (150, 121,  340, '10-08-1930', '15-01-1948', 440,  NULL,   0,     'PEREZ, JULIO');
INSERT INTO TEMPLE VALUES (160, 110,  740, '09-07-1939', '11-11-1968', 310,  110,    2,     'AGUIRRE, AUREO');
INSERT INTO TEMPLE VALUES (180, 110,  508, '18-10-1934', '18-03-1956', 480,  50,     2,     'PEREZ, MARCOS');
INSERT INTO TEMPLE VALUES (190, 121,  350, '12-05-1932', '11-02-1962', 300,  NULL,   4,     'VEIGA, JULIANA');
INSERT INTO TEMPLE VALUES (210, 100,  200, '28-09-1940', '22-01-1959', 380,  0,      2,     'GALVEZ, PILAR');
INSERT INTO TEMPLE VALUES (240, 111,  760, '26-02-1942', '24-02-1966', 280,  100,    3,     'SANZ, LAVINIA');
INSERT INTO TEMPLE VALUES (250, 100,  250, '27-10-1946', '01-03-1967', 450,  0,      0,     'ALBA, ADRIANA');
INSERT INTO TEMPLE VALUES (260, 100,  220, '03-12-1943', '12-07-1968', 720,  0,      6,     'LOPEZ, ANTONIO');
INSERT INTO TEMPLE VALUES (270, 112,  800, '21-05-1945', '10-10-1966', 380,  80,     3,     'GARCIA, OCTIAVIO');
INSERT INTO TEMPLE VALUES (280, 130,  410, '11-01-1948', '08-10-1971', 290,  0,      5,     'FLOR, DOROTEA');
INSERT INTO TEMPLE VALUES (285, 122,  620, '25-10-1949', '15-02-1968', 380,  0,      0,     'P0LO, OTILIA');
INSERT INTO TEMPLE VALUES (290, 120,  910, '30-11-1947', '14-02-1968', 270,  0,      3,     'GIL, GLORIA');
INSERT INTO TEMPLE VALUES (310, 130,  480, '21-11-1946', '15-01-1971', 420,  0,      0,     'GARCIA, AUGUSTO');
INSERT INTO TEMPLE VALUES (320, 122,  620, '25-12-1957', '05-02-1978', 405,  0,      2,     'SANZ, CORNELIO');
INSERT INTO TEMPLE VALUES (330, 112,  850, '19-08-1948', '01-03-1972', 280,  90,     0,     'DIEZ, AMELIA');
INSERT INTO TEMPLE VALUES (350, 122,  610, '13-04-1949', '10-09-1984', 450,  0,      1,     'CAMPS, AURELIO');
INSERT INTO TEMPLE VALUES (360, 111,  750, '29-10-1958', '10-10-1968', 250,  100,    2,     'LARA, DORINDA');
INSERT INTO TEMPLE VALUES (370, 121,  360, '22-06-1967', '20-01-1987', 190,  0,      1,     'RUIZ, FABIOLA');
INSERT INTO TEMPLE VALUES (380, 112,  880, '30-03-1968', '01-01-1988', 180,  0,      0,     'MARTIN, MICAELA');
INSERT INTO TEMPLE VALUES (390, 110,  500, '19-02-1966', '08-10-1986', 215,  0,      1,     'MORAN, CARMEN');
INSERT INTO TEMPLE VALUES (400, 111,  780, '18-08-1969', '01-11-1987', 185,  0,      0,     'LARA, LUCRECIA');
INSERT INTO TEMPLE VALUES (410, 122,  660, '14-07-1968', '13-10-1988', 175,  0,      0,     'MU?OZ, AZUCENA');
INSERT INTO TEMPLE VALUES (420, 130,  450, '22-10-1966', '19-11-1988', 400,  0,      0,     'FIERRO, CLAUDIA');
INSERT INTO TEMPLE VALUES (430, 122,  650, '26-02-1967', '19-11-1988', 210,  0,      1,     'MORA, VALERIANA');
INSERT INTO TEMPLE VALUES (440, 111,  760, '26-09-1966', '28-02-1986', 210,  100,    0,     'DURAN, LIVIA');
INSERT INTO TEMPLE VALUES (450, 112,  880, '21-10-1966', '28-02-1986', 210,  100,    0,     'PEREZ, SABINA');
INSERT INTO TEMPLE VALUES (480, 111,  760, '04-04-1965', '28-02-1986', 210,  100,    1,     'PINO, DIANA');
INSERT INTO TEMPLE VALUES (490, 112,  880, '06-06-1964', '01-01-1988', 180,  100,    0,     'TORRES, HORACIO');
INSERT INTO TEMPLE VALUES (500, 111,  750, '08-10-1965', '01-01-1987', 200,  100,    0,     'VAZQUEZ, HONORIA');
INSERT INTO TEMPLE VALUES (506, NULL, 502, '15-02-1980', '12-05-2006', 500,  200,    2,     'Lopez, Antonio');
INSERT INTO TEMPLE VALUES (510, 110,  550, '04-05-1966', '01-11-1986', 200,  0,      1,     'CAMPOS, ROMULO');
INSERT INTO TEMPLE VALUES (550, 111,  780, '10-01-1970', '21-01-1988', 100,  120,    0,     'SANTOS, SANCHO');


--A�adimos la FK de director

		ALTER TABLE TDEPTO  ADD CONSTRAINT  FK_DIREC  FOREIGN KEY (DIREC) REFERENCES TEMPLE(NUMEM);
select * from temple;

		select 1;
		select 'select 1 ';
		select 'this is a character constant'  'Constante', 'this is another character constant'  'Otra Constante',
		1 as 'Numero', '7/27/2008'  'Fecha';

--Los alias se refieren y pueden sustituir a los nombres de columnas o de tablas.
-- column_ alias : Es un nombre alternativo que se utiliza para reemplazar el nombre de la columna en el conjunto de 
-- resultados de la consulta.

---tabla_alias : vale para referirse a esta con otro nombre en la sentencia Select

--Para poner alias a las columnas se pueden poner de estas tres formas:

--	Alias = columna
--	columna as alias
--	columna alias

-- Para poner alias a las tablas se pueden poner de estas dos formas:

-- tabla as alias
-- tabla alias

-- Ejemplos de distintas listas de select validas

select * from  TCENTR, TDEPTO;

select tcentr.* from TCENTR;

select nomce from TCENTR;

select SALAR* 10  from TEMPLE;

select SALAR* 10  salario from TEMPLE;

select salario = salar * 10 from TEMPLE;

--Obtener los nombres de los empleados que trabajan en el departamento 121.

        select NOMEM 
		from temple 
		where numde = 121;

/*Obtener los nombres de los empleados que trabajan en el departamento 121 cambiandole 
la cabecera a la columna.*/

		select NOMEM  Nombre  /* podria poner tambien Nomem as Nombre o Nombre = Nomem*/
		from temple 
		where numde = 121;
		
		select NOMEM as Nombre
		from temple 
		where numde = 121;
				
		select Nombre = Nomem
		from temple 
		where numde = 121;

--Obtener los nombres y el numero de los empleados que trabajan en el departamento 121
-- ordenados alfabeticamente.
		
		select NOMEM, NUMEM 
		from TEMPLE 
		where NuMDE = 121
		order by nomem;		
		
--Extraer todos los datos del departamento 121.
-- Buena practica es usar el nombre de las columnas mejor que el * pues cualquier cambio 
--en la estructura de la tabla podria dar resultados erroneos.

		select * 
		from tdepto 
		where numde = 121;		
		
	
--Order by no admite columnas con tipos de datos Text, Ntext, Image o XML.

--Las columnas de Order By no tienen por que estar incluidas en la clausula SELECT.

--Obtener los nombres de todos los centros de trabajo de la empresa
--ordenados alfab?ticamente.

	
		select 'Centros de trabajo' =nomce 
		from tcentr 
		order by nomce;
			
	

--Obtener los nombres y los sueldos de los empleados con mas de tres 
--hijos por orden alfab?tico.


		select  nomem,salar 
		from temple 
		where numhi>3 
		order by nomem; 
				

--Obtener la comisi?n, departamento y nombre de los empleados cuyo salario es 
--inferior a 190000pts, clasificandolos por departamento en orden creciente y 
--por comisi�n en orden decreciente dentro de cada departamento.


		select  comis, numde, nomem 
		from temple 
		where salar < 190 
		order by numde asc,
		comis desc; 
		
		
		
--o
-- Consultar Convert y Cast en la Ayuda
-- Buena practica, siempre que el tipo de dato lo permita poner la longitud que se desa
-- no dejar que la coja por defecto a no ser que nos convenga esta.

		select  convert(int,comis) comisiones, numde, nomem 
		from temple 
		where salar < 190 
		order by numde asc,
		comis desc; 
		
		select  convert(int,comis) AS COMISIONES 
		from temple;
		
		select cast(comis as int) AS COMISIONES 
		from temple;

		select * from temple;

		
		


--Obtener por orden alfab?tico los nombres de los departamentos cuyo 
--presupuesto sea superior a 20.000.000pts.


		select nomde, presu 
		from tdepto 
		where presu > 10 order by 1;
		
		select presu 
		from tdepto;
		

--Obtener por orden alfab?tico los nombres de los departamentos cuyo 
--presupuesto este comprendido entre 9000000 y 12000000 ambos inclusive.

		select nomde, presu 
		from tdepto 
		where presu >=9 and presu<= 12
		order by nomde;
--o 
		select nomde, presu 
		from tdepto 
		where presu between 9 and 12;
		
		select presu 
		from tdepto;	--	'Comprobacion'



--Obtener los n�meros de los departamentos donde trabajan empleados 
--cuyo salario sea inferior a 250000pts.


		select numde 
		from temple 
		where salar < 250;
		
				

--Distinct- Aparece delante de la lista de columnas y elimina las filas repetidas.
--Con la palabra clave DISTINCT, se considera que los valores NULL son duplicados unos de otros. 
-- Pone NULL como un dato distinto a los otros.

		select distinct numde 
		from temple 
		where salar < 250;


--Obtener los valores de distintas comisiones que hay en el
 --departamento 110.


		select distinct comis 
		from temple 
		where numde = 110;
		
		select distinct cast(comis as int)
		from temple 
		where numde = 110;
		
		select  distinct Cast((cast(comis as int)* 1000)as varchar)+' pts' 
		from temple 
		where numde = 112;

		select   distinct Cast((cast( comis as int)* 1000)as varchar)+' pts' 
		from temple 
		where numde = 121;
	



		
-- 	Comprobar en el departamento 121 que ocurre con los Null


--  Con la palabra clave DISTINCT, se considera que los valores NULL son duplicados unos de otros. 


           
		select  distinct Cast((cast(comis as int)* 1000)as varchar)+' pts' 
		from temple 
		where numde = 112; 
		
		select  distinct Cast((cast(ISNULL(comis,0) as int)* 1000)as varchar)+' pts' 
		from temple 
		where numde = 112;
		
		select numde,comis 
		from temple;
		
--- ejemplo de estilo de fecha con Convert
	
		select convert(nvarchar(30), getdate(), 106);  	
		

--Al concatenar caracteres u operar tenemos que tener cuidado si hay algun campo Null, pues el 
-- resultado de concatenar o operar con Null es Null. A veces nos conviene sustituir Null por
-- otro valor.
-- Para ello usamos IsNull o Coalesce.

--Usaremos las siguientes opciones: 

		SELECT nomem,salar + ISNULL(comis,0)
		FROM temple; 
		
		SELECT nomem,salar + COALESCE(comis,0)
		FROM temple; 
		
-- Para comprobar solo si el dato es nulo, usaremos IS [NOT] NULL. Recordar que no se debe
--preguntar si algo es =  NULL, pues se supone que de NULL no sabemos nada. 		
		
		SELECT nomem,salar + comis
		FROM temple
		where COMIS is not Null; 

		

		select * 
		from temple 
		where comis = NULL

		
	

	
				
		

--Obtener los 25 primeros nombres de empleados por orden alfab?tico

		SELECT TOP 25 nomem, fecna FROM temple ORDER BY nomem 

--Obtener nombre del diez por cien de los empleados por orden alfab?tico

		SELECT TOP 10 percent nomem, fecna FROM temple ORDER BY nomem 
		
		
--Ejemplos de tipos de datos de fechas

SELECT 
     CAST('2007-05-08 12:35:29. 5555555 +12:15' AS time(5)) AS 'time'  -- Time puede llevar de argumento desde 0 a 7, 
																	    -- que determina los digitos de la precision. 
																	    -- Por defecto es 7
    ,CAST('2007-05-08 12:35:29.  1234567 +12:15' AS date) AS 'date' 
    
    ,CAST('2007-05-08 12:35:29.123' AS smalldatetime) AS 
        'smalldatetime'  
        
    ,CAST('2007-05-08 12:35:29.123' AS datetime) AS 'datetime' 
    
    ,CAST('2007-05-08 12:35:29. 1234567 +12:15' AS datetime2(6)) AS 
        'datetime2'
    
    ,CAST('2007-05-08 12:35:29.1234567 +12:15' AS datetimeoffset(7)) AS 
        'datetimeoffset';

-- ejemplo de estilo de fecha con Convert
	
		select convert(nvarchar(30), getdate(), 106)  
		
		



/*
IN : 

test_expression [ NOT ] IN 
        ( subquery | expression [ ,...n ]
        ) 
            
LIKE :
Determina si una cadena de caracteres espec?fica coincide con un patr?n especificado. 


% n?mero cualquiera de caracteres
_ un ?nico car?cter
[] uno del intervalo o los valores
[^]no pertenece a ese conjunto.

Ejercicio 

Tipo de coincidencia   Modelo 	      Coincide 			              No coincide
			           Planteado
Varios caracteres	 'a%a'		     'aa', 'aBa', 'aBBBa'			  'aBC'
Car?cter especial	 'a[%]a'		 'a%a'					          'aaa'
Varios caracteres	 'ab%' 		     'abcdefg', 'abc' 			      'cab', 'aab'
Un solo car?cter	 'a_a'		     'aaa', 'a3a', 'aBa' 			  'aBBBa'
Un solo d?gito		 'a_a' 		     'a0a', 'a1a', 'a2a' 'aaa',		  'a10a'
Rango de caracteres	 '[a-z]'		 'f', 'p', 'j'				      '2', '&'
Fuera de un rango	 '[^a-z]'		 '9', '&', '%'				      'b', 'a'
Distinto de un d?gito'[^0-9]' 	     'A', 'a', '&', '~' 			  '0', '1', '9'
Combinada		     'a[^b-m]_'	     'An9', 'az0', 'a99' 			  'abc', 'aj0




*/





--Funciones  Colectivas o de Agregado

--Las funciones  colectivas se usan dentro de una cl?usula SELECT y se aplican grupos de registros
--para devolver un ?nico valor.
--Todas excepto count funcionan de forma que si hay NULL en la colecci?n de valores de su argumento, 
--estos son ignorados.
--****************************************************************************************************
--****************************************************************************************************
--Las funciones de agregado solo se pueden utilizar como expresiones en:                           ***
--                                                                                                 ***
------La lista de selecci�n de una instrucci?n SELECT (una subconsulta o una consulta externa) y en*** 
--                                                                                                 ***
------La cl�usula HAVING.                                                                          ***
--                                                                                                 ***
--****************************************************************************************************
--****************************************************************************************************
--No es posible usar una funci�n de agregado con una expresi?n que contiene un agregado o una      ***
--subconsulta.                                                                                     ***
--****************************************************************************************************


--AVG
--Utilizada para calcular el promedio de los valores de un campo determinado
--SUM
--Nos devuelve la suma de todos los valores de un campo determinado
--MAX
--Nos devuelve el valor m?s alto de un campo especificado
--MIN
--Nos devuelve el valor m?s bajo de un campo especificado
--COUNT
--Nos devuelve el n?mero de registros de la selecci?n

--Formato:

--Todas se pueden poner como:

			 -- nombre-de-funci�n([DISTINCT] nombre-de-columna)
			 
--si ponemos Distinct quiere decir que antes de contar o hacer, eliminar? los iguales y solo contar? con 
--los distintos
		 
 

--Hallar el salario medio, el m?nimo, el m?ximo y la media 
--aritm?tica de estos, de todos los empleados.


            Select AVG(salar) as 'media_salario', min(salar) as 'salario minimo', max(salar) as 'salario máximo', (min(salar)+max(salar))/2 as 'media salarios máximo e minimo'
            from temple;

--Lo mismo que el anterior pero para el departamento 100

            Select AVG(salar), min(salar), max(salar), (min(salar)+max(salar))/2
            from temple 
            where NUMDE = 100;



--Obtener por orden alfab?tico los salarios y nombres de los empleados cuyo salario es 
--superior al 60% del m?ximo salario


            select salar, nomem 
            from TEMPLE 
            where salar  >= (select 0.6 * MAX(SALAR) from TEMPLE)
            order by nomem;

			

--Podria poner esto?

            select salar, nomem 
            from TEMPLE 
            where salar  >=  0.6 * MAX(SALAR);
			-- non porq max non vai con where ao ser un agregado, ten que ir con having

--Hallar en a?os cumplidos la edad del empleado mas viejo del departamento 110


            select max(year(GETDATE())-YEAR(fecna))
            from temple
            where NUMDE = 110;


--Hallar la edad media en a?os de los empleados del departamento 100
 
		 select AVG(year (getdate())- year(fecna))
		 from TEMPLE 
		 where numde = 100;
 
--Hallar la media del n?mero de hijos del departamento n?mero 123
 
		 select AVG(numhi)
		 from TEMPLE
		 where NUMDE = 123;


--Solo Count se puede poner como:
  
		     -- Count(*)
			 
--Si la colecci?n de valores esta vac?a, Count devuelve cero y las dem?s NULL		


--COUNT(*) devuelve el n?mero de elementos de un grupo. Se incluyen valores NULL y duplicados.

--COUNT(ALL expression) eval�a expression en todas las filas del grupo y devuelve el n?mero de 
--valores no NULL.

--COUNT(DISTINCT expression) eval?a expression en todas las filas del grupo y devuelve el n?mero
-- de valores no NULL �nicos.



--Obtener el n?mero de filas de una tabla

		SELECT COUNT(*) FROM Temple;                  -- Incluye nulos y duplicados 35
		
		SELECT count(nomem )from temple;             -- No cuenta los nulos. No hay, da 35
					
		SELECT count(comis) from temple;             -- No cuenta los nulos da 32
				
		                                			 

		SELECT comis from temple;					 --'Cuenta 35 incluye los NULL,					 										 

		SELECT distinct comis from temple;			 --'Escribe 9 incluido NULL, es una comis distinta'
				
		SELECT distinct count(comis) from temple;	 --'Hay 32 no hace caso al distinct'
				
		SELECT COUNT(DISTINCT comis) FROM temple;	 --'Hay 8 pues count no cuenta los nulos'
		
		

--Hallar el numero de empleados de la empresa

		 Select  COUNT(*)
		 from TEMPLE;
		
--Hallar el numero de empleados y el numero de extensiones telefonicas del departamento 112


		 Select COUNT(*), COUNT(distinct extel) 
		 from TEMPLE
		 where NUMDE= 112;
 
 --Hallar cuantos empleados hay cuya fecha de nacimiento sea anterior al a?o 1930
 
 		 select COUNT(*)
		 from TEMPLE 
		 where fecna < '31.12.1929';
 
 
 
 --Hallar numero empleados del departamento 112, cuantas comisiones distintas hay en �l y la
 --suma y media de sus comisiones.
 
 
		 select COUNT(*), COUNT(distinct Comis),SUM(comis), AVG(comis)
		 from TEMPLE
		 where NUMDE = 112;
 
 --** AVG divide entre los empleados que no tienen comision nula
 
 
  --Hallar cuantas comisiones diferentes hay y el valor medio de todas las comisiones.
 
 
		 select COUNT(distinct comis), AVG(comis)
		 from temple;
 
 
         SELECT COUNT(COMIS ) 
         FROM TEMPLE;
 
 
 
 



 --GROUP BY
 
 --SI se escribe va detr?s de la clausula where
 --se escribe GROUP BY nombre-de-columna
 --agrupa las filas por iguales valores en las columnas especificadas
 --de las que cumplan las condiciones de Where 
 --los valores nulos se consideran iguales y se incluyen en el mismo grupo
 --Una vez formados los grupos para cada  uno de ellos se eval?an 
 --las condiciones de la clausula Having, y los grupos que la cumplan generan  
 --una fila en la tabla final.
 
  
  --Hallar por cada departamento el salario medio, el m?nimo, el m?ximo y
  --la media aritm?tica de estos.
 
            select numde, AVG(salar), MAX(salar), MIN(salar), (MIN(salar) + MAX(salar))/2
	        from TEMPLE
	        group by NUMDE;
	
  --Hallar por departamentos la edad en a�os cumplidos del empleado mas viejo del 
  --departamento que tiene comision ordenado por numero de departamento.
	
	        select   numde, MAX(year(getdate()) - year(fecna))
	        from TEMPLE
	        where COMIS is not null
	        group by NUMDE
	        order by 1;
	
	--Agrupando por departamento y numero de hijos hallar cuantos empleados hay en cada grupo.
	
	        select numde,numhi , COUNT(*)
	        from temple
	        group by numde,numhi
	        order by 1;
	
		
	
	
 --HAVING Indica que despu?s de haber agrupado las filas, se descarten
 --aquellos grupos que no cumplan una determinada condici?n.
 
 --Se utiliza la cl?usula WHERE para excluir aquellas filas que no desea 
 --agrupar, y la cl?usula HAVING para filtrar los registros una vez agrupados. 
 
 
 --Hallar el salario m?ximo y m?nimo para cada grupo de empleados con igual numero de hijos y que
 --tienen al menos uno y solo si hay mas de un empleado en el grupo y el salario m?ximo de este
 --excede 200000 pts
 
 
 
             select MAX(salar) as Máximo, MIN(salar) as Mínimo
             from TEMPLE
             where  NUMHI >0
             GROUP by numhi
             having
             count(*)>1 and 
             max(salar)> 200;
 
 --Hallar el salario medio por departamento para aquellos departamentos cuyo salario 
 --m?ximo es inferior al salario medio de todos los empleados.
 

             select   numde, AVG(salar)
             from temple
             group by numde
             having max(salar)< (select avg(salar)from temple);
             


--Obtener por orden alfabetico los nombres de los empleados cuyo salario supera al 
--de Claudia Fierro al menos en el 50%.

            select nomem 
            from TEMPLE 
            where SALAR >=  ( select SALAR * 1.5 from TEMPLE where NOMEM ='FIERRO, CLAUDIA');


--Probar con minusculas.


--Union .- Une los resultados de dos selects eliminando los repetidos.--
--Union All incluye los repetidos.


-- Para todos los empleados calcular su sueldo total  por orden alafabetico, 
-- Hallar tambien el porcentaje que de su sallario supone la comision.Ponerle nombres adecuados a las columnas.


            select Nomem as 'Nonbre', salar+ comis as 'Salario Total', comis/(salar+comis)* 100 as 'Porcentaje'
            from temple; 

--Lo mismo

            select Nomem, salar + isnull(comis, 0), isnull(comis, 0)/(salar+isnull(comis, 0))* 100 
            from temple; 

--Lo mismo

            select Nomem, salar + comis, comis/(salar+comis)* 100 
            from temple 
            where COMIS >=0

            union 

            select Nomem, salar, 0
            from temple 
            where COMIS Is null;
            
            
--* probar UNION ALL