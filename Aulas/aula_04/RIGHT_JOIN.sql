-- ---------------------------------------------------
-- Selecionar Banco de Dados
-- ---------------------------------------------------
USE db_vendas;

DESCRIBE fato_vendas;

-- ---------------------------------------------------
-- RIGHT JOIN
-- ---------------------------------------------------
SELECT
	fv.id_venda,
	fv.valor_total,
	dc.nome

FROM fato_vendas AS fv 

RIGHT JOIN dim_cliente AS dc
ON fv.id_cliente = dc.id_cliente;
-- ---------------------------------------------------
SELECT
	fv.id_venda,
	fv.valor_total,
	dc.nome

FROM fato_vendas AS fv 

RIGHT JOIN dim_cliente AS dc
ON fv.id_cliente = dc.id_cliente

WHERE fv.id_cliente IS NULL;
-- ---------------------------------------------------
SELECT f.id_venda, f.valor_total, c.nome
FROM fato_vendas AS f LEFT JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente
WHERE c.id_cliente IS NULL
UNION
SELECT f.id_venda, f.valor_total, c.nome
FROM fato_vendas AS f RIGHT JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente
WHERE f.id_venda IS NULL;
-- ---------------------------------------------------