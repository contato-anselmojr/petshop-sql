-- 02_selects.sql
-- Script com consultas básicas (SELECT) para o banco de dados do PetShop AmigoPet.

-- 1) Listar todos os clientes em ordem alfabética
SELECT id_cliente, nome, telefone, email
FROM CLIENTE
ORDER BY nome;

-- 2) Listar todos os pets de uma cliente específica (ex.: Ana Souza)
SELECT
  P.id_pet,
  P.nome AS nome_pet,
  P.especie,
  P.raca,
  C.nome AS nome_cliente
FROM PET P
INNER JOIN CLIENTE C ON C.id_cliente = P.id_cliente
WHERE C.nome = 'Ana Souza'
ORDER BY P.nome;

-- 3) Listar os atendimentos de um dia específico, trazendo informações completas
SELECT
  A.id_atendimento,
  A.data_hora,
  A.status,
  C.nome        AS nome_cliente,
  P.nome        AS nome_pet,
  S.nome        AS nome_servico,
  F.nome        AS nome_funcionario
FROM ATENDIMENTO A
INNER JOIN PET         P ON P.id_pet = A.id_pet
INNER JOIN CLIENTE     C ON C.id_cliente = P.id_cliente
INNER JOIN SERVICO     S ON S.id_servico = A.id_servico
INNER JOIN FUNCIONARIO F ON F.id_funcionario = A.id_funcionario
WHERE DATE(A.data_hora) = '2025-03-10'
ORDER BY A.data_hora;

-- 4) Listar os serviços ordenados pelo preço, do mais caro para o mais barato,
--    limitando o resultado aos 3 primeiros
SELECT
  id_servico,
  nome,
  preco_base
FROM SERVICO
ORDER BY preco_base DESC
LIMIT 3;
