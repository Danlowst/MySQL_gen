-- ---------------------------------------------------
-- Selecionar Banco de Dados
-- ---------------------------------------------------
USE db_vendas;

-- ---------------------------------------------------
-- Limpeza dos Dados
-- ---------------------------------------------------
-- Desativar a trava anti-junior
-- ---------------------------------------------------
SET SQL_SAFE_UPDATES = 0;
-- ---------------------------------------------------
-- Fazer cópía de Segurança - Backup
-- ---------------------------------------------------
CREATE TABLE dim_produto_bkp AS SELECT * FROM dim_produto;
CREATE TABLE dim_cliente_bkp AS SELECT * FROM dim_cliente;
-- ---------------------------------------------------
-- Substituir o nome do cliente pelo cliente + id
-- ---------------------------------------------------
UPDATE dim_cliente
SET nome = CONCAT('Cliente ', id_cliente);
-- ---------------------------------------------------
SELECT * 
FROM dim_cliente
LIMIT 10;
-- ---------------------------------------------------
UPDATE dim_cliente
SET email = CONCAT('cliente_', id_cliente, '@cliente.com.br');
-- ---------------------------------------------------
-- Padronizar telefone na visualização
-- ---------------------------------------------------
SELECT  telefone, 
		CONCAT(SUBSTRING(telefone, 2, 2), 
        SUBSTRING(telefone, 6, 5), RIGHT(telefone, 4)) AS como_ficara
FROM dim_cliente
WHERE telefone LIKE '(%'
LIMIT 5;
-- ---------------------------------------------------
SELECT CHAR_LENGTH(telefone)
FROM dim_cliente
WHERE telefone LIKE '(%'
LIMIT 5;
-- ---------------------------------------------------
-- Padronizar telefone no banco de dados
-- ---------------------------------------------------
UPDATE dim_cliente
SET telefone =  CONCAT(SUBSTRING(telefone, 2, 2), 
				SUBSTRING(telefone, 6, 5), 
                RIGHT(telefone, 4))
WHERE telefone LIKE '(%';
-- ---------------------------------------------------
-- Mudar a estrutura da tabela, não os dados - ALTER TABLE
-- Mudar o tipo de dado para data, não podendo ser null - MODIFY
-- O comando é o tipo DDL
-- ---------------------------------------------------
DESCRIBE dim_cliente;

ALTER TABLE dim_cliente
MODIFY data_cadastro DATE NOT NULL;
-- ---------------------------------------------------
-- Descobrir se será necessario mexer no CASE SENSITIVE, identificando o tipo de Collation
-- ---------------------------------------------------
SELECT 	categoria COLLATE utf8mb4_bin AS categoria_gravada, 
		COUNT(*) AS qtd
FROM dim_produto
GROUP BY categoria COLLATE utf8mb4_bin
ORDER BY categoria_gravada;
-- ---------------------------------------------------
-- Já que nossa collation não leva em consideração o sensitivo, se pode fazer uma consulta mais genérica
-- Caso nosso collation levasse em consideração o sensitivo, o WHEN deveria ter uma linha para cada variação de escrita
-- ---------------------------------------------------
UPDATE dim_produto
SET categoria = CASE categoria
                  WHEN 'Beleza'             THEN 'Beleza'
                  WHEN 'Casa e Decoração'   THEN 'Casa e Decoração'
                  WHEN 'Eletrônicos'        THEN 'Eletrônicos'
                  WHEN 'Esportes'           THEN 'Esportes'
                  WHEN 'Livros e Papelaria' THEN 'Livros e Papelaria'
                  WHEN 'Moda'               THEN 'Moda'
                  ELSE categoria
                END;
-- ---------------------------------------------------
SELECT * FROM dim_produto;
-- ---------------------------------------------------
-- Separar código do nome, na visualização
-- ---------------------------------------------------
SELECT LEFT(nome_produto, POSITION(' ' IN nome_produto) - 1)   AS codigo,
       SUBSTRING(nome_produto, POSITION(' ' IN nome_produto) + 1) AS nome
FROM dim_produto
LIMIT 5;
-- ---------------------------------------------------
-- Criar uma coluna e especificando o tipo, tamanho e localização
-- ---------------------------------------------------
ALTER TABLE dim_produto
ADD COLUMN codigo_produto VARCHAR(10) AFTER id_produto;
-- ---------------------------------------------------
DESCRIBE dim_produto;
-- ---------------------------------------------------
-- Adicionar os dados dentro da nova coluna a partir dos dados de outra coluna
-- ---------------------------------------------------
UPDATE dim_produto
SET codigo_produto = LEFT(nome_produto, POSITION(' ' IN nome_produto) - 1);
-- ---------------------------------------------------
-- Corrigir e atualizar o nome do produto, tirando o código de dentro dele
-- ---------------------------------------------------
UPDATE dim_produto
SET nome_produto = SUBSTRING(nome_produto, POSITION(' ' IN nome_produto) + 1);
-- ---------------------------------------------------
-- Modificar a tabela, fazendo com que não possa conter valores null e cada valor deve ser unico
-- ---------------------------------------------------
ALTER TABLE dim_produto
MODIFY codigo_produto VARCHAR(10) NOT NULL,
ADD UNIQUE (codigo_produto);
-- ---------------------------------------------------
-- Outra forma de fazer a mesma coisa do código acima
-- ---------------------------------------------------
ALTER TABLE dim_produto
MODIFY codigo_produto VARCHAR(10) NOT NULL UNIQUE;
-- ---------------------------------------------------
-- Alterando o campo para decimal, não podendo ser null
-- ---------------------------------------------------
ALTER TABLE dim_produto
MODIFY preco_lista DECIMAL(10, 2) NOT NULL;
-- ---------------------------------------------------
-- Criando um cliente não identificado para aquelas compras sem identificação do cliente
-- Adicionando esse cliente na tabela cliente
-- ---------------------------------------------------
INSERT INTO dim_cliente
       (id_cliente, nome, email, telefone, genero, data_nascimento, cidade, estado, data_cadastro)
VALUES (-1, 'Cliente não identificado', 'nao.informado@semcadastro.com', '00000000000',
        'Não informado', '1900-01-01', 'Não informado', 'NA', '1900-01-01');
-- ---------------------------------------------------
UPDATE fato_vendas
SET id_cliente = -1
WHERE id_cliente IS NULL;
-- ---------------------------------------------------
SELECT * 
FROM fato_vendas
WHERE id_cliente = -1;
-- ---------------------------------------------------
-- Fazendo com que o campo id_cliente(tipo Inteiro) não possa conter null
-- ---------------------------------------------------
ALTER TABLE fato_vendas
MODIFY id_cliente INT NOT NULL;
-- ---------------------------------------------------
DESCRIBE fato_vendas;
-- ---------------------------------------------------
-- Verificar a receita cujo cliente não foi identificado
-- ---------------------------------------------------
SELECT SUM(valor_total) AS receita
FROM fato_vendas
WHERE id_cliente = -1;
-- ---------------------------------------------------
