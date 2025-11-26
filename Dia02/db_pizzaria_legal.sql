CREATE DATABASE db_pizzaria_legal;
USE db_pizzaria_legal;

CREATE TABLE tb_categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome_categoria VARCHAR(50) NOT NULL,
    descricao VARCHAR(100) NOT NULL
);

CREATE TABLE tb_pizzas (
    id_pizza INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(80) NOT NULL,
    preco DECIMAL(6,2) NOT NULL,
    tamanho VARCHAR(20) NOT NULL,
    borda_recheada BOOLEAN NOT NULL,
    fk_categoria INT,
    FOREIGN KEY (fk_categoria) REFERENCES tb_categorias(id_categoria)
);


INSERT INTO tb_categorias (nome_categoria, descricao) VALUES
('Tradicional', 'Sabores clássicos e populares'),
('Especial', 'Combinações diferenciadas e gourmet'),
('Doce', 'Sobremesas de Pizzas'),
('Vegana', 'Sem ingredientes de origem animal'),
('Premium', 'Ingredientes nobres e exclusivos');


INSERT INTO tb_pizzas (nome, preco, tamanho, borda_recheada, fk_categoria) VALUES
('Marguerita', 48.90, 'Grande', TRUE, 1),                 
('Quatro Queijos', 52.90, 'Grande', TRUE, 1),             
('Frango com Catupiry', 55.00, 'Grande', TRUE, 2),        
('Pepperoni', 59.90, 'Grande', FALSE, 2),                 
('Chocolate com Morango', 62.00, 'Média', TRUE, 3),       
('Doce de Leite com Coco', 58.00, 'Média', FALSE, 3),     
('Vegana de Legumes Assados', 65.90, 'Grande', FALSE, 4), 
('Camarão com Catupiry Premium', 92.00, 'Grande', TRUE, 5); 


SELECT * FROM tb_pizzas WHERE preco > 45.00;


SELECT * FROM tb_pizzas WHERE preco BETWEEN 50.00 AND 100.00;

SELECT * FROM tb_pizzas WHERE nome LIKE '%M%';


SELECT 
    p.id_pizza,
    p.nome AS nome_pizza,
    p.preco,
    p.tamanho,
    p.borda_recheada,
    c.nome_categoria,
    c.descricao
FROM tb_pizzas AS p
INNER JOIN tb_categorias AS c
ON p.fk_categoria = c.id_categoria;


SELECT 
    p.id_pizza,
    p.nome AS nome_pizza,
    p.preco,
    c.nome_categoria
FROM tb_pizzas AS p
INNER JOIN tb_categorias AS c
ON p.fk_categoria = c.id_categoria
WHERE c.nome_categoria = 'Doce';
