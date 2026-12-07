-- ==============================================
--      	    	ATIVIDADE 
-- ==============================================
select * from pessoas;

-- 1. Lista com nome de todas as mulheres
select nome from pessoas where sexo = 'F' order by nome;

-- 2. Lista com os dados de todos os que nascerem entre 01/01/2000 e 31/12/2015
select * from pessoas where nascimento between '2000-01-01' and '2015-12-31' order by nascimento;

-- 3. Lista de nome de todos os homens que trabalham como programador
select nome, profissao from pessoas where sexo = 'M' and profissao = 'Programador' order by nome;

-- 4. Lista com todos os dados de mulheres que nasceram no Brasil e o nome iniciado com J
select * from pessoas where sexo = 'F' and nacionalidade = 'Brasil' and nome like 'J%' order by nome;

--  5. Lista com nome e nacionalidade de todos os homens que tem Silva no nome, não nasceram no Brasil e pesam menos de 100kg
select nome, nacionalidade from pessoas where sexo = 'M' and nome like '%Silva%' and nacionalidade != 'Brasil' and peso < 100;

-- 6. Qual é a maior altura entre os homens que moram no Brasil.
select max(altura) from pessoas where sexo = 'M' and nacionalidade = 'Brasil';

-- 7. Qual a média de peso das pessoas cadastradas
select avg(peso) from pessoas;

-- 8. Qual o menor peso entre as mulheres que nasceram fora do Brasil e entre 01/01/1990 e 31/12/2000
select min(peso) from pessoas where sexo = 'F' and nacionalidade != 'Brasil' and nascimento between '1990-01-01' and '2000-12-31';

-- 9. Quantas mulheres tem mais de 1.90m de altura
select count(altura) from pessoas where sexo = 'F' and altura > 1.90;