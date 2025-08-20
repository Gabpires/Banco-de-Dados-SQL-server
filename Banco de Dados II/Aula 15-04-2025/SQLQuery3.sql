-- Exemplo 1 - Criando um Pivot Básico -- Contando Valores Numéricos --
Create Table Usuarios 
(Codigo TinyInt, 
 Nome Varchar(10))
Go

-- Inserindo --
Insert Into Usuarios  Values (1,'jose')
Insert Into Usuarios  Values (2,'mario')
Insert Into Usuarios  Values (1,'jose')
Insert Into Usuarios  Values (2,'mario')
Insert Into Usuarios  Values (3,'celso')
Insert Into Usuarios  Values (4,'andre')
Go

-- Consultando os Dados --
Select * From Usuarios
Go

-- Montando o Pivot Table -- Transformando os nomes dos usuarios em colunas distintas --
Select * from Usuarios
Pivot (Count(Codigo) For Nome In ([Jose], [Mario], [Celso], [Andre])) As pvt
go

-- Melhorando o código --
Select pvt.Andre, pvt.Celso, pvt.Jose, pvt.Mario from Usuarios
Pivot (Count(Codigo) For Nome In ([Jose], [Mario], [Celso], [Andre])) As pvt
go

-- Exemplo 2 - Criando um Pivot básico -- Contando valores caracteres --
-- Removendo a Tabela Usuarios --
Drop Table Usuarios
Go

-- Recriando a tabela Usuarios --
Create Table Usuarios 
(Codigo TinyInt Identity(1,1),
Nome Varchar(10),
IdUsuario TinyInt)
Go

-- Inserindo --
Insert Into Usuarios  Values ('jose', 12)
Insert Into Usuarios  Values ('mario', 10)
Insert Into Usuarios  Values ('jose', 12)
Insert Into Usuarios  Values ('mario', 10)
Insert Into Usuarios  Values ('celso', 8)
Insert Into Usuarios  Values ('andre', 6)
Go

-- Montando o Pivot table -- Transformando os valores do IdUsuario em colunas --
Select Pvt.[6], Pvt.[8], Pvt.[10], Pvt.[12] From Usuarios
Pivot (Count(Nome) For IdUsuario in ([6], [8], [10], [12])) As Pvt
Go

-- Removendo as repetições de linhas --
Select * from -- Select de apresentação dos dados --
(Select Nome, IdUsuario From Usuarios) As SelectBase -- Pivot vai usar as colunas --
Pivot (Count(Nome) For IdUsuario in ([6], [8], [10], [12])) As Pvt
Go

---------------------------------------------------------------------------------------------------------
-- Exemplo 3 -- Trabalhando com funções de agregação no Pivot Table
Create Table Vendas
(CodigoVenda Int Identity(1,1) Primary Key CLustered,
AnoVenda SmallInt,
ValorVenda Money)
Go

-- Inserindo --
Insert Into Vendas
Values (2015, 12000), (2016, 18000), (2017, 25000),
       (2015, 15000), (2016, 6000), (2016, 20000),
	   (2017, 24000), (2018, 120), (2018, 1000),
	   (2019, 200), (2019, 150), (2020, 600),
	   (2020, 200), (2021, 4000), (2022, 8000)
Go

-- Consultando --
Select * From Vendas
Go

-- Montando o Pivot Table -- Transformando as Linhas dos Anos em Colunas --
Select * from -- Select de apresntação --
(Select AnoVenda, ValorVenda From Vendas) As V -- Select Base--
Pivot (Sum(ValorVenda) For AnoVenda in ([2015], [2016], [2017], [2018])) As PvtVendas
Go

-- Montando um Pivot Table Sumarizado --
Select ([2016]+[2018]+[2020]) As SomaAnosPares,
       ([2015]+[2017]+[2019]) As SomaAnosImpares,
	   ([2016]+[2018]+[2020]+[2015]+[2017]+[2019]) As SomaGeral
From
(Select AnoVenda, ValorVenda From Vendas) As V -- Select Base--
Pivot (Sum(ValorVenda) For AnoVenda in ([2015], [2016], [2017], [2018], [2019], [2020])) As PvtVendas
Go

-- Operador UnPivot --
-- Exemplo 1 -- Venda por Funcionário --
-- Criando a Tabela VendasPorFuncionário --
Create Table VendasPorFuncionario
(CodigoFuncionario TinyInt,
Empresa1 TinyInt,
Empresa2 TinyInt,
Empresa3 TinyInt,
Empresa4 TinyInt,
Empresa5 TinyInt)
Go

-- Inserindo --
Insert Into VendasPorFuncionario Values (1,4,3,5,4,4)
Insert Into VendasPorFuncionario Values (2,4,1,5,5,5)
Insert Into VendasPorFuncionario Values (3,4,3,5,4,4)
Insert Into VendasPorFuncionario Values (4,4,2,5,5,4)
Insert Into VendasPorFuncionario Values (5,5,1,5,5,5)
Go

-- Consultando --
Select * From VendasPorFuncionario
Go

-- Montando o UnPivot -- Transformando as colunas de empresas em linhas
Select CodigoFuncionario, NomeDaEmpresa, TotalDeVendasPorEmpresa From
(Select CodigoFuncionario, Empresa1, Empresa2, Empresa3, Empresa4, Empresa5 From VendasPorFuncionario) As U -- Select Base --
UnPivot (TotalDeVendasPorEmpresa For NomeDaEmpresa In (Empresa1, Empresa2, Empresa3, Empresa4, Empresa5)) As UnPvt
Order By NomeDaEmpresa
Go