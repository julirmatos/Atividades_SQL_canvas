CREATE DATABASE db_escola;
USE db_escola;

CREATE TABLE estudantes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    data_nascimento DATE NOT NULL,
    serie VARCHAR(20) NOT NULL,
    nota_final DECIMAL(4,2) NOT NULL,
    turma VARCHAR(10) NOT NULL
);

INSERT INTO estudantes (nome, data_nascimento, serie, nota_final, turma) VALUES
('Mariana Silva', '2010-05-12', '7º Ano', 8.5, 'A'),
('Lucas Andrade', '2011-08-25', '6º Ano', 6.8, 'B'),
('Isabela Santos', '2009-11-03', '8º Ano', 9.2, 'A'),
('Rafael Lima', '2010-03-30', '7º Ano', 5.9, 'C'),
('Ana Clara Alves', '2012-01-20', '5º Ano', 7.5, 'B'),
('Pedro Henrique', '2009-09-18', '8º Ano', 6.5, 'C'),
('Beatriz Souza', '2011-06-10', '6º Ano', 8.0, 'A'),
('João Vitor', '2010-12-05', '7º Ano', 4.7, 'B');

SELECT * FROM estudantes WHERE nota_final > 7.0;

SELECT * FROM estudantes WHERE nota_final < 7.0;

UPDATE estudantes SET nota_final = 7.2 WHERE id = 4;