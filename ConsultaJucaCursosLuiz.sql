CREATE TABLE alunos(
id_alunos INT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(100) NOT NULL,
email VARCHAR(100) NOT NULL,
data_nascimento DATE NOT NULL
);


CREATE TABLE cursos(
id_cursos INT AUTO_INCREMENT PRIMARY KEY,
nome_curso VARCHAR(155) NOT NULL,
carga_horaria DECIMAL(10,2),
valor DECIMAL(10,2) NOT NULL
);

INSERT INTO alunos (nome, email, data_nascimento)
VALUES 
('Ana Souza', 'ana@gmail.com', '2005-03-10'),
('Bruno Lima', 'bruno@gmail.com', '2000-07-21'),
('Carla Mendes', 'carla@gmail.com', '2003-11-05'),
('Daniel Rocha', 'daniel@gmail.com', '1997-01-18'),
('Amanda Silva', 'amanda@gmail.com', '2006-09-30');

INSERT INTO cursos (nome_curso, carga_horaria, valor)
VALUES
('SQL Básico - uma linguagem para banco de dados', 40, 299.90),
('Java Fundamentos', 60, 399.90),
('Banco de Dados Avançado', 80, 499.90),
('Lógica de Programação', 30, 199.90);

SELECT * FROM alunos 

SELECT * FROM cursos


SELECT nome
FROM alunos 
WHERE data_nascimento <'2004-01-01'


SELECT *
FROM cursos 
WHERE valor > 400;


SELECT *
FROM alunos
WHERE nome LIKE 'A'


SELECT * nome_curso, valor
FROM cursos 
WHERE nome_curso LIKE 'Banco'


SELECT * FROM cursos 
ORDER BY valor ASC


UPDATE alunos SET email = 'ana@gmail.com.br' WHERE nome = 'Ana Souza'


UPDATE cursos SET valor = 390.99 WHERE nome_curso = 'C# para iniciantes'


DELETE FROM alunos
WHERE nome = 'Daniel Rocha' 