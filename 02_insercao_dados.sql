
-- =====================================================
-- Projeto: Sistema de Gerenciamento de Bares
-- Banco de dados: PostgreSQL
-- Objetivo: Inserção de dados fictícios para testes
-- Versão: 2.0 - Normalização de funcionários e cargos
-- =====================================================

-- 01. Cadastro de cargos

INSERT INTO cargos
(nome_cargo, salario_base)
VALUES
('Gerente de Bar', 4000.00),
('Barman', 2200.00),
('Garçom', 1800.00),
('Caixa', 2000.00);

-- 02. Cadastro de funcionários

INSERT INTO funcionarios
(nome_funcionario, cpf_funcionario, id_cargo)
VALUES
('Maria Clara', 'TESTE-001', 1),
('Carlos Eduardo Santos', 'TESTE-002', 2),
('Fernanda Oliveira Lima', 'TESTE-003', 3),
('Lucas Pereira Costa', 'TESTE-004', 3),
('Juliana Martins Rocha', 'TESTE-005', 4),
('Rafael Almeida Souza', 'TESTE-006', 2),
('Beatriz Gomes Ferreira', 'TESTE-007', 3);

-- 03. Cadastro de produtos

INSERT INTO produtos
(nome_produto, categoria, preco, estoque)
VALUES
('Chopp Pilsen 300ml', 'Bebidas', 12.00, 100),
('Caipirinha de Limão', 'Drinks', 22.00, 50),
('Porção de Batata Frita', 'Petiscos', 28.00, 30),
('Refrigerante Lata', 'Bebidas', 7.00, 80);

-- 04. Cadastro de espaços

INSERT INTO espacos
(nome_espaco, capacidade_total)
VALUES
('Espaço Interno', 40),
('Espaço Externo', 30);

-- 05. Cadastro de mesas

INSERT INTO mesas
(numero_mesa, capacidade_lugares, status, id_espaco)
VALUES
(1, 4, 'Livre', 1),
(2, 4, 'Livre', 1),
(3, 2, 'Livre', 2),
(4, 6, 'Livre', 2);

-- 06. Cadastro de pedidos

INSERT INTO pedidos
(numero_mesa, id_funcionario, status)
VALUES
(1, 3, 'Aberto'),
(2, 4, 'Aberto'),
(3, 3, 'Fechado'),
(4, 4, 'Aberto');

-- 07. Cadastro dos itens dos pedidos

INSERT INTO itens_pedido
(id_pedido, id_produto, quantidade, preco_unitario)
VALUES
(1, 1, 3, 12.00),
(1, 3, 1, 28.00),
(2, 2, 2, 22.00),
(3, 1, 4, 12.00),
(3, 4, 2, 7.00),
(4, 3, 1, 28.00),
(4, 2, 1, 22.00);
