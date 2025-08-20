-- Criando o Banco de Dados--
Create Database RestricoesDeIntegridade
Go

Use RestricoesDeIntegridade
Go

Create Table Funcionarios 
(Codigo int primary key identity(1,1),
Nome varchar(80) Not null,
Sexo Char(1) Check (Sexo = 'F' or Sexo = 'M'),
RG int Not null Unique,
CPF int Not null Unique,
DataNascimento Date Check (DataNascimento >= '1950-01-01'),
DataCadastro DateTime Default GetDate(),
Email Varchar(100) Null)
Go

Create Table Clientes
(Codigo int identity(1,1),
Nome Varchar(80) not null,
Sexo Char(1),
RG int not null,
CPF int not null,
DataNascimento Date,
DataCadastro DateTime Constraint DF_Clientes_DataCadastro Default GetDate(),
Email Varchar(100) null,
Constraint PK_Clientes_Codigo Primary Key (Codigo),
Constraint CK_Clientes_Sexo Check (Sexo ='F' or Sexo = 'M'),
Constraint UQ_Clientes_RG Unique NonClustered (RG),
Constraint UQ_Clientes_CPF Unique NonClustered (CPF),
Constraint CK_Clientes_DataNascimento Check (DataNascimento >= '1950-01-01'))
Go

-- Adicionando uma nova constraint default--
Alter Table Clientes 
Add Constraint DF_Clientes_Sexo Default 'M' for Sexo
GO

--Removendo uma Constraint já existente --
Alter Table Clientes
Drop Constraint CK_Clientes_DataNascimento
Go

-- Adicionando uma nova Constraint de Validação(Check) --
Alter Table Clientes
Add constraint CK_Clientes_DataNascimento Check(DataNascimento >= '1900-01-01')
Go

-- alterar a tabela Funcionarios e a coluna Email --
Alter Table Funcionarios
Alter Column Email Varchar(200) Not Null
GO

--Alterar a Tabela Funcionarios e remover a coluna Email --
Alter Table Funcionarios
Drop Column Email
GO

-- Remover Fisicamente a Tabela --
Drop Table Clientes
Go

-- Criando a Tabela de Pessoas --
Create Table Pessoas
(Codigo Int Identity(1,4),
Nome Varchar(80) Not Null,
Sexo Char(1) Default 'M',
DataCadastro Date Constraint DF_Clientes_DT Default GetDate()+1,
Salario Money Not null,
Constraint PK_Pessoas_Codigo Primary Key(Codigo))
Go

-- inserindo uma nova massa de dados na tabela Pessoas --
Insert Into Pessoas (Nome,Salario)
Values (Concat('Pessoa Numero:', ident_current('Pessoas')), Rand()*1000)
Go 1000

-- consultando a tabela pessoas --
Select Codigo, Nome, Sexo, DataCadastro, Salario From Pessoas
Order By Salario Desc
Go

Select GetDate(), GetDate()+1, Rand(), Rand()*1000

--atualizando os dados da Tabela Pessoas--
--Alterando o valor da coluna Sexo--
Update Pessoas
Set Sexo = 'F'
Where Codigo >= 800
Go

Select Codigo, Nome, Sexo, DataCadastro, Salario From Pessoas
Where Sexo = 'F'
GO

Update Pessoas
Set DataCadastro='2024-10-18', Nome = 'Pessoas Bonitas'
Where Codigo Between 357 and 481
Go

-- Consultando Utilizando o operador like, para realizar a busca aproximada de valores caracteres -- REGEX
Select Codigo, Nome, Sexo, DataCadastro, Salario From Pessoas
Where Nome Like '% bonitas'
Go

Select Codigo, Nome, Sexo, DataCadastro, Salario From Pessoas
Where Salario Like '%9'
Order by Salario Desc
Go

-- Adicionando uma nova constraint na Tabela Pessoas --
Alter table Pessoas
Add Constraint CK_Pessoas_Salario Check(Salario <= 1000)
Go

-- Inserindo um novo registro lógico na Tabela Pessoas --
Insert Into Pessoas (Nome, Salario)
Values ('Pedros', 1001)
Go

-- Excluir dados da Tabela Pessoas com base na cláusula Where --
Delete From Pessoas 
Where Salario >=200 And Sexo = 'F'
Go

-- Utilizando uma Subquery - Select dentro de outro Select--
Select Nome, Salario, Sexo From Pessoas
Where Salario Not in (Select Salario from Pessoas Where Salario >= 500)
GO

-- Excluindo dados na Tabela Pessoas utilizando o operador in através do uso de uma SubQuery --
delete from Pessoas
Where Salario Not in (Select Salario From Pessoas Where Salario>900)
Go

-- Removendo todos os dados da Tabela Pessoas --
Delete from Pessoas 
Go

--Removendo todos os dados da Tabela Pessoas, recriando sua estrutura, reiniciando a PK e índice --
Truncate Table Pessoas -- Este Recurso funciona somente se a tabela nao tiver relacionamento --

-- Removendo fisicamente a Tabela Pessoas --
Drop Table Pessoas -- Este Recurso funciona somente se a tabela não contiver relacionamento --
Go


