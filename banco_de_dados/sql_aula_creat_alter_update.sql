-- Criando o Banco de Dados com o set para caracteres especiais
create database cadastro
default character set utf8mb4
default collate utf8mb4_general_ci;

use cadastro;

-- Criação da tabela pessosas com a configuração de caracteres padrão
create table pessoas(
id int not null auto_increment,
nome varchar(30) not null,
nascimento date,
sexo enum('M', 'F'),
peso decimal(5,2),
altura decimal(3,2),
nacionalidade varchar(20) default 'Brasil',
primary key(id)
)default charset = utf8mb4;

-- Inserindo dados na tabela informando as colunas, exceto a do id por ser auto_increment
insert into pessoas
(nome, nascimento, sexo, peso, altura, nacionalidade)
values
('Maria', '1999-12-30', 'F', '55.2', '1.65', 'Portugual');

-- Caso a ordem para inserir os dados seja exatamente a mesma dos campos (Utilizando o default caso seja padrão), não precisa informar no início
insert into pessoas values
(default, 'Thiago', '2000-4-19', 'M', '65.0', '1.64', default),
(default, 'João', '2000-3-5', 'M', '80', '2', default),
(default, 'Géssica', '2001-06-22', 'F', '57.9', '1.75', 'EUA');

-- Adicionando uma coluna 
alter table pessoas
add column test varchar(10);

-- Deletando a coluna
alter table pessoas
drop column test;
  
-- Adicionando uma nova coluna na tabela (after para indicar o local, caso contrario será criada por último)
alter table pessoas
add column profissao varchar(10) after nome;

-- Modificando definições 
alter table pessoas
modify column profissao varchar(20) not null default '';

-- Renomenado Coluna (colocar todas as definições para não perder as configuraçõoes)
alter table pessoas
change column profissao prof varchar(20) not null default '';

-- Renomeando tabela
alter table pessoas
rename to gafanhotos;

-- if not exists (cria caso não exista) impede de sobreescrever um bando ou tabela já existente
create table if not exists cursos(
nome varchar(30) not null unique,
descricao text,
carga int unsigned,
totaulas int,
ano year default '2016'
)default charset = utf8mb4;

-- Criando a chave primária (criando a nova coluna na 1º linha)
alter table cursos
add column idcurso int first;

-- Criando a chave primária
alter table cursos
add primary key(idcurso);

-- Inserindo dados na tabela cursos
insert into cursos values
('1','HTML4','Curso de HTML5','40','37','2014'),
('2','Algoritmos','Lógica de Programação','20','15','2014'),
('3','Photoshop','Dicas de Photoshop CC','10','8','2014'),
('4','PGP','Curso de PHP para iniciantes','40','20','2010'),
('5','Jarva','Introdução à Linguagem Java','10','29','2000'),
('6','MySQL','Bancos de Dados MySQL','30','15','2016'),
('7','Word','Curso completo de Word','40','30','2016'),
('8','Sapateado','Danças Rítmicas','40','30','2018'),
('9','Cozinha Árabe','Aprenda a fazer Kibe','40','30','2018'),
('10','YouTuber','Gerar polêmica e ganhar inscritos','5','2','2018');

-- Modificando as linhas incorretas

-- Corrigindo o nome
update cursos
set nome = 'HTML5'
where idcurso = '1';

-- Corrigindo o nome e o ano
update cursos
set nome = 'PHP', ano = '2015'
where idcurso = '4';

-- Modificação com limitação de linha (caso tenha mais de uma informação igual, o limit altera somente a quantidade max de linhas informada)
update cursos
set nome = 'Java', ano = '2015', carga = '40'
where idcurso = '5'
limit 1;

-- Removendo uma linha 
delete from cursos
where idcurso = '8';
delete from cursos
where idcurso = '9';
delete from cursos
where idcurso = '10';


-- Reset dos dados para uma nova sessão
truncate pessoas;
truncate cursos;

select * from cursos;
desc cursos;

select * from pessoas;
desc pessoas;


-- Aula select (Adicionando dados novos para preencher as tabelas)

alter table pessoas
change column prof profissao varchar(20) not null default '';

alter table pessoas
modify column profissao varchar(30) not null default '';

-- Adicionando o auto_increment na chave idcurso
alter table cursos
modify column idcurso int not null auto_increment;

