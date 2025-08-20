-- Realizando uma simples união de valores --
Select 1
Union -- União de dados
Select 2
Union
Select 3
Go

-- Realizando union com valores Nulos --
Select 1
Union
Select Null
Union
Select 3
Union
Select 4
Go

-- Realizando Union completa considerando os valores duplicados --
Select 1 As ColuanaA, 2 As ColunaB
Union All -- União de todos os dados inclusives repetidos
Select 1,2
Union All
Select 2,2
Union All
Select 3,3
Union ALl
Select 3,3
Go

-- Simulando a União de Dados --
select 1
Union
Select 1
Union
Select 0
Union
Select NUll
Union
Select 'ABC'
Go

-- Resolvendo através das funções de conversão Convert() e Cast() --
Select Convert(Char(1),1) -- Utilizando a função convert() para conversão --
Union
Select COnvert(Char(1),1)
Union
Select Cast(0 As Char(1)) -- Utilizando a função Cast() para conversão --
Union 
Select Null
Union
Select 'ABC'
Go

-- Utilizando a União Completa - Union All --
-- Criando as Tabelas A e B na mesma transação --
Create Table TabelaA
(Valor TinyInt)

Create Table TabelaB
(Valor TinyInt)
Go

-- Inserindo os dados nas TabelasA e B na mesma transação --
Insert Into TabelaA VAlues (1), (2), (3), (Null)
Insert Into TabelaB VAlues (10), (20), (NULL), (0)
Go

-- Utilizando o Operador Union --
Select Valor, 'A' As NomeDaTabela From TabelaA
Union
Select Valor, 'B' As NomeDaTabela From TabelaB
Order By Valor Desc
Go

-- Utilizando o operador Union All--
Select Valor, 'A' As NomeDaTabela From TabelaA
Union All
Select Valor, 'B' As NomeDaTabela From TabelaB
Union All
Select 10, 'C'
Order By Valor Desc
Go

-- Criando a Tabela de Motoristas --
Create Table Motoristas
(CodigoMotorista int Primary Key,
Nome Varchar(100),
CPF Varchar(11) Unique)
Go

-- Criando a Tabela de Carros --
Create Table Carros
(CodigoCarro int Primary Key,
CodigoMotorista Int,
Modelo Varchar(100),
Placa Varchar(7) Unique
Foreign Key(CodigoMotorista) References Motoristas(CodigoMotorista))
GO

-- Inserindo dados a Tabela Motoristas --
Insert Into Motoristas
Values(1, 'Pedro', 2887458211),
      (2, 'Eduardo', 3887458231)
Go

-- Consultando a Tabela Motoristas --
Select CodigoMotorista, Nome, CPF From Motoristas
Go

-- Inserindo dados na Tabela Carros --
Insert Into Carros (CodigoCarro, CodigoMotorista, Modelo, Placa)
Values (1,2,'Gol','FBD3127'),(2,1,'Voyage','ABC2432'),
       (3,1,'Fusca','CJN9852')
Go

--Consultando --
Select CodigoCarro, CodigoMotorista, Modelo, Placa From Carros
Go

-- Join (Junção) -- Estabelcer uma forma de trazer dados de duas ou mais tabeas em um único Select --
Select M.CodigoMotorista As 'Código', M.CPF, M.Nome As 'Nome do Motorista',
       C.CodigoCarro, C.Modelo, C.Placa
From Motoristas M Inner Join Carros C -- Junção de Verdade, utiliza-se o operador AND na condição
                On M.CodigoMotorista = C.CodigoMotorista -- Condição da Junção --
Go

--Left Join --
Select M.CodigoMotorista As 'Código', M.CPF, M.Nome As 'Nome do Motorista',
       C.CodigoCarro, C.Modelo, C.Placa
From Motoristas M Left Join Carros C -- Junção de Verdade, utiliza-se o operador Or na condição
                On M.CodigoMotorista = C.CodigoMotorista -- Condição da Junção --
Go

-- Right Join --
Select M.CodigoMotorista As 'Código', M.CPF, M.Nome As 'Nome do Motorista',
       C.CodigoCarro, C.Modelo, C.Placa
From Motoristas M Right Join Carros C -- Junção de Verdade, utiliza-se o operador Or na condição
                On M.CodigoMotorista = C.CodigoMotorista -- Condição da Junção --
Go