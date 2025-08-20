-- Funções --
Create Function F_Triangulo(@Base Smallint, @Altura Smallint)
Returns Int
As
Begin
 Declare @Area Int

Set @Area = (@Base * @Altura)/2
  
 Return @Area
End
Go

-- Executando a função --
Select dbo.F_Triangulo(10,50)

/Select dbo.F_Trinagulo(10,50) As 'Área do Triângulo'
Go

-- Alterando a função --
Alter Function F_Triangulo(@Base Smallint, @Altura Smallint)
Returns Smallint
As
Begin
  Return ((@Base * @Altura)/2)
End
Go

-- Executando a função --
Select dbo.F_Triangulo(10,25) As 'Área do Triângulo'
Go

-- Criando a função calculadora --
Create Function F_Calculadora(@vValor1 Float, @vValor2 Float, @vOperador Char(1))
Returns float -- retorno de dados ou valores em tela, aplicação, arquivo --
As
Begin
 Declare @Total Float

if @vOperador = '+'
 Set @Total = @vValor1+@vValor2
Else if @vOperador = '-'
 Set @Total = @vValor1-@vValor2
Else if @vOperador = '*'
 Set @Total = @vValor1*@vValor2
Else if @vOperador = '/'
 Set @Total = @vValor1/@vValor2
Else
 Set @Total = Null

Return(@Total) -- Finalizando a execução da função, contendo o valor de retorno e devolvendo ao returns --
End
Go

-- Executando --
select dbo.F_Calculadora(10,20,'-') As Resultado
Go

-- Criando a Tabela de Produtos --
Create Table Produtoss
(Codigo Int Primary Key,
Descricao Varchar(10) Not Null)
Go
 
-- Criando a Tabela de Pedidos --
Create Table Pedidoss
(Codigo Int Primary key,
CodigoProduto Int Not Null, -- Relacionamento lógico, identifica que a coluna irá receber valores de outra tabela, não existe FK --
Valor Int)
Go
 
-- Inserindo --
Insert Into Produtoss Values(1,'A'), (2,'B'), (3,'C')
Insert Into Pedidoss Values (1,1,10), (2,1,20), (3,2,30), (4,2,40), (5,1,10)
Go

-- Criando a função Multi-Statement - F_RetornarProdutosXPedidos --
Create Function F_RetornarProdutosXPedidos (@CodigoProduto int)
 Returns @Resultado Table -- Declarando variável do tipo tabela --
  (Codigo Int,
   Descricao Varchar(10),
   Valor int)
As
Begin
 Insert @Resultado -- Armazenando os valores obtidos através do comando select, posteriormente apresentados em tela --
 Select Pe.Codigo, Pr.Descricao, Pe.Valor
 from Pedidoss Pe inner join Produtoss Pr
  On Pe.CodigoProduto = Pr.Codigo
Where Pe.CodigoProduto = @CodigoProduto -- Passagem de valores do parâmetro de entrada para a coluna CodigoProduto

 Return
End
Go

-- Executando a Função F_RetornarProdutosXPedidos --
Select Codigo As Pedido, Descricao As 'Produto', Valor from F_RetornarProdutosXPedidos(2)
Go

-- Criando Function Inline - Table Value --
Create or Alter Function F_ConsultarProdutos(@Descricao Varchar(10)='B')
Returns Table
As
 Return(Select Codigo, Descricao From Produtoss
        Where Descricao = @Descricao)
Go

-- Executando --
Select * From F_ConsultarProdutos ('A')
Go

-- Criando a Tabela Funcionarios --

Create Table Funcionarios
(Codigo Int Identity(1,1)  Not Null,
Nome Char(10) Not Null,
Idade  TinyInt Not Null,
Salario Decimal(10,2) Null)
Go
 
-- Inserindo os dados na tabela Funcionarios --
Insert Funcionarios 
Values ('Antonio',41,1000), ('Bras',34,200), ('Carlos',21,450), ('Carla',16,820)
Go
 
-- Criando function F_SalarioPremio --
Create Function F_SalarioPremio (@CodigoFuncionario Int)
Returns Decimal(10,2)
As
 Begin
 Declare @Salario Decimal(10,2), @Idade Tinyint

 Select @Salario = Salario, @Idade = Idade From Funcionarios
 Where Codigo = @CodigoFuncionario

If @Idade <= 30
 Set @Salario = @Salario * 1.1
Else
 Set @Salario = @Salario * 1.2

 Return @Salario
End
Go

-- Executando --
Select dbo.F_SalarioPremio(4) As 'Salário Prêmio'
Go

-- Retornando o valor do salário + salário Prêmio --
Declare @CodigoFuncionario Int

Set @CodigoFuncionario = 4

Select F.Nome, F.Salario, dbo.F_SalarioPremio(@CodigoFuncionario) As 'Prêmio',
       F.Salario+dbo.F_SalarioPremio(@CodigoFuncionario) As 'Salário + Prêmio'
From Funcionarios F
Where Codigo=@CodigoFuncionario
Go

-- Criando a Função inline F_FuncionarioPremio --
Create Function F_FuncionarioPremio (@Nome Varchar(10))
Returns Table 
As
Return (Select Salario + 1000 As 'Prêmio' From Funcionarios Where Nome = @Nome)
Go

-- Executando --
Select [Prêmio] As 'Salário + R$ 1.000' From dbo.F_FuncionarioPremio('Carla')
Go

-- Criando a Function F_SalarioComBonus --
Create or Alter Function F_SalarioComBonussa (@CodigoFuncionario Int)
Returns Table
As
 Return (Select Codigo, Nome, Idade, (Salario + 1000) As 'Salario' From Funcionarios Where Codigo = @CodigoFuncionario)
Go

-- Estabelecendo a junção entre a Função e Tabela Funcionarios --
Select FB.Nome, FB.Idade, F.Salario, FB.Salario As Bonus
From F_SalarioComBonussa(3) FB Inner Join Funcionarios F
     On FB.Codigo = F.Codigo
Go