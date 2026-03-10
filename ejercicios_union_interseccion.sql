use a25jorgemc_sociedadcultural;

-- Socios morosos, que son aqueles que deben ou a cota anual ou algunha actividade. O resultado
-- ten que aparecer ordenado por orden alfabética de apelidos e nome. 

select * from SOCIO
select * from SOCIO_REALIZA_ACTI

select ape1, ape2, nome
from socio
where abonada = 'N'

union

select socio.ape1, socio.ape2, socio.nome
from socio, SOCIO_REALIZA_ACTI
where SOCIO_REALIZA_ACTI.pagada ='N' and
	SOCIO.numero = SOCIO_REALIZA_ACTI.num_socio
order by ape1, ape2, nome;

-- o mismo pero os que deban as 2

select ape1, ape2, nome
from socio
where abonada = 'N'

intersect

select socio.ape1, socio.ape2, socio.nome
from socio, SOCIO_REALIZA_ACTI
where SOCIO_REALIZA_ACTI.pagada ='N' and
	SOCIO.numero = SOCIO_REALIZA_ACTI.num_socio
order by ape1, ape2, nome;


-- nome, data de inicio, prezo actividades non gratuítas do mes de febreiro de calquera ano. 
-- para obter o mes dunha data usamos a función integrada no xestor month. o resultado debe aparecer ordenado por 
-- data de inicio, de mais antiga a mais recente

select * from actividade

select nome, data_ini, prezo 
from ACTIVIDADE
where prezo != 0 and
	MONTH(data_ini) = 2
order by data_ini;

select nome, data_ini, prezo 
from ACTIVIDADE
where prezo != 0
intersect
select nome, data_ini, prezo 
from ACTIVIDADE
where MONTH(data_ini) =2
order by data_ini;


-- nome completo de socios morosos que deben a cuota anual pero non as actividades
select * from SOCIO_REALIZA_ACTI
select * from socio

select ape1, ape2, nome
from socio
where abonada = 'N'

intersect

select socio.ape1, socio.ape2, socio.nome
from socio, SOCIO_REALIZA_ACTI
where SOCIO_REALIZA_ACTI.pagada !='N' and
	SOCIO.numero = SOCIO_REALIZA_ACTI.num_socio
order by ape1, ape2, nome;


	
--5.- Nome completo dos socios morosos porque deben a cota 
--anual pero non deben actividades.

	SELECT ape1, ape2, nome
	FROM SOCIO
	WHERE abonada ='N'

	EXCEPT

	SELECT s.ape1, s.ape2, s.nome
	FROM SOCIO s, SOCIO_REALIZA_ACTI r
	WHERE r.pagada ='N' AND
	      s.numero = r.num_socio 
    ORDER BY ape1, ape2, nome;