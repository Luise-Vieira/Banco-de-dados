create database funcao
use funcao

create table Clientes
(
id_cliente int primary key auto_increment,
nome VARCHAR(150),
idade int,
data_cadastro datetime default current_timestamp
);

create table produtos
(
id_produto int primary key auto_increment,
nome_produto VARCHAR(150),
categoria VARCHAR(100),
preco DECIMAL(10,2)
);

create table vendas
(
id_venda int primary key auto_increment,
id_cliente int,
foreign key (id_cliente) references clientes(id_cliente),
id_produto int,
foreign key (id_produto) references produtos(id_produto),
data_venda datetime default current_timestamp,
quantidade int
);

insert into clientes(nome, idade) values
('João Silva', 25),
('Maria Santos', 32),
('Pedro Oliveira', 19),
('Ana Souza', 28),
('Carlos Pereira', 41),
('Juliana Costa', 23),
('Lucas Almeida', 35),
('Beatriz Rodrigues', 27),
('Rafael Martins', 30),
('Camila Ferreira', 22);

insert into produtos(nome_produto, categoria, preco) values
('Notebook Lenovo', 'Eletrônicos', 3500.00),
('Smartphone Samsung', 'Eletrônicos', 2200.00),
('Fone Bluetooth', 'Eletrônicos', 150.00),
('Camiseta Básica', 'Vestuário', 59.90),
('Calça Jeans', 'Vestuário', 129.90),
('Tênis Esportivo', 'Vestuário', 249.90),
('Livro de SQL', 'Livros', 89.90),
('Livro de Programação', 'Livros', 79.90),
('Mochila Escolar', 'Acessórios', 119.90),
('Garrafa Térmica', 'Utilidades', 69.90);

insert into vendas (id_venda, id_cliente, id_produto, quantidade) values
(1, 1, 1, 2),
(2, 2, 3, 1),
(3, 3, 5, 3),
(4, 4, 2, 1),
(5, 5, 7, 2),
(6, 6, 4, 1),
(7, 7, 9, 4),
(8, 8, 6, 2),
(9, 9, 10, 1),
(10, 10, 8, 3);

insert into clientes(nome, idade) values
('Gabriel Martins', 15),
('Larissa Souza', 17),
('Matheus Oliveira', 19),
('Amanda Costa', 25),
('Felipe Santos', 32),
('Juliana Almeida', 41),
('Ricardo Pereira', 48),
('Patricia Rodrigues', 55),
('Roberto Ferreira', 63),
('Maria Aparecida', 72);

insert into produtos(nome_produto, categoria, preco) values
('Tablet Samsung', 'Eletrônicos', 1299.90),
('Jaqueta Jeans', 'Vestuário', 189.90),
('Livro de Banco de Dados', 'Livros', 99.90),
('Mouse sem Fio', 'Eletrônicos', 89.90),
('Blusa Feminina', 'Vestuário', 79.90),
('Livro de Python', 'Livros', 119.90),
('Teclado Mecânico', 'Eletrônicos', 249.90),
('Calça Esportiva', 'Vestuário', 139.90),
('Livro de Java', 'Livros', 109.90),
('Smartwatch', 'Eletrônicos', 399.90);

insert into vendas (id_venda, id_cliente, id_produto, quantidade) values
(11, 11, 11, 1),
(12, 12, 12, 2),
(13, 13, 13, 1),
(14, 14, 14, 3),
(15, 15, 15, 2),
(16, 16, 16, 1),
(17, 17, 17, 2),
(18, 18, 18, 1),
(19, 19, 19, 3),
(20, 20, 20, 1);

-- 1. Idade dos clientes --
-- Crie uma consulta que retorne os seguintes dados da tabela clientes: nome, idade e uma coluna --
-- chamada faixa_etaria, que deve categorizar os clientes da seguinte forma: --

select nome, idade, case 
when idade<18 then 'Menor'
when idade between 18 and 59 then 'Adulto'
else 'Idoso'
end as faixa_etaria
from clientes;

