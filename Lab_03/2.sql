-- ---------------------------------------------------
-- Selecionar Banco de Dados
-- ---------------------------------------------------
USE vendas_lab2_db;

-- ---------------------------------------------------
SELECT  tb1.nome_cliente,
		SUM(tb2.quantidade) as quantidade_total
FROM clientes as tb1

LEFT JOIN pedidos as tb2
ON tb1.id_cliente = tb2.id_cliente

GROUP BY tb1.nome_cliente
ORDER BY quantidade_total DESC;
