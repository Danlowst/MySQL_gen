-- Acessar Banco de dados
USE db_vendas;

SELECT count(*)
FROM dim_cliente;

SELECT count(*) AS total_clientes_SP
FROM dim_cliente
WHERE estado = "SP";

SELECT sum(valor_total) AS receita_total
FROM fato_vendas;

SELECT sum(valor_total) AS receita_total
FROM fato_vendas
WHERE status_pedido = 'Devolvido';

DESCRIBE fato_vendas;

SELECT sum(valor_total) AS receita_total_2025
FROM fato_vendas
WHERE data_venda >= '2025-01-01'
AND   data_venda < '2026-01-01';

SELECT avg(valor_total) AS ticket_medio
FROM fato_vendas;

SELECT round(avg(valor_total), 2) AS ticket_medio
FROM fato_vendas;

SELECT  max(valor_total) AS maior_venda,
		min(valor_total) AS menor_venda
FROM fato_vendas;

SELECT count(DISTINCT id_cliente) AS qntd_clientes_compraram
FROM fato_vendas;

SELECT  estado,
		count(*) as qntd_clientes
FROM dim_cliente
GROUP BY estado
ORDER BY qntd_clientes DESC, estado ASC
LIMIT 5;

SELECT  id_loja,
		sum(valor_total) AS receita
FROM fato_vendas
GROUP BY id_loja
ORDER BY receita DESC
LIMIT 5;

SELECT  estado,
		count(*) AS qntd_clientes
FROM dim_cliente
WHERE genero = 'Feminino'
GROUP BY estado;

SELECT  estado,
		count(*) AS qntd_clientes
FROM dim_cliente
WHERE genero = 'Feminino'
GROUP BY estado
HAVING count(*) > 15
ORDER BY qntd_clientes DESC;

SELECT  estado,
		count(*) AS qntd_clientes
FROM dim_cliente
WHERE genero = 'Feminino' AND email <> ''
GROUP BY estado
HAVING count(*) > 15
ORDER BY qntd_clientes DESC;

SELECT id_loja, SUM(valor_total) AS receita
FROM fato_vendas
GROUP BY id_loja
HAVING SUM(valor_total) > 300000;

-- Teste para formatação em R$
SELECT  id_loja, 
		CONCAT('R$', FORMAT(SUM(valor_total), 2, 'pt-BR')) AS receita
FROM fato_vendas
GROUP BY id_loja
HAVING SUM(valor_total) > 300000;

select id_loja,
CONCAT('R$ ', REPLACE(REPLACE(REPLACE(FORMAT(SUM(valor_total),2),'.', '@'), ',','.'),'@',',')) as receita
FROM fato_vendas
GROUP BY id_loja
HAVING SUM(valor_total) > 300000;

-- Usando padrão alemão
SELECT  id_loja, 
		CONCAT('R$', FORMAT(SUM(valor_total), 2, 'de_DE')) AS receita
FROM fato_vendas
GROUP BY id_loja
HAVING SUM(valor_total) > 300000;

-- Teste formatação de data
SELECT  id_produto,
		date_format(data_venda, '%d/%m/%Y') AS data_venda
FROM fato_vendas
LIMIT 5;