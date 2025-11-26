CREATE DATABASE e_commerce;
USE e_commerce;
CREATE TABLE produtos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    estoque INT NOT NULL,
    data_cadastro DATE NOT NULL
);

INSERT INTO produtos (nome, categoria, preco, estoque, data_cadastro) VALUES
('Notebook Dell Inspiron', 'Informática', 3500.00, 12, '2024-09-15'),
('Mouse Wireless Logitech', 'Acessórios', 120.00, 50, '2024-09-20'),
('Smartphone Samsung Galaxy S22', 'Telefonia', 4200.00, 8, '2024-10-05'),
('Cadeira Gamer Redragon', 'Móveis', 890.00, 20, '2024-10-10'),
('Carregador USB-C Turbo', 'Acessórios', 85.00, 100, '2024-09-28'),
('Monitor LG UltraWide', 'Informática', 1450.00, 15, '2024-10-01'),
('Teclado Mecânico RGB', 'Periféricos', 380.00, 30, '2024-10-08'),
('Headset HyperX Cloud II', 'Periféricos', 620.00, 25, '2024-09-22');

SELECT * FROM produtos WHERE preco > 500;
SELECT * FROM produtos WHERE preco < 500;
UPDATE produtos SET preco = 680.00, estoque = 18 WHERE id = 8;



