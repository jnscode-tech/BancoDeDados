CREATE TABLE cliente (
idCliente INT PRIMARY KEY AUTO_INCREMENT,
nomeCliente VARCHAR (50) NOT NULL,
cpf CHAR(11) NOT NULL unique,
celular CHAR(11) NOT NULL,
email VARCHAR (50) NOT NULL,
cidade VARCHAR(50) NOT NULL,
estado CHAR (2) NOT NULL,
cep CHAR(8),
tipoLogradouro VARCHAR (15) NOT NULL,
nomeLogradouro VARCHAR(60) NOT NULL,
numero VARCHAR(6) NOT NULL,
complemento VARCHAR(30)
)

DROP TABLE cliente /*  exclui a tabela  e respectivos dados */

 /*  criando uma tabela sem FK */
CREATE TABLE contatoTelefonico(
idContatoTelefonico INT PRIMARY	KEY,
idCliente INT NOT NULL, /*  deveria ser uma FK */
ddi VARCHAR (5) NOT NULL,
ddd VARCHAR (5) NOT NULL,
numero CHAR(9) NOT NULL 
)

 /* Alterando a tabela anterior adicionando a FK */
 ALTER TABLE contatoTelefonico
 ADD	CONSTRAINT fk_contatoTelefonico_CLiente
 FOREIGN KEY (idCliente) REFERENCES cliente (idCliente)
 
 
/*  criando uma tabela com FK */
CREATE TABLE Animal(
idAnimal INT PRIMARY	KEY AUTO_INCREMENT,
idCliente INT NOT NULL, 
nomeAnimal VARCHAR (50) NOT NULL,
especie VARCHAR (50) NOT NULL,
raca VARCHAR (50) NOT NULL,
peso DECIMAL(5,2),
porte CHAR (1),
sexo CHAR (1), 
anoNascimento INT NOT NULL,
CONSTRAINT fk_Animal_Cliente FOREIGN KEY	(idCliente) REFERENCES cliente (idCliente)
)

DROP TABLE animal /*  exclui a tabela  e respectivos dados */


/*  criando uma tabela com FK */
CREATE TABLE Animal(
idAnimal INT PRIMARY	KEY AUTO_INCREMENT,
idCliente INT NOT NULL, 
nomeAnimal VARCHAR (50) NOT NULL,
especie VARCHAR (50) NOT NULL,
raca VARCHAR (50) NOT NULL,
peso DECIMAL(5,2),
porte CHAR (1),
sexo CHAR (1), 
anoNascimento INT NOT NULL,
CONSTRAINT ck_sexoAnimal CHECK (sexo='M' OR sexo='F'),
CONSTRAINT ck_porteAnimal CHECK (porte IN ('P', 'M','G')),
CONSTRAINT fk_Animal_Cliente FOREIGN KEY	(idCliente) REFERENCES cliente (idCliente)
)


DROP TABLE tipoServico/*  exclui a tabela  e respectivos dados */

CREATE TABLE tipoServico (
idTipoServico INT	PRIMARY	KEY AUTO_INCREMENT,
nomeServico VARCHAR	(50) NOT NULL,
valor DECIMAL(10,2)	NOT NULL		
)

CREATE TABLE Veterinario (
idVeterinario INT PRIMARY KEY	AUTO_INCREMENT,
nomeVeterinario VARCHAR	(50) NOT NULL,
crmv VARCHAR(20) UNIQUE NOT NULL,
celular CHAR (11) NOT NULL,
especialidade VARCHAR(50)
)	


CREATE TABLE consulta(
idConsulta INT PRIMARY KEY AUTO_INCREMENT,
idAnimal INT NOT NULL,
idVeterinario INT NOT NULL,
dataHora DATETIME NOT NULL,
pago BIT NOT NULL,
formaPagto VARCHAR(50) NOT NULL,
qtdVezes TINYINT,
valorTotal DECIMAL(10,2) NOT NULL,
valorPago DECIMAL(10,2),
CONSTRAINT ck_qtdVezes CHECK (qtdVezes IN (1, 2, 3, 4, 5, 6, 7, 8, 9, 10)),
CONSTRAINT fk_consulta_Veterinario FOREIGN KEY (idVeterinario) REFERENCES Veterinario(idVeterinario),
CONSTRAINT fk_consulta_Animal FOREIGN KEY (idAnimal) REFERENCES Animal(idAnimal)
)
 

CREATE TABLE ConsultaTipoServico (
idConsultaTipoServico int PRIMARY KEY AUTO_INCREMENT,
idConsulta INT NOT NULL,
valorServico DECIMAL(10,2) NOT NULL,
idTipoServico INT NOT NULL,
CONSTRAINT fk_ConsultaTipoServico_Consulta FOREIGN KEY (idConsulta) REFERENCES consulta(idConsulta),
CONSTRAINT fk_ConsultaTipoServico_tipoServico FOREIGN KEY (idTipoServico) REFERENCES tiposervico(idTipoServico)
)

