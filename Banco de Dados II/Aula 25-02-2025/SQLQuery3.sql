-- Criando o BD --
Create Database LedgerDatabase
Go

-- Acessando --
Use LedgerDatabase 
Go

-- Criando o Schema Fiscal --
Create Schema Fiscal
Go

-- Exemplo 1 --
-- Criando a Tabela Balanco atrelada ao schema Fiscal --
Create Table Fiscal.Balanco
(CustomerID Int not null Primary Key Clustered,
LastName Varchar(50) Not Null,
FirstName Varchar(50) Not null,
Balance Decimal(10,2) Not null)
With (System_Versioning = On (History_Table = Fiscal.BalancoHistorico), Ledger = On)
Go

-- Realizando o Insert na tabela Balanco --
Insert into Fiscal.Balanco Values (1, 'Gabriel', 'Alves', 20),
                                  (2, 'Adriano', 'Gomes', 25),
								  (3, 'Ruziel', 'Junior', 26),
								  (4, 'Sandra', 'Marcondes', 53)
Go

-- Obtendo os metadados gerados pelo Ledger com base nas manipulações --
Select CustomerID, FirstName, LastName, Balance,
       Ledger_start_transaction_id,
	   Ledger_end_transaction_id,
	   Ledger_start_sequence_number,
	   Ledger_end_sequence_number
From Fiscal.Balanco
Go

-- Utilizando o Ledger View para identificar o histórico de alterações --
Select t.commit_time As CommitTime, T.principal_name As UserName,
       FB.CustomerID, FB.LastName, FB.FirstName, FB.Balance,
	   FB.ledger_operation_type_desc As Operacao
From Fiscal.Balanco_Ledger FB Inner Join sys.database_ledger_transactions t 
                              On t.transaction_id = FB.ledger_transaction_id
Order by t.commit_time Desc
Go