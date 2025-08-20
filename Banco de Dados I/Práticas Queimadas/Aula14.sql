Create Database Aula14
go

Use Aula14
go

-- indentificando a quantidade real de registros lógicos armazenados --
Select Count(DataHora) As QuantidadeDeRegistros From Queimadas2023
go

-- Identificando o período de datas referentes as queimadas --
Select Min(DataHora) As PrimeiraOcorrencia,
       Max(DataHora) As UltimaOcorrencia
From Queimadas2023
go

-- Iniciando o processo de Reestruturação da tabela Queimadas2023 --
-- Adicionando a coluna Código Queimadas --
Alter Table Queimadas2023
 Add CodigoQueimada Int Identity(1,1)
Go

-- Transformando a coluna codigoqueimada em PK --
Alter Table Queimadas2023
  Add Constraint PK_CodigoQueimada_Queimadas2023 Primary Key(CodigoQueimada)
Go

-- Removendo as colunas LatitudeAproximada, LongitudeAproximada --
Alter Table Queimadas2023
 Drop Column LatitudeAproximada, LongitudeAproximada
Go

-- Alterar o tipo de dado da coluna DiaSemChuva --
Alter table Queimadas2023
Alter column DiaSemChuva TinyInt Not Null
go

-- pesquisando os países --
Select Distinct Pais, Len(Pais) As 'Quantidade de caracteres',
                      DataLength(Pais) As 'Quantidade de Bits'
From Queimadas2023 -- traz a informação de maneira única sem repetir várias vezes
Go

-- alterando a coluna Pais --
Alter Table Queimadas2023
  Alter Column Pais Char(6) Not Null
Go

-- Identificando os tamanhos de dados e Bits da coluna Satelite --
Select Distinct Satelite, Len(Satelite) As 'Caracteres',
                          DataLength(Satelite) As 'Bits',
						  Max(Len(Satelite)) As 'Tamanho Máximo de Caracteres'
From Queimadas2023
Group By Satelite
go

-- Alterar a coluna satelite --
Alter table Queimadas2023
 Alter Column Satelite Varchar(9) Not Null
Go

-- Apresentando a relação de municipios --
Select Top 1 Municipio, Len(Municipio)  As 'Caracteres',
                           DataLength(Municipio) As 'Bits',
						   Max(Len(Municipio)) As 'Tamanho Máximo'
From Queimadas2023
Group By Municipio
Order By [Tamanho Máximo] Desc
Go

--Alterando a coluna municipios --
Alter table Queimadas2023
Alter Column Municipio Varchar(30) Not Null
Go

-- Alterando a coluna Estado --
Alter Table Queimadas2023
Alter Column Estado Varchar(20) Not null
Go

-- Alterando a Coluna Bioma --
Alter Table Queimadas2023
Alter Column Bioma Varchar(14) Not null
Go

-- Consultar a coluna DataHora para visualizar os dados --
Select Distinct Top 10 DataHora From Queimadas2023
Go

-- Teste de compatibilidade para apresentação --
Select Convert(DateTime, DataHora, 103), DataHora From Queimadas2023
Go

-- Atualizando o formato de armazenamento dos valores para coluna DataHora --
Update Queimadas2023
 Set DataHora = Convert(DateTime, DataHora, 102)
GO

-- Alterando a Coluna DataHora para DateTime --
Alter Table Queimadas2023
 Alter Column DataHora DateTime Not Null
go

-- Adicionando as colunas Ano, Mes e Dia através da coluna DataHora --
Alter Table Queimadas2023
Add Ano As Year(DataHora),
    Mes As Month(DataHora),
	Dia As Day(DataHora),
	Hora As DatePart(Hour, DataHora)
Go

-- Apresentando 30 linhas aleatórias existentes na Tabela --
Select Top 30 DataHora, Ano, Mes, Dia, Hora From Queimadas2023
Order By NewId()
Go

-- Adicionando a Coluna Estado, Municipio e Bioma --
Alter table Queimadas2023
 Add ColunaConcatenada As (Concat(Estado, ' - ', Municipio, ' - ', Bioma))
 go

-- Apresentando 30 linhas aleatórias existentes na Tabela --
Select Top 30 DataHora, Ano, Mes, Dia, Hora, ColunaConcatenada From Queimadas2023
Order By NewId()
Go











