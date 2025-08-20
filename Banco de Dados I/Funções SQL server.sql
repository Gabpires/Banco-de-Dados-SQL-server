-- Acessando o banco de dados Model (Banco de dados do Sistema)
Use Model 
Go

-- Obtendo o ID da Sessão Atual -- 
Select @@SPID As 'Número da Sessão'
Go

-- Obtendo o ID do banco de Dados --
Select DB_ID() As 'Número do Banco'
Go

-- Obtendo informações sobre a banco de dados -- 
Select DB_ID() as 'ID', DB_NAME() As 'Database'
Go

-- Montando um select sem existir dados armazenados --
Select 1 As 'Código', 'Arroz' As 'Produto', 100 As 'Valor'
Go

-- Consultando dados de uma tabela --
Select * From Sys.database_files
Go

-- Projetando o comando Select para trazer colunas específicas --
Select name, physical_name, file_guid, create_lsn 
from sys.database_files
Go

-- Simulando um conjunto de valores armazenados em memória --
Select 1 As 'Código', 'Pedro' As Nome
Union
Select 2, 'Eduardo'
GO

Select Alunos.Codigo, Alunos.Nome
from (Values (1,'Gab'),
             (2,'Eduardo'),
			 (3,'Malú')
	) As Alunos(Codigo, Nome)
Go

-- Criando o meu primeiro Banco de Dados Relacional -- 
Create Database MeuBancoGabriel
Go

-- Acessando o Banco de Dados - MeuBanco -

Use MeuBancoGab
GO

-- Criando a Tabela de Alunos --
Create Table Alunos
(CodigoDoAluno int Not Null, -- não aceita nulo
NomedoAluno Varchar(100) Not Null,
IdadedoAluno Tinyint Null,
DataNascimentodoAluno Date Not Null,
HoraNascimentodoAluno Time Null,
GenerodoALuno Char(1) Not Null)
Go

-- Consultando a estrutura da Tabela Alunos armazenada no banco de Dados - MeuBanco --
Select * From Alunos --cuidado com uso dos astericos
Go

-- Projetando --

Select CodigoDoAluno, NomedoAluno, IdadedoAluno, DataNascimentodoAluno, HoraNascimentodoAluno, GenerodoALuno
From Alunos
Go