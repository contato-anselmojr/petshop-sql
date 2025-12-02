-- 01_inserts.sql
-- Script de inserção de dados básicos para o banco de dados do PetShop AmigoPet.
-- Este script assume que as tabelas já foram criadas conforme o modelo lógico da Parte 3.

-- CLIENTE
INSERT INTO CLIENTE (id_cliente, nome, telefone, email) VALUES
  (1, 'Ana Souza',   '(11) 99999-0001', 'ana.souza@example.com'),
  (2, 'Carlos Lima', '(11) 98888-0002', 'carlos.lima@example.com');

-- PET
INSERT INTO PET (id_pet, nome, especie, raca, data_nascimento, id_cliente) VALUES
  (1, 'Thor', 'Cachorro', 'SRD',      '2020-03-15', 1),
  (2, 'Luna', 'Gato',     'Siamês',   '2021-07-09', 1),
  (3, 'Rex',  'Cachorro', 'Labrador', '2019-11-20', 2);

-- SERVICO
INSERT INTO SERVICO (id_servico, nome, descricao, preco_base) VALUES
  (1, 'Banho',        'Banho simples para pets de pequeno e médio porte.', 40.00),
  (2, 'Tosa',         'Tosa padrão com acabamento básico.',                50.00),
  (3, 'Banho e Tosa', 'Serviço completo de banho e tosa.',                 80.00);

-- FUNCIONARIO
INSERT INTO FUNCIONARIO (id_funcionario, nome, funcao, telefone) VALUES
  (1, 'João Silva',  'Banhista', '(11) 97777-1111'),
  (2, 'Maria Santos','Tosadora', '(11) 96666-2222');

-- ATENDIMENTO
INSERT INTO ATENDIMENTO (id_atendimento, data_hora, status, observacoes, id_pet, id_servico, id_funcionario) VALUES
  (1, '2025-03-10 09:00:00', 'Concluído', 'Pet tranquilo durante o banho.',          1, 1, 1),
  (2, '2025-03-10 10:00:00', 'Concluído', 'Banho e tosa realizados sem problemas.',  1, 3, 2),
  (3, '2025-03-11 14:00:00', 'Agendado',  NULL,                                      2, 1, 1),
  (4, '2025-03-12 16:30:00', 'Agendado',  NULL,                                      3, 3, 2);
