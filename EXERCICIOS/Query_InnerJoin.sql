/* LISTAR
Data Consulta
Nome Animal
Nome Cliente
Nome do Veteriário de todas as consultas realizada */

SELECT * FROM veterinario
SELECT * FROM consulta


select consulta.dataHora,
	a.nomeAnimal,
	c.nomeCliente,
	veterinario.nomeVeterinario
From cliente c
inner join animal a
on c.idCliente = a.idCliente
inner join consulta
on a.idAnimal = consulta.idAnimal
inner join veterinario
on consulta.idVeterinario = veterinario.idVeterinario


/*Listar 
  Data Consulta 
  Nome Animal
  Nome Cliente 
  Nome do Veterinario 
  Procedimento Realizado 
  de todas as consultas realizadas*/
  

select consulta.dataHora,
	animal.nomeAnimal,
	cliente.nomeCliente,
	veterinario.nomeVeterinario,
 	tiposervico.nomeServico 
	
From cliente 
inner join animal 
on cliente.idCliente = animal.idCliente
inner join consulta
on animal.idAnimal = consulta.idAnimal
inner join veterinario
on consulta.idVeterinario = veterinario.idVeterinario

INNER JOIN consultatiposervico
ON consulta.idConsulta = consultatiposervico.idConsulta

INNER JOIN tiposervico 
ON consultatiposervico.idTipoServico = tiposervico.idTipoServico

/* função que pega o mês  - Março = 3 */
WHERE MONTH(consulta.dataHora) = 3
ORDER BY veterinario.nomeVeterinario, consulta.dataHora ASC

/* pegar os dados de janeiro */
WHERE dataHora BETWEEN '2026-01-01 00:00:00' AND '2026-01-31 23:59:59' 

 
 /* Listar nome veterinário, data em que consultou,
  animal atendido de todos os veterinários */
  SELECT veterinario.nomeVeterinario,
  			consulta.dataHora,
  			animal.nomeAnimal
  			FROM veterinario
  			LEFT  JOIN consulta
  			ON veterinario.idVeterinario = consulta.idVeterinario
  			LEFT  JOIN animal
  			ON animal.idAnimal =  consulta.idAnimal
  			
  /* Trazer a quantidade de consultas executadas na clínica 
  ao longo de todo o período */ 
  SELECT COUNT(idConsulta) AS 'Qtd de Consultas'
  FROM consulta
  
/* Trazer o serviço mais caro da clínica*/
SELECT MAX(valor) AS 'Maior valor' FROM tiposervico 
  
/* Trazer o serviço mais barato da clínica*/  
SELECT MIN(valor) AS 'Menor valor' FROM tiposervico 


SELECT nomeServico, valor
FROM tiposervico
WHERE valor = (
    SELECT MAX(valor)
    FROM tiposervico
);

/* Trazer a média mais barato da clínica*/  
SELECT avg(valor) AS 'Média de valores' FROM tiposervico


/* Trazer a quantidade de consultas executadas na clínica 
  ao longo de mês de março  */ 
SELECT COUNT(idConsulta) AS 'Qtd de Consultas'
FROM consulta
WHERE MONTH(consulta.dataHora) = 3

/* Trazer o faturamento bruto da clínica */ 
SELECT SUM(valor) AS 'Faturamento' FROM tiposervico


/* Trazer a quantidade de consultas que ocorreram com cada animalzinho
Ex.: Bidu ----------------- 3 consultas
	  Penélope ------------- 2 consultas */	 
SELECT nomeAnimal, COUNT(idconsulta) AS 'Quantidade de consultas'
FROM animal
left JOIN consulta
ON  consulta.idAnimal = animal.idAnimal 
GROUP BY  nomeAnimal


/* Trazer a quantidade de consultas que ocorreram com cada animalzinho
Ex.: Bidu ----------------- 3 consultas
	  Penélope ------------- 2 consultas 
	  ordenado pela quantidade de consultas */	

SELECT nomeAnimal, COUNT(idconsulta) AS 'Quantidade de consultas'
FROM animal
left JOIN consulta
ON  consulta.idAnimal = animal.idAnimal 
GROUP BY  nomeAnimal
ORDER BY COUNT(idconsulta) DESC


/* Trazer a quantidade de consultas que ocorreram com cada animalzinho
Ex.: Bidu ----------------- 3 consultas
	  Penélope ------------- 2 consultas 
	  considerando apenas animais que tiveram mais que 3 consultas */	
	  
SELECT nomeAnimal, COUNT(idconsulta) AS 'Quantidade de consultas'
FROM animal
left JOIN consulta
ON  consulta.idAnimal = animal.idAnimal 
GROUP BY nomeAnimal
HAVING COUNT(idconsulta) > 3
ORDER BY COUNT(idconsulta) DESC

/*Para campo calculado usa o HAVING*/
/* GROUP BY nomeAnimal
HAVING COUNT(idconsulta) > 3
ORDER BY COUNT(idconsulta) DESC
SEMPRE NESSA ORDEM - GROUP, HAVING E POR ÚLTIMO ORDER BY
*/

/*listar a quantidade de animais por espécie*/
SELECT especie, COUNT(idanimal) AS "Qtd" FROM animal
GROUP BY especie

/*listar todas as cidades onde tenho clientes*/
SELECT distinct cidade FROM cliente
SELECT distinct raca FROM animal
WHERE especie = 'cachorro'

/*Paginação -  Limitar quantidade de linhas*/
SELECT * FROM veterinario
ORDER BY idVeterinario desc
LIMIT 3

