-- 03_updates_deletes.sql
-- Script com comandos de UPDATE e DELETE para o banco de dados do PetShop AmigoPet.
-- Os comandos foram organizados para respeitar as chaves estrangeiras e a integridade referencial.

-----------------
-- COMANDOS UPDATE
-----------------

-- 1) Atualizar o telefone de um cliente
UPDATE CLIENTE
SET telefone = '(11) 95555-0001'
WHERE id_cliente = 1;

-- 2) Atualizar o status de um atendimento de 'Agendado' para 'Concluído'
--    e registrar uma observação simples
UPDATE ATENDIMENTO
SET status = 'Concluído',
    observacoes = 'Atendimento realizado normalmente.'
WHERE id_atendimento = 3;

-- 3) Ajustar o preço base do serviço de Banho e Tosa
UPDATE SERVICO
SET preco_base = 85.00
WHERE id_servico = 3;

-----------------
-- COMANDOS DELETE
-----------------

-- 1) Excluir um atendimento de teste (por exemplo, id_atendimento = 4)
DELETE FROM ATENDIMENTO
WHERE id_atendimento = 4;

-- 2) Excluir um pet que não possui mais atendimentos registrados
--    (garantindo que não haja registros dependentes na tabela ATENDIMENTO)
DELETE FROM ATENDIMENTO
WHERE id_pet = 3;

DELETE FROM PET
WHERE id_pet = 3;

-- 3) Excluir um cliente de teste após remover seus pets e atendimentos
--    (exemplo com o cliente de id_cliente = 2)

-- Primeiro, excluir atendimentos ligados aos pets desse cliente
DELETE FROM ATENDIMENTO
WHERE id_pet IN (
  SELECT id_pet FROM PET WHERE id_cliente = 2
);

-- Depois, excluir os pets do cliente
DELETE FROM PET
WHERE id_cliente = 2;

-- Por fim, excluir o próprio cliente
DELETE FROM CLIENTE
WHERE id_cliente = 2;
