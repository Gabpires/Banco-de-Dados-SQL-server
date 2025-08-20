-- Exemplo 4 - Criando um novo banco de Dados com dois FileGroups --
Create Database FatecBDTwoFileGroups
On Primary 
 (Name = 'FatecBDFilfeGroups-Data',
 FileName = 'C:\Databases\Data\FatecFIleGroups-Data.MDF',
 Size = 50 MB,
 MaxSize = 5000MB,
 FileGrowth = 10MB),
FileGroup Secondary
  (Name = 'FatecBDFileGroups-Data-Secondary',
  FileName = 'C:\Databases\Secondary\Data\FatecFileGroups-Secondary.MDF',
  Size = 500 MB,
  MaxSize = 5000MB,
  FileGrowth = 2GB)
Log On 
 (Name = 'FatecBDFileGroups-Log',
 FileName = 'C:\Databases\Secondary\Log\FatecFileGroups-Log.LDF',
 Size = 5GB,
 MaxSize = Unlimited,
 FileGrowth = 5%)
Go

-- Acessando --
Use FatecBDTwoFileGroups
Go

-- Consultando a lista de arquivos que formam o banco de dados --
Select * From sys.sysfiles
Go

-- Consultando a lista de grupos de arquivos --
Select * from sys.sysfilegroups
Go

-- Criando a Tabela T1 no FileGroup Primary --
Create Table T1
(Codigo int)
On [Primary] -- Define em qual grupo de arquivos a tabela deverá ser armazenada --
Go

-- Criando a Tabela T2 no FileGroup Secondary --
Create Table T2
(Codigo int)
On [Secondary] -- Define em qual grupo de arquivos a tabela deverá ser armazenada --
Go

--Acessando as Tabelas --
Select * From T1
Go

Select Codigo From T2
Go

