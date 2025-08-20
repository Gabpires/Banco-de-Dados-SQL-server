-- Acessando o Banco de Dados --
Use RestricoesDeIntegridade
Go

-- Criando a Tabela Pessoas --
Create Table Pessoas
(Codigo Int Identity(1,4), 
 Nome Varchar(80) Not Null,
 Sexo Char(1) Default 'M',
 DataCadastro Date Constraint DF_Clientes_DataCadastro Default GetDate()+1,
 Salario Money Not Null,
 Constraint PK_Pessoas_Codigo Primary Key (Codigo))
Go

-- Populando a Tabela Pessoas, inserindo uma nova massa de dados --
Insert Into Pessoas (Nome, Salario)
Values (Concat('Pessoa número:',Ident_Current('Pessoas')), Rand()*1000)
Go 1000

-- Consultando os dados da Tabela Pessoas --
Select Codigo, Nome, Sexo, DataCadastro, Salario From Pessoas
Order By Salario Desc
Go

-- Atualizando os dados da Tabela Pessoas --
-- Alterando o valor da coluna Sexo --
Update Pessoas
Set Sexo = 'F'
Where Codigo >=800
Go

Select Codigo, Nome, Sexo, DataCadastro, Salario From Pessoas
Where Sexo = 'F'
Go

