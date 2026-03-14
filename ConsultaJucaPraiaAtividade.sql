CREATE TABLE funcionario(

idFuncionario INT PRIMARY KEY AUTO_INCREMENT,

nomeFuncionario VARCHAR (50) NOT NULL,

cpf CHAR (11) NOT NULL UNIQUE,

celular CHAR (11) NOT NULL

)
 
CREATE TABLE cliente(

idCliente INT PRIMARY KEY AUTO_INCREMENT,

nomeCliente VARCHAR (50) NOT NULL,

cpf CHAR (11) NOT NULL UNIQUE

)
 
CREATE TABLE equipamento( 

idEquipamento INT PRIMARY KEY AUTO_INCREMENT,

nomeEquipamento VARCHAR (50) NOT NULL,

qtd INT NOT NULL,

valorHora DECIMAL (5,2)

)
 
CREATE TABLE aluguel(

idAluguel INT PRIMARY KEY AUTO_INCREMENT,

idCliente INT NOT NULL,

idFuncionario INT NOT NULL,

dataHoraRetirada DATETIME NOT NULL,

dataHoraDevolucao DATETIME NOT NULL,

valorAPagar DECIMAL (10,2) NOT NULL,

valorPago DECIMAL (10,2) NOT NULL,

pago BIT NOT NULL,

formaPagamento VARCHAR (50) NOT NULL,

qtdVezes TINYINT,
 
CONSTRAINT ck_formaPagamento CHECK (formaPagamento IN ('Debito', 'Credito', 'Dinheiro' ,'Pix')),

CONSTRAINT ck_qtdVezes CHECK (qtdVezes BETWEEN 1 AND 10),
 
CONSTRAINT fk_aluguelFuncionario FOREIGN KEY (idFuncionario)

REFERENCES funcionario (idFuncionario),
 
CONSTRAINT fk_aluguelCliente FOREIGN KEY (idCliente)

REFERENCES cliente (idCliente)
 
)
 
CREATE TABLE aluguelEquipamento (

idAluguelEquipamento INT PRIMARY KEY AUTO_INCREMENT,

idEquipamento INT NOT NULL,

idAluguel INT NOT NULL,

valorItem DECIMAL (10,2) NOT NULL,

valorUnitario DECIMAL (10,2) NOT NULL,

qtd INT NOT NULL,
 
CONSTRAINT fk_aluguelEquipamento FOREIGN KEY (idEquipamento)

REFERENCES equipamento (idEquipamento),
 
CONSTRAINT fk_aluguelAluguel FOREIGN KEY (idAluguel)

REFERENCES aluguel (idAluguel)

)
 
barracadepraiaSELECT * FROM funcionario
 
ALTER TABLE cliente

ADD COLUMN celular VARCHAR (11)

ADD COLUMN email VARCHAR (50) NOT NULL,

add COLUMN cidade VARCHAR (35) NOT NULL,

add COLUMN estado CHAR (2) NOT NULL,

add COLUMN cep CHAR (8),

add COLUMN tipoLogradouro VARCHAR (15) NOT NULL,

add COLUMN nomeLogradouro VARCHAR (60) NOT NULL,

add COLUMN numero VARCHAR (6) NOT NULL,

add COLUMN complemento VARCHAR (30)
 
INSERT INTO cliente(

nomeCliente, cpf, email, cidade, estado, cep, tipoLogradouro, nomeLogradouro, numero,

complemento

)

VALUES

('Donald', '88845478991','DTrump@uol.com.br','Santos','SP','11000111','Rua','das EUA','44','casa'),
 
('Margarida', '00866688991','Marga@uol.com.br','São Vicente','SP','11300000','Rua','da Disney','72','ap.5'),
 
('Patinhas', '88989878991','TioP@uol.com.br','Florianopolis','SC','88000000','Rua','das Flores','48','casa'),
 
('Huguinho', '88858620991','hugo@gmail.com','Santos','SP','11000222','Rua','Sabão','120','ap.505'),
 
('Luizinho', '88858963791','lneves@gmail.com','Praia Grande','SP','11700000','Rua','Mares','698','ap.005'),
 
('Zezinho', '88968325991','ze@gmail.com','São Vicente','SP','11310000','Rua','Gavioes','652','casa'),
 
('Pardal', '88986325491','pardal@uol.com.br','Santos','SP','11000333','Rua','Amora','89','casa'),
 
('Zé Carioca', '85463295191','carioca@gmail.com','Rio de Janeiro','RJ','20000000','Rua','Copacabana','127','casa'),
 
('Mickey', '32132132100','mickey@hotmail.com','Recife','PE','50000000','Rua','Disney','90','ap.09'),
 
