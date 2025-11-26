CREATE DATABASE db_generation_game_online;
USE db_generation_game_online;

CREATE TABLE tb_classes (
    id_classe INT AUTO_INCREMENT PRIMARY KEY,
    nome_classe VARCHAR(50) NOT NULL,
    tipo_ataque VARCHAR(50) NOT NULL
);

CREATE TABLE tb_personagens (
    id_personagem INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(80) NOT NULL,
    poder_ataque INT NOT NULL,
    poder_defesa INT NOT NULL,
    nivel INT NOT NULL,
    fk_classe INT,
    FOREIGN KEY (fk_classe) REFERENCES tb_classes(id_classe)
);

INSERT INTO tb_classes (nome_classe, tipo_ataque) VALUES
('Herói', 'Ataque Físico'),
('Vilão', 'Ataque Estratégico'),
('Cômico', 'Ataque Divertido'),
('Animal', 'Ataque Especial'),
('Sobrenatural', 'Ataque Místico');


INSERT INTO tb_personagens (nome, poder_ataque, poder_defesa, nivel, fk_classe) VALUES
('Pernalonga', 1900, 1400, 30, 3),         
('Patolino', 2100, 1600, 32, 3),           
('Lola Bunny', 2300, 1700, 35, 4),         
('Papa-Léguas', 2000, 1600, 28, 4),        
('Coyote', 2400, 1800, 36, 2),             
('Frajola', 1700, 1500, 27, 4),            
('Superman', 3500, 3000, 50, 1),           
('Taz', 2600, 2000, 38, 4);                


SELECT * FROM tb_personagens WHERE poder_ataque > 2000;

SELECT * FROM tb_personagens WHERE poder_defesa BETWEEN 1000 AND 2000;

SELECT * FROM tb_personagens WHERE nome LIKE '%C%';

SELECT  p.id_personagem,
    p.nome,
    p.nivel,
    p.poder_ataque,
    p.poder_defesa,
    c.nome_classe,
    c.tipo_ataque
FROM tb_personagens AS p
INNER JOIN tb_classes AS c
ON p.fk_classe = c.id_classe;

SELECT 
    p.id_personagem,
    p.nome,
    p.nivel,
    p.poder_ataque,
    p.poder_defesa,
    c.nome_classe
FROM tb_personagens AS p
INNER JOIN tb_classes AS c
ON p.fk_classe = c.id_classe
WHERE c.nome_classe = 'Animal';

