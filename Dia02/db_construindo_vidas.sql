CREATE DATABASE db_construindo_vidas;
USE db_construindo_vidas;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50),
    setor VARCHAR(50)
);

CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    preco DECIMAL(10,2),
    quantidade INT,
    fornecedor VARCHAR(50),
    categoria_id BIGINT,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (nome, setor) VALUES
('Hidráulica', 'Tubos e conexões'),
('Elétrica', 'Fios e iluminação'),
('Ferramentas', 'Uso profissional'),
('Tintas', 'Acabamento'),
('Estrutura', 'Construção pesada');

INSERT INTO tb_produtos (nome, preco, quantidade, fornecedor, categoria_id) VALUES
-- Hidráulica
('Tubo PVC 100mm', 79.90, 120, 'Tigre', 1),
('Registro Hidráulico', 129.90, 80, 'Deca', 1),
('Conexão Curva 90°', 19.90, 200, 'Tigre', 1),

-- Elétrica
('Fio Elétrico 4mm', 140.00, 200, 'Sil', 2),
('Interruptor Simples', 25.00, 300, 'Lorenzetti', 2),
('Lâmpada LED 10W', 18.50, 400, 'Philips', 2),

-- Ferramentas
('Martelo Profissional', 85.00, 60, 'Tramontina', 3),
('Furadeira Impacto', 299.00, 40, 'Bosch', 3),
('Chave de Fenda Grande', 15.90, 150, 'Vonder', 3),

-- Tintas
('Tinta Acrílica 18L', 230.00, 50, 'Suvinil', 4),
('Rolo para Pintura', 22.00, 100, 'Atlas', 4),
('Massa Corrida 25kg', 59.90, 70, 'Coral', 4),

-- Estrutura
('Cimento CP-II 50kg', 39.90, 200, 'Votorantim', 5),
('Areia Média 1m³', 120.00, 30, 'Construsand', 5),
('Brita 1m³', 110.00, 25, 'Construsand', 5);

SELECT * FROM tb_produtos WHERE preco > 100.00;

SELECT * FROM tb_produtos WHERE preco BETWEEN 70.00 AND 150.00;

SELECT * FROM tb_produtos WHERE nome LIKE '%c%' OR nome LIKE '%C%';

SELECT p.id, p.nome, p.preco, c.nome AS categoria 
FROM tb_produtos p 
INNER JOIN tb_categorias c 
ON p.categoria_id = c.id;

SELECT p.id, p.nome, p.preco, c.nome AS categoria 
FROM tb_produtos p 
INNER JOIN tb_categorias c 
ON p.categoria_id = c.id
WHERE c.nome = 'Hidráulica';
