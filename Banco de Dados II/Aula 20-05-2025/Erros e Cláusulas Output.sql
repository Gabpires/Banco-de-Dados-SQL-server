-- identificando a tabela de idiomas ou linguagens --
Select * from sys.syslanguages
Go

-- Identificando a tabela que apresenta ou possui a relação de mensagens --
Select * from sys.sysmessages
Where error = 8134
Go

--Alterando a linguagem ou idioma de apresentação --
Set Language Brazilian
Go

Select 10/0
Go

-- Realizando o tratamento de erros matemáticos --
Set ArithAbort Off -- Aborte a execução e não apresenta erros matemáticos --
Set Ansi_Warnings Off -- Não exiba warnings "alertas" --
Go

-- Desativando a contagem e apresentação de linhas manipuladas --
Set NoCount On -- Não Conte, não apresente as linhas manipuladas --
Go

-- Reativando a execução e apresentação de erros matemáticos --
Set ArithAbort On
Set Ansi_Warnings On
Go

Begin Try -- Abrindo o bloco de código que será protegido contra o erro --

Print 10/0

End Try -- Encerra --

Begin Catch -- Abrindo o bloco e código para tratamento e apresentação de erros --

-- Select 'Não é possível dividir números inteiros por zero...' As 'Mensagem'

Select ERROR_LINE() As 'Número da Linha', ERROR_MESSAGE() As 'Mensagem',
       ERROR_NUMBER() As 'Número do erro', ERROR_SEVERITY() As 'Severidade',
	   ERROR_STATE() As 'Estado do erro', ERROR_PROCEDURE() As 'Nome da procedure'

End Catch -- Fecha o bloco de tratamento --

-- Utilizando a função de interceptação de erros --
Create Table TabelaThrow
(Codigo Int Primary Key)
Go

Begin Try
Insert Into TabelaThrow (Codigo) Values (1)
Insert Into TabelaThrow (Codigo) Values (1)

End Try
Begin Catch

-- Print 'Este é um bloco de código que apresenta erros...';
Throw 61520, 'Deu algum erro...',1

End Catch
Go

-- Criando a Tabela Produtos --
Create Table Produtos
(Codigo Smallint Identity Primary Key Clustered,
Valor Int,
DataCriacao Date,
DataManipulacao Date)
On [Primary]
Go

-- Exemplo 1 -- Inserindo dados na Tabela Produtos e retornando os valores em tela através da cláusula output --
Insert Into Produtos(Valor, DataCriacao, DataManipulacao)
Output inserted.Codigo, inserted.Valor, inserted.DataCriacao,
       inserted.DataManipulacao, 'Comando Insert'
Values(10, GETDATE(), GETDATE()+1),
      (20, GETDATE(), GETDATE()+2),
	  (30, GETDATE(), GETDATE()+3),
	  (40, GETDATE(), GETDATE()+4)
Go
      
-- Exemplo 2 -- Atualizando dados na tabela Produtos e retornado os valores para cláusula output --
Update Produtos
Set DataManipulacao=GETDATE()+5 -- Pega a data atual e incrementa mais 5 dias --

Output deleted.DataManipulacao As 'Data Antiga', -- valor antigo --
       inserted.DataManipulacao As 'Data Atualizada' -- novo valor --
Where Valor = 30
Go

-- Exemplo 3 -- Excluíndo dados na Tabela Produtos e retornando os valores para cláusula output --
Delete From Produtos
Output deleted.*
Where Codigo In (2,4)
Go

-- Criando a tabela ProdutosNovos --
Create Table ProdutosNovos
(Codigo Smallint Identity Primary Key Clustered,
Valor Int,
DataCriacao Date,
DataManipulacao Date)
On [Primary]
Go

-- Inserindo valores na tabela Produtos e direcionando a saída para a Tabela ProdutosNovos --
Insert into Produtos (Valor, DataCriacao, DataManipulacao)
 Output inserted.Valor, inserted.DataCriacao, inserted.DataManipulacao
 Into ProdutosNovos(Valor, DataCriacao, DataManipulacao)
 Values (100, GetDate(), GetDate()+1),
        (200, GetDate(), GetDate()+2),
		(300, GetDate(), GetDate()+3),
		(400, GetDate(), GetDate()+4)
Go

-- Consultando --
Select * from ProdutosNovos
Go

-- Exemplo 5 -- Armazenando o resultado do comando Delete em uma variável do tipo Tabela --
Declare @TabelaDeleteOutput Table
(Codigo Smallint,
Valor int,
DataCriacao DateTime,
Comando Varchar(10))

-- Excluíndo os dados na Tabela Produtos e Armazenando na Variável do Tipo Tabela --
Delete from Produtos
Output deleted.Codigo, deleted.Valor, deleted.DataCriacao, 'Exclusão'
Into @TabelaDeleteOutput

-- Consultando a tabela Variável --
Select * from @TabelaDeleteOutput
Go