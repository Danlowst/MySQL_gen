-- ---------------------------------------------------
-- Selecionar Banco de Dados
-- ---------------------------------------------------
USE vendas_lab2_db;

-- ---------------------------------------------------
SELECT  tb1.nome_produto,
		sum(tb2.total) AS total_vendas,
        CASE
			WHEN sum(tb2.total) > 300 THEN 'Receita Alta'
            ELSE 'Receita Baixa'
		END AS categoria_receita
FROM produtos as tb1

LEFT JOIN pedidos as tb2
ON tb1.id_produto = tb2.id_produto

GROUP BY nome_produto;