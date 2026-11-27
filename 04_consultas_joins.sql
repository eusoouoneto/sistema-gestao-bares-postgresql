-- =====================================================
-- PROJETO: Sistema de Gerenciamento de Bares
-- Banco de dados: BARES
-- SGBD: PostgreSQL 18
-- Arquivo: 04_consultas_joins.sql
-- Objetivo: Relacionamento e auditoria de dados.
-- Versão: 2.0 - Adequação à estrutura normalizada.
-- =====================================================


-- Consulta 01: Identificação dos responsáveis pelos pedidos.
-- Objetivo: relacionar pedidos aos funcionários responsáveis.
-- Técnica utilizada: INNER JOIN.
-- Resultado esperado: 4 registros.

SELECT f.nome_funcionario,
       p.numero_mesa,
       p.id_pedido,
       p.status
FROM funcionarios f
INNER JOIN pedidos p
ON f.id_funcionario = p.id_funcionario;


-- Consulta 02: Auditoria de funcionários e pedidos.
-- Objetivo: identificar todos os funcionários e seus cargos,
-- incluindo aqueles sem pedidos registrados.
-- Técnica utilizada: LEFT JOIN com três tabelas.
-- Resultado validado: 9 registros.

SELECT f.nome_funcionario,
       c.nome_cargo,
       p.id_pedido,
       p.status
FROM funcionarios f
LEFT JOIN cargos c
ON f.id_cargo = c.id_cargo
LEFT JOIN pedidos p
ON f.id_funcionario = p.id_funcionario;


-- Consulta 03: Auditoria dos pedidos cadastrados.
-- Objetivo: identificar todos os pedidos,
-- preservando os registros da tabela pedidos.
-- Técnica utilizada: RIGHT JOIN.
-- Resultado esperado: 4 registros.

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
-- Técnica utilizada: LEFT JOIN e FULL OUTER JOIN.
-- Resultado validado: 9 registros.

SELECT f.nome_funcionario,
       c.nome_cargo,
       p.id_pedido,
       p.numero_mesa,
       p.status
FROM funcionarios f
LEFT JOIN cargos c
ON f.id_cargo = c.id_cargo
FULL OUTER JOIN pedidos p
ON f.id_funcionario = p.id_funcionario;
