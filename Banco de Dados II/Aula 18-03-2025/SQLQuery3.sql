-- Realizando a Troca do Banco de Dados antes de realizar as validações --
Use Master
Go

--Validando a estrutura física e lógica dos arquivos de backup --
-- Passo 1 - Apresentando a lista de arquivos contidos no arquivo de backup --
Restore FileListOnly
From Disk = 'C:\Databases\Backup\Meu-ArquivodeBackup-BancoDoMexico-3.bak'
Go

-- Passo 2 - Verificando a integridade do arquivo de backup --
Restore VerifyOnly
From Disk = 'C:\Databases\Backup\Meu-ArquivodeBackup-BancoDoMexico-3.bak'
Go

-- Passo 3 - Verificando a consistência do cabeçalho do arquivo de backup --
Restore HeaderOnly
From Disk = 'C:\Databases\Backup\Meu-ArquivodeBackup-BancoDoMexico-3.bak'
Go

-- Passo 4 - Obter as informações sobre a ferramenta utilizado no processo de backup --
Restore LabelOnly
From Disk = 'C:\Databases\Backup\Meu-ArquivodeBackup-BancoDoMexico-3.bak'
Go