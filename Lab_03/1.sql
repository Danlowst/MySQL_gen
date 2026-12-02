-- ---------------------------------------------------
-- Selecionar Banco de Dados
-- ---------------------------------------------------
USE vendas_lab2_db;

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