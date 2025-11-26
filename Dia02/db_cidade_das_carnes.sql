CREATE DATABASE db_cidade_das_carnes;
USE db_cidade_das_carnes;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50),
    tipo VARCHAR(50)
);

CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    preco DECIMAL(10,2),
    quantidade_kg DECIMAL(10,2),
    fornecedor VARCHAR(50),
    categoria_id BIGINT,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (nome, tipo) VALUES
('Carnes Bovinas', 'Carne'),
('Carnes Suínas', 'Carne'),
('Aves', 'Carne'),
('Frutas', 'Hortifruti'),
('Hortaliças', 'Hortifruti');

INSERT INTO tb_produtos (nome, preco, quantidade_kg, fornecedor, categoria_id) VALUES
('Picanha', 129.90, 20.00, 'Friboi', 1),
('Fígado Bovino', 39.90, 25.00, 'JBS', 1),
('Costela Suína', 59.90, 30.00, 'Aurora', 2),
('Linguiça Toscana', 48.00, 50.00, 'Sadia', 2),
('Frango Inteiro', 18.90, 40.00, 'Seara', 3),
('Filé de Frango', 32.90, 35.00, 'Seara', 3),
('Maçã Gala', 9.50, 60.00, 'Fazenda Verde', 4),
('Pêssego', 12.90, 50.00, 'Fazenda Doce Vida', 4),
('Alface Crespa', 5.00, 70.00, 'Fazenda Orgânica', 5),
('Rúcula', 6.50, 65.00, 'Fazenda Orgânica', 5);

SELECT * FROM tb_produtos WHERE preco > 50.00;

SELECT * FROM tb_produtos WHERE preco BETWEEN 50.00 AND 150.00;

SELECT * FROM tb_produtos WHERE nome LIKE '%c%' OR nome LIKE '%C%';

SELECT p.id, p.nome, p.preco, c.nome AS categoria 
FROM tb_produtos p 
INNER JOIN tb_categorias c 
ON p.categoria_id = c.id;

SELECT p.id, p.nome, p.preco, c.nome AS categoria 
FROM tb_produtos p 
INNER JOIN tb_categorias c 
ON p.categoria_id = c.id
WHERE c.nome = 'Frutas';
