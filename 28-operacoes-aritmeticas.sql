/* Projetando resultados com operações aritméticas

adição/soma : representado por (+)
subtração: representado por (-)
divisão: representado por (/)
multiplicação: representado por (*)
*/
-- === SOMA ==== 
select (144 + 257) as total_soma; 
-- == SUBTRAÇÃO ==
select (144 - 257) as total_subtracao;
-- == MULTIPLICAÇÃO == 
select (144 * 257) as total_multiplicacao;
-- == DIVISÃO ==
select (144/257) as total_divisao;


select * from gasto;
-- == INSERINDO OS DADOS NA TABELA GASTO ==
insert into gasto(ano,tipo,jan,fev,mar,abr,mai,jun,jul,ago,`set`,`out`,nov,dez)
values(2019,'previsto',18000,17000,19000,20000,
17000,18000,18500,18500,1800,17500,18000,17000);

insert into gasto(ano,tipo,jan)values(2019,'realizado',18353.20);
update gasto set fev = 17555.55 where idgasto = 3;
update gasto set mar = 19435.73 where idgasto = 3;
update gasto set abr = 22753.12 where idgasto = 3;
update gasto set mai = 16198.12 where idgasto = 3;
update gasto set jun = 17451.88 where idgasto = 3;
update gasto set jul = 18975.40 where idgasto = 3;
update gasto set ago = 19163.84 where idgasto = 3;
update gasto set `set` = 1813.56 where idgasto = 3;
update gasto set `out` = 17667.91 where idgasto = 3;
update gasto set nov = 17936.33 where idgasto = 3;
update gasto set dez = 17125.88 where idgasto = 3;

select * from gasto where idGasto = 3;
-- Realizando a soma;
select(jan+fev+mar+abr+mai+jun+jul+ago+`set`+`out`+nov+dez) as soma
from gasto where idgasto = 3;

-- Realizando a média:
select truncate(((jan+fev+mar+abr+mai+jun+jul+ago+`set`+`out`+nov+dez) / 12),2)
as media from gasto where idgasto = 3;





