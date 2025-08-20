--- Criando a database ---
Create Database FATECBD1GabrielPiresEX1
Go

--- Acessando a database ---
Use FATECBD1GabrielPiresEX1
Go

--- Ciando as tabelas ---
Create Table GuardaChuva
(Codigo_GC int Primary Key Not Null Identity (1,1),
Descricao varchar(44) not null,
Preco Decimal(5,2) Not null,
Tipo varchar(20) Not Null,
Quantidade int Not null,
Status_gc varchar(100) Not Null)
Go

Create Table Alugados 
(Codigo_Cliente int not null Primary Key Identity (1,1),
Codigoreserva int not null Unique,
Codigo_GC int Not null,
Tipo Varchar(20) not NUll,
Quantidade int not null,
Data_aluguel DateTime Constraint DF_Cliente_DataAluguel Default GetDate(),
Nome_Cliente Varchar(80) Not null,
Endereco_Cliente Varchar(80) Not Null)
Go

Create Table ReservaCliente 
(Codigoreserva int not null Primary Key Identity (1,1),
Codigo_GC int not null,
Descricao varchar(44) not null,
Data_reserva DateTime Constraint DF_Cliente_DataReserva Default GetDate(),
Tipo Varchar(20) not NUll,
Quantidade int not null,
Nome_Cliente Varchar(80) Not null,
Codigo_Cliente int not null Unique)
Go

Create Table Manutencao
(Codigomnt int not null Primary Key Identity (1,1),
Codigo_GC int not null,
Descricao_Reparo Varchar(80) not null,
Data_Reparo DateTime Constraint DF_Cliente_DataReparo Default GetDate(),
Tipo_Reparo varchar(20) Not NUll)
Go

--- adicionando constraint tipo CHECK ---
Alter Table GuardaChuva
 Add Constraint DF_GuardaChuva_Tipo Check (Tipo = 'automáticos' or Tipo = 'manuais' or Tipo = 'infantis' or Tipo = 'luxo')
Go

Alter Table GuardaChuva
 Add Constraint DF_GuardaChuva_Status Check (Status_gc = 'disponível' or Status_gc = 'alugado' or Status_gc = 'em manutenção')
Go

Alter Table Alugados
 Add Constraint DF_Alugados_Tipo Check (Tipo = 'automáticos' or Tipo = 'manuais' or Tipo = 'infantis' or Tipo = 'luxo')
Go

Alter Table Alugados
 Add Constraint DF_Alugados_Tipo Check (Tipo = 'automáticos' or Tipo = 'manuais' or Tipo = 'infantis' or Tipo = 'luxo')
Go

Alter Table ReservaCliente
Add Constraint DF_ReservaCliente_Tipo Check (Tipo = 'automáticos' or Tipo = 'manuais' or Tipo = 'infantis' or Tipo = 'luxo')
Go

--- Inserindo dados nas tabelas ---
insert Into GuardaChuva (Descricao, Preco, Tipo, Quantidade, Status_gc)
Values ('Guarda Chuva', 100, 'automáticos', 10, 'disponível'),
       ('Guarda Chuva', 90, 'manuais', 10, 'disponível'),
	   ('Guarda Chuva', 50, 'infantis', 10, 'disponível'),
	   ('Guarda Chuva', 100, 'automáticos', 10, 'em manutenção'),
	   ('Guarda Chuva', 400, 'luxo', 0, 'alugado'),
	   ('Guarda Chuva', 100, 'automáticos', 10, 'disponível'),
	   ('Guarda Chuva', 300, 'luxo', 10, 'em manutenção'),
	   ('Guarda Chuva', 100, 'automáticos', 10, 'disponível'),
	   ('Guarda Chuva', 30, 'manuais', 10, 'disponível'),
	   ('Guarda Chuva', 100, 'automáticos', 10, 'disponível') 
Go

Insert into Alugados (Codigoreserva, Codigo_GC, Tipo, Quantidade, Nome_Cliente, Endereco_Cliente)
Values (1, 1, 'automáticos', 1, 'Gabriel', 'Rua 5'),
       (2, 2, 'automáticos', 2, 'Junior', 'Rua 3'),
	   (3, 3, 'automáticos', 5, 'Francisco', 'Rua 2'),
	   (4, 4, 'automáticos', 2, 'Jaqueline', 'Rua 9'),
	   (5, 5, 'automáticos', 3, 'Gabriel', 'Rua 7'),
	   (6, 6, 'automáticos', 5, 'Luana', 'Rua 8'),
	   (7, 7, 'automáticos', 2, 'Adriano', 'Rua 6'),
	   (8, 8, 'automáticos', 1, 'Gabriel', 'Rua 4'),
	   (9, 9, 'automáticos', 1, 'Samuel', 'Rua 1'),
	   (10, 10, 'automáticos', 1, 'Pedro', 'Rua 5')
	GO

