--Criando banco de dados --
Create Database Marco2025
Go

-- Obtendo informações sobre o Banco de Dados através da tabela de sistema sys.databases --
Select name, database_id,
       compatibility_level As 'Nível de Compatibilidade',
	   recovery_model As 'ID - Modelo Recuperação',
	   recovery_model_desc As 'Modelo de Recuperação'
From sys.databases
Where Name = 'Marco2025'
go

-- Obtendo informações sobre o Banco de Dados através da função de sistema DATABASEPROPERTY --
Use Marco2025
Go

Select DATABASEPROPERTYEX('Marco2025', 'Collation') As Collation,
       DATABASEPROPERTYEX('Marco2025', 'Recovery') As 'Recovery',
	   DATABASEPROPERTYEX('Marco2025', 'Status') As Status,
	   DATABASEPROPERTYEX('Marco2025', 'Version') As Version
Go

-- Obtendo a versão do SQL Server --
Select @@VERSION
Go

-- ou --
Exec sp_server_info
Go

-- Obtendo detalhes sobre a versão do SQL Server --
Exec XP_MSVER
Go

-- Alterando o Status do Banco de Dados para Offline --
Use Master
Go

Alter Database Marco2025
Set offline
Go

--Alterando o Status do Banco de Dados para Online --
Alter Database Marco2025
Set online
Go

-- Alterando o Status do Banco de Dados para Emergency --
Alter Database Marco2025
Set emergency
Go

--Alterando o Status do Banco de Dados para Online --
Alter Database Marco2025
Set online
Go

-- Alterar o Modelo de Recuperação - Recovery Model para Simple --
Alter Database Marco2025
Set Recovery Simple
Go

-- Alterar o Modelo de Recuperação - Recovery Model para Bulk_Logged --
Alter Database Marco2025
Set Recovery Bulk_Logged
Go

-- Alterar o Modelo de Recuperação - Recovery Model para Full --
Alter Database Marco2025
Set Recovery Full
Go

-- Utilizando a Stored Procedure SP_HelpDB para obter as principais propriedades --
SP_HelpDB 'Marco2025'
Go

-- Obtendo informações sobre a distribuição de espaço ocupado --
Use Marco2025
Go

-- Stored Procedure --
SP_SpaceUsed
Go

