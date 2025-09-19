create schema db_farmacia_bem_estar;
use db_farmacia_bem_estar;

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
VALUES ('Medicamentos', 'Produtos para fins terapêuticos e curativos, incluindo medicamentos de venda livre e controlada.');

INSERT INTO tb_categorias (secao, descricao)
VALUES ('Beleza e Higiene', 'Itens de cuidados pessoais, cosméticos, maquiagem e produtos para o cabelo.');

INSERT INTO tb_categorias (secao, descricao)
VALUES ('Vitaminas e Suplementos', 'Suplementos alimentares, vitaminas, minerais e outros produtos para nutrição e bem-estar.');

INSERT INTO tb_categorias (secao, descricao)
VALUES ('Primeiros Socorros', 'Produtos e equipamentos para atendimento de emergências, como curativos, antissépticos e bandagens.');

INSERT INTO tb_categorias (secao, descricao)
VALUES ('Infantil', 'Produtos para bebês e crianças, como fraldas, fórmulas, cuidados com a pele e outros itens relacionados.');

/*
Inserções de produtos
*/
INSERT INTO tb_produtos(nome, preco, quantidade, categoriaid)
VALUES ('Paracetamol 500mg', 12.50, 150, 1);

INSERT INTO tb_produtos(nome, preco, quantidade, categoriaid)
VALUES ('Ibuprofeno 400mg', 18.90, 80, 1);

INSERT INTO tb_produtos(nome, preco, quantidade, categoriaid)
VALUES ('Creme Hidratante Facial', 45.00, 50, 2);

INSERT INTO tb_produtos(nome, preco, quantidade, categoriaid)
VALUES ('Shampoo para Cabelos Oleosos', 25.75, 120, 2);

INSERT INTO tb_produtos(nome, preco, quantidade, categoriaid)
VALUES ('Vitamina C ', 29.90, 75, 3);

INSERT INTO tb_produtos(nome, preco, quantidade, categoriaid)
VALUES ('Caixa de Curativos com 50', 8.50, 200, 4);

INSERT INTO tb_produtos(nome, preco, quantidade, categoriaid)
VALUES ('Fralda Descartável (pacote G)', 55.00, 90, 5);

INSERT INTO tb_produtos(nome, preco, quantidade, categoriaid)
VALUES ('Pomada para Assadura', 22.00, 65, 5);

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
where secao = 'Beleza e Higiene';