insert into ReservaCliente (Codigo_GC, Descricao, Tipo, Quantidade, Nome_Cliente, Codigo_Cliente)
Values (1, 'Guarda Chuva', 'automáticos', 1, 'Gabriel', 1),
       (2, 'Guarda Chuva', 'automáticos', 2, 'Junior', 2),
	   (3, 'Guarda Chuva', 'automáticos', 5, 'Francisco', 3),
	   (4, 'Guarda Chuva', 'automáticos', 2, 'Jaqueline', 4),
	   (5, 'Guarda Chuva', 'automáticos', 3, 'Gabriel', 5),
	   (6, 'Guarda Chuva', 'automáticos', 5, 'Luana', 6),
	   (7, 'Guarda Chuva', 'automáticos', 2, 'Adriano', 7),
	   (8, 'Guarda Chuva', 'automáticos', 1, 'Gabriel', 8),
	   (9, 'Guarda Chuva', 'automáticos', 1, 'Samuel', 9),
	   (10, 'Guarda Chuva', 'automáticos', 1, 'Pedro', 10)
	   Go

Insert into Manutencao (Codigo_GC, Descricao_Reparo, Tipo_Reparo)
Values (1, 'Realizar Conserto', 'Manutencao'),
       (2, 'Realizar Ajustes', 'Reparo'),
	   (3, 'Consertar botão', 'Manutencao'),
	   (4, 'Guarda chuva Rasgado', 'Troca'),
	   (5, 'Realizar Conserto', 'Manutencao'),
	   (6, 'Guarda Chuva Enferrujado', 'Troca'),
	   (7, 'Defeito ao abrir', 'Manutencao'),
	   (8, 'Realizar Conserto', 'Manutencao'),
	   (9, 'Realizar Conserto', 'Manutencao'),
	   (10, 'Realizar Conserto', 'Manutencao')
	   Go

-- Relacionando as tabelas --
Alter Table Alugados
Add Constraint PK__Alugados__CodigoGC foreign key(Codigo_GC)
References GuardaChuva(Codigo_GC)
Go

Alter Table ReservaCliente
Add Constraint PK__ReservaCliente__CodigoGC foreign key(Codigo_GC)
References GuardaChuva(Codigo_GC)
Go

Alter Table ReservaCliente
Add Constraint PK__ReservaCliente__Codigo_Cliente foreign key(Codigo_Cliente)
References Alugados(Codigo_Cliente)
Go

Alter Table Manutencao
Add Constraint PK__Manutencao__CodigoGC foreign key(Codigo_GC)
References GuardaChuva(Codigo_GC)
Go

-- Manipulando os dados --
Select * from GuardaChuva
Where Tipo = 'automáticos'
GO

Select * from Alugados

Update GuardaChuva
Set Status_gc = 'alugado'
where Codigo_GC = 4
Go

Update GuardaChuva
Set Quantidade = 0
Where Codigo_GC = 4
GO

insert into Alugados (Codigoreserva, Codigo_GC, Tipo, Quantidade, Nome_Cliente, Endereco_Cliente)
Values (11, 4, 'automáticos', 10, 'Rose', 'Rua 6')
Go

select * from Alugados

Delete from ReservaCliente 
Where Codigoreserva = 1
GO

Delete from ReservaCliente 
Where Codigoreserva = 2
GO

Delete from ReservaCliente 
Where Codigoreserva = 3
GO

Delete from ReservaCliente 
Where Codigoreserva = 4
GO

Select * from ReservaCliente

Alter Table Alugados 
Add Numero_cliente int Null
Go

truncate table Manutencao
GO

Select * from Manutencao

drop table Manutencao

-- Apresentação do banco de dados --- 
Select Codigo_Cliente, Codigoreserva, Codigo_GC, Tipo, Quantidade,Data_aluguel, Nome_Cliente, Endereco_Cliente 
from alugados
Go

Select Codigo_Cliente, Codigoreserva, Codigo_GC, Tipo, Quantidade,Data_aluguel, Nome_Cliente, Endereco_Cliente from Alugados
Order by Codigo_Cliente Desc 
Go

Select Codigo_Cliente, Codigoreserva, Codigo_GC, Tipo, Quantidade,Data_aluguel, Nome_Cliente, Endereco_Cliente from Alugados
Where Codigo_Cliente = 1
Go

Select Codigo_Cliente, Codigoreserva, Codigo_GC, Tipo, Quantidade,Data_aluguel, Nome_Cliente, Endereco_Cliente from Alugados
Where Codigo_Cliente <= 6
Go













