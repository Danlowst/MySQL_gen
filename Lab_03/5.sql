-- ---------------------------------------------------
-- Selecionar Banco de Dados
-- ---------------------------------------------------
USE vendas_lab2_db;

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