-- ---------------------------------------------------
-- Selecionar Banco de Dados
-- ---------------------------------------------------
USE vendas_lab2_db;

-- ---------------------------------------------------
SELECT  LOWER(tb1.nome_produto) AS nome_produto_minusculo,
		SUM(tb2.quantidade) AS quantidade_total_pedida
FROM produtos AS tb1

LEFT JOIN pedidos AS tb2
ON tb1.id_produto = tb2.id_produto

GROUP BY nome_produto_minusculo
ORDER BY nome_produto_minusculo;