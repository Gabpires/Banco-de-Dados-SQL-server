-- Parte 1 --
-- Criando a Database
Create database UmbrellaTech
Go

-- Acessando o Banco
Use UmbrellaTech
Go

-- Criando o Schema
Create schema SchemaUmbrella
go

-- Criando as tabelas --
Create table SchemaUmbrella.GuardaChuvas
(CodigoGuardaChuva int identity(1,1) Primary Key not null,
DescricaoGuardaChuva varchar(30),
TipoGuardaChuva varchar(30),
StatusGuardaChuva varchar(30),
DataCadastro Date not null)
Go

Create Table SchemaUmbrella.Aluguel
(CodigoAluguel int identity(1,1) Primary Key not null,
CodigoGuardaChuva int not null,
TipoGuardaChuva varchar (30),
CodigoCliente int not null,
DataAluguel date not null,
DataDevolucao date not null)
Go

Create table SchemaUmbrella.Reservas
(CodigoReserva int Primary Key identity(1,1) not null,
CodigoGuardaChuva int not null,
CodigoCliente int not null,
NomeCliente varchar(30) not null,
DescricaoGuardaChuva varchar(30),
TipoGuardaChuva varchar(30),
DataReserva date not null,
DataExpiracao date not null)
Go

Create table SchemaUmbrella.Clientes 
(CodigoCliente int Primary Key identity(1,1) not null,
NomeCliente varchar(30) not null,
DataNascimentoCliente date,
SexoCliente varchar(30),
CPFCLiente varchar(30) not null,
CNH varchar(30),
EstadoCivilCLiente varchar(30) not null,
EnderecoCliente varchar(100) not null,
BairroCliente varchar(50) not null,
CidadeCliente varchar(50) not null)
Go

create table SchemaUmbrella.Fidelidade
(CodigoFidelidade int primary key identity(1,1) not null,
CodigoCliente int not null,
NomeCliente varchar(30) not null,
QuantidadeAlugado int not null)
go

Create table SchemaUmbrella.Manutencao
(CodigoManutencao int primary key identity(1,1) not null,
CodigoGuardaChuva int  not null,
Descricao_Reparo Varchar(80) not null,
Data_Reparo DateTime not null,
Tipo_Reparo varchar(20) Not NUll)
go

--Inserindo dados --
-- inserindo dados nas tabelas -- 
Declare @Contador int,
        @Texto varchar(130)

Set @Texto = '0123456789@ABCDEFGHIJKLMNOPQRSTUVWXYZ\_abcdefghijklmnopqrstuvwxyzŸ¡ÀÁÂÃÄÅÆÇÈÉÊËÌÍÎÏĞÑÒÓÔÕÖÙÚÛÜİàáâãäåæçèéêëìíîïğñòóôõöùúûüıÿ'
Set @Contador = 1
While @Contador <= 10

Begin

Insert into SchemaUmbrella.GuardaChuvas(DescricaoGuardaChuva, TipoGuardaChuva, StatusGuardaChuva, DataCadastro)
Values (Concat(SubString(@Texto,@Contador,1),SubString(@Texto,@Contador+2,1),SubString(@Texto,@Contador+3,1)), 
        Concat(SubString(@Texto,@Contador,1),SubString(@Texto,@Contador+2,1),SubString(@Texto,@Contador+3,1)),
		Concat(SubString(@Texto,@Contador,1),SubString(@Texto,@Contador+2,1),SubString(@Texto,@Contador+3,1)),
		DATEADD(d, 1000*Rand() ,GetDate()))
set @Contador = @Contador + 1
End
Go
-------------------------------------------------------------------------------------------------------------------------------------------------------
Declare @Contador int,
        @Texto varchar(130)

Set @Texto = '0123456789@ABCDEFGHIJKLMNOPQRSTUVWXYZ\_abcdefghijklmnopqrstuvwxyzŸ¡ÀÁÂÃÄÅÆÇÈÉÊËÌÍÎÏĞÑÒÓÔÕÖÙÚÛÜİàáâãäåæçèéêëìíîïğñòóôõöùúûüıÿ'
Set @Contador = 1
While @Contador <= 10

Begin

Insert into SchemaUmbrella.Aluguel(CodigoGuardaChuva, TipoGuardaChuva, CodigoCliente, DataAluguel, DataDevolucao)
Values (@Contador, Concat(SubString(@Texto,@Contador,1),SubString(@Texto,@Contador+2,1),SubString(@Texto,@Contador+3,1)), 
        @Contador,
		DATEADD(d, 1000*Rand() ,GetDate()),
		DATEADD(d, 1000*Rand() ,GetDate()))
