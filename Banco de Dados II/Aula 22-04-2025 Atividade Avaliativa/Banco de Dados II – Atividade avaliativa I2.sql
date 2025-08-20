-- Parte 3 --
-- Criando a Tabela HistoricoManutencao -- 
Create Table HistoricoManutencao 
(CodigoHistoricoManutencao Int Identity(1,1) NOT NULL Primary Key, 
CodigoManutencao Int Not Null, 
CodigoGuardaChuva varchar(30) Not Null, 
DataPrimeiraManutencao Date Not Null, 
DataUltimaManutencao Date Not Null, 
QuantidadeManutencao TinyInt Not Null) 
Go

-- Inserindo os dados --
Insert into HistoricoManutencao(CodigoManutencao, CodigoGuardaChuva, DataPrimeiraManutencao, DataUltimaManutencao, QuantidadeManutencao)
Select CodigoManutencao, CodigoGuardaChuva, Data_Reparo, Data_Reparo, CodigoManutencao from SchemaUmbrella.Manutencao
Go

 -- Contando a quantidade de linhas da Tabela HistoricoManutencao -- 
Select Count(CodigoHistoricoManutencao) From HistoricoManutencao 
Go

-- Executando uma simples query -- 
Select * From HistoricoManutencao 
Where QuantidadeManutencao Between 5 And 10 
Order By CodigoGuardaChuva Desc, DataUltimaManutencao Desc 
Go

-- Consultando os Metadados das Estatísticas -- 
Select OBJECT_NAME(a.object_id) AS Objeto,  
a.name, a.auto_created 
From sys.stats a 
Where OBJECT_NAME(a.object_id) = 'HistoricoManutencao'
Go

-- Apresentando o Histograma -- 
DBCC SHOW_STATISTICS("HistoricoManutencao", '_WA_Sys_00000006_4316F928') 
With Histogram 
Go

-- 2 --
-- Qual coluna é utilizada para armazenar a Faixa de Valores pertencente a estatística: --
-- Coluna RANGE_HI_KEY --

-- Qual coluna é utilizada para calcular a média de linhas por faixa de valores: --
-- AVG_RANGE_ROWS --

-- Qual coluna apresenta a quantidade exata de registros pertencente a cada faixa de valores: --
-- DISTINCT_RANGE_ROWS --

-- Existem valores duplicados: --
-- EQ_ROWS --

-- Qual é a média de densidade desta coluna: --
-- 128b --


-- Parte 4 --
-- Alterar o Modelo de Recuperação - Recovery Model para Simple --
Alter Database UmbrellaTech
Set Recovery Simple
Go

-- Backup database --
Backup database UmbrellaTech
To Disk = 'C:\Databases\Backup\Backup-UmbrellaTech-Simples-1.bak'
With Init,
Description = 'Backup Banco de dados UmbrellaTech',
Stats = 5
Go

-- Exluindo a tabela clientes --
Alter Table SchemaUmbrella.Fidelidade
Drop Constraint PK__Fidelidade__CodigoCliente
Go -- se faz necessário pois dará erro ao excluir a tabela

Drop Table SchemaUmbrella.Clientes
Go

-- Fazendo um novo bakcup --
Backup database UmbrellaTech
To Disk = 'C:\Databases\Backup\Backup-UmbrellaTech-Simples-2.bak'
With Init,
Description = 'Backup Banco de dados UmbrellaTech',
Stats = 5
Go

-- Alterando o modelo de recuperação - Recovery Model para Full --
Alter Database UmbrellaTech
Set Recovery Full
Go

-- Realizando Backup Full --
Backup Database UmbrellaTech
To Disk = 'Backup-UmbrellaTech-Full-1.bak'
With Init,
          Format,
		  Stats = 10,
		  Description = 'backup Full Banco de Dados - UmbrellaTech'
Go

-- Exluindo a tabela  aluguel --
Drop table SchemaUmbrella.Aluguel
Go

-- Recuperando backup --
use master
Go

Restore Database UmbrellaTech
From Disk = 'C:\Databases\Backup\Backup-UmbrellaTech-Simples-2.bak' -- Local do arquivo de backup --
With Recovery, -- Recupere todo o conteúdo do arquivo de backup --
     Replace, --Substitua o conteúdo do arquivo pelo conteúdo do arquivo backup --
	 Stats = 5
Go

Restore Database UmbrellaTech
From Disk = 'C:\Databases\Backup\Backup-UmbrellaTech-Simples-1.bak' -- Local do arquivo de backup --
With Recovery, -- Recupere todo o conteúdo do arquivo de backup --
     Replace, --Substitua o conteúdo do arquivo pelo conteúdo do arquivo backup --
	 Stats = 5
Go



use UmbrellaTech