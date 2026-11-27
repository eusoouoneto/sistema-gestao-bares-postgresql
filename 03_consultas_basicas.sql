-- =====================================================
-- Projeto: Sistema de Gerenciamento de Bares
-- Banco de dados: PostgreSQL
-- Objetivo: Consultas operacionais para suporte a sistemas
-- =====================================================


-- CONSULTA 01: Identificação de pedidos abertos
-- Objetivo: acompanhar os pedidos pendentes.
-- Resultado validado: 3 registros.

SELECT *
FROM pedidos
WHERE status = 'Aberto';


-- CONSULTA 02: Análise de produtos em estoque
-- Objetivo: identificar produtos com mais de 30 unidades,
-- ordenados do maior para o menor preço.
-- Resultado validado: 3 registros.

SELECT nome_produto, preco, estoque
FROM produtos
WHERE estoque > 30
ORDER BY preco DESC;


-- CONSULTA 03: Filtragem por categoria e estoque
-- Objetivo: identificar bebidas com mais de 50 unidades
-- disponíveis em estoque.
-- Resultado validado: 2 registros.

SELECT nome_produto, preco, estoque
FROM produtos
WHERE categoria = 'Bebidas'
AND estoque > 50;


-- CONSULTA 04: Filtragem por múltiplas categorias
-- Objetivo: identificar produtos pertencentes
-- às categorias Bebidas ou Petiscos.
-- Resultado validado: 3 registros.

SELECT nome_produto, categoria, preco, estoque
FROM produtos
WHERE categoria = 'Bebidas'
OR categoria = 'Petiscos';
