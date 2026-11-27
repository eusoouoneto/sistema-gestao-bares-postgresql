-- =====================================================
-- PROJETO: Sistema de Gerenciamento de Bares
-- Banco de dados: BARES
-- SGBD: PostgreSQL 18
-- Arquivo: 04_consultas_joins.sql
-- Objetivo: Relacionamento e auditoria de dados.
-- =====================================================


-- Consulta 01: Identificação dos responsáveis pelos pedidos.
-- Objetivo: relacionar pedidos aos funcionários responsáveis.
-- Técnica utilizada: INNER JOIN.
-- Resultado validado: 4 registros.

SELECT f.nome_funcionario,
       p.numero_mesa,
       p.id_pedido,
       p.status
FROM funcionarios f
INNER JOIN pedidos p
ON f.id_funcionario = p.id_funcionario;


-- Consulta 02: Auditoria de funcionários e pedidos.
-- Objetivo: identificar todos os funcionários,
-- incluindo aqueles sem pedidos registrados.
-- Técnica utilizada: LEFT JOIN.
-- Resultado validado: 9 registros.

SELECT f.nome_funcionario,
       f.cargo,
       p.id_pedido,
       p.status
FROM funcionarios f
LEFT JOIN pedidos p
ON f.id_funcionario = p.id_funcionario;


-- Consulta 03: Auditoria dos pedidos cadastrados.
-- Objetivo: identificar todos os pedidos,
-- incluindo aqueles sem funcionários associados.
-- Técnica utilizada: RIGHT JOIN.
-- Resultado validado: 4 registros.

SELECT f.nome_funcionario,
       p.numero_mesa,
       p.id_pedido,
       p.status
FROM funcionarios f
RIGHT JOIN pedidos p
ON f.id_funcionario = p.id_funcionario;


-- Consulta 04: Auditoria completa de funcionários e pedidos.
-- Objetivo: identificar todos os funcionários e pedidos,
-- independentemente da existência de correspondência.
-- Técnica utilizada: FULL OUTER JOIN.
-- Resultado validado: 9 registros.

SELECT f.nome_funcionario,
       f.cargo,
       p.id_pedido,
       p.numero_mesa,
       p.status
FROM funcionarios f
FULL OUTER JOIN pedidos p
ON f.id_funcionario = p.id_funcionario;
