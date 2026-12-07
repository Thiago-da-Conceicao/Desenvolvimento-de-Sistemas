-- ==========================================
-- 				Exercicio
-- ==========================================

-- 1. Lista com profissões e seus respectivos quantitativos
select profissao, count(profissao) from pessoas group by profissao order by count(*) desc;

-- 2. Quantos homens e quantas mulheres nasceram após 01/01/2005
select sexo, count(sexo) from pessoas where nascimento > '2005-01-01' group by sexo;

-- 3. Lista de pessoas que nasceram fora do Brasil, mostrando o país de origem e o tota de pessoas nascidas lá, cima de 3 pessoas.
select nacionalidade, count(nacionalidade) from pessoas where nacionalidade != 'Brasil' group by nacionalidade having count(nacionalidade) > 3 order by nacionalidade;

-- 4. Lista agrupada pela altura, mostrando quantas pessoas pesam mais de 100Kg e estão acima da média de altura.
select avg(altura) from pessoas;
select altura, count(altura) from pessoas where peso > '100' group by altura having altura > (select avg(altura) from pessoas);