DROP DATABASE clinicavet_juliana

CREATE DATABASE clinicavet_juliana


SELECT * FROM contatotelefonico

SELECT nomeCliente, cidade, estado
FROM cliente




ALTER TABLE contatotelefonico MODIFY COLUMN idContatoTelefonico INT NOT NULL AUTO_INCREMENT;


INSERT INTO contatotelefonico (idCliente, ddi, ddd, numero)
VALUES
(3,'55','13','988776655'),
(4,'55','13','988776655'),
(5,'55','21','988776644');



SELECT nomecliente, ddi, ddd, contatoTelefonico.numero
FROM cliente 
INNER JOIN contatotelefonico
ON cliente.idCliente = contatotelefonico.idCliente

SELECT * FROM animal;
SELECT * FROM cliente;


insert into animal(idCliente, nomeAnimal, especie, raca, peso, porte, sexo, anoNascimento)
values
(3,'Bidu','Cachorro', 'Beagle',12.3,'M','M',2020),
(4,'Penélope','Gato', 'Frajola',8.82,'M','F',2021),
(5,'Tom','Gato', 'Frajola',9.22,'M','M',2019),
(6,'Cofap','Cachorro','Basset',9.11,'P','M',2018);

/* Correção do dono do pet Tom */
UPDATE animal 
SET idCliente=4  
WHERE idAnimal=3


SELECT * FROM consulta
SELECT * FROM consultatiposervico

SELECT * FROM veterinario
SELECT * FROM tiposervico


INSERT INTO veterinario
(nomeVeterinario, crmv, celular, especialidade)
VALUES 
('Beatriz Costa', '12345SP','13988745265','Cirurgia Veterinaria'),
('Agamenom Mendes','54321RJ', '219854615322', 'Ortopedia Veterinaria'),
('José Manuel Lopez', '54874SP', '1398565412', 'Cardiologia Veterinaria');
 
UPDATE veterinario
SET nomeVeterinario = 'Hugo Costa'
WHERE idveterinario=1

UPDATE veterinario
SET nomeVeterinario = 'Cristina Mendes'
WHERE idveterinario=2

UPDATE veterinario
SET nomeVeterinario = 'José Manuel Lopez Mendoza'
WHERE idveterinario=3


INSERT INTO tiposervico (nomeServico, valor)
VALUES 
('Banho/Tosa' , 90.00),
('Castração' , 200.00),
('Vacina' , 150.00),
('MicroChipagem' , 300.00),
('Ultrasom', 350.00);


insert into consulta(idAnimal, idVeterinario, dataHora, pago, formaPagto, qtdVezes, valorTotal, valorPago)
values
(1,1,'2026-03-14 13:00:00', 'S','dinheiro',1,'300.00','300.00'),
(2,3,'2026-03-14 16:30:00', 'S','credito',3,'300.00','300.00'),
(3,3,'2026-03-17 08:10:00', 'S','pix',1,'150.00','150.00');


INSERT INTO consulta
(idAnimal, idVeterinario, dataHora, pago, formaPagto, qtdVezes, valorTotal, valorPago)
VALUES
((SELECT idAnimal FROM animal WHERE nomeAnimal = 'Bidu'),
1,NOW(),1,'Cartão',1,150.00,150.00);

INSERT INTO consulta
(idAnimal, idVeterinario, dataHora, pago, formaPagto, qtdVezes, valorTotal, valorPago)
VALUES
((SELECT idAnimal FROM animal WHERE nomeAnimal = 'Bidu'),
1,NOW(),1,'Pix',1,90.00,90.00);

INSERT INTO consultatiposervico 
(idconsulta, idTipoServico, valorServico)
VALUES
(1,3,150.00),
(2,1,90.00);


insert into consultatiposervico(idConsulta, valorServico, idTipoServico)
values
(3,'300.00',4),
(4,'300.00',4),
(5,'150.00',3),


INSERT INTO consulta (idanimal, idVeterinario, datahora, pago, formapagto, qtdvezes, valortotal, valorpago)
VALUES
(1, 2, '2026-03-10 14:30:00', 0, 'Dinheiro', '0', 90.00, NULL),
(2, 2, '2026-01-25 09:00:00', 1, 'Pix', '0', 150.00, 150.00), 
(3, 2, '2026-03-29 18:00:00', 0, 'Crédito', '2', 300.00, NULL);

INSERT INTO consultatiposervico (idconsulta,idtiposervico, valorservico)
VALUES
(3, 1, 90.00), 
(4, 3, 150.00), 
(5, 4, 300.00)


