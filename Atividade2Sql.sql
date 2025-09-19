create schema db_cidade_das_carnes;
use db_cidade_das_carnes;

/*
Criação de tabelas
*/
create table tb_categorias(
id int auto_increment primary key,
secao varchar(255),
descricao varchar(255)
);

create table tb_produtos(
id int auto_increment primary key,
nome varchar(255) not null,
preco decimal(10,2) not null,
quantidade int not null,
categoriaid int not null,
foreign key (categoriaid) references tb_categorias(id)
);
/*
Inserções de Categorias
*/
INSERT INTO tb_categorias (secao, descricao)
VALUES ('Bovinos', 'Cortes de carne bovina, como picanha, alcatra e costela.');

INSERT INTO tb_categorias (secao, descricao)
VALUES ('Suínos', 'Cortes de carne suína, como costelinha e bisteca.');

INSERT INTO tb_categorias (secao, descricao)
VALUES ('Aves', 'Carnes de frango, pato e outras aves.');

INSERT INTO tb_categorias (secao, descricao)
VALUES ('Embutidos', 'Produtos processados como linguiças, salsichas e salames.');

INSERT INTO tb_categorias (secao, descricao)
VALUES ('Defumados', 'Carnes defumadas para realçar o sabor, como bacon.');

/*
Inserções de produtos
*/
INSERT INTO tb_produtos(nome, preco, quantidade, categoriaid)
VALUES ('Picanha', 75.50, 50, 1);

INSERT INTO tb_produtos(nome, preco, quantidade, categoriaid)
VALUES ('Alcatra', 60.00, 40, 1);

INSERT INTO tb_produtos(nome, preco, quantidade, categoriaid)
VALUES ('Costela Suína', 45.90, 35, 2);

INSERT INTO tb_produtos(nome, preco, quantidade, categoriaid)
VALUES ('Bisteca de Porco', 38.00, 30, 2);

INSERT INTO tb_produtos(nome, preco, quantidade, categoriaid)
VALUES ('Peito de Frango', 25.00, 80, 3);

INSERT INTO tb_produtos(nome, preco, quantidade, categoriaid)
VALUES ('Coxa e Sobrecoxa', 22.50, 60, 3);

INSERT INTO tb_produtos(nome, preco, quantidade, categoriaid)
VALUES ('Linguiça de Frango', 28.90, 70, 4);

INSERT INTO tb_produtos(nome, preco, quantidade, categoriaid)
VALUES ('Bacon Fatiado', 35.00, 25, 5);

/*
SELECT que retorne todes os produtos cujo valor seja maior do que R$ 50,00.
*/
select * from tb_produtos 
where preco >= 50;

/*
SELECT que retorne todes os produtos cujo valor esteja no intervalo R$ 5,00 e R$ 60,00.
*/
select * from tb_produtos 
where preco between 5 and 60;

/*
SELECT utilizando o operador LIKE, buscando todes os produtos que possuam a letra C no atributo nome.
*/

select * from tb_produtos 
where nome like 'C%';

/*
 SELECT utilizando a cláusula INNER JOIN, unindo os dados da tabela tb_produtos com os dados da tabela tb_categorias.

*/
select * from tb_produtos 
inner join tb_categorias
   on tb_produtos.categoriaid = tb_categorias.id;

/*
 SELECT utilizando a cláusula INNER JOIN, unindo os dados da tabela tb_produtos com os dados da tabela tb_categorias, 
 onde traga apenas os produtos que pertençam a uma categoria específica 
 (Exemplo: Todes os produtos que pertencem a categoria cosméticos).
*/

select * from tb_produtos 
inner join tb_categorias
	on tb_produtos.categoriaid = tb_categorias.id
where secao = 'Aves';

