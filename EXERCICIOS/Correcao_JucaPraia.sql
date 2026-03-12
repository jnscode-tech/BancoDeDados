/* 1 Utilizando o comando ALTER TABLE, adicionar à tabela cliente já criada os seguintes atributos: 
email, cidade, estado, endereço (lembre-se que trata-se de atributo composto)*/
ALTER TABLE cliente 
ADD tipoLogradouro VARCHAR(30) NOT NULL, 
ADD nomeLogradouro VARCHAR(50) NOT NULL, 
ADD numero VARCHAR(6) NOT NULL, 
ADD complemento VARCHAR(30);
 
/*2 Inserir 10 clientes segundo o seguinte critério: */
/*3 Inserir 10 clientes segundo o seguinte critério:*/
INSERT INTO cliente
(nomeCliente, cpfCliente, email, cidade, estado, tipoLogradouro, nomeLogradouro, numero, complemento)
VALUES
('Donald','61061035000', 'donald.pato@uol.com.br', 'Santos', 'SP', 'Rua','Ceara','30',NULL),
('Margarida','47768599047','maguinha.flor@uol.com.br','São Vicente', 'SP', 'Rua','Floriano Peixoto','10',NULL),
('Patinhas','52349139026','tio.patinhas@uol.com.br','Florianópolis','SC','Av','joaninhas','10',NULL),
('Huguinho','99379350082','huguinho.store@gmail.com','Santos', 'SP', 'Rua','Pernambuco','5',NULL),
('Luizinho','30824432908','luizinho12@gmail.com','Praia Grande','SP','Rua','Leblon','12',NULL),
('Zezinho','34324840858','zezinho.santos@gmail.com','São Vicente','SP','Rua','Jacob Emmerick','15',NULL),
('Pardal','78304469545','pardal.zinho@uol.com.br','Santos','SP','Rua','Dr Arnaldo de Carvalho','112',NULL),
('Zé Carioca','85401092636','caricaze@gmail.com','Rio de Janeiro','RJ','Viela','2','casa1',NULL),
('Mickey','55245323591','mickey.minnie@hotmail.com','Recife','PE','Rua','Bituri','28',NULL),
('Minie','42089936266','minnie.mickey@gmail.com','Recife','PE','Rua','Bituri','28',NULL),
('Pateta','18142585740','patetia.disney@gmail.com','Recife','PE','Rua','Bituri','30',NULL),
('Branca de Neve','97957346286','rainhadosbaixinhos2@hotmail.com','São Joaquim','SC','Rua','chimarrao','12',NULL),
('Aladin','31700135309','meutapete@gmail.com','Belem do Pará','PA','Rua','das Castanhas','2',NULL),
('Cinderela','09471124727','cindi.dorminhoca@hotmail.com','Goiania','GO','Caminho','da Fazenda Talismã','1', NULL),
('Mulan','33418556450','guerreira.chinesa@gmail.com','Rio das Ostras','RJ','Av','Brasil','casa 8', NULL),
('Moana','72692130464','mo.ana@gmail.com','Parati','RJ','Rua','Copacabana','854',NULL),
('Asnesio','68120230604','silva.asnesio@uol.com.br','Belo Horizonte','MG','Rua','João Pessoa','11',NULL),
('Maga Patalógica','36953294086','maga2@gmail.com','Cubatão','SP','Praça','Portugal','11',NULL),
('Capitão Boeing','25472798353','cap.boieng@oul.com','Manaus','AM','Rua','João de Barro','19',NULL),
('Pão Duro Mac Money','08354136590','money13@ig.com.br','Osasco','SP','Rua','Fiorino Beltrano','13',NULL)
 
/*4 Inserir 03 funcionários com dados aleatórios, mas com os seguintes nomes:*/
 
INSERT INTO funcionario
(nomefuncionario,cpf,celular)
VALUES 
('Cebolinha','75366737989','13856773845'),
('Cascão','08843543765','13827860475'),
('Chico Bento','32373486903','13866437685')
 
