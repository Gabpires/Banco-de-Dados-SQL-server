-- Aula 12 --
-- Álgebra relacional -- 
-- A matemática do relacionamento aplicada através dos operadores relacionais --

-- Criando a dataBase --
Create database AlgebraRelacional
Go

-- Acessando a Database --
Use AlgebraRelacional
Go

-- Criando a Tabela Cargos -- 
Create table Cargos
(CodigoCargo Char(2) Primary Key Not NUll,
DescricaoCargo Varchar(50) Not null,
VlrSalario Numeric(6,2) Not null)
Go

-- Criando a tabela departamentos --
Create table Departamentos 
(CodigoDepartamento Char(2) Primary Key Not null,
DescricaoDepartamento Varchar(30) Not null,
RamalTel SmallInt Not null)
Go

-- Criando a tabela funcionarios --
Create Table Funcionarios 
(NumeroRegistro int Primary Key Not Null,
NomeFuncionario Varchar(80) Not null,
DtAdmissao Date Default GetDate(),
Sexo Char(1) Not NUll Default 'M',
CodigoCargo Char(2) Not NUll,
CodigoDepartamento char(2) Not null)
Go

-- Criando os relacionamentos --
Alter Table Funcionarios
Add Constraint [FK_Funcionarios_Cargos] Foreign Key (CodigoCargo)
References Cargos(CodigoCargo)
Go

Alter Table Funcionarios
Add constraint [FK_Funcionarios_Departamentos] Foreign Key(CodigoDepartamento)
References Departamentos(CodigoDepartamento)
Go


-- Inserindo os Dados --
Insert Into Cargos (CodigoCargo, DescricaoCargo, VlrSalario)
Values ('C1', 'Aux.Vendas', 350.00), 
	         ('C2', 'Vigia', 400.00),
	         ('C3', 'Vendedor', 800.00),
	         ('C4', 'Aux.Cobrança', 250.00), 
	         ('C5', 'Gerente', 1000.00), 
	         ('C6', 'Diretor', 2500.00),
	         ('C7', 'Presidente', 2500.00)
Go
 
Insert Into Departamentos (CodigoDepartamento, DescricaoDepartamento, RamalTel)
Values ('D1', 'Assist.Técnica', 2246),
	         ('D2', 'Estoque', 2589),
	         ('D3', 'Administração', 2772),
	         ('D4', 'Segurança', 1810),
	         ('D5', 'Vendas', 2599),
	         ('D6', 'Cobrança', 2688)
Go
 
Insert Into Funcionarios (NumeroRegistro, NomeFuncionario, DtAdmissao, Sexo, CodigoCargo, CodigoDepartamento)
Values (101, 'Luis Sampaio', '2003-08-10', 'M', 'C3', 'D5'),
             (104, 'Carlos Pereira', '2004-03-02', 'M', 'C4', 'D6'),
	         (134, 'Jose Alves', '2002-05-03', 'M', 'C5', 'D1'),
	         (121, 'Luis Paulo Souza', '2001-12-10', 'M', 'C3', 'D5'),
             (195, 'Marta Silveira', '2002-01-05', 'F', 'C1', 'D5'),
	         (139, 'Ana Luiza', '2003-01-12', 'F', 'C4', 'D6'),
	         (123, 'Pedro Sergio', '2003-06-29', 'M', 'C7', 'D3'),
             (148, 'Larissa Silva', '2002-06-01', 'F', 'C4', 'D6'),
	         (115, 'Roberto Fernandes', '2003-10-15', 'M', 'C3', 'D5'),
             (22,  'Sergio Nogueira', '2000-02-10', 'M', 'C2', 'D4')
Go

-- Exemplo 1- Operador - Projeção - qual é o nome e data de admissão dos funcionários? --
Select NomeFuncionario, DtAdmissao 
From Funcionarios
Go

-- Exemplo 2 - Operador - Selecao/Restricao - Quais os funcionarios do sexo masculino --
Select NumeroRegistro, NomeFuncionario, DtAdmissao, Sexo, CodigoCargo, CodigoDepartamento
From Funcionarios
Where Sexo = 'M' -- clausula de restrição
Go

-- Exemplo 3 - Operadores - Projecao e Restrição - Quais os nomes e data de admissão dos funcionários de sexo feminino? --
Select  NomeFuncionario, DtAdmissao 
From Funcionarios
Where Sexo = 'F'
Go

-- Exemplo 4 - Operador - Produto Cartesiano -- Funcionarios X Cargos --
Select F.NomeFuncionario, C.DescricaoCargo
From Funcionarios F Cross Join Cargos C
Order by F.NomeFuncionario Asc
Go

-- Exemplo 5 - Operador - União - Combinação de Tabelas e Linhas entre selects distintos --
Select CodigoCargo, DescricaoCargo, VlrSalario
From Cargos
Where CodigoCargo In ('C1', 'C3', 'C5', 'C7')

Union 

Select CodigoCargo, DescricaoCargo, VlrSalario
From Cargos 
Where CodigoCargo In ('C2', 'C4', 'C6')

Union All

select CodigoCargo, DescricaoCargo, VlrSalario 
From Cargos
Where CodigoCargo in ('C1','C4','C7','C2')
Go

--Exemplo 6 - Operador - Interseção - Combinação de Tabelas e Linhas sem repetição --
Select CodigoCargo, DescricaoCargo, VlrSalario
From Cargos
Where CodigoCargo in ('C2','C4','C6')

Intersect --Leva em consideração valores que se repetem

