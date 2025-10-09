-- CREATE DATABASE escola;
USE escola;
DROP TABLE professores;

CREATE TABLE professores(
id_professores INT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR (100),
disciplina VARCHAR (50),
salario DECIMAL (8,2)
);

INSERT INTO professores (id_professores, nome, disciplina, salario)
VALUES 
(1, 'Ricardo', 'Matemática', 9999.99),
(2, 'Ana', 'Português', 2100.00),
(3, 'Carlos', 'História', 1980.50),
(4, 'Juliana', 'Geografia', 2050.75),
(5, 'Fernanda', 'Biologia', 2300.00),
(6, 'Marcos', 'Física', 2400.00),
(7, 'Patrícia', 'Química', 2350.80),
(8, 'Eduardo', 'Matemática', 2200.00),
(9, 'Vanessa', 'Educação Física', 1900.00),
(10, 'Rafael', 'Filosofia', 2000.00),
(11, 'Camila', 'Sociologia', 2000.50),
(12, 'Luciana', 'Inglês', 2100.00),
(13, 'Bruno', 'Artes', 1950.00),
(14, 'Renata', 'Português', 2150.30),
(15, 'Diego', 'História', 1985.00),
(16, 'Tatiane', 'Geografia', 2055.25),
(17, 'Leandro', 'Biologia', 2305.00),
(18, 'Simone', 'Física', 2450.00),
(19, 'Gabriel', 'Química', 2399.99),
(20, 'Mônica', 'Matemática', 2255.25),
(21, 'Thiago', 'Educação Física', 1920.00),
(22, 'Aline', 'Filosofia', 2010.75);

SELECT * FROM professores;
