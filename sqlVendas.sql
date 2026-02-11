create database VendasOficial

use VendasOficial

select * from vendas

select * from vendasItens

select * from clientes

--- reiniciar a contagem da tabela necessário deletar os dados da tabela primeiro
--1° 
  delete vendasItens
--2° reiniciar contagem
  DBCC CHECKIDENT ('vendasItens', RESEED, 0);  --exemplo DBCC CHECKIDENT ('categorias', RESEED, 0);

  select * from vendasItens
  select * from vendas
  select * from produtos


  SELECT 
				

  SELECT
   vendas.id,
   vendas.clienteID,
   clientes.nome,
   vendas.dataVenda,
   vendas.totalVenda
FROM vendas
  INNER JOIN clientes ON clientes.id = vendas.clienteID
where vendas.id = '1'
ORDER BY vendas.DataVenda, vendas.clienteID


SELECT
  vendasItens.vendaID,
  vendasItens.produtoId,
  produtos.nome,
  vendasItens.quantidade,
  vendasItens.valorUnitario,
  vendasItens.totalProduto
FROM vendasItens
  INNER JOIN produtos on produtos.id = vendasItens.produtoID
WHERE vendasItens.vendaID = '1'
ORDER BY vendasItens.produtoID


SELECT 
    v.id AS vendaID,
    v.dataVenda,
    v.totalVenda,
    c.nome AS clienteNome,
    vi.produtoID,
    p.nome AS produtoNome,
    vi.quantidade,
    vi.valorUnitario,
    vi.totalProduto
FROM vendas v
INNER JOIN clientes c ON c.id = v.clienteID
INNER JOIN vendasItens vi ON vi.vendaID = v.id
INNER JOIN produtos p ON p.id = vi.produtoID
WHERE v.id = '1'
ORDER BY vi.produtoID;

 SELECT
  v.id AS vendaID,
  v.dataVenda,
  v.totalVenda,
  c.nome AS clienteNome,
  vi.produtoID,
  p.nome AS produtoNome,
  vi.quantidade,
  vi.valorUnitario,
  vi.totalProduto
  FROM vendas v
  INNER JOIN clientes c ON c.id = v.clienteID
  INNER JOIN vendasItens vi ON vi.vendaID = v.id
  INNER JOIN produtos p ON p.id = vi.produtoID
  WHERE v.id = 1
  ORDER BY v.dataVenda, v.clienteID ,vi.produtoID

 select * from vendas

 select id from vendas order by id desc


select * from produtos
 SELECT
  v.id AS vendaID,
  v.dataVenda,
  v.totalVenda,
  c.nome AS clienteNome,
  vi.produtoID,
  p.nome AS produtoNome,
  vi.quantidade,
  vi.valorUnitario,
  vi.totalProduto
  FROM vendas v
  INNER JOIN clientes c ON c.id = v.clienteID
  INNER JOIN vendasItens vi ON vi.vendaID = v.id
  INNER JOIN produtos p ON p.id = vi.produtoID
  WHERE v.id = 1
  ORDER BY v.dataVenda, v.clienteID ,vi.produtoID








  SELECT id as id FROM vendas WHERE vendaID = 1

  SELECT 
	pd.id, 
	pd.nome,
	pd.descricao, 
	pd.valor, 
	pd.quantidade, 
	cat.descricao as DescricaoCategoria, 
	cat.id
  FROM produtos as pd 
  left join categorias as cat on cat.id = pd.categoriaID
  order by pd.categoriaID, pd.id

  select
  vendas.id,
  vendas.clienteID,
  clientes.nome, 
  vendas.dataVenda, 
  vendas.totalVenda
  from vendas
  inner join clientes on clientes.id = vendas.clienteID
  where vendas.dataVenda between : DataInicio and DataFim
  order by vendas.dataVenda, vendas.clienteID

   select
  vendas.id,
  vendas.clienteID,
  clientes.nome, 
  vendas.dataVenda, 
  vendas.totalVenda
  from vendas
  inner join clientes on clientes.id = vendas.clienteID


  where vendas.dataVenda order by vendas.dataVenda, vendas.clienteID


  select 
	vendas.id, 
	vendas.clienteID, 
	clientes.nome, 
	vendas.dataVenda, 
	vendas.totalVenda
  from vendas
  inner join clientes on clientes.id = vendas.clienteID
  where vendas.id =:vendaID; 


  select * from vendas
  
  alter table vendas
  add log varchar (100)

  alter table vendas
 drop column log

 select
 from vendasItens
 inner join produtos on produtos.id = vendasItens.produtoID
 where vendasItens.vendaID :=vendaID
 order by vendasItens.produtoID


 select 
 from vendasItens
 inner join produtos on produtos.id = vendasItens.produtoID
 where vendasItens.id :=vendaID
 order by vendasItens.produtoID


  select
  vendas.id,
  vendas.clienteID,
  clientes.nome, 
  vendas.dataVenda, 
  vendas.totalVenda
  from vendas
  inner join clientes on clientes.id = vendas.clienteID
  where vendas.dataVenda between '27-01-2026' and '27-01-2026'
  order by vendas.dataVenda, vendas.clienteID
  


  select * from vendas
  select * from clientes


    select
  vendas.id,
  vendas.clienteID,
  clientes.nome, 
  vendas.dataVenda, 
  vendas.totalVenda
  from vendas
  inner join clientes on clientes.id = vendas.clienteID
  order by vendas.dataVenda, vendas.clienteID 

  select * from usuarios
  SELECT * FROM usuarios