-- 2. Data de cadastro e status do cliente--
-- Crie uma consulta que retorne nome, data_cadastro e uma coluna chamada status_cliente, que --
-- deve indicar se o cliente é “Novo” ou “Antigo”: 

select nome, data_cadastro,
case when datediff(curdate(),data_cadastro)<=180 then 'Novo'
else 'Antigo'
end as status_cliente
from clientes

select nome,data_cadastro,
if (datediff(curdate(), data_cadastro)<=180,'Novo','Antigo')
as status_cliente
from clientes

3. Valor total da venda com desconto
Crie uma consulta que mostre o id_venda, id_cliente, id_produto, quantidade, preco do produto
e uma coluna chamada valor_total_com_desconto, que deve calcular o valor total da venda
aplicando um desconto baseado na categoria do produto. Aplique o desconto da seguinte forma: 

select v.id_venda,v.id_cliente,v.id_produto,v.quantidade, p.preco, 
case
when p.categoria = 'Eletrônicos' then v.quantidade * p.preco *0.90
when p.categoria = 'Vestuário' then v.quantidade * p.preco * 0.85
when p.categoria = 'Livros' then v.quantidade * p.preco
else v.quantidade * p.preco * 0.95
end as valor_total_com_desconto
from vendas v inner join produtos p on v.id_produto = p.id_produto

4. Resumo das vendas por categoria Crie uma consulta para gerar um resumo das vendas por
categoria. A consulta deve mostrar a categoria do produto, o total_vendas (quantidade total de
itens vendidos para essa categoria), o valor_total_vendas (soma do valor total para todas as
vendas dessa categoria após o desconto) e uma coluna chamada classificacao_vendas, que deve
categorizar a venda conforme o valor total: 

select p.categoria, sum(v.quantidade) as total_vendas, 
 sum(case
when p.categoria = 'Eletrônicos' then v.quantidade * p.preco *0.90
when p.categoria = 'Vestuário' then v.quantidade * p.preco * 0.85
when p.categoria = 'Livros' then v.quantidade * p.preco
else v.quantidade * p.preco * 0.95
end ) as valor_total_vendas,
case 
when 
sum(case
when p.categoria = 'Eletrônicos' then v.quantidade * p.preco *0.90
when p.categoria = 'Vestuário' then v.quantidade * p.preco * 0.85
when p.categoria = 'Livros' then v.quantidade * p.preco
else v.quantidade * p.preco * 0.95
end)  >10000 then 'Alta'
when sum(case
when p.categoria = 'Eletrônicos' then v.quantidade * p.preco *0.90
when p.categoria = 'Vestuário' then v.quantidade * p.preco * 0.85
when p.categoria = 'Livros' then v.quantidade * p.preco
else v.quantidade * p.preco * 0.95
end )  between 5000 and 10000 then 'Media'
else 'Baixa'
end as classificacao_vendas
from vendas v inner join produtos p on p.id_produto=v.id_produto
group by p.categoria

5. Clientes frequentes
Crie uma consulta que identifique os clientes mais frequentes (aqueles que fizeram mais de 5
compras) e os categorize como “Frequente” ou “Infrequente” na coluna frequência: 

select c.nome, count(v.id_venda),
case 
when count(v.id_venda) > 5 then 'Frequentes'
else 'Infrequente'
end as Frequencia
from clientes c join vendas v on c.id_cliente=v.id_cliente
group by c.nome

select * from vendas

insert into vendas (id_venda, id_cliente, id_produto, quantidade) values
(21, 1, 2, 1),
(22, 1, 3, 2),
(23, 1, 4, 1),
(24, 1, 5, 3),
(25, 1, 6, 1);

6. Calcular total compras
Crie uma função chamada calcular_total_compras que receba o id_cliente e retorne o valor total
gasto por esse cliente em todas as compras realizadas. 

