-- Acessando o Banco de Dados --
Use AgruparDados
Go

-- Criando as Tabelas Temporárias - #Produtos e #Vendas --
Create Table #Produtos 
(Codigo Int Identity(1,1) Not Null Primary Key,
 DescricaoProduto Varchar(50) Not Null,
 DescricaoCategoria Varchar(50) Not Null,
 Preco Numeric(18,2) Not Null)
Go

Create Table #Vendas 
(Codigo Int Identity(1,1) Not Null Primary Key,
 DataVenda DateTime Not Null,
 CodigoProduto Int Not Null)
Go

-- Inserindos os registros lógicos na Tabela de #Produtos --
Insert Into #Produtos (DescricaoProduto, DescricaoCategoria, Preco)
Values
    ('Processador i7', 'Tecnologia', 1500.00),
    ('Processador i5', 'Tecnologia', 1000.00),
    ('Processador i3', 'Tecnologia', 500.00),
    ('Placa de Vídeo Nvidia', 'Tecnologia', 2000.00),
    ('Placa de Vídeo Radeon', 'Tecnologia', 1500.00),
    ('Celular Apple', 'Smart Phone', 10000.00),
    ('Celular Samsung', 'Smart Phone', 2500.00),
    ('Celular Sony', 'Smart Phone', 4200.00),
    ('Celular LG', 'Smart Phone', 1000.00),
    ('Cama', 'Utilidades do Lar', 2000.00),
    ('Toalha', 'Utilidades do Lar', 40.00),
    ('Lençol', 'Utilidades do Lar', 60.00),
    ('Cadeira', 'Utilidades do Lar', 200.00),
    ('Mesa', 'Utilidades do Lar', 1000.00),
    ('Talheres', 'Utilidades do Lar', 50.00)
Go
    
-- inserindo mil registros lógicos pseudoaleatorias na tabela temporaria de vendas --
Declare @contador int, @CodigoProduto int

-- Atribuir o valor inicial para a variavel contador ---
Set @Contador = 1

-- Iniciando o loop de execução --
While @Contador <= 1000
Begin

