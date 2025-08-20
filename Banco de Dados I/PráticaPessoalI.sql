--criando o banco de dados da hospedagem--
Create Database Hospedagem 
GO

--Acessando o banco de dados hospedagem--
Use Hospedagem
GO

Create Table Clientes 
(CodigoCliente int not null Primary Key,
NomeCliente Varchar(100) not null,
cpfCliente int not null,
EnderecoCLiente Varchar(200) not null,
BairroCLiente Varchar(20) not null,
CidadeCliente Varchar(24) not null,
EstadoCliente Varchar(20) not null,
cepCliente Varchar(9) not null,
Nascimento Date not null)
go

Create Table Telefone 
(Telefone Varchar(20) not null Primary Key,
CodigoCliente int not null,
TipoTelefone Varchar(20) not null)
GO

Create Table Hospedagem
(CodigoHospedagem int not null primary key,
CodigoChale int not null,
Estado char(1) not null,
DataInicio Date not null,
DataFim Date not null,
qtdPessoas int not null,
Desconto float not null,
ValorFinal Decimal not null)
Go

Create Table Hospedagem_Servico
(CodigoHospedagem int not null,
DataServico date not null primary key,
CodigoServico int not null,
ValorServico Decimal(8,2) not null)
go

Create Table Chale 
(CodigoChale int not null Primary Key,
Localizacao int not null, 
Capacidade int not null,
ValorAltaEstacao float not null,
ValorBaixaEstacao float not null)
GO

Create Table Chale_Item
(CodigoChale int not null,
NomeItem Varchar(40) not null)
Go

Create table Item
(NomeItem Varchar(40) not null Primary Key,
DescricaoItem Varchar(50) not null)
Go

Create Table Servico
(CodigoServico int not null Primary Key,
NomeServico Varchar(50) not null,
ValorServico decimal not null)
Go

-- Relacionando a tabela telefone com a tabela cliente--
alter table Telefone 
Add Constraint PK__Clientes__Telefone foreign key(CodigoCLiente)
References Clientes(CodigoCLiente)
Go

-- Relacionando a tabela Hospedagem com a tabela Chale -- 
alter table Hospedagem 
Add Constraint PK_Hospedagem_Chale foreign key (CodigoChale)
References Chale(CodigoChale)
Go

-- Relacionando a tabela Chale Item com a tabela chale --
alter table Chale_Item
Add constraint PK_ChaleItem_Chale foreign key(CodigoChale)
References Chale(CodigoChale)
Go

--Relacionando a tabela Chale Item com a tabela Item--
Alter table Chale_Item
Add constraint PK_ChaleItem_Item foreign key(NomeItem)
References Item(NomeItem)
Go

-- Relacionando a tabela HospedagemServico com a tabela Serviço --
Alter Table Hospedagem_Servico
Add constraint PK_HospedagemServico_Servico foreign key(CodigoServico)
References Servico(CodigoServico)
Go

-- Relacionando a tabela HospedagemServico com a tabela Hospedagem -- 
Alter Table Hospedagem_Servico
Add Constraint PK_HospedagemServico_Hospedagem foreign Key(CodigoHospedagem)
References Hospedagem(CodigoHospedagem)
Go

--Relacionando a tabela Hospedagem com a tabela Cliente --
Alter Table Hospedagem
Add Constraint PK_Hospedagem_Cliente foreign Key(CodigoCliente)
References Clientes(CodigoCliente)
Go

