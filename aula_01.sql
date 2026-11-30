-- Criar o Banco de dados db_vendas
CREATE DATABASE db_vendas;

-- Selecionar Banco de dados
USE db_vendas;

-- visualizar as tabelas do Banco de dados
SHOW TABLES;

-- Criar a tabela clientes
CREATE TABLE tb_clientes (
    id_cliente    INT AUTO_INCREMENT PRIMARY KEY,
    nome          VARCHAR(100)  NOT NULL,
    email         VARCHAR(120),
    cidade        VARCHAR(60),
    estado        VARCHAR(2),
    data_cadastro DATE
);

-- Inserir valores na tabela
INSERT INTO tb_clientes (nome, email, cidade, estado, data_cadastro)
VALUES ('Carla Mendes',  'carla.mendes@email.com',  'Belo Horizonte', 'MG', '2024-02-20'),
       ('Diego Ramos',   'diego.ramos@email.com',   'Curitiba',       'PR', '2024-03-08'),
       ('Elisa Prado',   'elisa.prado@email.com',   'São Paulo',      'SP', '2024-03-25'),
       ('Fábio Nunes',   'fabio.nunes@email.com',   'Salvador',       'BA', '2024-04-10'),
       ('Giovana Reis',  'giovana.reis@email.com',  'Recife',         'PE', '2024-05-02');
 
 -- Visualizar os dados
 SELECT * FROM tb_clientes;
 
 SELECT nome, cidade FROM tb_clientes;
 
 -- Usar filtro/condicional
 SELECT nome, cidade FROM tb_clientes WHERE estado = 'PE';
 
 -- Usar ordenação
SELECT nome, cidade FROM tb_clientes ORDER BY cidade;

SELECT nome, cidade FROM tb_clientes ORDER BY cidade DESC;

-- Atualizar dados (Não esquecer do WHERE)caso não use, atualiza toda as linhas da tabela, até as que não deveraim
UPDATE tb_clientes
SET email = 'bruno.lima@email.com'
WHERE id_cliente = 2;

-- Apagar dados (Não esquecer do WHERE)
DELETE FROM tb_clientes
WHERE id_cliente = 2;