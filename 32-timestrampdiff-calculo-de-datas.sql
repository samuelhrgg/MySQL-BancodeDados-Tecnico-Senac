-- Calculando a idade de forma precisa

/* Timestamp: Marca temporal, tem seu início a partir da meia-noite do dia
01/01/1970. 

*/
select timestampdiff(YEAR, '1989-01-06', curdate());
-- espera-se sempre 3 parâmetros: (intervalo, data_inicial, data final)
-- Microsecond, second, minute, hour, day, week, month, quarter, year
select timestampdiff(month, '1989-01-06', curdate());

use universidade_u;
alter table aluno add idade int;
select * from aluno;

update aluno set idade = 28 where idaluno = 1;
update aluno set idade = 20 where idaluno = 2;
update aluno set idade = 45 where idaluno = 3;
update aluno set idade = 36 where idaluno = 4;
update aluno set idade = 17 where idaluno = 5;
update aluno set idade = 31 where idaluno = 7;

select timestampdiff(month, '1989-01-06', curdate());
-- Trazer 3 colunas: data nascimento, idade, idade correta usando timestampdiff

select data_nascimento, idade, timestampdiff(YEAR, data_nascimento, curdate()) 
	as idade_correta from aluno;

-- Removendo a coluna idade visto que não irá atualizar conforme passar os anos
alter table aluno drop idade;

