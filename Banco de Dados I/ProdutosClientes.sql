--Criar o banco de dados do mercado Bom preço --
Create Database BaseBomPreco
Go

--Acesso ao banco de dados --
Use BaseBomPreco
Go

-- Criação das tabelas --
Create Table produtos
(CodigoProduto int Not null,
NomeProduto Varchar(100) Not null,
ProdutoMedida Varchar(4) Not null,
PrecoProduto float Not Null)
Go

Alter Table produtos
 Add Constraint [PK_produtos_CodigoProduto] Primary Key (CodigoProduto)
 go

 Alter Table produtos
 Add CategoriaProduto VarChar(40) Not Null
 go

 Alter Table produtos
 Add CategoriaProduto VarChar(40) Not Null
 go

 Alter Table produtos
 Add CodigoCategoria int Not Null
 go

Create Table clientes 
(CPFCliente int Not null Primary Key,
NomeCliente Varchar(100) Not null,
ItensComprados Varchar(100) Not Null,
QuantidadeItem int not null,
PrecoFinal float not null,
DataCompra date not null)
GO

Create Table fornecedores
(CodigoFornecedor int Not null Primary Key,
CNPJFornecedor int Not null,
RazaoSocial Varchar(100) Not Null,
NomeFantasia Varchar (100) Not null)
Go

Create Table estoques 
(NotaFiscal int Not Null Primary Key,
CodigoCategoriaEstoque int Not Null,
NomeEstoque Varchar(100) not null,
ProdutosEstoque Varchar(100) not null,
QuantidadeProduto int Not Null)
Go

Create Table funcionarios 
(IdFuncionario int not null primary key,
NomeFuncionario Varchar(100) not null,
DepartamentoFuncionario Varchar(40) not null,
FuncionarioCargo Varchar(40) not null,
DataAdmissao date not null)
Go


Alter Table funcionarios
 Add SalarioFuncionario float Not Null
 go

 Create Table categorias 
 (CodigoCategoria int Primary Key,
 NomeEstoque Varchar(100),
 DescricaoCategoria Varchar(255))
 GO

 -- Adicionando o Relacionamento entre as tabelas Categorias e produtos através da coluna Codigo Categoria--
 alter table produtos
 Add Constraint FK_Produtos_Categorias_CodigoCategoria Foreign Key(CodigoCategoria)
 References categorias(CodigoCategoria)
 go