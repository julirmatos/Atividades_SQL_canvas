CREATE DATABASE db_farmacia_bem_estar;
USE db_farmacia_bem_estar;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50),
    descricao VARCHAR(255)
);

CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    preco DECIMAL(10,2),
    quantidade INT,
    marca VARCHAR(50),
    categoria_id BIGINT,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (nome, descricao) VALUES 
('Medicamentos', 'Remédios com e sem prescrição'),
('Cosméticos', 'Produtos de beleza e cuidados pessoais'),
('Higiene', 'Produtos de higiene pessoal'),
('Vitaminas e Suplementos', 'Suplementos alimentares e vitaminas'),
('Infantil', 'Produtos para cuidados infantis');

INSERT INTO tb_produtos (nome, preco, quantidade, marca, categoria_id) VALUES
('Dipirona 500mg', 15.00, 50, 'Neo Química', 1),
('Dorflex 36 comprimidos', 28.90, 40, 'Sanofi', 1),
('Naldecon Dia', 39.50, 35, 'Johnson & Johnson', 1),
('Talco Antisséptico', 22.90, 30, 'Granado', 3),
('Centrum Mulher', 89.90, 20, 'Pfizer', 4),
('Protetor Solar FPS 50', 79.90, 20, 'La Roche', 2),
('Fralda Infantil M', 45.90, 60, 'Pampers', 5),
('Lenços Umedecidos', 18.90, 70, 'Huggies', 5);

SELECT * FROM tb_produtos WHERE preco > 50.00;

SELECT * FROM tb_produtos WHERE preco BETWEEN 5.00 AND 60.00;

SELECT * FROM tb_produtos WHERE nome LIKE '%c%' OR nome LIKE '%C%';

SELECT p.id, p.nome, p.preco, c.nome AS categoria 
FROM tb_produtos p 
INNER JOIN tb_categorias c 
ON p.categoria_id = c.id;

SELECT p.id, p.nome, p.preco, c.nome AS categoria 
FROM tb_produtos p 
INNER JOIN tb_categorias c 
ON p.categoria_id = c.id
WHERE c.nome = 'Infantil';
