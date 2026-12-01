-- ---------------------------------------------------
-- Selecionar Banco de Dados
-- ---------------------------------------------------
USE db_vendas;

-- ---------------------------------------------------
-- SUBQUERY - Uma consulta dentro de Outra consulta
-- ---------------------------------------------------
SELECT id_venda, valor_total
FROM fato_vendas
WHERE valor_total > (
	SELECT AVG(valor_total)
	FROM fato_vendas)
LIMIT 10;
-- ---------------------------------------------------
SELECT id_cliente, nome
FROM dim_cliente
WHERE id_cliente IN (
	SELECT id_cliente 
	FROM fato_vendas 
	WHERE preco_unitario > 5000);
-- ---------------------------------------------------
-- EXISTS - Checa apenas se existe
-- ---------------------------------------------------
SELECT  c.id_cliente,
		c.nome
FROM dim_cliente AS c
WHERE EXISTS (
	SELECT 1
    FROM fato_vendas AS f
    WHERE f.id_cliente = c.id_cliente
    AND f.status_pedido = 'Devolvido')
ORDER BY id_cliente;
-- ---------------------------------------------------
SELECT  c.id_cliente,
		c.nome
FROM dim_cliente AS c
WHERE NOT EXISTS (
	SELECT 1
    FROM fato_vendas AS f
    WHERE f.id_cliente = c.id_cliente
    AND f.status_pedido = 'Devolvido')
ORDER BY id_cliente;
-- ---------------------------------------------------
SELECT id_cliente, SUM(valor_total) AS gasto_total
FROM fato_vendas
WHERE id_cliente IS NOT NULL
GROUP BY id_cliente
HAVING SUM(valor_total) > (SELECT SUM(valor_total)
                           FROM fato_vendas
                           WHERE id_cliente = 1)
ORDER BY gasto_total DESC
LIMIT 5;
-- ---------------------------------------------------
-- ALGUNS TESTES
-- ---------------------------------------------------

-- Moderno - CTE - Common Table Expressions (MySQL 8)
-- Construir a lista com o total de vendas de cada loja
WITH receita_loja AS (
  SELECT id_loja,
         SUM(valor_total) AS receita
  FROM fato_vendas
  GROUP BY id_loja
),
-- Ranking em ordem crescente e descrescente
ranqueado AS (
  SELECT id_loja,
         receita,
         ROW_NUMBER() OVER (ORDER BY receita DESC) AS pos_maior,
         ROW_NUMBER() OVER (ORDER BY receita ASC)  AS pos_menor
  FROM receita_loja
)

-- Seleciona os 5 maiores e os 5 menores
SELECT id_loja,
       receita,
       CASE WHEN pos_maior <= 5 THEN 'Top 5 maiores' ELSE 'Top 5 menores' END AS ranking
FROM ranqueado
WHERE pos_maior <= 5 OR pos_menor <= 5
ORDER BY receita DESC;

DESCRIBE dim_loja;
-- ---------------------------------------------------
-- Usando UNION
-- ---------------------------------------------------
(
  SELECT l.id_loja,
         l.nome_loja,
         SUM(f.valor_total) AS receita,
         'Top 5 maiores' AS ranking
  FROM fato_vendas AS f
  JOIN dim_loja AS l
    ON l.id_loja = f.id_loja
  GROUP BY l.id_loja, l.nome_loja
  ORDER BY receita DESC
  LIMIT 5
)
UNION
(
  SELECT l.id_loja,
         l.nome_loja,
         SUM(f.valor_total) AS receita,
         'Top 5 menores' AS ranking
  FROM fato_vendas AS f
  JOIN dim_loja AS l
    ON l.id_loja = f.id_loja
  GROUP BY l.id_loja, l.nome_loja
  ORDER BY receita ASC
  LIMIT 5
)
ORDER BY ranking, receita DESC;
-- ---------------------------------------------------
-- Maior que qualquer 1
-- ---------------------------------------------------
SELECT nome_produto, custo
FROM dim_produto
WHERE subcategoria = 'Calçados'
  AND custo > ANY ( SELECT custo 
					FROM dim_produto 
                    WHERE subcategoria = 'Livros');
-- ---------------------------------------------------
-- Maior que todos
-- ---------------------------------------------------
SELECT nome_produto, custo
FROM dim_produto
WHERE subcategoria = 'Calçados'
  AND custo > ALL ( SELECT custo 
					FROM dim_produto 
                    WHERE subcategoria = 'Livros');
-- ---------------------------------------------------