-- Exemplo 2 --
-- Criando a Tabela1 --
Create Table Tabela1
(Coluna1 int,
Coluna2 int,
Coluna3 int,
Coluna4 int,
Coluna5 char(200))
Go

-- Criando um novo índice Unique Clustered aplicado a Tabela1 vinculado com a Coluna1 -- 
Create Unique Clustered Index [IND_Unique_Clustered_Tabela1_Coluna1] On Tabela1(Coluna1)
Go

-- Criando um novo índice NonClustered aplicado a Tabela1 vinculado com a Coluna2 -- 
Create NonClustered Index [IND_Unique_Clustered_Tabela1_Coluna2] On Tabela1(Coluna2)
Go

-- Desativando a contagem de linhas em tempo de execução --
Set NoCount on
Go

-- Populando a tabela1 com 100000 registros lógicos --
Declare @Contador int

Set @Contador = 0

While @Contador < 100000
Begin

Insert into Tabela1 Values (@Contador, @Contador, @Contador, @Contador, @Contador)
End
Go

-- Ativando o plano de Execução - CTRL + M -- Observar os tempos de processamento --
-- Verificando o grau de seletividade --
-- Cenário 1 - Baixo Seletivo --
Select Coluna1 from Tabela1
Where Coluna1 > 101
-- Index Scan realizando através do índice IND_NonClustered_Tabela1_Coluna2--
Go

-- Cenário 2 - Alto Seletivo --
Select Coluna1 from Tabela1
Where Coluna1 > 89000
-- Clustered Seek através do Ind_Unique_Clustered_Tabela1_Coluna1 --
Go

-- Cenário 3 - Baixo Seletivo --
Declare @Numero1 int = 101

Select Coluna1 From Tabela1
Where Coluna1 > @Numero1
Go

-- Cenário 4 -- Mais Seletivo --
Select Coluna1 from Tabela1 with (Forceseek)
Where Coluna1 > 101
Go