set @Contador = @Contador + 1
End
Go
-------------------------------------------------------------------------------------------------------------------------------------------------------
Declare @Contador int,
        @Texto varchar(130)

Set @Texto = '0123456789@ABCDEFGHIJKLMNOPQRSTUVWXYZ\_abcdefghijklmnopqrstuvwxyzŸ¡ÀÁÂÃÄÅÆÇÈÉÊËÌÍÎÏĞÑÒÓÔÕÖÙÚÛÜİàáâãäåæçèéêëìíîïğñòóôõöùúûüıÿ'
Set @Contador = 1
While @Contador <= 10

Begin

Insert into SchemaUmbrella.Reservas(CodigoGuardaChuva, CodigoCliente, NomeCliente, DescricaoGuardaChuva, TipoGuardaChuva, DataReserva, DataExpiracao)
Values (@Contador, @Contador, Concat(SubString(@Texto,@Contador,1),SubString(@Texto,@Contador+2,1),SubString(@Texto,@Contador+3,1)),
                              Concat(SubString(@Texto,@Contador,1),SubString(@Texto,@Contador+2,1),SubString(@Texto,@Contador+3,1)),
							  Concat(SubString(@Texto,@Contador,1),SubString(@Texto,@Contador+2,1),SubString(@Texto,@Contador+3,1)),
							  DATEADD(d, 1000*Rand() ,GetDate()),
							  DATEADD(d, 1000*Rand() ,GetDate()))
set @Contador = @Contador + 1
End
Go
-------------------------------------------------------------------------------------------------------------------------------------------------------
Declare @Contador int,
        @Texto varchar(130)

Set @Texto = '0123456789@ABCDEFGHIJKLMNOPQRSTUVWXYZ\_abcdefghijklmnopqrstuvwxyzŸ¡ÀÁÂÃÄÅÆÇÈÉÊËÌÍÎÏĞÑÒÓÔÕÖÙÚÛÜİàáâãäåæçèéêëìíîïğñòóôõöùúûüıÿ'
Set @Contador = 1
While @Contador <= 10

Begin

Insert into SchemaUmbrella.Clientes(NomeCliente, DataNascimentoCliente, SexoCliente, CPFCLiente, CNH, EstadoCivilCLiente, EnderecoCliente, BairroCliente, CidadeCliente)
Values (Concat(SubString(@Texto,@Contador,1),SubString(@Texto,@Contador+2,1),SubString(@Texto,@Contador+3,1)),
        DATEADD(d, 1000*Rand() ,GetDate()),
		Concat(SubString(@Texto,@Contador,1),SubString(@Texto,@Contador+2,1),SubString(@Texto,@Contador+3,1)),
		Concat(SubString(@Texto,@Contador,1),SubString(@Texto,@Contador+2,1),SubString(@Texto,@Contador+3,1)),
		Concat(SubString(@Texto,@Contador,1),SubString(@Texto,@Contador+2,1),SubString(@Texto,@Contador+3,1)),
		Concat(SubString(@Texto,@Contador,1),SubString(@Texto,@Contador+2,1),SubString(@Texto,@Contador+3,1)),
		Concat(SubString(@Texto,@Contador,1),SubString(@Texto,@Contador+2,1),SubString(@Texto,@Contador+3,1)),
		Concat(SubString(@Texto,@Contador,1),SubString(@Texto,@Contador+2,1),SubString(@Texto,@Contador+3,1)),
		Concat(SubString(@Texto,@Contador,1),SubString(@Texto,@Contador+2,1),SubString(@Texto,@Contador+3,1)))
set @Contador = @Contador + 1
End
Go
-------------------------------------------------------------------------------------------------------------------------------------------------------
Declare @Contador int,
        @Texto varchar(130)

Set @Texto = '0123456789@ABCDEFGHIJKLMNOPQRSTUVWXYZ\_abcdefghijklmnopqrstuvwxyzŸ¡ÀÁÂÃÄÅÆÇÈÉÊËÌÍÎÏĞÑÒÓÔÕÖÙÚÛÜİàáâãäåæçèéêëìíîïğñòóôõöùúûüıÿ'
Set @Contador = 1
While @Contador <= 10

Begin

Insert into SchemaUmbrella.Fidelidade(CodigoCliente, NomeCliente, QuantidadeAlugado)
Values (@Contador, Concat(SubString(@Texto,@Contador,1),SubString(@Texto,@Contador+2,1),SubString(@Texto,@Contador+3,1)), @Contador)
set @Contador = @Contador + 1
End
Go
-------------------------------------------------------------------------------------------------------------------------------------------------------
Declare @Contador int,
        @Texto varchar(130)

