-- ---------------------------------------------------
-- Selecionar Banco de Dados
-- ---------------------------------------------------
USE db_vendas;

-- ---------------------------------------------------
SELECT  nome, 
		email, 
		telefone, 
		data_cadastro         
FROM dim_cliente 
LIMIT 10;

DESCRIBE dim_cliente;
-- ---------------------------------------------------
SELECT  nome_produto, 
		categoria, 
        preco_lista 
FROM dim_produto
LIMIT 10;

DESCRIBE dim_produto;
-- ---------------------------------------------------
-- Funções de Texto
-- ---------------------------------------------------
SELECT  nome, 
		LOWER(NOme) AS Nome_minusculo,
        UPPER(NOme) AS Nome_maiusculo
FROM Dim_cliente
LIMIT 10;
-- ---------------------------------------------------
SELECT  CONCAT('[', Nome, ']') AS Antes,
        CONCAT('[', TRIM(NOme), ']') AS Depois
FROM Dim_cliente
WHERE Nome <> TRIM(NOme)
LIMIT 10;
-- ---------------------------------------------------
SELECT  nome_produto,
		LEFT(NOme_produto, 8) AS Codigo,
        RIGHT(NOme_produto, 5) AS Ultimos_5
FROM Dim_produto
LIMIT 10;
-- ---------------------------------------------------
SELECT  nome_produto,
		POSITION(' ' IN Nome_produto) AS Posicao_espaco,
        SUBSTRING(NOme_produto, 10) AS Nome_sem_codigo
FROM Dim_produto
LIMIT 10;
-- ---------------------------------------------------
SELECT  nome_produto,
		POSITION(' ' IN Nome_produto) AS Posicao_espaco,
        SUBSTRING(NOme_produto, POSITION(' ' IN Nome_produto)) AS Nome_sem_codigo
FROM Dim_produto
LIMIT 10;
-- ---------------------------------------------------
SELECT  nome_produto, 
		preco_lista 
FROM dim_produto 

ORDER BY preco_lista DESC 
LIMIT 100;
-- ---------------------------------------------------
-- Converter numeros em string para decimal
-- ---------------------------------------------------
SELECT  nome_produto, 
		CAST(preco_lista AS DECIMAL (10,2)) AS preco   
FROM dim_produto 

ORDER BY preco DESC 
LIMIT 100;
-- ---------------------------------------------------
-- Converter data em string para date
-- ---------------------------------------------------
SELECT  data_cadastro, 
		CAST(data_cadastro AS DATE) AS cadastro_como_data
FROM dim_cliente
LIMIT 3;
-- ---------------------------------------------------
-- Utilizar funções de data
-- ---------------------------------------------------
SELECT  data_venda,
		NOW() AS agora,
        CURDATE() AS hoje, -- Somente data
        DATEDIFF(CURDATE(), data_venda) AS dias_desde_venda
FROM fato_vendas
LIMIT 10;
-- ---------------------------------------------------
SELECT  data_venda, 
		YEAR(data_venda) AS ano,
        MONTH(data_venda) AS mes,
        DAY(data_venda) as dia
FROM fato_vendas
LIMIT 10;
-- ---------------------------------------------------
SELECT  data_venda, 
		DATE_FORMAT(data_venda, '%d/%m/%Y') AS data_brasileira
FROM fato_vendas
LIMIT 10;
-- ---------------------------------------------------
-- Formatar numeros
-- ---------------------------------------------------
SELECT  valor_total, 
		FORMAT(valor_total, 2) AS valor_formatado -- delimitando em 2 casas decimais
FROM fato_vendas
LIMIT 5;
-- ---------------------------------------------------