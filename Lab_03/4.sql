-- ---------------------------------------------------
-- Selecionar Banco de Dados
-- ---------------------------------------------------
USE vendas_lab2_db;

-- ---------------------------------------------------
SELECT  tb1.nome_cliente,
		count(tb2.quantidade) AS total_pedidos
FROM clientes AS tb1

LEFT JOIN pedidos AS tb2
ON tb1.id_cliente = tb2.id_cliente

WHERE tb2.total > 100
GROUP BY tb1.nome_cliente
HAVING total_pedidos >= 2;