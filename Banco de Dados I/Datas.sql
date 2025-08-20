-- Simulando Intervalos de datas --
Select GETDATE() +2 As 'Data Atual + 2 dias', GETDATE()-120 as 'Data Atual menos 120 dias'
Go



-- Trabalhando com funções de data e hora --
Select Year(GetDate()) As 'Ano', -- ano
       Month(GetDAte()) As 'Mês', -- Mês Atual
	   Day(GetDATE()) As 'Dia', -- Dia Atual
	   DATEDIFF(DAY,'2019-04-02', GetDate()) As 'Diferença entre datas', --Diferença entre datas
	   EOMONTH(GETDATE()) As 'Último dia do Mês', -- Último dia do Mês
	   DATEADD(MINUTE,-10, GETUTCDATE()) As 'Incremento ou Decremento',
	   SYSDATETIME() As 'Data e hora do Sistema',
	   Case DatePart(WEEKDAY, GETDATE())
	   When 1 then 'Domingo'
	   When 2 then 'Segunda'
	   When 3 then 'terça'
	   When 4 then 'quarta'
	   When 5 then 'quinta'
	   when 6 then 'sexta'
	   when 7 then 'sábado'
	   End as 'Dias da Semana'
	   Go

-- Exemplo 1 -- Ordenando os valores inteiros em ordem Decresecente --
Select Numeros from
(Values (1),(2),(3),(4),(5),(6),(7),(8),(9),(10)) As TabelaValores(Numeros)
Order By Numeros Desc
Go

-- Exemplo 2 -- Ordenando Valores Inteiros em Ordem Crescente --
Select Numeros From (Values (1),(2),(3),(4),(0),(6),(8),(Null)) As valores (Numeros)
Order By Numeros Asc
Go

-- Exemplo 3 -- Ordenando Valores caracteres em Ordem Decrescente --
Select Texto From(Values ('1'),('2'),('3'),(Null),('5'),('6)'),('a'),('8'),('9)'),('xdf'),('4sfd'),('pedro')) As valores(Texto)
Order By Texto Desc
Go

-- Exemplo 5 - Ordenando Valores inteiros e caracteres em ordem Crescente através da coluna Descrição--
Select Codigo, Descricao From
(Values(1, 'Arroz'), (2, 'Feijão'), (3,'Bolacha'), (4, 'Fruta'), (5,'Legumes'),(6,'Molho')) As Produtos(Codigo,Descricao)
Order By Descricao Asc
Go

/*Exemplo 9 -- Ordenando Valores caracteres em Ordem Crescente através de Codigo,
apresentando as linhas a partir do segundo registro*/
Select Codigo, Descricao From
(Values(1, 'Arroz'), (2, 'Feijão'), (3,'Bolacha'), (4, 'Fruta'), (5,'Legumes'),(6,'Molho')) As Produtos(Codigo,Descricao)
Order By Codigo Asc
OffSet 2 Row -- Estabelecer um novo conjunto de linhas ou posição incial para apresentar os dados --
GO

/* Exemplo 10 -- Ordenando Valores caracteres em Ordem Crescente através de Codigo,
apresentando as linhas após o segundo registro, limitando a quantidade de linhas retornadas para somente 3*/
Select Codigo, Descricao From
(Values(1, 'Arroz'), (2, 'Feijão'), (3,'Bolacha'), (4, 'Fruta'), (5,'Legumes'),(6,'Molho')) As Produtos(Codigo,Descricao)
Order By Codigo Asc
OffSet 2 Row -- Estabelecer um novo conjunto de linhas ou posição incial para apresentar os dados --
Fetch Next 3 rows Only -- Determina a quantidade de linhas retornadas em tela logo após posição incial definida --
GO

------------------------------ União de dados
Select 1 As Numeros
Union All
Select 2
Union All
Select 1
Go

