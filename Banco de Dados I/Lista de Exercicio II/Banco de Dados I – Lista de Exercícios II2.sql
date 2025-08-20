-- Parte 3 – Preparação do Ambiente e Junção de Tabelas --

-- Acessando o Banco de Dados --
Use ListaDeExercicio2
Go

-- Construção das tabelas --
Create Table Fornecedores 
(Codigo Int Primary Key identity(1,1) Not Null,
RazaoSocial Varchar(100) Not Null,
CNPJ Int Not null)
Go

Create Table Estoques 
(Codigo Int Primary Key identity(1,1) Not null,
Descicao Varchar(100) Not null,
Situacao Varchar(20) Not Null,
CodigoEmpresa int not null)
Go

Create Table Empresas
(Codigo int Primary Key identity(1,1) Not Null,
RazaoSocial varchar(100) Not Null,
CNPJ int Not Null,
DataCadastro Date Not Null Constraint DF_Empresa_DataCadastro Default GetDate())
Go

Create Table Clientes 
(Codigo Int Primary Key identity(1,1) Not Null,
CodEmpresa int Not Null,
Nome Varchar(100) Not Null,
DataUltimaCompra Date Not Null,
Situação Varchar(20) Not Null,
TipoCliente Varchar(20) Not null)
Go

Create Table Categorias_Produtos
(Codigo Int Primary Key Identity(1,1) Not Null,
Descricao Varchar(20) Not Null,
Statuss Varchar(10) Not Null)
Go

Create Table Produtos 
(CodProduto int Primary Key Identity(1,1) Not Null,
Descricao Varchar(20) Not Null,
DataCadastro Date Not Null Constraint DF_Produto_DataCadastro Default GetDate(),
CodEstoque Int Not Null,
CodCategoria Int Not Null,
SaldoEstoque Int Not Null)
Go

-- Inserindo dados nas Tabelas --
Insert Into Fornecedores (RazaoSocial, CNPJ)
Values ('Fornecedor A', 98850049),
       ('Fornecedor B', 91869496),
	   ('Fornecedor C', 79826376),
	   ('Fornecedor D', 31215572),
	   ('Fornecedor E', 44163822),
	   ('Fornecedor F', 89728805),
	   ('Fornecedor G', 83292731),
	   ('Fornecedor H', 54811572),
	   ('Fornecedor I', 11581176),
	   ('Fornecedor J', 93699501)
Go

Insert Into Empresas (RazaoSocial, CNPJ)
Values  ('Empresa Alpha Ltda', 12345678),
        ('Empresa Beta S.A.', 23456789),
        ('Empresa Gama ME', 34567890),
        ('Empresa Delta Ltda', 45678901),
        ('Empresa Epsilon EIRELI', 56789012),
        ('Empresa Zeta S.A.', 67890123),
        ('Empresa Eta ME', 78901234),
        ('Empresa Theta Ltda', 89012345),
        ('Empresa Iota Ltda', 90123456),
        ('Empresa Kappa S.A.', 12309876)
Go

INSERT INTO Clientes (CodEmpresa, Nome, DataUltimaCompra, Situação, TipoCliente)
VALUES (1, 'Cliente A', '2024-01-01', 'Ativo', 'Premium'),
       (2, 'Cliente B', '2024-02-01', 'Ativo', 'Regular'),
       (3, 'Cliente C', '2024-03-01', 'Inativo', 'Regular'),
       (4, 'Cliente D', '2024-04-01', 'Ativo', 'Premium'),
       (5, 'Cliente E', '2024-05-01', 'Ativo', 'Regular'),
       (6, 'Cliente F', '2024-06-01', 'Inativo', 'Regular'),
       (7, 'Cliente G', '2024-07-01', 'Ativo', 'Premium'),
       (8, 'Cliente H', '2024-08-01', 'Ativo', 'Regular'),
       (9, 'Cliente I', '2024-09-01', 'Inativo', 'Premium'),
       (10, 'Cliente J', '2024-10-01', 'Ativo', 'Regular')
Go

INSERT INTO Categorias_Produtos (Descricao, Statuss)
VALUES ('Eletrônicos', 'Ativo'),
       ('Vestuário', 'Ativo'),
       ('Alimentos', 'Ativo'),
       ('Móveis', 'Ativo'),
       ('Ferramentas', 'Inativo'),
       ('Bebidas', 'Ativo'),
       ('Higiene', 'Ativo'),
       ('Brinquedos', 'Inativo'),
       ('Automotivo', 'Ativo'),
       ('Livros', 'Ativo')
Go