-- Selecionando o produto de forma pseudoaleatoria com base na função Newid() --
Set @CodigoProduto = (select top 1 Codigo from #Produtos Order by NewId())

insert into #Vendas (CodigoProduto, DataVenda)
Values (@CodigoProduto, GetDate()+ @CodigoProduto+@Contador)

Set @Contador +=1

End
Go

-- consultando a tabela temporaria de produtos --
Select Codigo, DescricaoProduto, DescricaoCategoria, Preco From #Produtos
Go

-- Vendas --
Select Codigo, DataVenda, CodigoProduto from #Vendas
Go

-- Combinando os dados de Produtos e Vendas
Select P.Codigo,
       P.DescricaoCategoria, P.DescricaoProduto,
	   V.Codigo As 'Código de Venda'
From #Produtos P Inner Join #Vendas V
               On P.Codigo = V.CodigoProduto
Order By P.Codigo
Go

-- Realizando a Sumarização de valores através de agrupamentos, exibindo os totais de vendas e preço --
Select P.DescricaoCategoria, P.DescricaoProduto,
       Count(V.Codigo) As Quantidade,
	   Sum(P.Preco) As ValorTotal
From #Produtos P Inner Join #Vendas V
               On P.Codigo = V.CodigoProduto
Group By P.DescricaoCategoria, P.DescricaoProduto
Go

-- Realizando a sumarização através de agrupamento --
Select /*P.DescricaoCategoria, P.DescricaoProduto,*/
       IsNull(P.DescricaoCategoria, 'Total') As Categoria,
	   IsNull(P.DescricaoProduto, 'SubTotal') As Produto,
       Count(V.Codigo) As Quantidade,
	   Sum(P.Preco) As ValorTotal
From #Produtos P Inner Join #Vendas V
               On P.Codigo = V.CodigoProduto
Group By Rollup(P.DescricaoCategoria, P.DescricaoProduto)
Go

Select /* Month(V.DataVenda) As MesVenda,*/
       IsNull(Convert(Varchar(10), Month(V.DataVenda)), 'Total') As MesVenda,
	   IsNull(P.DescricaoCategoria, 'SubTotal') As Categoria,
       Count(V.Codigo) As Quantidade,
	   Sum(P.Preco) As ValorTotal
From #Produtos P Inner Join #Vendas V
               On P.Codigo = V.CodigoProduto
Group By Cube(Month(V.DataVenda), P.DescricaoCategoria)
Go

Select /* Month(V.DataVenda) As MesVenda,*/
       IsNull(Convert(Varchar(10), Month(V.DataVenda)), 'Total') As MesVenda,
	   IsNull(P.DescricaoCategoria, 'SubTotal') As Categoria,
       Count(V.Codigo) As Quantidade,
	   Sum(P.Preco) As ValorTotal
From #Produtos P Inner Join #Vendas V
               On P.Codigo = V.CodigoProduto
Group By Cube(P.DescricaoCategoria, Month(V.DataVenda))
Go

Select /* Month(V.DataVenda) As MesVenda,*/
       IsNull(P.DescricaoProduto, 'Total') As Produto,
	   IsNull(P.DescricaoCategoria, 'SubTotal') As Categoria,
       Count(V.CodigoProduto) As Quantidade,
	   Sum(P.Preco) As ValorTotal,
	   Month(V.DataVenda) As Mes
From #Produtos P Inner Join #Vendas V
               On P.Codigo = V.CodigoProduto
Group By Grouping Sets (P.DescricaoProduto, P.DescricaoCategoria),
                       (month(V.DataVenda))
Go

-- Criando a Tabela --
Create Table OrdemProducao
(NumeroProducao Int Not Null,
DataProducao Date Not Null,
CodigoFuncionario Int Not Null,
SetorProducao Varchar(2) Not Null,
QuantidadeProduzida Int Not Null)
Go
 
-- Definindo a Chave Primária --
Alter Table OrdemProducao
Add Constraint [PK_OrdemProducao_NumeroProducao] Primary Key Clustered (NumeroProducao)
Go
 
-- Inserindo os registros --
Insert Into OrdemProducao (NumeroProducao, DataProducao, CodigoFuncionario, SetorProducao, QuantidadeProduzida)
Values
(1000, '20091001',1,'A',20),
(1001, '20091002',2,'B',30),
(1002, '20091003',3,'D',15),
(1003, '20091005',2,'D',12),
(2000, '20100210',4,'C',40),
(2001, '20100211',4,'C',35),
(2002, '20100312',2,'A',22),
(2004, '20100414',2,'B',12),
(3005, '20110601',1,'C',50),
(3006, '20110602',3,'B',60),
(10000, '20091001',1,'A',20),
(10001, '20091002',2,'B',30),
(10002, '20091003',3,'D',15),
(10003, '20091005',2,'D',12),
(20000, '20100210',4,'C',40),
(20001, '20100211',4,'C',35),
(20002, '20100312',2,'A',22),
(20004, '20100414',2,'B',12),
(30005, '20110601',1,'C',50),
(30006, '20110602',3,'B',60)
Go

Select NumeroProducao, DataProducao, CodigoFuncionario, SetorProducao, QuantidadeProduzida
From OrdemProducao
Go

Select SetorProducao, CodigoFuncionario, Year(DataProducao) As Ano,
       Sum(QuantidadeProduzida) As TotalQuantidade
	   From OrdemProducao
Group by Grouping Sets(SetorProducao, CodigoFuncionario, Year(DataProducao))
Go

Select SetorProducao, CodigoFuncionario, Year(DataProducao) As Ano,
       Sum(QuantidadeProduzida) As TotalQuantidade
	   From OrdemProducao
	Group By Grouping Sets (SetorProducao, Year(DataProducao)),
	                       (CodigoFuncionario), 
						   (SetorProducao),
						   (Year(DataProducao))
	go