-----------------------------------------------------------------------------------------------------------

--- Tabelas criadas------

IF OBJECT_ID ('usuarios') IS NULL
BEGIN
create table usuarios 
(
id int primary key identity (1,1), 
nome varchar (100), 
senha varchar (100),
status varchar (10) -- 0 ativo, 1 inativo
)
END; 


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
valor decimal (10,2),
quantidade int,
categoriaID int 
)

--usar no delphi para atualizar o check do banco de dados
if OBJECT_ID ('produtos') is null
begin
CREATE TABLE produtos
(
id int primary key identity (1,1), 
nome varchar (60), 
descricao varchar (200), 
valor real,
quantidade int,
categoriaID int 
)
end


drop table vendas
CREATE TABLE vendas
(
id int primary key identity (1,1), 
clienteID int, 
dataVenda datetime default getdate(), 
totalVenda decimal (10,2) default 0,
)

--usar no delphi para atualizar o check do banco de dados
if OBJECT_ID ('vendas') is null
begin
create table vendas 
(
id int primary key identity (1,1), 
clenteID int, 
dataVenda datetime default getdate(), 
totalVenda decimal (10,2) default 0,
)
end



CREATE TABLE vendasItens
(
id int primary key identity (1,1), 
vendaID int,
produtoID varchar (100), 
nomeProduto varchar (100), 
valorUnitario decimal (10,2) default (0), 
quantidade int default (0), 
totalProduto decimal (10,2)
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
valorUnitario int default (0), 
quantidade int default (0), 
totalProduto real
)
end

---------------------------


-----Selects-------

select * from usuarios where nome = 'vi' and senha = '123' 

select
	p.id, 
	p.nome,
	p.descricao,
	p.valor, 
	p.quantidade, 
	p.categoriaID
from produtos as p
left join categorias as cat on cat.id = p.categoriaID
order by p.categoriaID, p.id


SELECT * FROM clientes ORDER BY nome


SELECT * FROM produtos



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

select * from categorias
select * from produtos


select
	p.id, 
	p.nome,
	p.descricao,
	p.valor, 
	p.quantidade, 
	p.categoriaID,
	cat.descricao
from produtos as p
left join categorias as cat on cat.id = p.categoriaID
order by p.categoriaID, p.id


SELECT MAX(id) FROM vendas

select * from categorias


--------------
--Drops ou apagar dados da tabela 
--drop table vendasItens

--drop table vendas

--delete from vendas 

--delete from vendasItens where vendaID = 1; 

--delete from vendasItens where produtoID = 1

---- Inserts ------
insert into categorias (descricao) values ('Notebook'), ('Tablets'), ('Roteadores'), ('Periféricos')

insert into clientes (nome, telefone) values ('Victor Vinicius dos Santos Batista', '15 991642121'), ('Vinicius dos Santos Batista', '15 991642121'), ('Victoria Rafaella dos Santos Batista', '15 991642121')

insert into vendas (clienteID, dataVenda) values ('4', '2026-01-01 00:00:00.000')

insert into produtos

insert into usuarios (nome, senha, status) values ('vi', '123', 'ativo')

select * from usuarios
---------------

--- Alterar tabela -- 

alter table usuarios 
add inativo bit

----


---- updates ------
update categorias set descricao = 'Periferico' where id = 4

update vendas set clienteID = 1, dataVenda = '2026-01-09 00:00:00.000', totalVenda = '2'

update produtos set quantidade = 10 where id = 2


update clientes set endereco = 'Rua azomar batista de carvalho 47', cidade = 'Sorocaba', estado = 'SP - São Paulo', cep = '18075778'




---------------


