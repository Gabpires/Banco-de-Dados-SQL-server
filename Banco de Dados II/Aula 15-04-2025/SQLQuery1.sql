-- Criando o Banco de Dados Estatisticas --
Create Database Estatisticas
Go

-- Acessando o Banco de Dados --
Use Estatisticas
Go

-- Criando a Tabela Pedidos --
Create Table Pedidos
  (ID Int Identity(1,1) Not Null Primary Key,
   Cliente Int Not Null,
   Vendedor Varchar(30) Not Null,
   Quantidade SmallInt Not Null,
   Valor Numeric(18, 2) Not Null,
   Data Date Not Null)
Go

-- Inserindo a Massa de Dados na Tabela Pedidos --
Declare @Texto Char(130), 
        @Posicao TinyInt, 
        @ContadorLinhas SmallInt

Set @Texto = '0123456789@ABCDEFGHIJKLMNOPQRSTUVWXYZ\_abcdefghijklmnopqrstuvwxyzŽŸ¡ÀÁÂÃÄÅÆÇÈÉÊËÌÍÎÏÐÑÒÓÔÕÖÙÚÛÜÝàáâãäåæçèéêëìíîïðñòóôõöùúûüýÿ' -- Existem 130 caracteres neste texto --

Set @ContadorLinhas = Rand()*10000 -- Definir a quantidade de linhas para serem inseridas --

While (@ContadorLinhas >=1)
Begin

 Set @Posicao=Rand()*130

 Insert Into Pedidos (Cliente, Vendedor, Quantidade, Valor, Data)
 Values(@ContadorLinhas, 
            Concat(SubString(@Texto,@Posicao,1),SubString(@Texto,@Posicao+2,1),SubString(@Texto,@Posicao+3,1)),
            Rand()*1000, 
		    Rand()*100+5, 
		    DATEADD(d, 1000*Rand() ,GetDate()))

 Set @ContadorLinhas = @ContadorLinhas - 1
End
Go

-- Contando a quantidade de linha da tabela pedidos --
Select count(*) from Pedidos
Go

Select * from Pedidos
Go

-- Descobrindo o tamanho da tabela Pedidos --
Exec sp_spaceused 'Pedidos'
Go

-- Processando o primeiro select para gerar amostra de linhas afim de popular o Histograma --
Select Id, Cliente, Quantidade from Pedidos
Where Id <= 500
Order By Quantidade Desc
Go

-- Processando o comando select para criar uma nova estatística para a coluna Quantidade --
Select Cliente, Vendedor, Quantidade, Valor From Pedidos
Where Quantidade between 100 and 358
Order By Valor Desc
Go

