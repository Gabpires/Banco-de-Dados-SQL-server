-- Criando o banco de dados --
Create Database BancoDoMexico
Go

-- Acessando --
Use BancoDoMexico
Go
-- / Simples - Arquivos de Dados + parcial do Log
-- / BulkLogged - + operações de manipulação armazenado nos logs
-- / Full - + Arquivos de Dados + log complete
-- Alterando o Modelo de Recuperação para Simple --
Alter Database BancoDoMexico
Set Recovery Simple
Go
-- * bak
-- * bkp
-- Realizando o Backup Database --
Backup Database BancoDoMexico
 To Disk = 'C:\Databases\Backup\Backup-Database-BancoDoMexico.bak'
 With Init, -- Especifica este é um novo arquivo de backup a ser criado
 Description = 'Meu arquivo de bakcup', -- Descrição do arquivo
 Stats = 5 --Barra de progresso --
 Go

 -- Criando uma tabela para simular a inserção de dados --
 Create Table Valores
 (Codigo Int Primary Key Identity(1,2),
 Valor1 BigInt Default 1000000,
 Valor2 BigInt Default 2000000,
 Valor3 as (Valor1 + Valor2))
Go

-- Inserindo uma massa de dados --
Insert into Valores Default Values
Go 100000

-- Consultando Top 2000 registros lógicos de forma aletória --
Select Top 2000 NewId(),Codigo, Valor1, Valor2, Valor3 From Valores
Order By NewId()
Go

-- Identificando o tamanho dos arquvivos de dados e log --
Select filename, (size*8) As 'Kbs', (size/1024)*8 As 'Mbs' from sys.sysfiles
Go

-- Realizando o Bakcup database --
Backup Database BancoDoMexico
To Disk = 'C:\Databases\Backup\Meu-ArquivodeBakcup-BancoDoMexico.bak'
With init,
Description = 'Meu segundo arquivo de backup',
Stats = 2,
CheckSum -- Verifica a integridade do arquivo de bakcup antes da conclusão do processo de bakcup
Go

-- Alterando o Modelo de Recuperação para Full(Completo) --
Alter Database BancoDoMexico
Set recovery Full
Go

-- Realizando o backup da Database --
Backup Database BancoDoMexico
To Disk = 'C:\Databases\Backup\Backup-Database-Full-BancoDoMexico.bak'
With init,
Format, --Criando uma nova mídia de backup, gerando um novo cabeçalho para o arquivo --
CheckSum, --Verifica a integridade do arquivo de backup --
Description ='Backup Full Arquivo de Dados',
ExpireDate = '2025-09-08', -- Data de validade do backup
Stats = 10
Go

-- Inserindo uma massa de dados --
Insert into Valores Default Values
Go 200000

-- Realizando o Backup Database --
Backup Database BancoDoMexico
To Disk = 'C:\Databases\Backup\Meu-ArquivodeBackup-BancoDoMexico-3.bak'
With init,
Description = 'Meu terceiro arquivo de backup',
Stats = 2,
CheckSum,
MediaName='HD-1'
Go

-- Realizando o Backup de Log --
Backup log BancoDoMexico
To Disk = 'C:\Databases\Backup\Backup-Log-BancoDoMexico.bak'
With init,
Format,
CheckSum,
Description = 'Backup Full Arquivo de Log',
--Compression, -- Compactação -- SQL Server Developer ou Enterprise --
Stats = 10
Go

-- Obtendo um detalhamento simples sobre as rotinas de Backup --
Select IsNull(filegroup_name, '----') As 'Filegroup Name', backed_up_page_count,
       Case file_type
	   When 'D' Then 'Data File'
	   When 'L' Then 'Log File'
	   End As 'File Type',
	   file_size,
	   logical_name,
	   physical_name,
	   Concat(State, '-',state_desc) As 'State Desc',
	   (backup_size/1024)*8
From msdb.dbo.backupfile
Go

