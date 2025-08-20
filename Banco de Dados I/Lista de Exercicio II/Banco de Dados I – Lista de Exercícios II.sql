-- Parte 1 – Preparação do Ambiente – Importação de Dados --

-- Criando o banco de dados --
Create Database ListaDeExercicio2
Go

-- Acessando o banco de dados --
Use ListaDeExercicio2
Go

-- arquivo importado do txt --

-- definindo a chave primária --
Alter Table Queimadas2015
 Alter Column CodigoQueimada Int Not Null
Go

Alter Table Queimadas2015
 Add Constraint PK_CodigoQueimada_Queimada2015 Primary Key(CodigoQueimada)
Go

-- Removendo fisicamente as colunas Satelite e Precipitacao --
Alter Table Queimadas2015
 Drop Column Satelite, Precipitacao
Go

-- Alterando o tipo da coluna DataHora para DateTime --
Update Queimadas2015
 Set DataHora = Convert(DateTime, DataHora, 102)
Go

Alter Table Queimadas2015
 Alter Column DataHora DateTime Not Null
Go

-- Alterando o tipo de dados das colunas DiaSemChuva e RiscoFogo para Int --
Alter Table Queimadas2015
 Alter Column DiaSemChuva Int Not Null
Go

Alter Table Queimadas2015
 Alter Column RiscoFogo Int Not Null
Go  -- Coluna não foi possível converter para Int devido ao tipo do dado ser varchar com numero flutuante --

--  Adicionando duas novas colunas computadas denominadas Mês e Ano com base na  coluna DataHora --
Alter Table Queimadas2015
Add Mes As Month(DataHora),
    Ano As Year(DataHora)   
Go

-- Parte 2 – Agrupamento de Dados --

-- identificando a quantidade de linhas importadas --
Select Count(DataHora) As QuantidadeDeRegistros From Queimadas2015
go

-- identificando o maior valor armazenado na coluna CodigoQueimada --
Select Max(CodigoQueimada) As UltimaOcorrencia
From Queimadas2015
go

-- Apresentano resultado similar a Figura 2 usando Select com claúsula Group By --
Select Ano, Mes, Estado, Municipio, COUNT(CodigoQueimada) AS 'Quantidade de Focos'  From Queimadas2015
Group By Ano, Mes, Estado, Municipio
Order By Estado, Municipio Asc
Go

--  Select em conjunto com a cláusula Group By Grouping Sets,  criando conjunto de agrupamento de valores e seus respectivos totais: --

Select Estado, Municipio, COUNT(CodigoQueimada) TotalQueimadas FROM Queimadas2015
WHERE Estado = 'Maranhao'
group by 
grouping sets (Estado, Municipio), Estado
Go

Select Estado, Municipio, COUNT(CodigoQueimada) TotalQueimadas FROM Queimadas2015
WHERE Estado = 'Sergipe'
group by 
grouping sets (Estado, Municipio), Estado
Go

Select Estado, Municipio, COUNT(CodigoQueimada) TotalQueimadas FROM Queimadas2015
WHERE Municipio = 'Prainha'
group by 
grouping sets (Estado, Municipio), Municipio
Go

Select Estado, Municipio, COUNT(CodigoQueimada) TotalQueimadas FROM Queimadas2015
WHERE Municipio = 'Porto Franco'
group by 
grouping sets (Estado, Municipio), Municipio
Go

Select Municipio, Bioma, COUNT(CodigoQueimada) TotalQueimadas FROM Queimadas2015
WHERE Bioma = 'Cerrado'
group by 
grouping sets (Municipio, Bioma), Bioma
Go


