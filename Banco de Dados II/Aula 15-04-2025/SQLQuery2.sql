Select * From Pedidos
Where Quantidade >= 0 And Quantidade <= 12
Order by Quantidade 
Go

-- Criando uma nova estatística para a Tabela Pedidos aplicada a coluna valor --
Create Statistics [EstatisticaColunaValor] On Pedidos(Valor)
Go

-- Apresentando o histograma da Estatística --
Dbcc Show_Statistics('Pedidos', [EstatisticaColunaValor]) with Histogram
Go

Select * from Pedidos
Where Valor Between 5.28 and 5.57
Order by Valor Desc
Go

-- Atualizando a estatística da coluna Valor aplicada a tabela Pedidos --
Update Statistics Pedidos[EstatisticaColunaValor] With FullScan-- Cuidado --
Go

Update Statistics Pedidos[EstatisticaColunaValor] With Sample 100 Rows -- 100 linhas --
Go

-- Atualizando as estatísticas internas do Banco de Dados --
Exec sp_updatestats
Go

