-- Criando minha primeira stored procedure --
Create Procedure P_HelloWorld
As
Set NoCount On

Begin

Select 'Hello World...'+SYSTEM_USER 

End
Go

-- Removendo a stored procedure --
Drop Procedure P_HelloWorld 
Go

-- Executando a Stored Procedure P_HelloWorld --
Execute P_HelloWorld
Go

Exec P_HelloWorld
Go

-- Visualizando o código fonte da Stored Procedure --
SP_HelpText 'P_HelloWorld'
Go

-- Outra forma de visualização do código fonte --
Select OBJECT_DEFINITION(Object_Id('P_HelloWorld'))
Go

-- Alterando a Stored Procedure P_helloWorld --
Create or Alter Procedure P_HelloWorld @NomeUsuario Varchar(20)
As
Set NoCount On

Begin

Select 'Hello World...'+@NomeUsuario As 'Mensagem'

End
Go

-- Executando a Stored Procedure P_HelloWorld --
Execute P_HelloWorld 'Gabriel Vilanova'
Go

-- Alterando a Stored Procedure P_HelloWorld --
Alter Procedure P_HelloWorld @NomeUsuario Varchar(20), @IdadeUsuario Tinyint
As
Set NoCount On

Begin

Select Concat('Hello World... ', @NomeUsuario,
              'Sua idade é: ', @IdadeUsuario) As 'Mensagem'

End
Go

-- Executando --
Exec P_HelloWorld 'Gab ', 20
Go

-- Criando uma Stored Procedure com dois parâmetros de entrada com valores padrões --
Create or Alter Procedure P_MeusDados (@Nome Varchar(20) = 'A', @Idade Tinyint = 1)
As
Set NoCount On
Begin
--SQL Server 2008 ou inferior --
Select 'O Meu nome é: '+@Nome As 'Nome do Usuário',
        'Minha idade é: '+Convert(Varchar(3), @Idade) As 'Idade do Usuário' 

-- SQL Server 2012 ou superior --
Select CONCAT('O meu nome é: ', @Nome, 'Minha idade é: ', @Idade) As 'Dados do Usuário'
End
Go

-- Executando --
Execute P_MeusDados 'Gab ', 20
Go

-- Procedure para cálculo | Multi parametros --
Create or Alter procedure P_Calculadora (@Valor1 Int=1, @Valor2 Int=1, @Operador Char(1))
As
Begin
Set NoCount On

Begin Try
Declare @Resultado Int

If(@Valor1 <>0 And @Valor2 <> 0)
Begin
 If @Operador = '+'
  Set @Resultado = @Valor1 + @Valor2
 Else
 Set @Resultado = 0
End
End Try
Begin Catch
Select Concat('O Resultado obtido é: ',IsNull(@Resultado, 0))
End Catch
End
Go

-- Executando P_Calculadora --
Exec P_Calculadora 110,10,'+'
Go

-- Criando a Tabela Temporária --
Create table #Exemplo
(Codigo Int Identity(1,1),
Data Datetime)
Go

-- Inserindo dados --
Insert Into #Exemplo Values(Getdate()), (GetDate()+1), (Getdate()+2)
Go

Select * from #Exemplo
Go

-- Criando a Stored Procedure --
Create or Alter Procedure P_Exemplo (@Codigo int, @Data Date)
As
Begin
Set NoCount On
Set @Data=(Select Case When @Data Is Null Then GetDate() else @Data end)

Select Codigo, Data from #Exemplo
Where Codigo = @Codigo
And Convert(Date,Data) = @Data
End
Go

-- Executando --
Exec P_Exemplo 1, Null
Go