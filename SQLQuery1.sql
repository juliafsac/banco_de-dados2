create database estoque;

use estoque;

create table fornecedores (
id_fornecedor int primary key,
razao_social varchar (100) not null,
cnpj char (18) unique,
email varchar (100) unique,
telefone varchar (9)
);

create table categorias(
id_categoria int primary key identity (1,1),
nome_categoria varchar (50) unique,
);

create table produtos (
id_produto int identity (1,1) primary key,
nome_produto varchar (100),
codigo_barras varchar (30) unique,
preco decimal (10,2) ,
quantidade_estoque int,
id_categoria int ,
id_fornecedor int ,
foreign key(id_categoria) references categorias (id_categoria),
foreign key(id_fornecedor) references fornecedores (id_fornecedor),
);

select *from fornecedores;
select *from categorias;
select *from produtos;