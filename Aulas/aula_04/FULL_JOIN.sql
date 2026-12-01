-- ---------------------------------------------------
-- Selecionar Banco de Dados
-- ---------------------------------------------------
USE db_vendas;

DESCRIBE fato_vendas;

-- ---------------------------------------------------
-- FULL JOIN JOIN
-- ---------------------------------------------------

-- No MySQL não existe o FULL JOIN, porém, é possível faze-lo com a junção do 
-- LEFT e do RIGHT JOIN atráves do UNION

SELECT
	fv.id_venda,
	fv.valor_total,
	dc.nome
FROM fato_vendas AS fv 
LEFT JOIN dim_cliente AS dc
ON fv.id_cliente = dc.id_cliente

UNION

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
LEFT JOIN dim_cliente AS dc
ON fv.id_cliente = dc.id_cliente
WHERE fv.id_cliente IS NULL

UNION

SELECT
	fv.id_venda,
	fv.valor_total,
	dc.nome
FROM fato_vendas AS fv 
RIGHT JOIN dim_cliente AS dc
ON fv.id_cliente = dc.id_cliente
WHERE fv.id_cliente IS NULL;
-- ---------------------------------------------------