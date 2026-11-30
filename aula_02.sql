-- Seleciona a Base de dados
USE db_vendas;

-- Lista todas as tabelas dentro da Base de dados
SHOW TABLES;

-- Visualiza a estrutura da tabela selecionada
DESCRIBE dim_loja;

SELECT * 
FROM dim_loja;

SELECT nome_loja, cidade 
FROM dim_loja;

SELECT nome_loja, cidade 
FROM dim_loja
WHERE cidade = 'São Paulo';

-- Mostra a collation do Banco de dados (ai, ci diz que os assentos e o maiusculo e minusculo não são sensitivos, as, cs, ambos são sensitivos)
SELECT @@collation_database;

SELECT * 
FROM dim_loja
WHERE cidade = 'São Paulo'
ORDER BY canal ASC;

SELECT * 
FROM dim_loja
WHERE cidade = 'São Paulo'
ORDER BY canal DESC;

SELECT *
FROM fato_vendas
LIMIT 5;

DESCRIBE dim_produto;

SELECT  nome_produto,
		custo,
        custo + 10 AS custo_mais_dez
FROM dim_produto
LIMIT 5;

-- Custo maior que 500
SELECT  nome_produto,
		custo,
        custo + 10 AS custo_mais_dez
FROM dim_produto
WHERE (custo + 10) > 500.00
LIMIT 50;

-- Custo menor que 500
SELECT  nome_produto,
		custo,
        custo + 10 AS custo_mais_dez
FROM dim_produto
WHERE (custo + 10) > 500.00
LIMIT 50;

-- Utilizar divisão
SELECT id_venda, quantidade,
       quantidade / 2   AS divisao,
       quantidade DIV 2 AS divisao_inteira,
       quantidade % 2   AS resto
FROM fato_vendas
LIMIT 5;

-- Utilziar diferente
SELECT nome_loja, canal
FROM dim_loja
WHERE canal <> 'Física';

-- Operadores lógicos
-- AND (E)
-- OR (OU)
-- NOT (Negação/Inversão)

-- Utilizar AND
SELECT *
FROM dim_cliente
WHERE estado = 'SP' AND genero = 'feminino';

-- Utilizar OR
SELECT *
FROM dim_cliente
WHERE estado = 'SP' OR estado = 'RJ';

-- Utilizar NOT
SELECT *
FROM dim_cliente
WHERE NOT estado = 'SP';

SELECT *
FROM dim_cliente
WHERE (estado = 'SP' OR estado = 'RJ') AND genero = 'feminino'
ORDER BY nome;

SELECT COUNT(*)
FROM dim_cliente
WHERE (estado = 'SP' OR estado = 'RJ') AND genero = 'feminino'
ORDER BY nome;

-- Utilizar IN
SELECT *
FROM dim_cliente
WHERE id_cliente IN (1, 3, 5, 50);

-- Utilizar BETWEEN
SELECT *
FROM dim_cliente
WHERE id_cliente BETWEEN 20 AND 50;

SELECT nome_loja, estado
FROM dim_loja
WHERE estado NOT IN ('SP', 'RJ', 'MG');

-- Ver dados vazios/nulos
SELECT id_venda, id_cliente, valor_total
FROM fato_vendas
WHERE id_cliente IS NULL
LIMIT 5;

-- Não dá o mesmo resultado pois NULL não é um valor e sim a falta dele
SELECT id_venda, id_cliente
FROM fato_vendas
WHERE id_cliente = NULL;

-- Utilizar LIKE (só funciona em campos VARCHAR):
-- LIKE 'MA%' -> começa com Ma;
-- LIKE '%ma%' -> ma está em qualque parte da palavra;
-- LIKE '%ma' -> termina com ma.

SELECT nome
FROM dim_cliente
WHERE nome LIKE 'ma%';

SELECT nome
FROM dim_cliente
WHERE nome LIKE '%ma%';

SELECT nome
FROM dim_cliente
WHERE nome LIKE '%ma';

-- Começa com S e tem no máximo mais 1 caractere
SELECT nome_loja, estado
FROM dim_loja
WHERE estado LIKE 'S_';

SELECT nome, telefone
FROM dim_cliente
WHERE telefone LIKE '(%'
LIMIT 5;