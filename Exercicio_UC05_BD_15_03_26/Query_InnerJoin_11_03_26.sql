/* 1.Criar um aluguel de equipamento para o mês de novembro (qualquer data e hora), qualquer equipamento, qualquer 
funcionário e qualquer cliente, mas cujo pagamento não tenha sido feito (ficou em aberto).*/

SELECT * FROM aluguel 
SELECT * FROM aluguelequipamento
SELECT * FROM equipamento /* Mesinha = 5 */
SELECT * FROM cliente /* Zé Carioca = 8 */
SELECT * FROM funcionario /*  Cascão = 2 */

INSERT INTO aluguel (idCliente, idFuncionario, dataHoraRetirada, dataHoraDevolucao, valorAPagar, valorPago, pago, formaPagamento, qtVezes)
VALUES 
(8,2,'2026-11-25 15:00','2026-11-25 17:00','3,00','3,00',0,NULL,NULL)



INSERT INTO aluguelequipamento (idEquipamento, idAluguel, valorItem, valorUnitario, qtd)
VALUES
(5,7,'3.00','1.50',1)

UPDATE  equipamento
SET qtd = 29
WHERE idEquipamento=5 

UPDATE  aluguel
SET valorPago = 0
WHERE idAluguel=7 

/* 2.Listar nome de todos os funcionários, cpf e os aluguéis feitos por ele (apenas a data e que equipamento alugou). */
SELECT funcionario.nomeFuncionario, 
funcionario.cpfFuncionario, 
aluguel.dataHoraRetirada, 
aluguel.dataHoraDevolucao, 
equipamento.nomeEquipamento
FROM funcionario
INNER JOIN aluguel
ON funcionario.idFuncionario = aluguel.idFuncionario
INNER JOIN aluguelequipamento 
ON aluguel.idAluguel = aluguelequipamento.idAluguel
INNER JOIN equipamento
ON equipamento.idEquipamento = aluguelequipamento.idEquipamento








