-- views = visões | MySQL, Oracle, Postgre
-- CTE = Common table expression -> SQL Server

-- Declarando o bloco de código Select..Value - Select Virtual --
Select Codigo, Nome, DataNascimento
From (Values(1, 'Pedro', '1980-04-28'),
            (2, 'Fernanda','1981-01-28')) 
As Tabela(Codigo, Nome, DataNascimento)
Go

-- Criando minha primeira View com base no Select..Values --
Create View V_MinhaPrimeiraVisao
As 
Select Codigo, Nome, DataNascimento
From (Values(1, 'Pedro', '1980-04-28'),
            (2, 'Fernanda','1981-01-28')) 
As Tabela(Codigo, Nome, DataNascimento)
Go

-- Executando a visão --
Select Codigo, Nome, DataNascimento from V_MinhaPrimeiraVisao
Where Nome = 'Pedro'
Go

-- Alterando o código fonte ou a Estrutura da View --
Alter View V_MinhaPrimeiraVisao
As
Select Codigo As 'Código', Nome, DataNascimento As 'Data de Nascimento', Salario
From (Values(1, 'Pedro', '1980-04-28', 1000),
            (2, 'Fernanda','1981-01-28', 2000)) 
As Tabela(Codigo, Nome, DataNascimento, Salario)
Go

-- executando --
Select * from V_MinhaPrimeiraVisao
Go

-- Consultando a estrutura da view --
Exec sp_help 'V_MinhaPrimeiraVisao'
Go

-- Consultando o código fonte da view --
Exec sp_helptext 'V_MinhaPrimeiraVisao'
Go

-- Alterando o código fonte ou a Estrutura da View -- Com criptografia
Alter view V_MinhaPrimeiraVisao With Encryption 
As
Select Codigo As 'Código', Nome, DataNascimento As 'Data de Nascimento', Salario
From (Values(1, 'Pedro', '1980-04-28', 1000),
            (2, 'Fernanda','1981-01-28', 2000)) 
As Tabela(Codigo, Nome, DataNascimento, Salario)
Go

-- Criando o Banco de Dados - MinhasVisoes --
Create Database MinhasVisoes
Go
 
-- Acessando o Banco de Dados - MinhasVisoes --
Use MinhasVisoes
Go
 
-- Criando a Tabela Cargos --
Create Table Cargos
(CodigoCargo Char(2) Primary Key Not Null,
  DescricaoCargo Varchar(50) Not Null,
  VlrSalario Numeric(6,2) Not Null)
Go
 
-- Criando a Tabela Departamentos --
Create Table Departamentos
(CodigoDepartamento Char(2) Primary Key Not Null,
DescricaoDepartamento Varchar(30) Not Null,
RamalTel SmallInt Not Null)
Go
 
-- Criando a Tabela Funcionarios --
Create Table Funcionarios 
(NumeroRegistro Int Primary Key Not Null,
NomeFuncionario Varchar(80) Not Null,
DtAdmissao Date Default GetDate(),
Sexo Char(1) Not Null Default 'M',
CodigoCargo Char(2) Not Null,
CodigoDepartamento Char(2) Not Null)
Go
 
-- Criando os relacionamentos --
Alter Table Funcionarios
Add Constraint [FK_Funcionarios_Cargos] Foreign Key (CodigoCargo)
   References Cargos(CodigoCargo)
Go
 
Alter Table Funcionarios
Add Constraint [FK_Funcionarios_Departamentos] Foreign Key (CodigoDepartamento)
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
	   ('C7', 'Presidente', 5600.00)
Go
 
Insert Into Departamentos (CodigoDepartamento,DescricaoDepartamento,RamalTel)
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
	   (22, 'Sergio Nogueira', '2000-02-10', 'M', 'C2', 'D4')
Go

-- Consultando --
Select * from Cargos
Go

Select * from Departamentos
Go

Select * from Funcionarios
Go

-- Rabiscando o Select --
Select NomeFuncionario, 
       Year(DtAdmissao) As 'Ano de Admissão',
	   DateDiff(Year, DtAdmissao, GetDate()) As 'Total de Anos Trabalhados',
	   DateDiff(Month, DtAdmissao, GetDate()) As 'Total de Meses Trabalhados',
	   DateDiff(Day, DtAdmissao, GetDate()) As 'Total de Dias Trabalhados'
From Funcionarios
Go

-- Criando a Visão V_ResumoTempoDeTrabalho --
Create view V_ResumoTempoDeTrabalho
As 
Select NomeFuncionario, 
       Year(DtAdmissao) As 'Ano de Admissão',
	   DateDiff(Year, DtAdmissao, GetDate()) As 'Total de Anos Trabalhados',
	   DateDiff(Month, DtAdmissao, GetDate()) As 'Total de Meses Trabalhados',
	   DateDiff(Day, DtAdmissao, GetDate()) As 'Total de Dias Trabalhados'
From Funcionarios
Go

-- Executando a Visão --
Select NomeFuncionario, [Ano de Admissão], [Total de Anos Trabalhados], 
       [Total de Meses Trabalhados], [Total de Dias Trabalhados] from V_ResumoTempoDeTrabalho
Where [Total de Meses Trabalhados] Between 265 and 280
Order by [Total de Anos Trabalhados] Desc
Go

-- Rabiscando o Select da Tabela Cargos --
Select DescricaoCargo, VlrSalario,
       Case 
	   when VlrSalario Between 100 and 599 Then (VlrSalario * 0.35)
	   when VlrSalario Between 600 and 799 Then (VlrSalario * 0.35)
	   when VlrSalario Between 800 and 999 Then (VlrSalario * 0.35)
	   When VlrSalario = 1000 Then (VlrSalario * 0.05)
	   Else 
	   VlrSalario * 0.01
	   End As Bonus
From Cargos
Go

-- Criando a visão V_CalculoBonificacaoAnual --
Create view V_CalculoBonificacaoAnual
As
Select DescricaoCargo, VlrSalario,
       Case 
	   when VlrSalario Between 100 and 599 Then (VlrSalario * 0.35)
	   when VlrSalario Between 600 and 799 Then (VlrSalario * 0.35)
	   when VlrSalario Between 800 and 999 Then (VlrSalario * 0.35)
	   When VlrSalario = 1000 Then (VlrSalario * 0.05)
	   Else 
	   VlrSalario * 0.01
	   End As Bonus
From Cargos
Go

-- Executando a view --
Select DescricaoCargo, Format(VlrSalario,'C','PT') As Salario, Format(Bonus,'C','PT') As Bonus,
       Format(VlrSalario + Bonus, 'C', 'PT') As 'Salario+Bonus'
from V_CalculoBonificacaoAnual
Go