DELIMITER //
create function calcular_total_compras (p_id_cliente int)
returns decimal(10,2)
READS SQL DATA
begin 
declare valor_gasto_total decimal (10,2);
select  sum(v.quantidade * p.preco) into valor_gasto_total
from vendas v join produtos p on p.id_produto=v.id_produto 
where p_id_cliente=v.id_cliente;
return valor_gasto_total;
end //
DELIMITER;

select calcular_total_compras(1);
select calcular_total_compras(6);

select nome, calcular_total_compras(id_cliente) AS total_gasto from clientes;

7. Calcular a idade média dos clientes por categoria de produto
Crie uma função chamada idade_media_por_categoria que receba uma categoria de produto e
retorne a idade média dos clientes que compraram produtos dessa categoria. 

DELIMITER //
create function idade_media_por_categoria (c_categoria varchar(100))
returns decimal(10,2)
READS SQL DATA
begin
declare media_idade decimal(10,2);
select avg(c.idade) into media_idade
from clientes c join vendas v on v.id_cliente=c.id_cliente 
join produtos p on p.id_produto=v.id_produto
where p.categoria = c_categoria ;
return media_idade;
end //
DELIMITER;

select p.categoria, idade_media_por_categoria(p.categoria) as idade_media
from produtos p group by p.categoria;

8. Calcular quantidade de produtos vendidos por cliente
Crie uma função chamada calcular_quantidade_vendida_cliente que receba o id_cliente e
retorne o total de itens que esse cliente comprou. 

DELIMITER //
create function calcular_quantidade_vendida_cliente (c_id_cliente int)
returns int
READS SQL DATA
begin
declare quant_cliente int;
select sum(v.quantidade) into quant_cliente
from vendas v where v.id_cliente=c_id_cliente;
return quant_cliente;
end //
DELIMITER //

select nome, id_cliente, calcular_quantidade_vendida_cliente(id_cliente) as quantidade_vendida from clientes;

9. Calcular o tempo de cadastro do cliente em anos
Crie uma função chamada tempo_cadastro_cliente que receba o id_cliente e retorne o número
de anos que o cliente está cadastrado na plataforma. 

DELIMITER //
create function tempo_cadastro_cliente (c_id_cliente int)
returns int
READS SQL DATA
begin
declare tempo_de_cadastro int;
select timestampdiff(year,data_cadastro, current_date)
into tempo_de_cadastro from clientes where id_cliente = c_id_cliente;
return tempo_de_cadastro;
end //
delimiter   

select nome, id_cliente, data_cadastro, tempo_cadastro_cliente(id_cliente) as tempo_cadastro_anos
from clientes;

10. Verificar cliente VIP
Crie uma função chamada verificar_cliente_vip que receba o id_cliente e retorne uma
mensagem indicando se o cliente é VIP ou não.
Critérios para ser considerado VIP:
a) O cliente deve ter gasto mais de 5000 em compras.
b) Deve ter realizado pelo menos 5 compras.
A função deve retornar:
a) "Cliente VIP" caso atenda aos critérios.
b) "Cliente regular" caso contrário.
JOIN entre vendas e produtos para calcular o gasto total do cliente.
Estrutura IF para retornar o status com base nos critérios. 

delimiter //
create function verificar_cliente_vip(c_id_cliente int)
returns varchar(20)
READS SQL DATA
begin
declare quantidade_total_compras int;
declare gastos_cliente decimal(10,2);
set gastos_cliente = calcular_total_compras(c_id_cliente);
select count(v.id_venda) into quantidade_total_compras
from vendas v where v.id_cliente = c_id_cliente;
if gastos_cliente >5000 and quantidade_total_compras >=5 then 
return 'Cliente VIP';
else
return 'Cliente regular';
end if;
end //
delimiter  

select nome, id_cliente, calcular_total_compras(id_cliente) as total_gasto, verificar_cliente_vip(id_cliente) as status_cliente
from clientes;


