--Seleccionamos a BD SOCIEDADE_CULTURAL

	USE a25jorgemc_sociedadcultural;

	--EXEMPLOS DE JOIN


	--CAMBIOS PREVIOS exemplos JOINS internos e externos;
	-- A�adimos esta restriccion que no la teniamos a�adidaycdasju

	ALTER TABLE ACTIVIDADE 
	ADD CONSTRAINT UQ_ACTIVIDADE_num_aula   unique (  num_aula);
;

	--Cambio da columa num_aula
	--da tab�a ACTIVIDADE a opcional-

	SELECT * FROM ACTIVIDADE;

	ALTER TABLE ACTIVIDADE
	ALTER COLUMN num_aula int null;

	--Inserci?n dunha actividade sen aula asignada
	INSERT INTO ACTIVIDADE (identificador, nome, data_ini, data_fin, 
							num_prazas, prezo, observacions, 
							num_profesorado_imparte, num_aula) 
	VALUES (99, 'PROBA PARA FULL JOIN', '12-02-2015 16:30','12-02-2015 17:30', 
							99, 9.990, 'Fila de proba para full join', 
							300, null);

	SELECT * FROM ACTIVIDADE;

	--Prueba a insertar esta nueva actividad con num_aula tambien en NULL y di que crees que pasa y por que

		INSERT INTO ACTIVIDADE (identificador, nome, data_ini, data_fin, 
							num_prazas, prezo, observacions, 
							num_profesorado_imparte, num_aula) 
		VALUES (100, 'PROBA PARA FULL JOIN', '12-02-2015 16:30','12-02-2015 17:30', 
							99, 9.990, 'Fila de proba para full join2', 
							300, null);
-- o nome ten restricción unique e estamos metendo unha actividade co mesmo nome q outra q xa tiñamos

	

	--Al acabar devolveremos el estado normal
	--con las siguientes instruciones
	--Cambio da columa num_aula
	--da t?boa ACTIVIDADE a opcional

			--Borrado da actividade sen aula asignada
	DELETE FROM ACTIVIDADE
	WHERE num_aula IS NULL;
	--INTENTO DE PONERLA OTRA VEZ A NULL

	SELECT * FROM ACTIVIDADE;

	ALTER TABLE ACTIVIDADE
	ALTER COLUMN num_aula int not null;

	--HAY QUE BORRAR LA CONSTRAINT UNIQUE
	ALTER TABLE ACTIVIDADE 
	DROP CONSTRAINT UQ_ACTIVIDADE_num_aula;

	--Pongo a NULL
	ALTER TABLE ACTIVIDADE
	ALTER COLUMN num_aula int not null;
	-- Repongo la restriccion UNIQUE
	ALTER TABLE ACTIVIDADE 
	ADD CONSTRAINT UQ_ACTIVIDADE_num_aula UNIQUE(NUM_AULA) ;


	
	-- Cuestiones
--1. Decir los datos de las actividades que se realizan en cada aula
select * 
from ACTIVIDADE
inner join AULA 
on ACTIVIDADE.num_aula = aula.numero;
	

--2. Nome completo dos socios que deben 
--algunha actividade, ordenados alfabeticamente.
	--Soluci?n1
	select * from SOCIO
	select * from SOCIO_REALIZA_ACTI

	select socio.nome, socio.ape1, socio.ape2 
	from socio
	inner join SOCIO_REALIZA_ACTI
	on SOCIO_REALIZA_ACTI.pagada ='N' and socio.numero = SOCIO_REALIZA_ACTI.num_socio;

	

--3. Nome propio do/a profesor/a que imparte a actividade n?mero 20.
select * from PROFESORADO
select * from ACTIVIDADE
select * from EMPREGADO
	select empregado.nome, empregado.ape1, empregado.ape2, ACTIVIDADE.identificador
	from EMPREGADO
	inner join ACTIVIDADE
	on empregado.numero = ACTIVIDADE.num_profesorado_imparte and ACTIVIDADE.identificador = 20;

--4. Nome propio dos socios que realizan a actividade
--de nome ?TENIS PARA PRINCIPIANTES?.
select * from ACTIVIDADE
select * from socio
select * from SOCIO_REALIZA_ACTI

select socio.nome, socio.ape1, socio.ape2
from socio, SOCIO_REALIZA_ACTI
inner join ACTIVIDADE
on SOCIO_REALIZA_ACTI.id_actividade = ACTIVIDADE.identificador
where socio.numero = SOCIO_REALIZA_ACTI.num_socio and ACTIVIDADE.nome = 'TENIS PARA PRINCIPIANTES';
	
  
--5.- Nome propio daqueles empregados que cursan actividades.
--Aparecer? tam?n o nome da acticidade cursada.
select * from EMPREGADO
select * from PROFE_CURSA_ACTI
select * from ACTIVIDADE

select empregado.nome as nome_empregado, ACTIVIDADE.nome as nome_actividade
from EMPREGADO
inner join PROFE_CURSA_ACTI
on PROFE_CURSA_ACTI.num_profesorado = empregado.numero
inner join ACTIVIDADE
on PROFE_CURSA_ACTI.id_actividade = ACTIVIDADE.identificador;


--7. Nif, nome completo e cargo de todos os empregados, 
--cos identificadores das actividades que cursan. 
select * from EMPREGADO
select * from PROFE_CURSA_ACTI
select * from ACTIVIDADE

select nif, empregado.nome, ape1, ape2, cargo, actividade.identificador as id_actividade
from EMPREGADO
left join PROFE_CURSA_ACTI
on PROFE_CURSA_ACTI.num_profesorado = EMPREGADO.numero
left join ACTIVIDADE 
on PROFE_CURSA_ACTI.id_actividade = ACTIVIDADE.identificador
  
--8. Nif, nome completo e cargo de todos os empregados, 
--cos identificadores das actividades que cursan. 
--Se non cursa ningunha actividade aparecer? un 0.
select * from EMPREGADO
select * from PROFE_CURSA_ACTI
select * from ACTIVIDADE

select nif, empregado.nome, ape1, ape2, cargo, COALESCE(actividade.identificador,0)
from EMPREGADO
left join PROFE_CURSA_ACTI
on PROFE_CURSA_ACTI.num_profesorado = EMPREGADO.numero
left join ACTIVIDADE
ON PROFE_CURSA_ACTI.id_actividade = ACTIVIDADE.identificador
	
--9. Nif, nome completo e cargo de todos os empregados, 
--cos identificadores das actividades que cursan. 
--Se non cursa ningunha actividade aparecer? a frase
--'Sen actividade.'
select nif, empregado.nome, ape1, ape2, cargo, COALESCE(cast(actividade.identificador as varchar),'Sen actividade')
from EMPREGADO
left join PROFE_CURSA_ACTI
on PROFE_CURSA_ACTI.num_profesorado = EMPREGADO.numero
left join ACTIVIDADE
ON PROFE_CURSA_ACTI.id_actividade = ACTIVIDADE.identificador


--10. Produto cartesiano de SOCIO e COTA
select * from socio Cross join cota;
