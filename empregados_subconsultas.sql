--Use base de datos empleados
--Sentencias subordinadas:
use master
drop database a25jorgemc_empleados_2025
-- Las sentencias Select incluidas dentro de otras las llamamos
-- sentencias subordinadas.
-- Una subconsulta es una consulta anidada en una instrucci?n SELECT,       
-- INSERT, UPDATE o DELETE, o bien en otra subconsulta. 
-- Las subconsultas se pueden utilizar en  cualquier parte en la que
-- se permita una expresi?n.
-- Tambi?n se les  denomina  sentencias subordinadas.



--Las instrucciones que incluyen una subconsulta normalmente tienen uno de estos formatos: 

-- WHERE expresión comparison_operator [ANY | ALL | SOME] (subquery)

-- WHERE expresión [NOT] IN (subquery)

-- WHERE [NOT] EXISTS (subquery)



--Usan:  Predicados b?sicos de comparaci?n <, >, =, <>
--	     Predicados b?sicos cuantificados (con Any, Some, All)
--	     Predicado IN
--	     Predicado EXISTS


--****************************************************************************
-- Si usan solo predicados b�sicos de comparaci�n. La subselect tiene que devvolver
-- un solo valor. En otro caso da error.
-- Si el resultado de la subselect es un tabla vac�a, devuelve una tabla vac�a.

--Ejemplo:	  
-- Obtener por orden alfab�tico los nombres de los empleados cuyo salario supera
-- al de Claudia Fierro al menos en el 50%.


			SELECT nomem 
			FROM TEMPLE 
			WHERE SALAR >= (SELECT SALAR * 1.5 
				FROM TEMPLE 
				WHERE NOMEM ='FIERRO, Claudia') 
			order by NOMEM				  
							  
--*************************************************************************************							  
-- Si usan predicados b�sicos de comparaci�n cuantificados: (con Any, Some, All).
-- En este caso la subselect debe devolver  resultados de una sola columna.							  

-- Predicados ALL, SOME, ANY.

-- ALL: la comparaci?n es verdadera para todos los resultados de la select subordinada. 
-- SOME: la comparaci?n es verdadera para al menos uno cualquiera de los  resultados de la select subordinada.
-- ANY: es lo mismo que SOME.
		
		
--Ejemplo: Obtener los nombres y salarios de los empleados cuyo salario coincide 
-- con alguna comisi?n.
--Ordenarlos alfab?ticamente.
	
			SELECT NOMEM, SALAR
			FROM TEMPLE
			WHERE SALAR = some (SELECT COMIS 
					     FROM TEMPLE)
			ORDER BY NOMEM	
		

-- Predicado IN: En este caso la subconsulta tiene que devolver un conjunto de 
-- resultados de una columna. 


--Ejemplo: Obtener ordenados alfab?ticamente los nombres de los empleados que trabajan
--en el mismo departamento que Pilarica Galvez o Doroteita Flor.	

	        SELECT NOMEM, SALAR
			FROM TEMPLE
			WHERE numde in (SELECT NUMDE from TEMPLE
			WHERE NOMEM = 'GALVEZ, PILAR' 
			or NOMEM='FLOR, DOROTEA')
			ORDER BY NOMEM


			
--Predicado EXITS:	Este predicado devolver? VERDADEIRO se o resultado da subconsulta devuelve 
--una o mas filas. Devolver? FALSO se o resultado da consulta subordinada es una tabla vac?a.
--A consulta subordinada puede tener un n?mero cualquiera de columnas. Es importante que si 
--la subconsulta solo devuelve un campo, este debe ser obligatorio, normalmente usaremos un
--campo que forme parte de una clave primaria.




		
--*****************************************************	
--Consultas correlacionadas
--*****************************************************	


--En las consultas subordinadas, cuando se especifique alguna columna de alguna tabla del FROM en 
--una sentencia antecedente, diremos que la consulta es correlacionada.

											
--	Esta consulta no podr� evaluarse independientemente, ya que depende del valor de los
--	campos en la tabla de la consulta antecedente.
-- Cuando en una consulta subordinada especificamos el nombre de columna sin calificar,
-- es decir sin anteponerle el  nombre de la tabla, se interpreta que pertenece a la 
-- primera tabla que la contenga, teniendo en cuenta la siguiente orden:
	--?	1.-) En las tablas de su propio FROM.
	--?	2.-) En las tablas del  FROM de la sentencia antecedente inmediata.
	--?	3.-) En las tablas del FROM de la antecedente anterior y as? sucesivamente hasta 
	--llegar al FROM de l a consulta externa.
 


--- Obtener un listado con el nombre del empleado, el nombre del centro donde trabaja,
--- la direcci?n de este y el nombre del director del departamento en el que trabaja.


		SELECT  TDEPTO.DIREC, TEMPLE.NOMEM, TCENTR.NOMCE, TCENTR.SEÑAS, T.NOMEM
		FROM    TDEPTO, TCENTR, TEMPLE, TEMPLE T
        where TDEPTO.NUMCE = TCENTR.NUMCE
		and TDEPTO.NUMDE = TEMPLE.NUMDE
	    and  T.NOMEM in (select T.NOMEM 
						 from TEMPLE  T, TDEPTO 
						 where   T.NUMEM = TDEPTO.DIREC 
						 and TEMPLE.NUMDE = TDEPTO.NUMDE)





