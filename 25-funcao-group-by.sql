/*
Select - Agrupando registros (GROUP BY)

Select <coluna(s)> from <tabela(s)> where 
<filtro(s)> group by <coluna(s)> order by<coluna(s)>

Utilizamos em conjunto com funções de agregação(sum,max,min,count e avg)
*/
use universidade_u;

select * from aluno;
-- descobrir quantos registros tenho por nome de alunos, contabilizando as repetições
select nome from aluno group by nome;

select nome, count(*) as repeticao_nome
from aluno group by nome;

-- apresentar um indicador de ativos e inativos
select * from aluno;
select ativo_sn, count(*) as repeticao_ativo
from aluno group by ativo_sn;

-- combinar nome e ativo_sn
select ativo_sn, nome, count(*) as repeticao_agrupamento
from aluno group by ativo_sn, nome;

update aluno set ativo_sn = 1 where idaluno= 1;

-- descobrir o valor médio de todos os pagamentos agrupando por ativo_sn:
select ativo_sn, round(avg(valor_pago),2) as media_agrupamento
from aluno group by ativo_sn;

-- Tabela telefone - quantos registros possui por tipo
select tipo, count(*) as quantidade
from telefone group by tipo;









 
 
 
 