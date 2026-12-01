-- ---------------------------------------------------
-- Selecionar Banco de Dados
-- ---------------------------------------------------
USE db_vendas;

DESCRIBE fato_vendas;

-- ---------------------------------------------------
-- INNER JOIN
-- ---------------------------------------------------
SELECT
	fato_vendas.id_venda,
	fato_vendas.valor_total,
	dim_loja.nome_loja

FROM fato_vendas 

INNER JOIN dim_loja
ON fato_vendas.id_loja = dim_loja.id_loja
-- A chave estrangeira é a da esquerda e a chave primária é a da direita

LIMIT 10;
-- ---------------------------------------------------
SELECT *

FROM fato_vendas 

INNER JOIN dim_loja
ON fato_vendas.id_loja = dim_loja.id_loja

LIMIT 10;
-- ---------------------------------------------------
SELECT
	fv.id_venda,
	fv.valor_total,
	dl.nome_loja

FROM fato_vendas AS fv

INNER JOIN dim_loja AS dl
ON fv.id_loja = dl.id_loja

LIMIT 10;
-- ---------------------------------------------------
SELECT
	fv.id_venda,
	fv.valor_total,
	dc.nome

FROM fato_vendas AS fv 

INNER JOIN dim_cliente AS dc
ON fv.id_cliente = dc.id_cliente;
-- ---------------------------------------------------
SELECT
	fv.id_venda,
	fv.valor_total,
	dl.nome_loja

FROM fato_vendas AS fv

INNER JOIN dim_loja AS dl
ON fv.id_loja = dl.id_loja

WHERE dl.canal = 'Online';
-- ---------------------------------------------------