insert into pessoas value
(default, 'Daniel Morais', 'Auxiliar Administrat', '1984-01-02', 'M', '78.50', '1.83', 'Brasil'),
(default, 'Talita Nascimento', 'Farmacêutico', '1999-12-30', 'F', '55.20', '1.65', 'Portugal'),
(default, 'Emerson Gabriel', 'Programador', '1920-12-30', 'M', '50.20', '1.65', 'Moçambique'),
(default, 'Lucas Damasceno', 'Auxiliar Administrat', '1930-11-02', 'M', '63.20', '1.75', 'Irlanda'),
(default, 'Leila Martins', 'Farmacêutico', '1975-04-22', 'F', '99.00', '2.15', 'Brasil'),
(default, 'Letícia Neves', 'Programador', '1999-12-03', 'F', '87.00', '2.00', 'Brasil'),
(default, 'Janaína Couto', 'Auxiliar Administrat', '1987-11-12', 'F', '75.40', '1.66', 'EUA'),
(default, 'Carlisson Rosa', 'Professor', '2010-08-01', 'M', '78.22', '1.98', 'Brasil'),
(default, 'Jackson Telles', 'Programador', '1999-01-23', 'M', '55.75', '1.33', 'Portugal'),
(default, 'Danilo Araujo', 'Dentista', '1975-12-10', 'M', '99.21', '1.87', 'EUA'),
(default, 'Andreia Delfino', 'Auxiliar Administrat', '1975-07-01', 'F', '48.64', '1.54', 'Irlanda'),
(default, 'Valter Vilmerson', 'Ator', '1985-10-12', 'M', '88.55', '2.03', 'Brasil'),
(default, 'Allan Silva', 'Programador', '1993-11-11', 'M', '76.99', '1.55', 'Brasil'),
(default, 'Rosana Kunz', 'Professor', '1935-01-16', 'F', '55.24', '1.87', 'Brasil'),
(default, 'Josiane Dutra', 'Empreendedor', '1950-01-20', 'F', '98.70', '1.04', 'Portugal'),
(default, 'Elvis Schwarz', 'Dentista', '2011-05-07', 'M', '66.69', '1.76', 'EUA'),
(default, 'Paulo Narley', 'Auxiliar Administrat', '1997-03-17', 'M', '120.10', '2.22', 'Brasil'),
(default, 'Joade Assis', 'Médico', '1930-12-01', 'M', '65.88', '1.78', 'França'),
(default, 'Nara Matos', 'Programador', '1978-03-17', 'F', '65.90', '1.33', 'Brasil'),
(default, 'Marcos Dissotti', 'Empreendedor', '2010-01-01', 'M', '53.79', '1.54', 'Portugal'),
(default, 'Ana Carolina Mendes', 'Ator', '2000-12-15', 'F', '88.30', '1.54', 'Brasil'),
(default, 'Guilherme de Sousa', 'Dentista', '2001-05-18', 'M', '132.70', '1.97', 'Moçambique'),
(default, 'Bruno Torres', 'Auxiliar Administrat', '2000-01-30', 'M', '44.65', '1.65', 'Brasil'),
(default, 'Yuji Homa', 'Empreendedor', '1996-12-25', 'M', '33.90', '1.22', 'Japão'),
(default, 'Raian Porto', 'Programador', '1989-05-05', 'M', '54.89', '1.54', 'Brasil'),
(default, 'Paulo Batista', 'Ator', '1999-03-15', 'M', '110.12', '1.87', 'Portugal'),
(default, 'Monique Precivalli', 'Auxiliar Administrat', '2013-12-30', 'F', '48.20', '1.22', 'Brasil'),
(default, 'Herisson Silva', 'Auxiliar Administrat', '1965-10-10', 'M', '74.65', '1.56', 'EUA'),
(default, 'Tiago Ulisses', 'Dentista', '1993-04-22', 'M', '150.30', '2.35', 'Brasil'),
(default, 'Anderson Rafael', 'Programador', '1989-12-01', 'M', '64.22', '1.44', 'Irlanda'),
(default, 'Karine Ribeiro', 'Empreendedor', '1988-10-01', 'F', '42.10', '1.65', 'Brasil'),
(default, 'Roberto Luiz Debarba', 'Ator', '2007-01-09', 'M', '77.44', '1.56', 'Brasil'),
(default, 'Jarismar Andrade', 'Dentista', '2000-06-23', 'F', '63.70', '1.33', 'Brasil'),
(default, 'Janaina Oliveira', 'Professor', '1955-03-12', 'F', '52.90', '1.76', 'Canadá'),
(default, 'Márcio Mello', 'Programador', '2011-11-20', 'M', '54.11', '1.55', 'EUA'),
(default, 'Robson Rodolpho', 'Auxiliar Administrat', '2000-08-08', 'M', '110.10', '1.76', 'Brasil'),
(default, 'Daniele Moledo', 'Empreendedor', '2006-08-11', 'F', '101.30', '1.99', 'Brasil'),
(default, 'Neto Sophiate', 'Ator', '1996-05-17', 'M', '59.28', '1.65', 'Portugal'),
(default, 'Neriton Dias', 'Auxiliar Administrat', '2009-10-30', 'M', '48.99', '1.29', 'Brasil'),
(default, 'André Schmidt', 'Programador', '1993-07-26', 'M', '55.37', '1.22', 'Angola'),
(default, 'Isaias Buscarino', 'Dentista', '2001-01-07', 'M', '99.90', '1.55', 'Moçambique'),
(default, 'Rafael Guimma', 'Empreendedor', '1968-04-11', 'M', '88.88', '1.54', 'Brasil'),
(default, 'Ana Carolina Hernandes', 'Ator', '1970-10-11', 'F', '65.40', '2.08', 'EUA'),
(default, 'Luiz Paulo', 'Professor', '1984-11-01', 'M', '75.12', '1.38', 'Portugal'),
(default, 'Bruna Teles', 'Programador', '1980-11-07', 'F', '55.10', '1.86', 'Brasil'),
(default, 'Diogo Padilha', 'Auxiliar Administrat', '2000-03-03', 'M', '54.34', '1.88', 'Angola'),
(default, 'Bruno Miltersteiner', 'Dentista', '1986-02-19', 'M', '77.45', '1.65', 'Alemanha'),
(default, 'Elaine Nunes', 'Programador', '1998-08-15', 'F', '35.90', '2.00', 'Canadá'),
(default, 'Silvio Ricardo', 'Programador', '2012-03-12', 'M', '65.99', '1.23', 'EUA'),
(default, 'Denilson Barbosa da Silva', 'Empreendedor', '2000-01-08', 'M', '97.30', '2.00', 'Brasil'),
(default, 'Jucinei Teixeira', 'Professor', '1977-11-22', 'F', '44.80', '1.76', 'Portugal'),
(default, 'Bruna Santos', 'Auxiliar Administrat', '1991-12-01', 'F', '76.30', '1.45', 'Canadá'),
(default, 'André Vitebo', 'Médico', '1970-07-01', 'M', '44.11', '1.55', 'Brasil'),
(default, 'Andre Santini', 'Programador', '1991-08-15', 'M', '66.00', '1.76', 'Itália'),
(default, 'Ruan Valente', 'Programador', '1998-03-19', 'M', '101.90', '1.76', 'Canadá'),
(default, 'Nailton Mauricio', 'Médico', '1992-04-25', 'M', '86.01', '1.43', 'EUA'),
(default, 'Rita Pontes', 'Professor', '1999-09-02', 'F', '54.10', '1.35', 'Angola'),
(default, 'Carlos Camargo', 'Programador', '2005-02-22', 'M', '124.65', '1.33', 'Brasil'),
(default, 'Philppe Oliveira', 'Auxiliar Administrat', '2000-05-23', 'M', '105.10', '2.19', 'Brasil'),
(default, 'Dayana Dias', 'Professor', '1993-05-30', 'F', '88.30', '1.66', 'Angola'),
(default, 'Silvana Albuquerque', 'Programador', '1999-05-22', 'F', '56.00', '1.50', 'Brasil');

