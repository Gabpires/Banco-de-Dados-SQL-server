-- Criando o banco de dados Ranking --
Create database Ranking
Go

-- Acessando o banco de dados --
Use Ranking
Go

-- Criando a tabela Estudantes --
Create Table Estudantes
(Id int Primary key Identity(1,1),
Nome Varchar(20) not null,
Nota Tinyint Not null,
Curso Varchar(20) Not null)
On [Primary]
Go

-- Inserindo os dados --
Insert Into Estudantes (Nome, Nota, Curso)
Values ('Kim', 99, 'Inglês'), ('Thomas', 95, 'Inglês'),
('Jonh', 92, 'Inglês'), ('Mag', 97, 'Espanhol'),
('Sussy', 90, 'Espanhol'), ('Boby', 91,'Português'),
('Darth', 89, 'Português'), ('Larry', 85, 'Espanhol'),
('Curry', 82, 'Português'), ('James', 93, 'Português')
Go

/* Exemplo 1 - Aplicando a função - Dense_Rank() utilizando over (Order By)
para classificar a densidade de ranqueamento dos dados */
Select Dense_Rank() Over (Order By Curso Desc) As 'Densidade', Curso,
       Nome As 'Aluno', Nota
From Estudantes
Go

/* Exemplo 2 - Aplicando a função - Dense_Rank() utilizando Over (Partition By +
Order By) */
Select Dense_Rank() Over (Partition By Curso Order By Nota Desc) As 'Classificação',
       Curso, Nome As 'Aluno', Nota
From Estudantes
Go

/* Exemplo 3 - Aplicando a função NTile() utilizando Over (Order By) para se estabelecer 
a faixa de distribuição de linhas dentro do número de grupos */
Select NTile(5) Over (Order By Curso Desc) As 'Distribuição de Linhas',
       Nome As 'Aluno', Nota, Curso
From Estudantes
Where Id <= 8
Go

/* Exemplo 4 - Aplicando a Função - NTile() utilizando Over (Partition By + Order By) */
Select NTile(4) Over (Partition By Curso Order By Nota Desc) As 'Distribuição',
       Nome, Nota, Curso
From Estudantes
Where Id <= 8
Go

/* Exemplo 5 - Aplicando a Função - Rank() utilizando o Over (Order By) */
Select Rank() Over (Order By Curso) As 'Classificação', Curso As 'Nome Curso',
       Nome As 'Aluno',
	   Nota,
	   Id
From Estudantes
Where Id Between 4 and 9
Go

/* Exemplo 6 - Aplicando a Função - Rank() utilizando Over (Partition By + Order By) */
Select Rank() Over (Partition By Curso Order By Nome Asc) As 'Ranqueamento',
       Curso As 'Nome Curso',
	   Nome As 'Aluno',
	   Nota, Id
From Estudantes
Where Id between 4 and 9
Go

/* Exemplo 7 - Aplicando a função - Row_Number() utilizando Over (Order By) */
Select Row_Number() Over (Order By Nota Desc) As 'Linhas',
       Nome As 'Aluno', Nota, Id, Curso
From Estudantes
Go

/* Exemplo 8 - Aplicando a função - Row_Number() utilizando Over (Partition By + Order By) */
Select Row_Number() Over (Partition By Curso Order By Nota Desc) As 'Ordem de Classificação',
       Nome, Nota, Id, Curso
From Estudantes
Go

/* Exemplo 9 - Aplicando a função Row_Number() para estabelecer formas
diferentes de definição de números de linhas */
Select Row_Number() Over (Order By Nota Desc) As 'Classificação Geral',
       Row_Number() Over (Partition By Curso Order By Nota Desc) As 'Classificação Curso',
	   Row_Number() Over (Partition By Curso, Nome Order By Nota Desc) As 'Curso e Aluno',
	   Curso, Nome, Nota
From Estudantes
Order By [Classificação Geral] Asc
Go

---------------------------------------------------------------------------------------------------------------
--Criando a Tabela de Produtos --
Create Table Produtos 
(CodigoProduto Int Primary Key,
NomeProduto Varchar(10),
PrecoProduto Decimal(6,2))
Go

-- Inserindo os dados --
insert into Produtos (CodigoProduto, NomeProduto, PrecoProduto)
Values (1, 'Produto A', 10.00), (2, 'Produto B', 20.00),
       (3, 'Produto C', 30.00), (4, 'Produto D', 40.00),
	   (5, 'Produto E', 50.00), (6, 'Produto F', 60.00),
	   (7, 'Produto G', 70.00), (8, 'Produto H', 80.00),
	   (9, 'Produto I', 90.00), (10, 'Produto J', 100.00)
Go

-- Consultando a tabela de Produtos --
Select CodigoProduto, NomeProduto, PrecoProduto From Produtos
Go

-- Exemplo 1 - Função CUME_DIST() - Calcular a distribuição cumulativa dos preços dos produtos --
Select NomeProduto, PrecoProduto, CUME_DIST() Over (Order By PrecoProduto) As Distribuicao,
       PERCENT_RANK() Over (Order By PrecoProduto) As PercentRank
From Produtos
Order By Distribuicao Desc
Go

-- Exemplo 2 - Função First_Value() - Apresenta o primeiro preço na lista ordenada de produtos --
Select Top 1 NomeProduto, PrecoProduto, 
       FIRST_VALUE(PrecoProduto) Over (Order By PrecoProduto) As PrimeiroPrecoProduto
From Produtos
Go

-- Exemplo 3 - Função Last_Value() - Apresenta o último preço na lista ordenada de produtos --
Select Top 1 NomeProduto, PrecoProduto, 
       LAST_VALUE(PrecoProduto) Over (Order By PrecoProduto Desc) As PrimeiroPrecoProduto
From Produtos
Go

-- Exemplo 4 - Função LAG() - Acessa o preço do produto anterior na lista ordenada --
Select NomeProduto, PrecoProduto, 
       LAG(PrecoProduto, 1, 0) Over (Order by PrecoProduto) As PrecoProdutoAnterior
From Produtos
Order By PrecoProdutoAnterior Desc
Go

-- Exemplo 5 - Função LEAD() - Acessa o preço do produto seguinte na lista ordenada --
Select NomeProduto, PrecoProduto,
       LEAD(PrecoProduto, 1, 0) Over (Order By PrecoProduto) As PrecoProximoProduto
From Produtos
Go

-- Exemplo 6 - Função PERCENTILE_CONT() - Calcula o percentil contínuo (mediana) --
Select NomeProduto, PrecoProduto,
       Percentile_Cont(0.82) Within Group (Order By PrecoProduto) 
	   Over () As MedianaPreco
From Produtos
Go

-- Exemplo 7 - Função Percentile_Disc() - Calcula o percentil discreto (mediana)
Select NomeProduto, PrecoProduto,
       Percentile_Disc(0.82) Within Group (Order By PrecoProduto) Over() As Mediana
From Produtos
Go