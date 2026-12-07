use cadastro;

-- Mostrar todas as tabelas criadas
show tables;

desc cursos;
select * from cursos;

desc pessoas;
select * from pessoas;

-- Order BY (organiza as informações de acordo com a tabela selecionada)
select * from pessoas; -- Ordenada pelo ID
select * from pessoas order by nome; -- Ordenada pelo nome
select * from pessoas order by nome desc; -- (desc) Ordena de baixo para cima
select profissao, nome from pessoas order by profissao, nome; -- Seleção das colunas, ordena primeiro as profissões e depois os nomes 

-- Condição (where) atribui condições para pesquisa
select profissao, nome from pessoas where profissao = 'Ator' order by profissao, nome; -- Exemplo de operador relacional
select * from cursos; -- Pesquisa padrão
select nome, ano from cursos where ano between '2014' and '2016' order by ano; -- Condição between significa entre valores
select nome,descricao, ano from cursos where ano in ('2010', '2015', '2020') order by ano; -- Condição in permite escolher os valores desejados

-- Combinação de condições 
select nome, carga, totaulas from cursos where carga > '35' and totaulas < '30' order by nome; -- Retorna as informações que corresponde as 2 consdições informadas (&&)
select nome, carga, totaulas from cursos where carga > '35' or totaulas < '30' order by nome; -- Retorna as informações que corresponde a 1 das 2 consdições informadas (||)

-- Operador LIKE
select profissao, nome from pessoas where profissao like 'a%' order by profissao, nome; -- Faz a seleção dos itens que começa com 'A' usando % como coringa para o restante
-- % pode ser utilizado antes '%a", depois 'a%', ambos '%a%' ou em qualquer lugar para fazer a verificação 
select nome from pessoas where nome like '_e%' order by nome; -- O uso do _ obriga a ter algum caractere no lugar informado
-- Seguindo a mesma regra do %, o _ pode ser usado em qualquer lugar

-- Distinguindo
select distinct nacionalidade from pessoas order by nacionalidade; -- Distinct pega as informações Distintas (Diferentes) sem repetições

-- Função de Agregação - selecionar ou totalizar
-- count() 
select count(nacionalidade) from pessoas where nacionalidade = 'Brasil' or nacionalidade = 'EUA'; -- Conta quantas pessoas tem nacionalidade Brasil ou EUA
-- max()
select max(altura) from pessoas; -- Seleciona a altura máxima 
-- min()
select min(altura) from pessoas; -- Seleciona a altura mínima  
-- sum()
select sum(peso) from pessoas; -- Calcula o peso total, soma todas as informações
-- avg()
select avg(peso) from pessoas; -- Calcula a média (soma total / total de pessoas)


-- Função de AGRUPAMENTO e agregação
select nacionalidade, count(nacionalidade) from pessoas group by nacionalidade order by nacionalidade; 
-- Informa todas as nacionalidade e a quantidade de pessoas que possuem determinada nacionalidade
select nacionalidade, count(nacionalidade) from pessoas group by nacionalidade order by count(*) desc; -- Ordena pela quantidade

-- Utilizando a condição 
select nacionalidade, count(nacionalidade) from pessoas where nacionalidade != 'Brasil' group by nacionalidade order by nacionalidade;

-- having é a condição para o agrupamento
select nacionalidade, count(nacionalidade) from pessoas group by nacionalidade having count(nacionalidade) >= 5 order by count(*); -- Apenas quantidade >= 5

-- Usanso um select dentro de outro
select carga, count(carga) from cursos where ano > '2015' group by carga having carga > (select avg(carga) from cursos) order by count(*);