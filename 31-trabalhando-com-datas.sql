/*Select - Trabalhando com funções de data

Curdate ou Current_date → Retorna a data atual do sistema
Now → Retorna a data e hora atual
Date format → formata a projeção da data
Extract → extrai parte de uma determinada data
Date Add → adicionar um intervalo de tempo a data
Datediff → retorna o número de dias entre duas datas
Period diff → retorna o número de meses entre duas datas
Dayofyear → retorna o dia do ano atual (entre 1 e 366)

*/
use universidade_u;

-- Recuperar a data atual:
select curdate();
select current_date();

-- Retornar a data e hora atual:
select now();

-- Retornar a data formatada:
select date_format(curdate(), '%d/%m/%y') as data_atual;
select date_format('1999-05-15', '%M %D, %Y') as data_atual;

-- %d - dia do mês de 1 à 31;
-- %D - dia do mês com sufixo em inglês
-- %m - mes de 1 à 12;
-- %M - nome do mês com sufixo em inglês
-- %y - ano (AA)
-- %Y - ano (AAAA) 

-- Extrair parte da data
-- day, month or year
select extract(day from curdate());
select extract(month from curdate());
select extract(year from '1999-05-15');


-- Date_add: adicionar um intervalo de tempo
-- second, minute, hour, day, month or year;
select '1990-12-01'as data_definida;
select date_add('1990-12-01', interval 4 day);
select date_add('1990-12-01', interval 5 month);
select date_add('1990-12-01', interval 1 hour);
select date_add(current_date(), interval -5 month);
select current_date() as data_atual, date_add(current_date(), 
	interval 2 day) as data_modificada;

-- Datediff: número de dias entre duas datas
select '2025-10-28' as data_inicial, curdate() as data_atual;

select '2025-10-28' as data_inicial, curdate() as data_atual, 
	datediff(curdate(),'2025-10-28') as dias_totais;

-- Utilizem o datediff para descobrir a idade aproximada do Júlio:
-- Data de nascimento: 1987-10-08 

select '1987-10-08' as data_nascimento, curdate() as data_atual,
	datediff(curdate(),'1987-10-08') as diferenca, 
    floor(datediff(curdate(),'1987-10-08') / 365) as idade_aproximada;
    
