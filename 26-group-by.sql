/* Últimos requisitos do segundo requisito da universidade U*/

/* Segundo o cliente a faculdade ministra muitos cursos a distancia 
e gostaria de saber quais estados possuem o maior número de alunos 
e quais os cursos mais vendidos*/

-- Quantos alunos possuem por estado:
select estado, count(*) as Qtd_Aluno from endereco group by estado;

-- Estados com mais alunos, ordenados pelo total:
select estado, count(*) as Qtd_aluno from endereco
group by estado order by Qtd_aluno desc limit 2;

-- Cursos mais vendidos/alunos por curso:
select fk_idcurso, count(*) as total_matricula
from aluno_curso group by fk_idcurso order by total_matricula;

use universidade_u;

select * from endereco;


