# PetShop AmigoPet - Scripts SQL 

Este projeto contém os scripts SQL da Parte 4 do trabalho de banco de dados para o minimundo **PetShop AmigoPet**.

O objetivo é demonstrar o uso de comandos **DML (INSERT, SELECT, UPDATE, DELETE)** em um banco de dados relacional simples.

## Pré-requisitos

- Um banco de dados relacional criado (por exemplo, MySQL ou PostgreSQL).
- As tabelas **CLIENTE, PET, SERVICO, FUNCIONARIO e ATENDIMENTO** já devem existir,
  conforme o modelo lógico definido nas partes anteriores do projeto.

Estrutura básica das tabelas (resumo):

- CLIENTE(id_cliente, nome, telefone, email)
- PET(id_pet, nome, especie, raca, data_nascimento, id_cliente)
- SERVICO(id_servico, nome, descricao, preco_base)
- FUNCIONARIO(id_funcionario, nome, funcao, telefone)
- ATENDIMENTO(id_atendimento, data_hora, status, observacoes, id_pet, id_servico, id_funcionario)

## Arquivos incluídos

- `01_inserts.sql`  
  Comandos **INSERT** para inserir dados de exemplo em todas as tabelas principais.

- `02_selects.sql`  
  De 2 a 5 consultas **SELECT** usando `WHERE`, `ORDER BY`, `LIMIT` e `JOIN`.

- `03_updates_deletes.sql`  
  Pelo menos **3 comandos UPDATE** e **3 comandos DELETE**, com condições e cuidado com a integridade referencial.

## Como executar

1. Crie o banco de dados e as tabelas conforme o modelo lógico definido na Parte 3.
2. Abra sua ferramenta de banco de dados (por exemplo, MySQL Workbench ou PGAdmin).
3. Conecte-se ao banco em que as tabelas do petshop foram criadas.
4. Execute os arquivos na seguinte ordem:

   1. `01_inserts.sql` – insere os dados iniciais nas tabelas.  
   2. `02_selects.sql` – executa consultas de leitura (SELECT).  
   3. `03_updates_deletes.sql` – realiza atualizações (UPDATE) e exclusões (DELETE).

5. Use `SELECT * FROM ...` nas tabelas para conferir o resultado de cada script, se desejar.


🛠 Tecnologias Utilizadas:

MySQL Server 8.x
MySQL Workbench
SQL (DDL e DML)

👤 Autor

Aluno: Anselmo Martins Alves Junior
Disciplina: Modelagem de Banco de Dados
Instituição: Cruzeiro do Sul