('Minie', '11122233344','minie@gmail.com','Recife','PE','50010000','Rua','Alegria','10','ap.01'),
 
('Pateta', '22233344455','pateta@gmail.com','Campinas','SP','13000000','Rua','Diversão','22','ap.02'),
 
('Branca de Neve', '33344455566','branca@hotmail.com','São Joaquim','SC','88600000','Rua','Maçã','7','ap.03'),
 
('Aladin', '44455566677','aladin@gmail.com','Belem','PA','66000000','Rua','Arabia','45','ap.04'),
 
('Cinderela', '55566677788','cinderela@hotmail.com','Goiania','GO','74000000','Rua','Encantada','100','casa'),
 
('Mulan', '66677788899','mulan@gmail.com','Rio das Ostras','RJ','28890000','Rua','Dragao','88','ap.05'),
 
('Moana', '77788899900','moana@gmail.com','Parati','RJ','23970000','Rua','Mar','15','ap.06'),
 
('Asnêsio', '88899900011','asnesio@uol.com','Belo Horizonte','MG','30000000','Rua','Central','300','ap.07'),
 
('Maga Patológica', '99900011122','maga@gmail.com','Cubatao','SP','11500000','Rua','Sombria','66','ap.08'),
 
('Capitão Boeing', '12312312399','boeing@uol.com','Manaus','AM','69000000','Rua','Amazonica','777','casa'),
 
('Pão Duro Mac Money', '45645645611','macmoney@ig.com','Osasco','SP','06000000','Rua','Economica','123','ap.10');
 
 
UPDATE cliente

SET celular = '13974121205'

WHERE idCliente = 20
 
INSERT INTO funcionario 

(nomeFuncionario, cpf, celular)

VALUES

('Cebolinha', '97382190021', '21992161287'),

('Cascão', '12347598700', '11993219090'),

('Chico Bento', '32693469312', '13981238753');

INSERT INTO equipamento

(nomeEquipamento, qtd, valorHora)

VALUES

('Cadeiras 02 posições', '50', '2,00'),

('Cadeiras 04 posições', '100', '3,50'),

('Guarda Sol P', '40', '2,00'),

('Guarda Sol G', '60', '3,00'),

('Mesinha', '30', '1,50');
 
 
SELECT * FROM funcionario;
 


SELECT * FROM equipamento;

SELECT * FROM aluguelequipamento;

SELECT * FROM cliente;

SELECT * FROM funcionario;

SELECT * FROM equipamento;

SELECT * FROM aluguelequipamento;

SELECT * FROM aluguel;


INSERT INTO aluguel

(idCliente, idFuncionario, dataHoraRetirada, dataHoraDevolucao, valorAPagar, valorPago, pago, formaPagamento, qtdVezes)

VALUES

('11','1','2028-12-24','2028-01-25','2.00','0','Pendente','Credito','1'),

('9','3','2028-12-24','2028-01-25','3.50','0','Pendente','PIX','1'),

('9','3','2028-12-16','2028-01-20','3.00','0','Pendente','PIX','1'),

('4','3','2028-12-25','2028-01-28','7.00','0','Pendente','PIX','1'),

('3','3','2028-12-28','2028-01-28','7.00','0','Pendente','PIX','1'),

('18','3','2028-12-28','2028-01-28','7.00','0','Pendente','PIX','1'),

('20','3','2028-12-28','2028-01-28','7.00','0','Pendente','PIX','1'),

('7','3','2028-12-28','2028-01-28','7.00','0','Pendente','PIX','1'),

('13','3','2028-12-28','2028-01-28','7.00','0','Pendente','PIX','1'),

('8','1','2027-12-24','2027-01-25','2.00','0','Pendente','Credito','1'),

('2','1','2027-12-24','2027-01-25','2.00','1','Pago','Credito','1'),

('11','1','2027-12-24','2027-01-25','2.00','1','Pago','PIX','1');

INSERT INTO aluguelequipamento

(idEquipamento, idAluguel, valorItem, valorUnitario, qtd)

VALUES

('1', '1', '2.00', '2.00', '1'),

('2', '2', '7.00', '3.50', '2'),

('4', '3', '6.00', '3.00', '1'),

('2', '4', '7.00', '3.50', '2'),

('2', '5', '7.00', '3.50', '2'),

('2', '6', '7.00', '3.50', '2'),

('2', '7', '7.00', '3.50', '2'),

('2', '8', '7.00', '3.50', '2'),

('2', '9', '7.00', '3.50', '2'),

('3', '10', '2.00', '2.00', '1'),

('3', '11', '2.00', '2.00', '1'),

