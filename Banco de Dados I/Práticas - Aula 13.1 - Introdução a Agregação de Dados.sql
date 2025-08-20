-- Criando o Banco de dados AgruparDados --
Create Database AgruparDados
Go

-- Acessando o Banco de Dados --
Use AgruparDados
Go

-- Criando a Tabela Estudantes --
Create Table Estudantes
(Codigo Int Primary Key Identity(1,1),
 Nome Varchar(20) Not Null,
 Classificacao TinyInt Not Null,
 Curso Varchar(20) Not Null)
Go

-- Inserindo os dados --
Insert Into Estudantes (Nome, Classificacao, Curso)
Values ('Kim', 99, 'Inglês'), ('Thomas', 95, 'Inglês'), ('Jonh', 92, 'Inglês'), ('Mag', 97, 'Espanhol'),
       ('Sussy', 90, 'Espanhol'), ('Boby', 91,'Português'), ('Darth', 89, 'Português'), ('Mary', 93, 'Inglês'),
       ('Fill', 90, 'Inglês'), ('Jax', 93, 'Inglês'), ('Brian', 78, 'Espanhol'), ('Newton', 98, 'Espanhol'),
       ('Philip', 91,'Português'), ('Zub', 78, 'Português')
Go

-- Consultando os Dados --
Select Codigo, Nome, Classificacao, Curso from Estudantes
Go

-- Determinando a contagem geral de Estudantes -- Através da utilização da Função de Agregação Count() --
Select Count(Codigo) As 'Contagem' From Estudantes
Go

-- Identificando o menor e o maior classifição de estudantes de acordo com o Curso -- Através das Funções de Agregação Min() e Max() --
Select Min(Codigo) As Minimo, Max(Codigo) As Maximo, Curso From Estudantes
Group By Curso
Go

-- Realizando o agrupamento de dados através da coluna Curso, estabelecendo a contagem para coluna Codigo --
Select Count(Codigo) As 'Quantidade', Curso
From Estudantes
Group By Curso
Order By Quantidade Desc
Go

-- Realizando o agrupamento de dados através da coluna Curso, estabelecendo a contagem para coluna Codigo e Média para coluna Classificacao --
Select Curso, Count(Codigo) As 'Contagem', AVG(Classificacao) As 'Media'
From Estudantes
Group By Curso
Order By Media Asc
Go

-- Utilizando cláusula Having --
Select Curso, Count(Curso) As 'Quantidade', Classificacao From Estudantes 
Group By Curso, Classificacao
Having Classificacao >= 92
Order By Classificacao
Go

-- Agrupando por Classificação com a contagem >=2 --
Select Classificacao, Count(Classificacao) As Contagem From Estudantes
Group By Classificacao
Having Count(Classificacao) >=2
Go

-- Exemplo 1 - Identificando os Estudantes com as notas menores e maiores por curso -- Utilizando autorelacionamento + SubQuery --
Select E.Curso, E.Nome, E.Classificacao
From Estudantes E Inner Join Estudantes E1
                                On E.Nome = E1.Nome
								And E.Classificacao = (Select Min(Classificacao) From Estudantes)
								Or E.Classificacao = (Select Max(Classificacao) From Estudantes)
Order By E.Classificacao
Go

-- Eliminando a Duplicidade --
Select Distinct E.Curso, E.Nome, E.Classificacao
From Estudantes E Inner Join Estudantes E1
                                On E.Nome = E1.Nome
								And E.Classificacao = (Select Min(Classificacao) From Estudantes)
								Or E.Classificacao = (Select Max(Classificacao) From Estudantes)
Order By E.Classificacao
Go

Select E.Curso, E.Nome, E.Classificacao
From Estudantes E
Where E.Classificacao = (Select Min(Classificacao) From Estudantes)
Or E.Classificacao = (Select Max(Classificacao) From Estudantes)
Order By E.Classificacao
Go


-- Exemplo 2 -- Identificando os Estudantes com as notas menores e maiores por curso -- Utilizando autorelacionamento em conjunto com Junções de Tabelas e SubQuerys declarados como Tabelas (E1, E2, E3) na Junção --
Select Distinct E.Curso, E.Nome, E1.Classificacao As 'Menor Nota', E2.Curso, E3.Nome, E2.Classificacao As 'Maior Nota'
From Estudantes E Inner Join (Select Curso, Min(Classificacao) As Classificacao From Estudantes Group By Curso) E1
                                On E.Curso = E1.Curso
								And E.Classificacao = E1.Classificacao
							   Inner Join (Select Curso, Max(Classificacao) As Classificacao From Estudantes Group By Curso) E2
							    On E.Curso = E2.Curso
								Or E.Classificacao = E2.Classificacao
							   Inner Join Estudantes E3
							    On E3.Curso = E2.Curso
								And E3.Classificacao = E2.Classificacao							    
Order By E1.Classificacao, E2.Classificacao
Go

-- Exemplo 3 -- Identificando os Estudantes com as notas menores e maiores por curso -- Utilizando Select Derivado através de Union, Funções de Agregação e Junção de Tabelas --
Select Apresentacao.Curso, E.Nome, Apresentacao.Nota, Apresentacao.Categoria
From 
(Select Curso, Min(Classificacao) As Nota, 'Menor' As Categoria From Estudantes
Group By Curso

Union

Select Curso, Max(Classificacao) As Nota, 'Maior' As Categoria From Estudantes
Group By Curso) As Apresentacao Inner Join Estudantes E
                                                        On Apresentacao.Curso = E.Curso
														And Apresentacao.Nota = E.Classificacao
Order By Apresentacao.Curso, Apresentacao.Categoria Asc
Go

