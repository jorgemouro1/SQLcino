use a25jorgemc_empresaa


	--Seleccionamos a BD EMPRESA

--1
	--Nome de todos os fabricantes dos que hai 
	--produtos na BD. Non se permite usar 
	--combinaci�ns nesta consulta.
	select * from FABRICANTE
	select * from PRODUTO

	select f.nome
	from FABRICANTE f
	where f.codigo in (select distinct p.cod_fabricante
						from PRODUTO p)
	
--2
	--Nome de todos os fabricantes dos que non hai 
	--produtos na BD. 
	--Non se permite usar combinaci�ns nesta consulta.
	
	select * from FABRICANTE
	select * from PRODUTO

	select f.nome
	from FABRICANTE f
	where f.codigo not in (select distinct p.cod_fabricante
						from PRODUTO p)


	
--3
	--N�mero de pedido, cantidade e data de pedido para 
	--aqueles pedidos recibidos nos d�as en que un novo 
	--empregado foi contratado. 

	select * from PEDIDO
	select * from EMPREGADO

	select pe.numero, pe.cantidade, pe.data_pedido
	from pedido pe
	where pe.data_pedido in (select data_contrato
							from EMPREGADO
							)
	
--4
	--Cidade e obxectivo das sucursais cuxo obxectivo 
	--supera a media das cotas de todos os vendedores da BD. 

	select * from SUCURSAL
	select * from EMPREGADO

	select s.cidade, s.obxectivo
	from SUCURSAL s
	where s.obxectivo >(select avg(cota_de_vendas)
						from EMPREGADO)

--5
	--N�mero de empregado e cantidade media dos pedidos 
	--daqueles empregados cuxa cantidade media de pedido 
	--� superior � cantidade media global (de todos os pedidos).  
	select * from EMPREGADO
	select * from PEDIDO

	select pe1.num_empregado, avg(pe1.cantidade) as cantidade_media
	from PEDIDO pe1
	group by pe1.num_empregado
	having avg(pe1.cantidade) > (select avg(pe2.cantidade) as cantidade_media_total
								from PEDIDO pe2)

--6
	--Nome dos clientes que a�nda non fixeron pedidos. 
	select * from CLIENTE
	select * from PEDIDO

	select cl.nome
	from CLIENTE cl
	where cl.numero not in (select pe.num_cliente
							from PEDIDO pe)

--7
	--Nome completo dos empregados cuxas cotas son iguais 
	--ou superiores ao obxectivo da sucursal da cidade de Vigo. 
	--Ten en conta que se a cota dun vendedor (empregado) é nula 
	--debemos considerala como un 0, e do mesmo xeito actuaremos 
	--co obxectivo da sucursal. 

	select * from EMPREGADO
	select * from SUCURSAL

	select e.nome, e.ape1, e.ape2
	from EMPREGADO e
	where coalesce(e.cota_de_vendas,0) >= (select coalesce(s.obxectivo,0)
								from SUCURSAL s
								where cidade = 'VIGO');

--8
	--Nome dos produtos para os que existe polo menos un pedido 
	--que ten unha cantidade de polo menos 20 unidades. A soluci�n deber� 
	--facerse empregando o predicado EXISTS cunha subconsulta 
	--correlacionada. 

	select * from PRODUTO
	select * from PEDIDO

	select  pr.descricion
	from PRODUTO pr
	where exists (select pe.numero
									from PEDIDO pe
									where pe.cantidade >20 and 
									pr.identificador = pe.id_produto and
									pr.cod_fabricante = pe.cod_fabricante
									)

--9
	--Cidades das sucursais onde exista algún empregado cuxa 
	--cota de ventas represente m�is do 80% do obxectivo da 
	--oficina onde traballa. Para resolver esta consulta deberase 
	--empregar unha subconsulta correlacionada precedida de ANY.
	select * from SUCURSAL
	select * from EMPREGADO

	select s.cidade
	from SUCURSAL s
	where obxectivo*0.8 < any (select e.cota_de_vendas
								from EMPREGADO e
								where s.identificador = e.id_sucursal_traballa
								)
--10
	--Nome dos clientes cuxos empregados asignados traballan en 
	--sucursais da rexi�n OESTE. Non se poden usar joins, 
	--s� subconsultas encadeadas.


	select * from CLIENTE
	select * from EMPREGADO
	select * from SUCURSAL

	select c.nome
	from CLIENTE c
	where c.num_empregado_asignado in(select e.numero
										from EMPREGADO e
										where id_sucursal_traballa in (select s.identificador
																		from SUCURSAL s
																		where s.rexion = 'OESTE'
										) 
										)
