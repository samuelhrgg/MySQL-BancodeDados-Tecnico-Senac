/* Subquerys: Uma query posicionada dentro de uma outra query,
normalmente utilizada dentro do select (colunas) ou do filtros (where)*/

-- Criando os indicadores de gastos financeiros
use universidade_u;

select * from gasto;
select idgasto from gasto where tipo = 'realizado' and ano = 2019;
select idgasto from gasto where tipo = 'previsto' and ano = 2019;

-- Descobrindo o valor gasto em Janeiro sem ter o número do ID
select jan from gasto where idgasto = (select idgasto from gasto where tipo = 'realizado' and ano = 2019);
select jan from gasto where idgasto = (select idgasto from gasto where tipo = 'previsto' and ano = 2019);

-- Comparando o valor realizado e o valor previsto
select
	(select jan from gasto where idgasto = 
		(select idgasto from gasto where tipo = 'realizado' and ano = 2019)) as realizado,
	(select jan from gasto where idgasto = 
		(select idgasto from gasto where tipo = 'previsto' and ano = 2019)) as previsto;


-- A diferença entre os dois (subtraindo)
select
	(select jan from gasto where idgasto = 
		(select idgasto from gasto where tipo = 'realizado' and ano = 2019)) -
	(select jan from gasto where idgasto = 
		(select idgasto from gasto where tipo = 'previsto' and ano = 2019)) as Diferenca;

-- Trazendo as 3 colunas 

select
	-- coluna realizado
	(select jan from gasto where idgasto = 
		(select idgasto from gasto where tipo = 'realizado' and ano = 2019)) as realizado,
	-- coluna previsto
	(select jan from gasto where idgasto = 
		(select idgasto from gasto where tipo = 'previsto' and ano = 2019)) as previsto,
	-- coluna diferenca
	(select jan from gasto where idgasto = 
		(select idgasto from gasto where tipo = 'realizado' and ano = 2019)) -
	(select jan from gasto where idgasto = 
		(select idgasto from gasto where tipo = 'previsto' and ano = 2019)) as diferenca;

