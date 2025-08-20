-- Declarando um simples comando Select --
Select 1, 'Pedro Galvão' As Nome, 45 As Idade
Go

-- Exemplo 1 -- Declarando a Simples CTE --
;With Exemplo1(Codigo, NomeUsuario, Idade)
As
(select 1, 'Pedro Galvão' As Nome, 45)
Select * From Exemplo1
Go

-- Exemplo 2 - Declarando a CTE para realizar um cálculo --
Select 100 Union Select 50 Union Select 8 Union Select 12
Go

;With Exemplo2(Valor)
As
(Select 100 Union Select 50 Union Select 8 Union Select 12)
--Executando a CTE
Select Sum(Valor) From Exemplo2
Go

-- Exemplo 3 - Declarante a CTE, executando com SubQuery --
;With Exemplo3(Valor) --
As
(Select 100 Union Select 50 Union Select 8 Union Select 12)
-- Executando a CTE --
Select SomaValores = (Select Max(Valor) From Exemplo3) + (Select Min(Valor) From Exemplo3)
Go

-- Exemplo 4 - declarando a CTE Recursiva - Combinando Operador Union All --
;With CTENumerosPares(Numero)
As
(Select 0 As Numero

Union All

select Numero + 2 As NumeroPar From CTENumerosPares
Where Numero < 100
)
Select Numero from CTENumerosPares
Go

-- Exemplo 5 - declarando a CTE Recursiva - Combinando Operador Union All --
;With CTENumerosImpares(Numero)
As
(Select 1 As Numero

Union All

select Numero + 2 As NumeroPar From CTENumerosImpares
Where Numero < 1001
)
Select Numero from CTENumerosImpares
Option (MaxRecursion 0) -- Tira o limite de Recursividade
Go

-- Exemplo 6 - declarando a CTE Recursiva - Combinando Operador Union All -- Armazenando em uma outra tabela
;With CTENumerosImpares(Numero)
As
(Select 1 As Numero

Union All

select Numero + 2 As NumeroPar From CTENumerosImpares
Where Numero < 1001
)
Select Numero into TabelaNumeroImpares from CTENumerosImpares
Option (MaxRecursion 0) -- Tira o limite de Recursividade
Go

--Consultando --
Select * from TabelaNumeroImpares
Go

-- Exemplo 7 - Criando uma nova CTE para agregar e agrupar dados --
Create Table Dias
(Dia DateTime,
Valor Float)
Go

-- Inserindo --
Insert Into Dias Values('2025-04-01', 250.00)
Insert Into Dias Values('2025-04-02', 250.00)
Insert Into Dias Values('2025-04-02', 350.00)
Insert Into Dias Values('2025-04-03', 150.00)
Insert Into Dias Values('2025-04-04', 250.00)
Insert Into Dias Values('2025-04-07', 350.00)
Insert Into Dias Values('2025-04-07', 250.00)
Insert Into Dias Values('2025-04-08', 250.00)
Insert Into Dias Values('2025-04-08', 350.00)
Insert Into Dias Values('2025-04-08', 550.00)
Go

-- Consultando --
Select Distinct Dia, Valor From Dias
Go

-- Contar a quantidade de datas duplicadas --
Select Dia, Count(Dia) As Quantidade From Dias
Group By Dia
Having Count(Dia) >= 2 -- Tipo Where, só que específico para o uso do Group By
Go

-- Declarando a CTE para agregação de Dados e cálculo de valor * dia --
;With CTEAgrupamentoDeDias (Data, Quantidade, SomaValores)
As
(
Select Dia, Count(Dia) As Quantidade, Count(Dia)*Valor As SomaValores 
From Dias
Group By Dia, Valor
)
Select * From CTEAgrupamentoDeDias
Go