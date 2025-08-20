Create Database DBTemp
Go

Use DBTemp
Go

Create Table T1 
(Codigo Int)
Go

Create Table T2
(Codigo Int,
Comando Varchar(10))
Go

-- Criando o Trigger denominado T_Comando --
Create Trigger T_Comando
On T1 -- A tabela a qual o Trigger está vinculado --
After Insert, Update, Delete -- Eventos de disparo que o Trigger será executado --
As

Begin

If Exists (Select * From Inserted) And Not Exists (Select * From Deleted)
 Insert Into T2 (Comando) Values ('Insert')

If Exists (Select * From inserted) And Exists (select * from Deleted)
 Insert Into T2 (Comando) Values ('Update')

If Not Exists (Select * from Inserted) And exists (Select * from Deleted)
 Insert Into T2 (Comando) Values ('Delete')

End
Go

-- Verificando a existência de Dados na Tabela T2 --
Select * From T2
Go

-- Testando o Trigger --
Insert Into T1 Values(1)
Go

Update T1
Set Codigo = 20
Where Codigo = 2
Go

Insert Into T1 Values(2), (3), (4)
Go

Delete From T1
Where Codigo = 3
Go

-- Limpando as linhas de registros lógicos existentes nas tabelas T1 e T2 --
Truncate table T1
Truncate table T2
Go

-- Alterando o Trigger denominado T_Comando --
Alter Trigger T_Comando
On T1 -- A tabela a qual o Trigger está vinculado --
After Insert, Update, Delete -- Eventos de disparo que o Trigger será executado --
As

Begin

If Exists (Select * From Inserted) And Not Exists (Select * From Deleted)
 Insert Into T2 (Codigo, Comando) Values ((Select Codigo From Inserted),'Insert')

If Exists (Select * From inserted) And Exists (select * from Deleted)
 Insert Into T2 (Codigo, Comando) Values ((Select Codigo From Inserted),'Update')

If Not Exists (Select * from Inserted) And exists (Select * from Deleted)
 Insert Into T2 (Codigo, Comando) Values ((Select Codigo From Deleted), 'Delete')

End
Go

-- Testando de novo o Trigger --
Insert Into T1 Values (1)
Go

-- Consultando T2 --
Select Codigo, Comando from T2
Go

-- Criando o Banco de Dados Estoques --

Create Database Estoques
Go
 
-- Acessando --

Use Estoques
Go
 
-- Criando a Tabela de Produtos --

Create Table Produtos
(CodigoProduto Int Primary Key,
NomeProduto Varchar(20) Not Null,
QuantidadeProduto Float Not Null)
Go
 
-- Criando a Tabela de Estoques --

Create Table Estoques
(CodigoEstoque TinyInt Primary Key,
DescricaoEstoque Varchar(20) Not Null)
Go
 
-- Criando a Tabela de Movimentacao --

Create Table Movimentacao
(CodigoMovimentacao Int Primary Key,
CodigoProduto Int Not Null,
CodigoEstoque TinyInt Not Null,
DataMovimentacao Date Default GetDate(),
Quantidade Float Not Null,
TipoMovimentacao Char(1) Default 'E')
Go

 -- Criando a Tabela de SaldosMovimentacaoProdutos --
Create Table SaldosMovimentacaoProdutos
(Codigo Int Identity(1,1) Primary Key,
CodigoProduto Int Not Null,
CodigoEstoque TinyInt Not Null,
SaldoProduto Float Not Null)
Go

-- Inserindo os valores --
Insert Into Produtos
Values (1,'A',10), (2,'B',20), (3,'C',30), (4,'D',40)
Go
 
Insert Into Estoques
Values (1,'Estoque A'), (2,'Estoque B')
Go
 
Insert Into Movimentacao (CodigoMovimentacao, CodigoProduto, CodigoEstoque, Quantidade, TipoMovimentacao)
Values (1, 2, 2, 18,'E'), (2, 3, 2, 12,'E'), (3, 1, 1, 5,'E'), (4, 4, 2, 12,'S')
Go
 
-- Carga inicial na Tabela de SaldosMovimentacaoProdutos com a quantidade inicial de Zero para todos os produtos --
Insert Into SaldosMovimentacaoProdutos
Select Distinct CodigoProduto, CodigoEstoque, 0 As SaldoProduto From Movimentacao
Go

-- Visualizando os Dados de Produtos, Estoques e Movimentações --
Select M.CodigoMovimentacao, M.CodigoProduto, P.NomeProduto, M.CodigoEstoque,
            E.CodigoEstoque, M.DataMovimentacao,
			Case M.TipoMovimentacao
			 When 'E' Then 'Entrada'
			 When 'S' Then 'Saída'
			 End As TipoMovimentacao,
			 M.Quantidade
From Movimentacao M Inner Join Produtos P
											On M.CodigoProduto = P.CodigoProduto
										  Inner Join Estoques E
										   On M.CodigoEstoque = E.CodigoEstoque
Go

-- Criando o Trigger T_ControleMovimentacaoSaldoProduto --
Create or Alter Trigger T_ControleMovimentacaoSaldoProduto
On Movimentacao
After Insert, Update 
As
Set NoCount On -- Desabilitando a contagem de linhas --

begin
Declare @CodigoProduto Int, @Quantidade Float, @TipoMovimentacao Char(1), @CodigoEstoque Int

Select @CodigoProduto = CodigoProduto, @Quantidade = Quantidade, @TipoMovimentacao = TipoMovimentacao,
       @CodigoEstoque = CodigoEstoque
From Inserted

If @TipoMovimentacao = 'E'
Begin
 Update SaldosMovimentacaoProdutos Set SaldoProduto = SaldoProduto + @Quantidade Where CodigoProduto = @CodigoProduto 
        And CodigoEstoque = @CodigoEstoque
 End
If @TipoMovimentacao = 'S'
Begin
 Update SaldosMovimentacaoProdutos Set SaldoProduto = SaldoProduto - @Quantidade Where CodigoProduto = @CodigoProduto
        And CodigoEstoque = @CodigoEstoque
End
End
Go

-- Inserindo novas movimentações de produtos --
Insert Into Movimentacao (CodigoMovimentacao, CodigoProduto, CodigoEstoque, Quantidade, TipoMovimentacao)
values (5, 1, 1,18, 'E')
Go

-- Consultando Saldos --
Select Codigo, CodigoProduto, CodigoEstoque, SaldoProduto  from SaldosMovimentacaoProdutos
Go