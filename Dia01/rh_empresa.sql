CREATE DATABASE rh_empresa;
USE rh_empresa;
CREATE TABLE colaboradores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cargo VARCHAR(50) NOT NULL,
    data_admissao DATE NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    departamento VARCHAR(50) NOT NULL
);
INSERT INTO colaboradores (nome, cargo, data_admissao, salario, departamento)
VALUES
('Ana Souza', 'Analista de RH', '2022-03-15', 3500.00, 'Recursos Humanos'),
('Carlos Pereira', 'Assistente Administrativo', '2023-01-10', 1800.00, 'Administrativo'),
('Juliana Matos', 'Coordenadora de Projetos', '2021-08-01', 5200.00, 'Gestão'),
('Marcos Silva', 'Estagiário TI', '2024-02-20', 1200.00, 'Tecnologia'),
('Fernanda Lima', 'Desenvolvedora Pleno', '2020-11-30', 4500.00, 'Tecnologia');

SELECT * FROM colaboradores;

SELECT * FROM colaboradores WHERE salario > 2000;

SELECT * FROM colaboradores WHERE salario < 2000;

UPDATE colaboradores SET salario = 2500.00 WHERE id = 4;








