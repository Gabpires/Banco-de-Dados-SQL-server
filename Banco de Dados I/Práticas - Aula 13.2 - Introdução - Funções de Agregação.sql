-- Criando a Tabela Funcionarios --
Create Table Funcionarios 
(NumeroRegistro Int Primary Key Not Null,
 NomeFuncionario Varchar(80) Not Null,
 DtAdmissao Date Default GetDate(),
 Sexo Char(1) Not Null Default 'M',
 CodigoFuncao Char(2) Not Null,
 CodigoArea Char(2) Not Null,
 CodigoDoGestor TinyInt Not Null)
Go

-- Inserindo dados na tabela Funcionarios --
Insert Into Funcionarios (NumeroRegistro, NomeFuncionario, DtAdmissao, Sexo, CodigoArea, CodigoFuncao, CodigoDoGestor)
Values (101, 'Juca Sampaio', '2003-08-10', 'M', 'A3', 'F5',22),
	(104, 'Fernando Pereira', '2004-03-02', 'M', 'A4', 'F6',101),
	(134, 'João Alves', '2002-05-03', 'M', 'A5', 'F1',123),
	(121, 'Paulo Souza', '2001-12-10', 'M', 'A6', 'F5',115),
	(195, 'Maria Silveira', '2002-01-05', 'F','A3', 'F5',139),
	(139, 'Ana Laura', '2003-01-12', 'F', 'A4', 'F6',123),
	(123, 'Silvio Rocha', '2003-06-29', 'M', 'A6', 'F3',148),
	(148, 'Iolanda Aguiar', '2002-06-01', 'F', 'A5', 'F3',195),
	(115, 'Roberto Fernandes', '2003-10-15', 'M', 'A2', 'F2',22),
	(22, 'Sergio Noriega', '2000-02-10', 'M', 'A6', 'F6',22)
Go

