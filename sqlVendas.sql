create database VendasOficial

use VendasOficial

--- reiniciar a contagem da tabela necessário deletar os dados da tabela primeiro
--1° 
  delete clientes
--2° reiniciar contagem
  DBCC CHECKIDENT ('clientes', RESEED, 0);  --exemplo DBCC CHECKIDENT ('categorias', RESEED, 0);

  select * from vendasItens
  select * from vendas
  select * from produtos

  SELECT id as id FROM vendas WHERE vendaID = 1
-----------------------------------------------------------------------------------------------------------


--- Tabelas criadas------
create table categorias
(
id int primary key identity (1,1), 
descricao varchar (30)
)

--usar no delphi para atualizar o check do banco de dados
if OBJECT_ID ('categorias') is null
begin
create table categorias 
(
id int primary key identity(1,1),
descricao varchar (30)
)
end



create table clientes 
(
id int primary key identity (1,1), 
nome varchar (60), 
endereco varchar (60), 
cidade varchar (50), 
bairro varchar (40), 
estado varchar (50), 
cep varchar (10), 
telefone varchar (14), 
email varchar (100), 
dataNascimento datetime
)

--usar no delphi para atualizar o check do banco de dados
if OBJECT_ID ('clientes') is null
begin
create table clientes 
(
id int primary key identity (1,1), 
nome varchar (60), 
endereco varchar (60), 
cidade varchar (50), 
bairro varchar (40), 
estado varchar (50), 
cep varchar (10), 
telefone varchar (14), 
email varchar (100), 
dataNascimento datetime
)
end


CREATE TABLE produtos
(
id int primary key identity (1,1), 
nome varchar (60), 
descricao varchar (200), 
valor varchar (100),
quantidade varchar (100),
categoriaID int 
)

--usar no delphi para atualizar o check do banco de dados
if OBJECT_ID ('produtos') is null
begin
create table produtos 
(
id int primary key identity (1,1), 
nome varchar (60), 
descricao varchar (200), 
valor varchar (100),
quantidade varchar (100),
categoriaID int 
)
end



CREATE TABLE vendas
(
id int primary key identity (1,1), 
clienteID int, 
dataVenda datetime default getdate(), 
totalVenda varchar (100) default 0,
)

--usar no delphi para atualizar o check do banco de dados
if OBJECT_ID ('vendas') is null
begin
create table vendas 
(
id int primary key identity (1,1), 
clenteID int, 
dataVenda datetime default getdate(), 
totalVenda varchar (100) default 0,
)
end


CREATE TABLE vendasItens
(
id int primary key identity (1,1), 
vendaID int,
produtoID varchar (100), 
nomeProduto varchar (100), 
valorUnitario varchar (100), 
quantidade varchar (100), 
totalProduto varchar (100)
)

--usar no delphi para atualizar o check do banco de dados
if OBJECT_ID ('vendasItens') is null
begin
create table vendasItens 
(
id int primary key identity (1,1), 
vendaID int,
produtoID varchar (100), 
nomeProduto varchar (100), 
valorUnitario varchar (100), 
quantidade varchar (100), 
totalProduto varchar (100)
)
end

---------------------------


-----Selects-------



select * from clientes

select * from categorias

select * from produtos
SELECT id, quantidade FROM produtos WHERE id = 2

select quantidade from 

SELECT id, quantidade as quantidade FROM produtos


select p.id,
	   p.nome,
	   p.descricao,
	   p.valor, 
	   p.quantidade,
	   p.categoriaID,
	   c.descricao
from produtos as p 
left join categorias as c on c.id = p.categoriaID
where p.id = 1

select id, descricao from categorias

select v.id,
	   v.clienteID,
	   c.nome,
	   v.dataVenda,
	   v.totalVenda
from vendas as v
inner join clientes as c on c.id = v.clienteID


select * from vendas
select * from vendasItens
select * from produtos

SELECT * FROM vendasItens WHERE vendaID =1

--drop table vendas

SELECT MAX(id) FROM vendas


--------------
--Drops ou apagar dados da tabela 
drop table vendasItens

--delete from vendas 

--delete from vendasItens where vendaID = 1; 

--delete from vendasItens where produtoID = 1

---- Inserts ------
insert into categorias (descricao) values ('Notebook'), ('Tablets'), ('Roteadores'), ('Periféricos')

insert into clientes (nome, telefone) values ('Victor Vinicius dos Santos Batista', '15 991642121'), ('Vinicius dos Santos Batista', '15 991642121'), ('Victoria Rafaella dos Santos Batista', '15 991642121')

insert into vendas (clienteID, dataVenda) values ('4', '2026-01-01 00:00:00.000')

insert into produtos
---------------


---- updates ------
update categorias set descricao = 'Periferico' where id = 4

update vendas set clienteID = 1, dataVenda = '2026-01-09 00:00:00.000', totalVenda = '2'

update produtos set quantidade = 10 where id = 2

select * from produtos

select * from vendasItens

select * from vendas



---------------