/*5 Inserir os seguintes equipamentos: */
INSERT INTO equipamento
(nomeEquipamento, quantidade, valorHora)
VALUE
('Cadeiras 02 posições',50,2.00),
('Cadeiras 04 podições',100,3.50),
('Guarda Sol P',40,2.00),
('Guarda Sol G',60,3.00),
('Mesinha',30,1.50)
 
/*6 Inserir o aluguel de 1 cadeiras 2 posições para o Pateta feita pelo Cebolinha, em 08/12/24. Fazer o update da quantidade retirando uma do estoque.*/
 
INSERT INTO aluguel
(idCliente, idFuncionario, dataHoraRetirada,dataHoraDevolucao,valorAPagar, valorPago, pago, formaPagamento, qtVezes)
VALUES
(7,1,'2024-12-08 15:00:00','24-12-08 17:00','4.00','4.00','S','dinheiro',NULL)
 
INSERT INTO aluguelequipamento
(idEquipamento, idAluguel, valorItem, valorUnitario, qtd)
VALUES
(6,LAST_INSERT_ID(),4.00,2.00,1)
 
UPDATE equipamento
SET quantidade=quantidade-1 
WHERE idEquipamento =6
 
/*7 Inserir o aluguel de 2 cadeiras 4 posições e um guarda sol G 
para o Mickey feita pelo Chico Bento, em dez 10/12/24.
Fazer o update da quantidade retirando do estoque. */
 
INSERT INTO Aluguel (idFuncionario, idCliente, dataHoraRetirada, qtVezes)
VALUES (
    (SELECT idFuncionario FROM Funcionario 
	 WHERE nomeFuncionario = 'Chico Bento'),
    (SELECT idCliente     FROM Cliente
	 WHERE nomeCliente = 'Mickey'),
    '2024-12-10 14:00:00', 3
);
UPDATE Equipamento
SET quantidade = quantidade - 2
WHERE nomeEquipamento = 'Cadeiras 04 podições';
UPDATE Equipamento
SET quantidade = quantidade - 1
WHERE nomeEquipamento = 'Guarda Sol G';
 
/* 8 Inserir o aluguel de 1 guarda sol P para 3 pessoas quaisquer feita pelo Cebolinha, em 27/12/24.
Fazer o update da quantidade retirando do estoque. 
*/
INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada) VALUES (1, 1, '2024-12-27 09:00:00');
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) VALUES (8, LAST_INSERT_ID(), 2.00, 2.00, 1);
INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada) VALUES (2, 1, '2024-12-27 09:30:00');
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) VALUES (8, LAST_INSERT_ID(), 2.00, 2.00, 1);
INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada) VALUES (3, 1, '2024-12-27 10:00:00');
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) VALUES (8, LAST_INSERT_ID(), 2.00, 2.00, 1);
UPDATE Equipamento SET quantidade = quantidade - 3 WHERE idEquipamento = 8;
 
/*9 Inserir o aluguel de 2 cadeiras 4 posições e um guarda sol G para 6 pessoas aleatórias feitas pelo Chico Bento, em dez 28/12/24. Fazer o update da quantidade retirando do estoque. 
*/
 
INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada) VALUES (4, 3, '2024-12-28 11:00:00');
SET @id_p1 = LAST_INSERT_ID(); /* declarar e atribuir variável no sql*/
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) VALUES (7, @id_p1, 3.50, 7.00, 2);
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) VALUES (9, @id_p1, 3.00, 3.00, 1);
INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada) VALUES (5, 3, '2024-12-28 11:15:00');
SET @id_p2 = LAST_INSERT_ID();
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) VALUES (7, @id_p2, 3.50, 7.00, 2);
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) VALUES (9, @id_p2, 3.00, 3.00, 1);
INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada) VALUES (6, 3, '2024-12-28 11:30:00');
SET @id_p3 = LAST_INSERT_ID();
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) VALUES (7, @id_p3, 3.50, 7.00, 2);
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) VALUES (9, @id_p3, 3.00, 3.00, 1);
INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada) VALUES (7, 3, '2024-12-28 11:45:00');
SET @id_p4 = LAST_INSERT_ID();
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) VALUES (7, @id_p4, 3.50, 7.00, 2);
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) VALUES (9, @id_p4, 3.00, 3.00, 1);
INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada) VALUES (8, 3, '2024-12-28 12:00:00');
SET @id_p5 = LAST_INSERT_ID();
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) VALUES (7, @id_p5, 3.50, 7.00, 2);
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) VALUES (9, @id_p5, 3.00, 3.00, 1);
INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada) VALUES (10, 3, '2024-12-28 12:15:00');
SET @id_p6 = LAST_INSERT_ID();
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) VALUES (7, @id_p6, 3.50, 7.00, 2);
INSERT INTO AluguelEquipamento (idEquipamento, idAluguel, valorUnitario, valorItem, qtd) VALUES (9, @id_p6, 3.00, 3.00, 1);
UPDATE Equipamento SET quantidade = quantidade - 12 WHERE idEquipamento = 7;
UPDATE Equipamento SET quantidade = quantidade - 6 WHERE idEquipamento = 9;
 
/* 10 Listar o nome e os contatos de todos os clientes da barraca em ordem alfabética. */
SELECT nomeCliente, email
FROM cliente
ORDER BY nomeCliente ASC
 
/* 11 Listar o nome e o contato telefônico de todos os funcionários da barraca em ordem alfabética*/
 
SELECT nomeFuncionario, celular 
FROM Funcionario 
ORDER BY nomeFuncionario ASC;
 
/* 12 Listar todos os dados dos aluguéis realizados em ordem de data da mais antiga para a mais nova*/
SELECT * FROM aluguel
ORDER BY dataHoraRetirada;
 
/* 13 Listar nome, cidade e estado de todos os clientes da baixada santista em ordem alfabética por nome*/
SELECT nomeCliente, cidade, estado FROM cliente
WHERE cidade IN (
    'Santos',
    'São Vicente',
    'Guarujá',
    'Praia Grande',
    'Cubatão',
    'Bertioga',
    'Itanhaém',
    'Mongaguá',
    'Peruíbe'
)
ORDER BY nomeCliente ASC
 
/* 14 Listar todos os produtos e a quantidade de estoque do produto que tem mais itens para o que tem menos.
*/
SELECT nomeEquipamento, quantidade FROM equipamento 
ORDER BY quantidade desc;
/*15 Listar o nome, a cidade e o estado de todos os clientes que moram em casa em ordem alfabética.*/
SELECT
  nomeCliente AS nome /*alias para coluna */,
  cidade,
  estado
FROM cliente 
WHERE complemento like 'Casa%' OR complemento IS NULL
ORDER BY nomeCliente ASC;
 
/*16 Listar o nome de todos os clientes e o estado daqueles que não vivem no estado de SP*/
SELECT nomeCliente, estado
FROM cliente
WHERE estado <> 'SP' /*diferente */
 
/*17 Listar o nome de todos os clientes que começam com a letra A*/
SELECT nomeCliente 
FROM cliente
WHERE nomeCliente LIKE 'A%'
 
/*18 Listar todos os dados dos clientes 
que começam com a letra M e vivam no estado de PE*/
SELECT * FROM cliente
WHERE nomeCliente LIKE 'M%' AND estado='PE'
 
/* 19 Listar apenas as cadeiras e a quantidade que possui em estoque em ordem de quantidade,
da que mais possui itens para a que menos possui.*/
SELECT nomeEquipamento, quantidade
FROM Equipamento
WHERE nomeEquipamento LIKE '%Cadeira%'
ORDER BY quantidade DESC;
 
/* 20 Listar todos os dados dos alugueis que ocorreram entre 25/12 e 31/12 de 2024 em ordem de data da mais antiga para a mais nova.*/
SELECT * 
FROM aluguel
WHERE dataHoraRetirada BETWEEN '2024-12-25 00:00:00' 
AND '2024-12-31 23:59:59'
ORDER BY dataHoraRetirada ASC