-- Exemplo 1 - especificando as configurações básicas --
Create Database FatecSR2025
On Primary
  (Name = 'FatecSR2025-Data', -- nome interno do arquivo --
   Filename = 'C:\Databases\Data\FatecSR2025-DATA.MDF', --caminho do arquivo
   Size = 50 MB, -- Tamanho Inicial
   MaxSize = 500MB, -- Tamanho máximo de Crescimento
   FileGrowth = 10 MB) -- Fator de Crescimento
Log On
  (Name = 'FatecSR2025-Log',
  FileName ='C:\Databases\Log\FatecSR2025-Log.LDF',
  Size = 100 MB,
  MaxSize = Unlimited,
  FIleGrowth = 10%)
Go

---------------------------------------------------------------------------------------
Create Database FatecDBTwoFIles
On Primary
  (Name = 'FatecDBTwoFIles-Data',
  FileName  = 'C:\Databases\Data\FatecDBTwoFIles-Data.MDF',
  Size = 40 MB,
  MaxSize = 4GB,
  FileGrowth = 100MB),
  (Name = 'FatecDBTwoFIles-Data-1',
  FileName = 'C:\Databases\Data\FatecDBTwoFIles-Data-1.NDF',
  Size = 80MB,
  MaxSize = 8192MB,
  FileGrowth = 1GB)
Log on
  (Name  = 'FatecDBTwoFIles-Log-1',
  FileName = 'C:\Databases\Log\FatecDBTwoFIles-Log-1.LDF',
  Size = 1024 MB,
  MaxSize = Unlimited,
  FileGrowth = 25%)
Go