('3', '12', '2.00', '2.00', '1');


UPDATE equipamento

SET qtd = '49'

WHERE idEquipamento = 1

UPDATE equipamento

SET qtd = '98'

WHERE idEquipamento = 2

UPDATE equipamento

SET qtd = '59'

WHERE idEquipamento = 4

UPDATE equipamento

SET qtd = '37'

WHERE idEquipamento = 3

UPDATE equipamento

SET qtd = '86'

WHERE idEquipamento = 2
 
INSERT INTO aluguelequipamento

(valorItem, valorUnitario, )
 
SELECT * FROM cliente
 
SELECT nomeCliente, email FROM cliente

ORDER BY nomeCliente ASC
 
SELECT nomeFuncionario, celular FROM funcionario

ORDER BY nomeFuncionario ASC
 
SELECT nomeCliente,cidade,estado, FROM cliente

WHERE cidade='Santos' OR cidade='São Vicente' OR cidade='Praia Grande' OR cidade='Cubatao'

ORDER BY cidade ASC
 
SELECT nomeCliente,cidade, estado, complemento FROM cliente

WHERE cidade IN ('Santos', 'São Vicente', 'Praia Grande', 'Cubatao') and complemento = 'casa'

ORDER BY nomeCliente ASC
 
SELECT nomeCliente,cidade, estado, complemento FROM cliente

WHERE complemento = 'casa'

ORDER BY nomeCliente ASC
 
SELECT nomeCliente,cidade, estado, complemento FROM cliente

WHERE estado IN ('RJ' , 'MG', 'GO' , 'AM', 'PA' , 'SC' , 'PE')
 
SELECT nomeCliente FROM cliente

WHERE nomeCliente LIKE 'A%'
 
SELECT nomeCliente,estado FROM cliente

WHERE nomeCliente LIKE 'M%' AND estado='PE'
 
SELECT * FROM aluguel

ORDER BY dataHoraRetirada ASC, dataHoraDevolucao ASC;


SELECT nomeEquipamento, qtd FROM equipamento

ORDER BY qtd DESC;

SELECT nomeEquipamento, qtd FROM equipamento

WHERE nomeEquipamento LIKE 'Cadeiras%'

ORDER BY qtd DESC;

SELECT * FROM aluguel

WHERE dataHoraRetirada BETWEEN '2024-12-25' AND '2024-12-31'

ORDER BY dataHoraRetirada ASC;

INSERT INTO aluguel

(idCliente, idFuncionario, dataHoraRetirada, dataHoraDevolucao, valorAPagar, valorPago, pago, formaPagamento, qtdVezes)

VALUES

(1,1,'2028-11-10 10:00:00','2028-11-10 15:00:00',10.00,0,0,'Pix',1);
 
INSERT INTO aluguelequipamento

(idEquipamento, idAluguel, valorItem, valorUnitario, qtd)

VALUES

(1,13,10.00,2.00,5);
 
		SELECT

		f.nomeFuncionario,

		f.cpf,

		a.dataHoraRetirada,

		e.nomeEquipamento

	FROM funcionario f

	INNER JOIN aluguel a

		ON f.idFuncionario = a.idFuncionario

	INNER JOIN aluguelequipamento ae

		ON a.idAluguel = ae.idAluguel

	INNER JOIN equipamento e

		ON ae.idEquipamento = e.idEquipamento;


		SELECT

		c.nomeCliente,

		c.cpf,

		a.dataHoraRetirada,

		f.nomeFuncionario

	FROM cliente c

	INNER JOIN aluguel a

		ON c.idCliente = a.idCliente

	INNER JOIN funcionario f

		ON a.idFuncionario = f.idFuncionario

	WHERE a.dataHoraRetirada BETWEEN '2024-12-01' AND '2024-12-31'

		ORDER BY a.dataHoraRetirada DESC;

		SELECT

		e.nomeEquipamento,

	COUNT(ae.idEquipamento) AS totalAlugado

	FROM equipamento e

	LEFT JOIN aluguelequipamento ae

		ON e.idEquipamento = ae.idEquipamento

	GROUP BY e.nomeEquipamento

		ORDER BY totalAlugado DESC;

		SELECT

	SUM(valorPago) AS arrecadacao

	FROM aluguel

	WHERE dataHoraRetirada BETWEEN '2028-12-25' AND '2028-12-31'

	AND pago = 1;
	
	UPDATE equipamento
	SET valorHora = valorHora * 1.10;
	
 SELECT nomeEquipamento, valorHora 
FROM equipamento;


SELECT 
formaPagamento,
COUNT(*) AS quantidade
FROM aluguel
GROUP BY formaPagamento
ORDER BY quantidade DESC;