insert into cursos value
(default, 'HTML5', 'Curso de HTML5', 40, 37, 2014),
(default, 'Algoritmos', 'Lógica de Programação', 20, 15, 2014),
(default, 'Photoshop5', 'Dicas de Photoshop CC', 10, 8, 2014),
(default, 'PHP', 'Curso de PHP para iniciantes', 40, 20, 2015),
(default, 'Java', 'Introdução à Linguagem Java', 40, 29, 2015),
(default, 'MySQL', 'Bancos de Dados MySQL', 30, 15, 2016),
(default, 'Word', 'Curso completo de Word', 40, 30, 2016),
(default, 'Python', 'Curso de Python', 40, 18, 2017),
(default, 'POO', 'Curso de Programação Orientada a Objetos', 60, 35, 2016),
(default, 'Excel', 'Curso completo de Excel', 40, 30, 2017),
(default, 'Responsividade', 'Curso de Responsividade', 30, 15, 2018),
(default, 'C++', 'Curso de C++ com Orientação a Objetos', 40, 25, 2017),
(default, 'C#', 'Curso de C#', 30, 12, 2017),
(default, 'Android', 'Curso de Desenvolvimento de Aplicativos para Android', 60, 30, 2018),
(default, 'JavaScript', 'Curso de JavaScript', 35, 18, 2017),
(default, 'PowerPoint', 'Curso completo de PowerPoint', 30, 12, 2018),
(default, 'Swift', 'Curso de Desenvolvimento de Aplicativos para iOS', 60, 30, 2019),
(default, 'Hardware', 'Curso de Montagem e Manutenção de PCs', 30, 12, 2017),
(default, 'Redes', 'Curso de Redes para Iniciantes', 40, 15, 2016),
(default, 'Segurança', 'Curso de Segurança', 15, 8, 2018),
(default, 'SEO', 'Curso de Otimização de Sites', 30, 12, 2017),
(default, 'Premiere', 'Curso de Edição de Vídeos com Premiere', 20, 10, 2017),
(default, 'After Effects', 'Curso de Efeitos em Vídeos com After Effects', 20, 10, 2018),
(default, 'WordPress', 'Curso de Criação de Sites com WordPress', 60, 30, 2019),
(default, 'Joomla', 'Curso de Criação de Sites com Joomla', 60, 30, 2019),
(default, 'Magento', 'Curso de Criação de Lojas Virtuais com Magento', 50, 25, 2019),
(default, 'Modelagem de Dados', 'Curso de Modelagem de Dados', 30, 12, 2020),
(default, 'HTML4', 'Curso Básico de HTML, versão 4.0', 20, 9, 2010),
(default, 'PHP7', 'Curso de PHP, versão 7.0', 40, 20, 2020),
(default, 'PHP4', 'Curso de PHP, versão 4.0', 30, 11, 2010);