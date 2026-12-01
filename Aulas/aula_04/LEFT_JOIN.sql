-- ---------------------------------------------------
-- Selecionar Banco de Dados
-- ---------------------------------------------------
USE db_vendas;

DESCRIBE fato_vendas;

-- ---------------------------------------------------
-- LEFT JOIN
-- ---------------------------------------------------
SELECT
	fv.id_venda,
	fv.valor_total,
	dc.nome

FROM fato_vendas AS fv 

LEFT JOIN dim_cliente AS dc
ON fv.id_cliente = dc.id_cliente
-- A tabela de chave primária sempre é à direita e a chave secundária é à esquerda

WHERE dc.id_cliente IS NOT NULL;
-- ---------------------------------------------------
SELECT
	fv.id_venda,
	fv.valor_total,
	dc.nome

FROM fato_vendas AS fv 

LEFT JOIN dim_cliente AS dc
ON fv.id_cliente = dc.id_cliente

WHERE dc.id_cliente IS NULL;
-- ---------------------------------------------------