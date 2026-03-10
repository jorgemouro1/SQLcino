use a25jorgemc_sociedadcultural
 -- Nomes completos dos empregados cuxo salario supere en máis do 50%
 -- ao do empregado con NIF '22222222B'

 select * from EMPREGADO

 SELECT nome, ape1, ape2
 FROM EMPREGADO
 WHERE salario_mes>(SELECT salario_mes*1.5
					FROM EMPREGADO 
					WHERE nif ='22222222B')


-- Codigo das cotas que están asinadas a un socio polo menos e cuxo prezo está entre 50 e 100 €
select * from COTA
select * from SOCIO

SELECT DISTINCT cod_cota
FROM SOCIO, COTA
