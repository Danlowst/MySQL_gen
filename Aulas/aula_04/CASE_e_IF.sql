-- ---------------------------------------------------
-- Selecionar Banco de Dados
-- ---------------------------------------------------
USE db_vendas;

-- ---------------------------------------------------
SELECT
	id_venda,
    valor_total
FROM fato_vendas
LIMIT 10;
-- ---------------------------------------------------
-- CASE WHEN
-- ---------------------------------------------------
SELECT	id_venda, valor_total,
	CASE
		WHEN valor_total >= 1000 THEN 'Alto Valor'
		ELSE 'Normal'
	END AS faixa_valor
FROM fato_vendas
LIMIT 10;
-- ---------------------------------------------------
SELECT	id_venda, valor_total,
	CASE
		WHEN valor_total >= 1000 THEN 'Alto Valor'
        WHEN valor_total >= 200 THEN 'Médio Valor'
		ELSE 'Normal'
	END AS faixa_valor
FROM fato_vendas
LIMIT 10;
-- ---------------------------------------------------
SELECT id_venda, status_pedido, valor_total,
       CASE
         WHEN status_pedido = 'Devolvido' AND valor_total >= 1000 THEN 'Devolução grande'
         WHEN status_pedido = 'Devolvido' THEN 'Devolução'
         ELSE 'Venda mantida'
       END AS situacao
FROM fato_vendas
LIMIT 10;
-- ---------------------------------------------------
-- Se canal for online, mostre digital, se for app, mostre digital, se for fisico, mostre presencial
-- ---------------------------------------------------
SELECT nome_loja, canal,
	CASE canal
		WHEN 'Online' THEN 'Digital'
		WHEN 'App' THEN 'Digital'
		WHEN 'Fisica' THEN 'Presencial'
	END AS tipo_de_venda
FROM dim_loja
LIMIT 10;
-- ---------------------------------------------------
SELECT nome_loja, canal,
	CASE
		WHEN canal IN ('Online','App') THEN 'Digital'
		ELSE 'Presencial'
	END AS tipo_de_venda
FROM dim_loja
LIMIT 10;
-- ---------------------------------------------------
-- IF
-- ---------------------------------------------------
SELECT id_venda, valor_total,
	IF(valor_total >= 1000, 'Alto Valor', 'Normal') AS faixa_valor
FROM fato_vendas
LIMIT 10;
-- ---------------------------------------------------
-- IF dentro de IF
-- ---------------------------------------------------
SELECT id_venda, valor_total,
	IF(valor_total >= 1000, 'Alto Valor', IF(valor_total >= 200, 'Médio Valor', 'Normal')) AS faixa_valor
FROM fato_vendas
LIMIT 10;
-- ---------------------------------------------------
-- IF NULL
-- ---------------------------------------------------
SELECT id_venda,
	IFNULL(id_cliente, 0) AS id_cliente_ou_zero
FROM fato_vendas
ORDER BY id_cliente
LIMIT 10;
-- ---------------------------------------------------
-- CASE Dentro de CASE
-- ---------------------------------------------------
SELECT id_venda, status_pedido, valor_total,
       CASE
         WHEN status_pedido = 'Entregue' THEN
              CASE
                WHEN valor_total >= 1000 THEN 'Entregue - alto valor'
                ELSE 'Entregue - valor normal'
              END
         ELSE 'Devolvido'
       END AS classificacao
FROM fato_vendas
LIMIT 10;
-- ---------------------------------------------------
-- CASE no ORDER BY
-- ---------------------------------------------------
SELECT nome_loja, canal
FROM dim_loja
ORDER BY CASE canal
           WHEN 'Online' THEN 1
           WHEN 'App'    THEN 2
           ELSE 3
         END,
         nome_loja
LIMIT 6;
-- ---------------------------------------------------