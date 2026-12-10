-- Armazenando a data de nascimento dos alunos;

USE universidade_u;
select * from aluno;

alter table aluno add data_nascimento date;
-- inserindo registros;
update aluno set data_nascimento = '1950-05-01' where idaluno = 1;
update aluno set data_nascimento = '1999-04-23' where idaluno = 2;
update aluno set data_nascimento = '1979-03-15' where idaluno = 3;
update aluno set data_nascimento = '2005-07-23' where idaluno = 4;
update aluno set data_nascimento = '2009-10-07' where idaluno = 5;
update aluno set data_nascimento = '1982-01-12' where idaluno = 7;

select * from aluno;