Insert Into Estoques (Descicao, Situacao, CodigoEmpresa)
Values('Estoque de Produtos A', 'Ativo', 1),
    ('Estoque de Produtos B', 'Ativo', 2),
    ('Estoque de Produtos C', 'Inativo', 3),
    ('Estoque de Materiais', 'Ativo', 4),
    ('Estoque de Equipamentos', 'Ativo', 5),
    ('Estoque de Ferramentas', 'Inativo', 6),
    ('Estoque de Peças', 'Ativo', 1), 
    ('Estoque de Suprimentos', 'Ativo', 2),
    ('Estoque de Produtos D', 'Inativo', 3),
    ('Estoque de Produtos E', 'Ativo', 4)
Go

INSERT INTO Produtos (Descricao, CodEstoque, CodCategoria, SaldoEstoque)
VALUES ('Produto A', 1, 1, 100),
       ('Produto B', 2, 2, 200),
       ('Produto C', 3, 3, 150),
       ('Produto D', 4, 4, 300),
       ('Produto E', 5, 5, 50),
       ('Produto F', 6, 6, 120),
       ('Produto G', 7, 7, 180),
       ('Produto H', 8, 8, 90),
       ('Produto I', 9, 9, 70),
       ('Produto J', 10, 10, 60)
Go



-- Criando os relacionamentos físicos entre as tabelas -- 
Alter Table Produtos 
Add Constraint FK_CodProduto_Produtos foreign key (CodProduto)
References Categorias_Produtos(Codigo)
Go

Alter Table Produtos 
Add Constraint FK_CodProduto_Estoques foreign key (CodProduto)
References Estoques(Codigo)
Go

Alter Table Estoques 
Add Constraint FK_Codigo_Estoque_Empresa Foreign Key (Codigo)
References Empresas(Codigo)
Go

Alter Table Clientes 
Add Constraint Fk_Codigo_Cliente_Empresa Foreign Key (Codigo)
References Empresas(Codigo)
Go

-- Consultando os dados --
SELECT * FROM Fornecedores
Go

SELECT * FROM Empresas
Go

SELECT * FROM Estoques
Go

SELECT * FROM Clientes
Go

SELECT * FROM Categorias_Produtos
Go

SELECT * FROM Produtos
Go

-- Realizando Junção de Tabelas Estoques, Categorias_Produtos e Produtos --
Select P.CodProduto, P.Descricao, P.DataCadastro, P.CodEstoque,E.Descicao, E.Situacao, E.CodigoEmpresa, P.CodCategoria,C.Descricao, P.SaldoEstoque, C.Statuss
From Produtos P Inner Join Categorias_Produtos C On P.CodProduto = C.Codigo
                Inner Join Estoques E On P.CodProduto = E.Codigo
Go

-- Usando o mesmo select para apresentar  os produtos que possuem através da coluna quantidade o valor maior que 20
Select P.CodProduto, P.Descricao, P.DataCadastro, P.CodEstoque,E.Descicao, E.Situacao, E.CodigoEmpresa, P.CodCategoria,C.Descricao, P.SaldoEstoque, C.Statuss
From Produtos P Inner Join Categorias_Produtos C On P.CodProduto = C.Codigo
                Inner Join Estoques E On P.CodProduto = E.Codigo
Where P.SaldoEstoque > 20
Order By P.SaldoEstoque
Go

-- Usando o mesmo select para apresentar  os produtos  que possuem  através da coluna DataCadastro exclusivos valores de datas entre os dias: 2024-08-01 e 2024-12-31
Select Distinct P.CodProduto, P.Descricao, P.DataCadastro, P.CodEstoque,E.Descicao, E.Situacao, E.CodigoEmpresa, P.CodCategoria,C.Descricao, P.SaldoEstoque, C.Statuss
From Produtos P Inner Join Categorias_Produtos C On P.CodProduto = C.Codigo
                Inner Join Estoques E On P.CodProduto = E.Codigo
				where P.DataCadastro >= '2024-08-01' and P.DataCadastro <= '2024-12-31'
Order By P.DataCadastro
Go

-- Juntando as tabelas clientes e Empresas --
Select P.CodProduto, P.Descricao, P.DataCadastro, P.CodEstoque,E.Descicao, E.Situacao, P.CodCategoria,C.Descricao,  E.CodigoEmpresa, E2.RazaoSocial, C2.DataUltimaCompra, P.SaldoEstoque, C.Statuss
From Produtos P Inner Join Categorias_Produtos C On P.CodProduto = C.Codigo
                Inner Join Estoques E On P.CodProduto = E.Codigo
				Inner Join Empresas E2 On P.CodProduto = E2.Codigo
				Inner Join Clientes C2 On P.CodProduto = C2.Codigo
Where P.SaldoEstoque > 20
Order By P.SaldoEstoque
Go












