-- Criando Database
Create Database Auditoria
Go

--Acessando Database
Use Auditoria
Go

-- Criando o Schema
Create Schema MeuSchemaAuditoria
Go

-- Criando as tabelas
Create Table MeuSchemaAuditoria.Movimentacao
(Codigo int identity(1,1),
CodigoProduto int,
TipoMovimentacao Char(1),
Valor Float)
Go

Create Table MeuSchemaAuditoria.Produtos
(Codigo Int Identity(1,1),
Descricao Varchar(20),
Saldo Int)
Go

-- Acessando o BD master --
Use Master 
Go

-- Criar o Server Audit no Banco de Dados Master --
Create Server Audit MinhaAuditoriaDeServidor To file (FilePath = 'C:\Auditoria')
Go

-- Ativando o Server Audit --
Alter Server Audit MinhaAuditoriaDeServidor With (State = on)
Go

-- Criando o database Audit Specification no Banco de Dados Auditoria --
Use Auditoria
Go

-- Criando DB Audit --
Create Database Audit Specification MinhaAuditoriaDeBancoDeDados
   For Server Audit MinhaAuditoriaDeServidor
   Add (Select On Schema::MeuSchemaAuditoria By Public),
   Add (Insert On Schema::MeuSchemaAuditoria By public)
   With (State = on)
Go

-- Simular eventos de auditoria, através do comando select e insert --
Select * From MeuSchemaAuditoria.Movimentacao
Go

Insert into MeuSchemaAuditoria.Produtos (Descricao, Saldo)
Values ('Arroz', 10)
Go 10

-- Consultando os dados coletados e auditados --
Select * From fn_get_audit_file('C:\Auditoria\MinhaAuditoriaDeServidor*.sqlaudit',
               default, default)
Go

-- Desativando a Database Audit --
Alter Database Audit Specification MinhaAuditoriaDeBancoDeDados With (State = off)
Go

-- Adicionando dos novos eventos para a Auditoria MinhaAuditoriaDeBancoDeDados --
Alter Database Audit Specification MinhaAuditoriaDeBancoDeDados
    For Server Audit MinhaAuditoriaDeServidor
Add (Update on Schema::MeuSchemaAuditoria By public),
Add (Delete on Schema::MeuSchemaAuditoria by public)
With (State = on)
Go

Alter Database Audit Specification MinhaAuditoriaDeBancoDeDados With (State = on)
Go

-- Simulando as transações de Update e Delete --
Update MeuSchemaAuditoria.Produtos
Set Saldo = 200
Where Codigo = 2
Go

Delete From MeuSchemaAuditoria.Movimentacao
Go

-- Desativando a Database Audit --
Use Auditoria 
Go

Alter Database Audit Specification MinhaAuditoriaDeBancoDeDados With (State = off)
Go

-- Removendo a Database Audit --
Drop Database Audit Specification MinhaAuditoriaDeBancoDeDados
Go

-- Desativando a Server Audit --
Use Master
Go

Alter Server Audit MinhaAuditoriaDeServidor With (State = off)
Go

-- Removendo a server Audit --
Drop Server Audit MinhaAuditoriaDeServidor
Go