SELECT idAluguel, formaPagamento, pago 
FROM aluguel;


UPDATE aluguel
SET formaPagamento = 'Pix'
WHERE idAluguel <= 5;

UPDATE aluguel
SET formaPagamento = 'Credito'
WHERE idAluguel > 5 AND idAluguel <= 10;

UPDATE aluguel
SET formaPagamento = 'Debito'
WHERE idAluguel > 10;

SELECT 
formaPagamento,
COUNT(*) AS quantidade
FROM aluguel
GROUP BY formaPagamento
ORDER BY quantidade DESC;

SELECT 
DATE(dataHoraRetirada) AS dia,
SUM(valorPago) AS faturamento
FROM aluguel
WHERE dataHoraRetirada BETWEEN '2028-12-01' AND '2028-12-31'
AND pago = 1
GROUP BY DATE(dataHoraRetirada)
ORDER BY dia;

INSERT INTO aluguel
(idCliente, idFuncionario, dataHoraRetirada, dataHoraDevolucao, valorAPagar, valorPago, pago, formaPagamento, qtVezes)
VALUES
(1, 1, '2028-12-10 10:00:00', '2028-12-10 15:00:00', 10.00, 10.00, 1, 'Pix', 1),
(2, 2, '2028-12-15 09:00:00', '2028-12-15 14:00:00', 15.00, 15.00, 1, 'Credito', 1),
(3, 3, '2028-12-20 11:00:00', '2028-12-20 16:00:00', 20.00, 20.00, 1, 'Debito', 1);


DESCRIBE aluguel;


SELECT DATABASE();

SELECT idCliente, nomeCliente FROM cliente;
SELECT idFuncionario, nomeFuncionario FROM funcionario;


INSERT INTO aluguel
(idCliente, idFuncionario, dataHoraRetirada, dataHoraDevolucao, valorAPagar, valorPago, pago, formaPagamento, qtvezes)
VALUES
(20, 3, '2028-12-10 10:00:00', '2028-12-10 15:00:00', 10.00, 10.00, 1, 'Pix', 1),
(20, 3, '2028-12-15 09:00:00', '2028-12-15 14:00:00', 15.00, 15.00, 1, 'Credito', 1),
(20, 3, '2028-12-20 11:00:00', '2028-12-20 16:00:00', 20.00, 20.00, 1, 'Debito', 1),
(20, 3, '2028-12-25 08:00:00', '2028-12-25 12:00:00', 25.00, 25.00, 1, 'Pix', 1);



SELECT 
DATE(dataHoraRetirada) AS dia,
SUM(valorPago) AS faturamento
FROM aluguel
WHERE dataHoraRetirada BETWEEN '2028-12-01' AND '2028-12-31'
AND pago = 1
GROUP BY DATE(dataHoraRetirada)
ORDER BY dia;



DELETE FROM aluguelequipamento
WHERE idAluguel = 13;  

-- Agora apagar o aluguel
DELETE FROM aluguel
WHERE idAluguel = 13;

SELECT 
e.nomeEquipamento,
COUNT(ae.idEquipamento) AS total
FROM equipamento e
LEFT JOIN aluguelequipamento ae
ON e.idEquipamento = ae.idEquipamento
LEFT JOIN aluguel a
ON ae.idAluguel = a.idAluguel
WHERE a.dataHoraRetirada BETWEEN '2028-12-01' AND '2028-12-31'
GROUP BY e.nomeEquipamento
HAVING total < 5;


SELECT idAluguel, dataHoraRetirada FROM aluguel
WHERE dataHoraRetirada BETWEEN '2028-12-01' AND '2028-12-31';



INSERT INTO aluguelequipamento
(idEquipamento, idAluguel, valorItem, valorUnitario, qtd)
VALUES
(1, 63, 10.00, 2.00, 5),  -- idEquipamento 1 para o aluguel 14
(2, 64, 15.00, 3.00, 5),  -- idEquipamento 2 para o aluguel 15
(3, 65, 20.00, 4.00, 5),  -- idEquipamento 3 para o aluguel 16
(4, 66, 25.00, 5.00, 5);  -- idEquipamento 4 para o aluguel 17



SELECT 
e.nomeEquipamento,
COUNT(ae.idEquipamento) AS total
FROM equipamento e
LEFT JOIN aluguelequipamento ae
ON e.idEquipamento = ae.idEquipamento
LEFT JOIN aluguel a
ON ae.idAluguel = a.idAluguel
WHERE a.dataHoraRetirada BETWEEN '2028-12-01' AND '2028-12-31'
GROUP BY e.nomeEquipamento
HAVING total < 5;
