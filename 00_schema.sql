-- 00_schema.sql
-- Criação do banco de dados e das tabelas do PetShop AmigoPet.
-- Sintaxe pensada para MySQL (MySQL Workbench). Pequenas adaptações podem ser necessárias em outros SGBDs.

-- Cria o banco de dados (se ainda não existir)
CREATE DATABASE IF NOT EXISTS petshop_amigopet
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

-- Seleciona o banco de dados
USE petshop_amigopet;

-- Opcional: remover tabelas antigas, se já existirem (cuidado em ambiente real!)
DROP TABLE IF EXISTS ATENDIMENTO;
DROP TABLE IF EXISTS PET;
DROP TABLE IF EXISTS SERVICO;
DROP TABLE IF EXISTS FUNCIONARIO;
DROP TABLE IF EXISTS CLIENTE;

-----------------------
-- Tabela: CLIENTE
-----------------------
CREATE TABLE CLIENTE (
  id_cliente     INT         NOT NULL,
  nome           VARCHAR(100) NOT NULL,
  telefone       VARCHAR(20)  NOT NULL,
  email          VARCHAR(100) NOT NULL,
  PRIMARY KEY (id_cliente)
);

-----------------------
-- Tabela: PET
-----------------------
CREATE TABLE PET (
  id_pet          INT          NOT NULL,
  nome            VARCHAR(100) NOT NULL,
  especie         VARCHAR(50)  NOT NULL,
  raca            VARCHAR(50)  NOT NULL,
  data_nascimento DATE         NOT NULL,
  id_cliente      INT          NOT NULL,
  PRIMARY KEY (id_pet),
  CONSTRAINT fk_pet_cliente
    FOREIGN KEY (id_cliente)
    REFERENCES CLIENTE (id_cliente)
);

-----------------------
-- Tabela: SERVICO
-----------------------
CREATE TABLE SERVICO (
  id_servico  INT          NOT NULL,
  nome        VARCHAR(100) NOT NULL,
  descricao   VARCHAR(255) NULL,
  preco_base  DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (id_servico)
);

-----------------------
-- Tabela: FUNCIONARIO
-----------------------
CREATE TABLE FUNCIONARIO (
  id_funcionario INT          NOT NULL,
  nome           VARCHAR(100) NOT NULL,
  funcao         VARCHAR(50)  NOT NULL,
  telefone       VARCHAR(20)  NULL,
  PRIMARY KEY (id_funcionario)
);

-----------------------
-- Tabela: ATENDIMENTO
-----------------------
CREATE TABLE ATENDIMENTO (
  id_atendimento INT          NOT NULL,
  data_hora      DATETIME     NOT NULL,
  status         VARCHAR(20)  NOT NULL,
  observacoes    TEXT         NULL,
  id_pet         INT          NOT NULL,
  id_servico     INT          NOT NULL,
  id_funcionario INT          NOT NULL,
  PRIMARY KEY (id_atendimento),
  CONSTRAINT fk_atend_pet
    FOREIGN KEY (id_pet)
    REFERENCES PET (id_pet),
  CONSTRAINT fk_atend_servico
    FOREIGN KEY (id_servico)
    REFERENCES SERVICO (id_servico),
  CONSTRAINT fk_atend_funcionario
    FOREIGN KEY (id_funcionario)
    REFERENCES FUNCIONARIO (id_funcionario)
);
