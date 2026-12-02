-- TODOS OS PEDIDOS JUNTOS

-- ---------------------------------------------------
-- Selecionar Banco de Dados
-- ---------------------------------------------------
USE vendas_lab2_db;

-- ---------------------------------------------------
-- Pedido 1
-- ---------------------------------------------------
DESCRIBE pedidos;
SELECT * FROM produtos;
-- ---------------------------------------------------
SELECT  id_pedido,
		id_produto,
        quantidade,
        total
FROM pedidos
WHERE id_produto IN (SELECT id_produto FROM produtos WHERE preco > 25);
-- ---------------------------------------------------

-- ---------------------------------------------------
-- Pedido 2
-- ---------------------------------------------------
SELECT  tb1.nome_cliente,
		SUM(tb2.quantidade) as quantidade_total
FROM clientes as tb1

LEFT JOIN pedidos as tb2
ON tb1.id_cliente = tb2.id_cliente

GROUP BY tb1.nome_cliente
ORDER BY quantidade_total DESC;
-- ---------------------------------------------------

-- ---------------------------------------------------
-- Pedido 3
-- ---------------------------------------------------
SELECT  tb1.nome_produto,
		sum(tb2.total) AS total_vendas,
        CASE
			WHEN sum(tb2.total) > 300 THEN 'Receita Alta'
            ELSE 'Receita Baixa'
		END AS categoria_receita
FROM produtos as tb1

LEFT JOIN pedidos as tb2
ON tb1.id_produto = tb2.id_produto

GROUP BY nome_produto;
-- ---------------------------------------------------

-- ---------------------------------------------------
-- Pedido 4
-- ---------------------------------------------------
SELECT  tb1.nome_cliente,
		count(tb2.quantidade) AS total_pedidos
FROM clientes AS tb1

LEFT JOIN pedidos AS tb2
ON tb1.id_cliente = tb2.id_cliente

WHERE tb2.total > 100
GROUP BY tb1.nome_cliente
HAVING total_pedidos >= 2;
-- ---------------------------------------------------

-- ---------------------------------------------------
-- Pedido 5
-- ---------------------------------------------------
SELECT  tb1.id_pedido,
		LEFT(tb2.nome_cliente, 3) AS nome_cliente_abreviado, 
        tb3.nome_produto,
        tb1.total
FROM pedidos AS tb1

LEFT JOIN clientes AS tb2
ON tb1.id_cliente = tb2.id_cliente

LEFT JOIN produtos AS tb3
ON tb1.id_produto = tb3.id_produto

ORDER BY tb3.nome_produto;
-- ---------------------------------------------------

-- ---------------------------------------------------
-- Pedido 6
-- ---------------------------------------------------
SELECT  LOWER(tb1.nome_produto) AS nome_produto_minusculo,
		SUM(tb2.quantidade) AS quantidade_total_pedida
FROM produtos AS tb1

LEFT JOIN pedidos AS tb2
ON tb1.id_produto = tb2.id_produto

GROUP BY nome_produto_minusculo
ORDER BY nome_produto_minusculo;