Select CodigoCargo, DescricaoCargo, VlrSalario
From Cargos
Where CodigoCargo in ('C2', 'C3', 'C6', 'C7')
Go

-- Exemplo 7 - Operador - Diferença - Linhas Existentes em uma Tabela que não existem em outra --
Insert into Cargos(CodigoCargo, DescricaoCargo, VlrSalario)
Values ('C8',  'Aux.Vendas II', 550.00)
Go

-- O que existe em Cargos e Existe em funcionários -- 
Select F.NumeroRegistro, F.NomeFuncionario, F.DtAdmissao, F.Sexo, F.CodigoCargo, F.CodigoDepartamento
From Funcionarios F
Where Exists (Select CodigoCargo From Cargos)
Order By F.CodigoCargo Desc
Go

-- O que está em Cargos e esta em funcionarios --
Select F.NumeroRegistro, F.NomeFuncionario, F.DtAdmissao, F.Sexo, F.CodigoCargo, F.CodigoDepartamento
From Funcionarios F
Where F.CodigoCargo In (Select CodigoCargo From Cargos)
Order By F.CodigoCargo Desc
Go

-- Diferença entre cargos e funcionarios - O que existe em cargos que não existe em Funcionarios --
Select CodigoCargo From Cargos
Where CodigoCargo Not in (Select CodigoCargo From Funcionarios)
Go

-- Exemplo 8 - Operador - Junção - Combinação de linhas e colunas entre tabelas --
Select F.NumeroRegistro, F.NomeFuncionario, C.CodigoCargo, C.DescricaoCargo
From Funcionarios F Inner Join Cargos C
                    On F.CodigoCargo = C.CodigoCargo
Order by F.NomeFuncionario, F.CodigoCargo
GO

Select F.NumeroRegistro, F.NomeFuncionario, C.CodigoCargo, C.DescricaoCargo, D.DescricaoDepartamento, D.RamalTel
From Funcionarios F Inner Join Cargos C
                    On F.CodigoCargo = C.CodigoCargo
					Inner Join Departamentos D 
					On F.CodigoDepartamento = D.CodigoDepartamento
Order by F.NomeFuncionario, F.CodigoCargo
GO

 -- Exemplo 9 - Operador - Divisão - Relação Completa de todos os dados da tabela a Esquerda com todos os dados da Direita
 Create Table Projetos
 (CodigoProjeto Char(8) Primary Key Not Null,
 DescricaoProjeto Varchar(50) Not Null)
 Go

 Create Table Equipes
 (Codigo Int Primary Key Identity(1,1) Not Null,
 NumeroRegistroFuncionario Int Not NUll,
 CodigoProjeto Char(8) Not null)
 GO

 -- Criando os relacionamentos --
 Alter Table Equipes
 Add Constraint [FK_Equipe_Funcionarios] Foreign Key (NumeroRegistroFuncionario)
 References Funcionarios(NumeroRegistro)
 Go

 Alter Table Equipes
 Add Constraint [FK_Equipe_Projetos] Foreign Key (CodigoProjeto)
 References Projetos(CodigoProjeto)
 Go

 -- Inserindo os Dados --
 Insert Into Projetos (CodigoProjeto, DescricaoProjeto)
 Values ('Projeto1','Suporte'),('Projeto2','Manutenção'),('Projeto3','Desenvolvimento')
 Go

 Insert Into Equipes (NumeroRegistroFuncionario, CodigoProjeto)
 Values (101, 'Projeto1'),(104, 'Projeto1'),(134, 'Projeto1'),
        (101, 'Projeto2'),(104, 'Projeto2'),(101, 'Projeto3')
Go

-- Estabelecendo a divisão --
Select Eq.NumeroRegistroFuncionario, Fu.NomeFuncionario, Eq.CodigoProjeto, Pr.DescricaoProjeto
From Equipes Eq Inner Join Projetos Pr
                 On Eq.CodigoProjeto = Pr.CodigoProjeto
				 inner join Funcionarios Fu
				 On Fu.NumeroRegistro = Eq.NumeroRegistroFuncionario
Where Eq.CodigoProjeto = 'Projeto1' -- Aqui acontece a divisão
Go

Select Eq.NumeroRegistroFuncionario, Fu.NomeFuncionario, Eq.CodigoProjeto, Pr.DescricaoProjeto
From Equipes Eq Inner Join Projetos Pr
                 On Eq.CodigoProjeto = Pr.CodigoProjeto
                 
				 and Eq.CodigoProjeto = 'Projeto1' -- Aqui acontece a divisão
				 inner join Funcionarios Fu
				 On Fu.NumeroRegistro = Eq.NumeroRegistroFuncionario
Go

-- Exemplo 10 - Operador - Renomeação --
Select Replace('Pedroooo','o','i')
GO

Select 1 As 'Numero'
Go

-- Exemplo 11 - Operador de Atribuição --
Declare @Valor int

Set @Valor = 1 --Atribuição de valor para a variável

Select @Valor = 2 --Atribuição--

Set @Valor = @Valor + 1 -- Atribuição
Go

-- Exemplo 12 -- Operador - atribuição - aplicado a criação de colunas em tempo de execução --
Select NumeroRegistro As 'Número de Registro', -- Renomeando a coluna
       DtAdmissao As 'Data de Admissão',
	   Data=(Getdate()), --Atribuindo um valor para a nova coluna Data --
	   (GETUTCDATE()) As NovaData -- Atribuindo um valor para a nova coluna NovaData --
From Funcionarios
Order by NomeFuncionario, CodigoCargo Asc
GO

