CREATE DATABASE db_curso_da_minha_vida;
USE db_curso_da_minha_vida;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT,
    nome_categoria VARCHAR(100) NOT NULL,
    descricao VARCHAR(255) NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE tb_cursos (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    descricao VARCHAR(255),
    carga_horaria INT NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    categoria_id BIGINT NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (nome_categoria, descricao) VALUES
("Programação", "Cursos relacionados a desenvolvimento de software"),
("Design", "Cursos focados em UX, UI e design gráfico"),
("Marketing Digital", "Estratégias de marketing e vendas online"),
("Negócios e Coach", "Cursos sobre empreendedorismo, liderança e coaching"),
("Tecnologia Avançada", "Cursos com foco em inovação e tecnologia emergente");

INSERT INTO tb_cursos (nome, descricao, carga_horaria, preco, categoria_id) VALUES
("Python para Iniciantes", "Aprenda lógica de programação com Python", 40, 650.00, 1),
("JavaScript Completo", "Front-end e back-end com JavaScript", 50, 780.00, 1),
("Web Design com Figma", "Curso de criação de interfaces com Figma", 30, 450.00, 2),
("UX/UI Design Profissional", "Experiência e interface do usuário", 60, 1200.00, 2),
("Marketing nas Redes Sociais", "Criação de campanhas e anúncios digitais", 35, 550.00, 3),
("Negócios e Coach de Vida", "Desenvolvimento pessoal, liderança e coaching", 45, 900.00, 4),
("Machine Learning Avançado", "Algoritmos de ML e IA", 80, 1500.00, 5),
("Inovação e Estratégia Tecnológica", "Estratégias de futuro e tecnologia", 50, 1100.00, 5);

SELECT * FROM tb_cursos WHERE preco > 500;

SELECT * FROM tb_cursos WHERE preco BETWEEN 600 AND 1000;

SELECT * FROM tb_cursos WHERE nome LIKE "%j%" OR nome LIKE "%J%";

SELECT c.nome, c.preco, ct.nome_categoria
FROM tb_cursos c
INNER JOIN tb_categorias ct ON c.categoria_id = ct.id;

SELECT c.nome, c.preco, ct.nome_categoria
FROM tb_cursos c
INNER JOIN tb_categorias ct ON c.categoria_id = ct.id
WHERE ct.nome_categoria = "Programação";
