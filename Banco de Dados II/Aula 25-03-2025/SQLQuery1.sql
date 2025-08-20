-- Criando o Banco de Dados --
Create Database BancoDaFatec
On Primary
 (Name = BancoDaFatec_Dados,
 FileName = N'C:\Databases\Data\BancoDaFatec_Dados.mdf',
 Size = 10MB,
 MaxSize = 50MB,
 FileGrowth = 10%),
 (Name = BancoDaFatec_Dados1,
 FileName = N'C:\Databases\Data\BancoDaFatec_Dados.ndf',
 Size = 10MB,
 MaxSize = 50MB,
 FileGrowth = 10%),
FileGroup Secundario
 (Name = BancoDaFatec_Secundario_Dados,
 FileName = N'C:\Databases\Data\BancoDaFatec_Secundario_Dados.mdf',
 Size = 10MB,
 MaxSize = 50MB,
 FileGrowth = 10%),
 (Name = BancoDaFatec_Secundario_Dados1,
  FileName = N'C:\Databases\Data\BancoDaFatec_Secundario_Dados1.ndf',
  Size = 10MB,
  MaxSize = 50MB,
  FileGrowth = 10%)
Log On
 (Name = BancoDaFatec_Log,
 FileName = N'C:\Databases\Log\BancoDaFatec_Log.ldf',
 Size = 10MB,
 MaxSize = 50MB,
 FileGrowth = 10%)
Go

-- Acessando --
Use BancoDaFatec
Go

-- Criando a Tabela Alunos -- Definindo o Grupo Primary --
Create Table Alunos
(Codigo Int Primary Key,
Nome Varchar(100) Not Null)
On [Primary]
Go

-- Criando a Tabela Professores -- Definindo o Grupo Secundario --
Create Table Professores
(Codigo int Primary Key,
Nome Varchar(100) Not Null)
On [Secundario]
Go

-- Consultando --
Select Codigo, Nome From Alunos
Select Codigo, Nome From Professores
Go

-- Alterando o modelo recuperação para Full --
Alter Database BancoDaFatec
Set Recovery Full
Go

-- Realizando o Bakcup Full --
Backup Database BancoDaFatec
To Disk = 'C:\Databases\Backup\Backup-Full-BancoDaFatec.bak'
With Init,
          Format,
		  Stats = 10,
		  Description = 'backup Full Banco de Dados - BancoDaFatec'
Go

-- Realizando o Bakcup Full do FileGroup Primary --
Backup Database BancoDaFatec
FileGroup = 'Primary'
To Disk = 'C:\Databases\Backup\Backup-Full-BancoDaFatec-FIleGroup-Primary.Bak'
With Init,
          Format,
		  Stats = 10,
		  Description = 'backup Full Banco de Dados - FileGroup - Primary - Banco BancoDaFatec'
Go

-- Realizando Backup do FileGroup Secundario --
Backup Database BancoDaFatec
FileGroup = 'Secundario'
To Disk = 'C:\Databases\Backup\Backup-FileGroup-Secundario-BancoDaFatec.Bak'
With init,
          Format,
		  Stats = 10,
		  Description = 'Backup FileGroup - Banco BancoDaFatec'
Go

-- Realizando o Backup de Log --
Backup Log BancoDaFatec
To Disk = 'C:\Databases\Backup\Backup-Log-BancoDaFatec.Bak'
With Init,
          Format,
		  Stats = 10,
		  Description = 'Backup Log - Banco BancoDaFatec'
Go

-- Consultando a Relação de arquivos no Backup Full --
Restore FileListOnly From Disk = 'C:\Databases\Backup\Backup-Full-BancoDaFatec.Bak'
Go

-- Troacando o banco de dados na mesma consulta --
Use Master
Go

-- Restaurando o Banco de Dados através do Backup Full --
Restore Database BancoDaFatec
From Disk = 'C:\Databases\Backup\Backup-Full-BancoDaFatec.Bak' -- Local do arquivo de backup --
With Recovery, -- Recupere todo o conteúdo do arquivo de backup --
     Replace, --Substitua o conteúdo do arquivo pelo conteúdo do arquivo backup --
	 Stats = 5
Go

-- Removendo fisicamente o banco de Dados --
Drop database BancoDaFatec
Go

-- Restaurando o FileGroup Primary --
Restore Database BancoDaFatec
File = 'BancoDaFatec_Dados', -- informando o lista de arquivos do grupo
File = 'BancoDaFatec_Dados1',
FileGroup = 'Primary' -- informando o nome do grupo de arquivos --
From Disk = 'C:\Databases\Backup\Backup-Full-BancoDaFatec.Bak'
With recovery, -- Não irá liberar o banco de dados para acesso, não terá o conteúdo disponível --
Replace,
Stats = 10
Go

-- Liberando o Banco de Dados para acesso após a restauração parcial --
Restore Database BancoDaFatec With Recovery
Go

-- Restaurando o FileGroup Secundario --
Restore database BancoDaFatec
File = 'BancoDaFatec_Secundario_Dados',
File = 'BancoDaFatec_Secundario_Dados1',
FileGroup = 'Secundario'
From Disk = 'C:\Databases\Backup\Backup-Full-BancoDaFatec.Bak'
With Recovery,
Replace,
Stats = 10
Go

-- Restaurando o Arquivo de Log --
Restore Log BancoDaFatec
From Disk = 'C:\Databases\Backup\Backup-Log-BancoDaFatec.Bak'
With Recovery,
Stats = 10
Go

-- Restaurando o Backup do Filegroup Primary para um novo banco de dados --
Restore Database BancoDaFatec2025
From Disk = 'C:\Databases\Backup\Backup-Full-BancoDaFatec-FIleGroup-Primary.Bak'
With Recovery,
Move 'BancoDaFatec_Dados' to 'C:\Databases\Data\BancoDaFatec2025_Dados.mdf',
Move 'BancoDaFatec_Dados1' to	'C:\Databases\Data\BancoDaFatec2025_Dados.ndf',
Move 'BancoDaFatec_Log' to	'C:\Databases\Log\BancoDaFatec2025_Log.ldf'
Go

