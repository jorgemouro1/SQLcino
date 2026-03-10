use a25jorgemc_empresaa

--1
	--Nome de todos os fabricantes dos que hai 
	--produtos na BD. Non se permite usar 
	--combinaci�ns nesta consulta.
select * from FABRICANTE
select * from PRODUTO

select distinct nome
from FABRICANTE
where codigo in (select cod_fabricante 
				from PRODUTO);
	
--2
	--Nome de todos os fabricantes dos que non hai 
	--produtos na BD. 
	--Non se permite usar combinaci�ns nesta consulta.
select distinct nome
from FABRICANTE
where codigo not in (select cod_fabricante
					from PRODUTO);
	
--3
	--N�mero de pedido, cantidade e data de pedido para 
	--aqueles pedidos recibidos nos d�as en que un novo 
	--empregado foi contratado. 

	select * from PEDIDO
	select * from empregado
	
	select numero, cantidade, data_pedido
	from PEDIDO
	where data_pedido in (select data_contrato
										from EMPREGADO);
--4
	--Cidade e obxectivo das sucursais cuxo obxectivo 
	--supera a media das cotas de todos os vendedores da BD. 
	select * from SUCURSAL
	select * from empregado

	select cidade, obxectivo
	from sucursal
	where obxectivo >(select avg(cota_de_vendas)
						from EMPREGADO)

--5
	--Número de empregado e cantidade media dos pedidos 
	--daqueles empregados cuxa cantidade media de pedido 
	--é superior á cantidade media global (de todos os pedidos).  
	select * from empregado
	select * from pedido

	select num_empregado, avg(cantidade) as cant_media
	from pedido
	group by num_empregado
	having avg(cantidade)>(select avg(cantidade)
							from pedido);

--6
	--Nome dos clientes que a�nda non fixeron pedidos. 
	select * from cliente
	select * from pedido

	select nome
	from cliente
	where numero not in (select num_cliente 
						from pedido)

--7
	--Nome completo dos empregados cuxas cotas son iguais 
	--ou superiores ao obxectivo da sucursal da cidade de Vigo. 
	--Ten en conta que se a cota dun vendedor (empregado) é nula 
	--debemos considerala como un 0, e do mesmo xeito actuaremos 
	--co obxectivo da sucursal. 

	select * from EMPREGADO
	select * from SUCURSAL

	select nome,ape1,ape2
	from EMPREGADO
	where coalesce(cota_de_vendas,0) >= (select coalesce(obxectivo,0)
							from SUCURSAL
							where cidade = 'VIGO')

--8
	--Nome dos produtos para os que existe polo menos un pedido 
	--que ten unha cantidade de polo menos 20 unidades. A solución deberá 
	--facerse empregando o predicado EXISTS cunha subconsulta 
	--correlacionada. 
	
	select * from PRODUTO
	select * from pedido

	select descricion 
	from PRODUTO
	where exists (select numero
					from PEDIDO
					where cantidade >20 and
					pedido.cod_fabricante = PRODUTO.cod_fabricante and
					pedido.id_produto = PRODUTO.identificador)

--9
	--Cidades das sucursais onde exista alg�n empregado cuxa 
	--cota de ventas represente m�is do 80% do obxectivo da 
	--oficina onde traballa. Para resolver esta consulta deberase 
	--empregar unha subconsulta correlacionada precedida de ANY.

	select * from sucursal
	select * from EMPREGADO

	select cidade
	from SUCURSAL
	where identificador > any(select id_sucursal_traballa
							from EMPREGADO
							where empregado.cota_de_vendas>sucursal.obxectivo*0.8)

--10
	--Nome dos clientes cuxos empregados asignados traballan en 
	--sucursais da rexi�n OESTE. Non se poden usar joins, 
	--só subconsultas encadeadas.
	select * from CLIENTE
	select * from EMPREGADO
	select * from SUCURSAL

	select nome
	from cliente
	where num_empregado_asignado in(select numero
									from EMPREGADO
									where id_sucursal_traballa in (select identificador
																	from SUCURSAL
																	where rexion = 'OESTE'))