--Criando a tabela municipios --
Create Table Municipios 
(CodigoMunicipio Smallint Identity(1,1) Primary Key,
NomeMunicipio Varchar(100) Not null Default 'Araçariguama',
DataFundacaoMunicipio Date Not Null Default GetDate(),
EstadoMunicipio Char(2) Not null default 'SP')
Go

-- Obtendo a quantidade de linhas de dados inicias escritas no Transaction Log --
Select Count(*) From fn_dblog(null, null)
Go

-- Obtendo o detalhamento das linhas inciais escritas no Transaction Log --
Select [Current LSN],
       Operation,
	   [Transaction Name],
	   [Transaction ID],
	   [Transaction SID],
	   SPID, [Begin Time], [End Time]
From fn_dblog(null,null)
Go

-- Manipulando dados para forçar a escrita e armazenamento de dados no Transaction Log --
Insert Into Municipios Default values
Go 100

Select [Current LSN],
       Operation,
	   [Transaction Name],
	   [Transaction ID],
	   [Transaction SID],
	   SPID, [Begin Time], [End Time],
	   AllocUnitName,
	   [Begin Time], [End Time]
From fn_dblog(null,null)
Where Operation in ('LOP_INSERT_ROWS')
And AllocUnitName Like '%Municipio%'
Go

Select * from Municipios
Go

