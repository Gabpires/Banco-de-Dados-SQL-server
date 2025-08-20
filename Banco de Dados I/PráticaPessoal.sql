-- Criando a minha primeira tabela chamada Apuração Eleitoral --

Create Table ApuracaoEleitoral
(TituloEleitor int Not null,
NomeEleitor Varchar(100) Not Null,
Zona Int Not Null,
secao int Not Null,
localidade Varchar(40) Not Null)
Go

-- alterando a tabela de apuração, adicionando a propriedade chave primária na coluna TituloEleietor
Alter Table ApuracaoEleitoral
 Add Constraint [PK_ApuracaoEleitoral_TituloEleitor] Primary Key (TituloEleitor)
 go

-- Criando a tabela de Eleitores --
Create Table Eleitores
(TituloEleitor int Primary Key,
NomeEleitor Varchar(100))
Go

-- Criando a tabela Zonas --
Create Table Zonas
(Zona int,
localidade Varchar(40)
Constraint [PK_Zonas_localidade] Primary Key (Zona))
Go

-- Consultando tabela de eleitores--
Select TituloEleitor, NomeEleitor From Eleitores
go

-- Inserindo dados ou valores na tabela de Eleitores -- 
insert Into Eleitores (TituloEleitor, NomeEleitor)
Values (43568790, 'Adriano Paz'), (98756567, 'João Santos')
Go

-- Atualizando valores já armazenados na tabela eleitores --
Update Eleitores
Set NomeEleitor = 'Ana Maria Braga Paz' --atribuição à colunas que serão alteradas--
Where TituloEleitor = 36459087 -- somente esse título de eleitor terá seu nome alterado --
Go

-- Exluindo o Eleitor com o título <> 43568790 --
Delete from Eleitores
Where TituloEleitor <> 43568790
Go

-- Consultando a Tabela de Eleitores --
Select TituloEleitor, NomeEleitor From Eleitores
Where TituloEleitor >= 36459087
Go

-- Criando a tabela de secao com a chave Primaria autonumerada (Identity) -- 
Create table Secao
(CodigoSecao int Primary Key Identity(1,1), -- começa com 1 e soma mais 1
Zona int Default '0' )-- valor parão 0
Go


