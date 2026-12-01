-- ---------------------------------------------------
-- Selecionar Banco de Dados
-- ---------------------------------------------------
USE db_vendas;

DESCRIBE fato_vendas;

-- ---------------------------------------------------
SELECT 
	f.id_venda,
    coalesce(c.nome, 'Cliente não identificado') as cliente -- Se valor for nulo, substitui pelo valor especificado
FROM fato_vendas as f

LEFT JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente

WHERE f.id_cliente IS NULL;
-- ---------------------------------------------------
SELECT 
	f.id_venda,
    ifnull(c.nome, 'Cliente não identificado') as cliente -- Se valor for nulo, substitui pelo valor especificado
FROM fato_vendas as f

LEFT JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente

WHERE f.id_cliente IS NULL;

-- Coalesce é mais flexivel, aceita 2 ou mais argumentos, presente no SQL, primeiro não nulo em uma lista
-- Ifnull não é padrão do sql, aceita apenas 2 argumentos, exclusivo do MySQL, primeiro nao nulo entre 2 valores
-- ---------------------------------------------------
SELECT 
	f.id_venda, 
    f.valor_total, 
    l.nome_loja,
    c.nome,
    p.nome_produto
    
FROM fato_vendas AS f

INNER JOIN dim_loja AS l
ON f.id_loja = l.id_loja

INNER JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente

INNER JOIN dim_produto AS p
ON f.id_produto = p.id_produto;
-- ---------------------------------------------------
-- Receita por canal de vendas
-- ---------------------------------------------------
SELECT 
	l.canal, 
    SUM(f.valor_total) AS receita

FROM fato_vendas AS f

INNER JOIN dim_loja AS l 
ON f.id_loja = l.id_loja

GROUP BY l.canal;
-- ---------------------------------------------------
-- Quantidade de vendas, receita e ticket médio por canal
-- ---------------------------------------------------
SELECT l.canal,
       COUNT(*)                  AS qtd_vendas,
       SUM(f.valor_total)        AS receita,
       ROUND(AVG(f.valor_total), 2) AS ticket_medio

FROM fato_vendas AS f

INNER JOIN dim_loja AS l 
ON f.id_loja = l.id_loja

GROUP BY l.canal;
-- ---------------------------------------------------
-- Quantidade de vendas, receita e ticket médio por região
-- ---------------------------------------------------
SELECT 
	l.regiao,
	COUNT(*)                  AS qtd_vendas,
	SUM(f.valor_total)        AS receita,
	ROUND(AVG(f.valor_total), 2) AS ticket_medio

FROM fato_vendas AS f

INNER JOIN dim_loja AS l 
ON f.id_loja = l.id_loja

GROUP BY l.regiao
ORDER BY receita DESC;
-- ---------------------------------------------------
-- Unidades vendidas e diversidade de produtos por subcategoria
-- ---------------------------------------------------
SELECT 
	p.subcategoria,
	SUM(f.quantidade)             AS unidades_vendidas,
	COUNT(DISTINCT p.id_produto)  AS produtos_diferentes
    
FROM fato_vendas AS f

INNER JOIN dim_produto AS p 
ON f.id_produto = p.id_produto

GROUP BY p.subcategoria;
-- ---------------------------------------------------
-- Os 5 Produtos mais vendidos
-- ---------------------------------------------------
SELECT 
	p.nome_produto, 
    SUM(f.quantidade) AS unidades

FROM fato_vendas AS f

INNER JOIN dim_produto AS p 
ON f.id_produto = p.id_produto

GROUP BY p.id_produto, p.nome_produto
ORDER BY unidades DESC
LIMIT 5;
-- ---------------------------------------------------
-- Os 5 clientes que mais gastaram e quanto gastaram
-- ---------------------------------------------------
SELECT 
	c.nome, 
    SUM(f.valor_total) AS gasto_total

FROM fato_vendas AS f

INNER JOIN dim_cliente AS c 
ON f.id_cliente = c.id_cliente

GROUP BY c.id_cliente, c.nome
ORDER BY gasto_total DESC
LIMIT 5;
-- ---------------------------------------------------
-- As compras da Brenda Cassiano
-- ---------------------------------------------------
SELECT 
	f.id_venda, 
    f.valor_total, 
    c.nome,
    f.id_cliente,
    p.nome_produto
    
FROM fato_vendas AS f

INNER JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente

INNER JOIN dim_produto AS p
ON f.id_produto = p.id_produto

WHERE c.nome = 'Brenda Cassiano'
ORDER BY f.id_cliente;
-- ---------------------------------------------------
-- Olhar somente os cliente com mais de 40 compras
-- ---------------------------------------------------
SELECT 
	c.nome, 
    COUNT(*) AS compras

FROM fato_vendas AS f

INNER JOIN dim_cliente AS c 
ON f.id_cliente = c.id_cliente

GROUP BY c.id_cliente, c.nome
HAVING COUNT(*) > 40

ORDER BY compras DESC;
-- ---------------------------------------------------
-- Junção Estrela, deixa a tabela fato no CENTRO
-- ---------------------------------------------------
DESCRIBE dim_calendario;
-- ---------------------------------------------------
-- Receita da loja por ano
-- ---------------------------------------------------
SELECT 
	d.ano, 
    SUM(f.valor_total) AS receita

FROM fato_vendas AS f

INNER JOIN dim_calendario AS d 
ON f.id_data = d.id_data

GROUP BY d.ano
ORDER BY d.ano;
-- ---------------------------------------------------
-- Receita da loja por regiao e canal
-- ---------------------------------------------------
SELECT 
	l.regiao, 
    l.canal, 
    SUM(f.valor_total) AS receita

FROM fato_vendas AS f

INNER JOIN dim_loja AS l 
ON f.id_loja = l.id_loja

GROUP BY l.regiao, l.canal
ORDER BY l.regiao, receita DESC;
-- ---------------------------------------------------