Set @Texto = '0123456789@ABCDEFGHIJKLMNOPQRSTUVWXYZ\_abcdefghijklmnopqrstuvwxyzŸ¡ÀÁÂÃÄÅÆÇÈÉÊËÌÍÎÏĞÑÒÓÔÕÖÙÚÛÜİàáâãäåæçèéêëìíîïğñòóôõöùúûüıÿ'
Set @Contador = 1
While @Contador <= 10

Begin

Insert into SchemaUmbrella.Manutencao(CodigoGuardaChuva, Descricao_Reparo, Data_Reparo, Tipo_Reparo)
Values (@Contador, Concat(SubString(@Texto,@Contador,1),SubString(@Texto,@Contador+2,1),SubString(@Texto,@Contador+3,1)),
                   DATEADD(d, 1000*Rand() ,GetDate()),
				   Concat(SubString(@Texto,@Contador,1),SubString(@Texto,@Contador+2,1),SubString(@Texto,@Contador+3,1)))
set @Contador = @Contador + 1
End
Go
-------------------------------------------------------------------------------------------------------------------------------------------------------
select * from SchemaUmbrella.GuardaChuvas
Go

select * from SchemaUmbrella.Aluguel
Go

select * from SchemaUmbrella.Reservas
Go

select * from SchemaUmbrella.Clientes
Go

select * from SchemaUmbrella.Fidelidade
Go

select * from SchemaUmbrella.Manutencao
Go
-- realizando o relacionamento entre as tabelas --
-- Relacionando as tabelas --
Alter Table SchemaUmbrella.Manutencao
Add Constraint PK__Manutencao__CodigoGuardaChuva foreign key(CodigoGuardaChuva)
References SchemaUmbrella.GuardaChuvas(CodigoGuardaChuva)
Go

Alter Table SchemaUmbrella.Fidelidade
Add Constraint PK__Fidelidade__CodigoCliente foreign key(CodigoCliente)
References SchemaUmbrella.Clientes(CodigoCliente)
Go

-- Parte 2 --

-- Adicionando indice não clusterizado na tabela GuardaChuva --
Create NonClustered Index [IND_NonClustered_GuardaChuvas_DataCadastro] On SchemaUmbrella.GuardaChuvas(DataCadastro)
Go

-- Adicionando indice não clusterizado na tabela Clientes --
Create Unique NonClustered Index  [IND_NonClustered_Clientes_CNH] On SchemaUmbrella.Clientes(CNH)
Go

-- Realizando a junção das tabelas GuardaChuva, Aluguel e Reservas --
Select G.DescricaoGuardaChuva, G.TipoGuardaChuva, G.StatusGuardaChuva, A.CodigoCliente, R.NomeCliente, R.DataReserva, R.DataExpiracao, A.DataDevolucao
From SchemaUmbrella.GuardaChuvas G Inner Join SchemaUmbrella.Aluguel A On G.CodigoGuardaChuva = A.CodigoGuardaChuva
                    Inner Join SchemaUmbrella.Reservas R On G.CodigoGuardaChuva = R.CodigoGuardaChuva                   
Order by A.CodigoCliente 
Go

-- Realizando a junção das tabelas Fidelidade e clientes --
Select C.CodigoCliente, F.NomeCliente, C.CPFCLiente, C.DataNascimentoCliente, F.QuantidadeAlugado
From SchemaUmbrella.Clientes C inner Join  SchemaUmbrella.Fidelidade F On C.CodigoCliente = F.CodigoCliente
Order by C.CodigoCliente
Go

-- Através do Operador Pivot estabeleça a contagem de manutenções realizadas para 4(quatro) manutenções diferentes --
Select CodigoGuardaChuva, [023], [134], [245], [356] from (Select CodigoGuardaChuva, Tipo_Reparo from SchemaUmbrella.Manutencao) As Src
Pivot (Count(Tipo_Reparo) For Tipo_Reparo In ([023], [134], [245], [356])) As pvt
go

-- Através do Operador Pivot estabeleça a somatória geral de alugueis realizadas para  4 guardas-chuvas, tendo como base o mês do aluguel através da coluna DataAluguel. --
Select MesAluguel, [1], [2], [3], [4] from (Select Month(DataAluguel) As MesAluguel, CodigoGuardaChuva from SchemaUmbrella.Aluguel Where CodigoGuardaChuva In (1, 2, 3 , 4)) As Src
Pivot (Count(CodigoGuardaChuva) For CodigoGuardaChuva In ([1], [2], [3], [4])) As pvt
Order By MesAluguel
go

 

