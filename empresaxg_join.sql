use a25jorgemc_empresa
--1. Nome de todos os fabricantes dos que se fixeron pedidos.
select * from fabricante
select * from pedido

select distinct FABRICANTE.nome as fabricantes_pedidos
from FABRICANTE
inner join pedido
on fabricante.codigo = pedido.cod_fabricante

--2. Nome de todos os fabricantes con ou sen pedidos.
--Se tiveron pedidos aparecer? o n?mero de pedido.
--Se non ten pedidos aparecer? como n?mero de pedido 99.
select * from FABRICANTE
select * from PEDIDO

select FABRICANTE.nome, coalesce(pedido.numero,99)
from FABRICANTE
left join pedido
on pedido.cod_fabricante = FABRICANTE.codigo
order by FABRICANTE.nome

--3. Nome de todos os fabricantes con ou sen pedidos.
--Se tiveron pedidos aparecer? o n?mero de pedido.
--Se non ten pedidos aparecer? 'Sen pedidos'.
select * from FABRICANTE
select * from PEDIDO

select FABRICANTE.nome, coalesce(cast(pedido.numero as varchar),'Sen pedidos')
from FABRICANTE
left join pedido
on pedido.cod_fabricante = FABRICANTE.codigo
order by FABRICANTE.nome

--4. C?digo dos produtos (cod_fabricante-id_produto) en unha columna e
--a descrici�n,  solo de los  produtos que non foron pediDOS

select * from PRODUTO
select * from PEDIDO


SELECT pr.cod_fabricante+'-'+pr.identificador as id_produto, pe.numero,
           pr.descricion
	FROM PRODUTO pr LEFT JOIN PEDIDO pe
	     ON pr.cod_fabricante= pe.cod_fabricante AND
		    pr.identificador = pe. id_produto
	WHERE pe.numero is NULL;


--5. Produto cartesiano entre a t?boa de 
--sucursais e a de empregados, con os nomes completos dos 
--empregados en unha columna. 
select * from sucursal
select * from EMPREGADO

	SELECT s.cidade, 
	       e.nome+' '+e.ape1+' '+isnull(e.ape2,'') as empregado
	FROM SUCURSAL s, EMPREGADO e;


--6. N�mero e nome completo de todos os empregados, 
--as? como a cidade da sucursal que dirixen. 
--Nos empregados que non son directores de sucursais, 
--aparecer? 'Non ? director.'.
select * from EMPREGADO
select * from SUCURSAL

select empregado.numero, concat(EMPREGADO.nome,' ',EMPREGADO.ape1,' ',EMPREGADO.ape2) nome_completo, coalesce(SUCURSAL.cidade, 'Non é director')
from empregado
left join SUCURSAL
on EMPREGADO.numero = SUCURSAL.num_empregado_director


--7. N?mero e nome completo dos empregados que te�en xefe, 
--co n�mero do seu xefe nunha segunda columna. 
select * from EMPREGADO
select  concat(empregado.numero,' ',EMPREGADO.nome,' ',EMPREGADO.ape1,' ',
				EMPREGADO.ape2) nome_completo, num_empregado_xefe
from EMPREGADO
where num_empregado_xefe is not null

	SELECT * FROM EMPREGADO;
	SELECT * FROM EMPREGADO;


--8, N�mero e nome completo dos empregados que te�en xefe, 
--co n?mero e nome do seu xefe nunha segunda columna. 

select * from EMPREGADO
SELECT cast(em.numero as varchar(5))+'-'+
	       em.nome+' '+em.ape1+' '+isnull(em.ape2,'') as empregado,

		   cast(xefe.numero as varchar(5))+'-'+
	       xefe.nome+' '+xefe.ape1+' '+isnull(xefe.ape2,'') as xefe
	FROM EMPREGADO em, EMPREGADO xefe
	WHERE em.num_empregado_xefe=xefe.numero;

--8a, N�mero e nome completo de todos os empregados, dos que te�en xefe, 
--co n�mero e nome do seu xefe nunha segunda columna. e si non te�en xefe que po�a: 'Xefe por designar.'
select * from empregado

SELECT cast(em.numero as varchar(5))+'-'+
	       em.nome+' '+em.ape1+' '+isnull(em.ape2,'') as empregado,

		   cast(xefe.numero as varchar(5))+'-'+
	       xefe.nome+' '+xefe.ape1+' '+isnull(xefe.ape2,'Xefe por designar') as xefe
	FROM EMPREGADO em
	left join EMPREGADO xefe
	on em.num_empregado_xefe = xefe.numero;


--9. Nome completo de todos os empregados co 
--nome dos clientes que te�en asignado, as� como os dos clientes
--ainda que non tiveran empregado. 
select * from cliente
select * from EMPREGADO

select concat(empregado.numero,' ',EMPREGADO.nome,' ',EMPREGADO.ape1,' ',EMPREGADO.ape2) nome_completo, cliente.nome
from cliente
left join EMPREGADO
on empregado.numero = cliente.num_empregado_asignado

--10. Escolle unha das t�as soluci�ns das consultas propostas 
--nas que empregaches un LEFT JOIN, e modif?caa usando RIGHT JOIN.
select concat(empregado.numero,' ',EMPREGADO.nome,' ',EMPREGADO.ape1,' ',EMPREGADO.ape2) nome_completo, cliente.nome
from EMPREGADO
right join cliente
on empregado.numero = cliente.num_empregado_asignado
