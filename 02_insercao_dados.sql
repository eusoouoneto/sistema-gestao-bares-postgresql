-- =====================================================
-- Projeto: Sistema de Gerenciamento de Bares
-- Banco de dados: PostgreSQL
-- Objetivo: Inserção de dados fictícios para testes
-- =====================================================

-- 01. Cadastro de funcionários

INSERT INTO funcionarios
(nome_funcionario, cpf_funcionario, cargo)
VALUES
('Maria Clara', 'TESTE-001', 'Gerente de Bar'),
('Carlos Eduardo Santos', 'TESTE-002', 'Barman'),
('Fernanda Oliveira Lima', 'TESTE-003', 'Garçom'),
('Lucas Pereira Costa', 'TESTE-004', 'Garçom'),
('Juliana Martins Rocha', 'TESTE-005', 'Caixa'),
('Rafael Almeida Souza', 'TESTE-006', 'Barman'),
('Beatriz Gomes Ferreira', 'TESTE-007', 'Garçom');

-- 02. Cadastro de produtos

INSERT INTO produtos
(nome_produto, categoria, preco, estoque)
VALUES
('Chopp Pilsen 300ml', 'Bebidas', 12.00, 100),
('Caipirinha de Limão', 'Drinks', 22.00, 50),
('Porção de Batata Frita', 'Petiscos', 28.00, 30),
('Refrigerante Lata', 'Bebidas', 7.00, 80);

-- 03. Cadastro de espaços

INSERT INTO espacos
(nome_espaco, capacidade_total)
VALUES
('Espaço Interno', 40),
('Espaço Externo', 30);

-- 04. Cadastro de mesas

INSERT INTO mesas
(numero_mesa, capacidade_lugares, status, id_espaco)
VALUES
(1, 4, 'Livre', 1),
(2, 4, 'Livre', 1),
(3, 2, 'Livre', 2),
(4, 6, 'Livre', 2);

-- 05. Cadastro de pedidos

INSERT INTO pedidos
(numero_mesa, id_funcionario, status)
VALUES
(1, 3, 'Aberto'),
(2, 4, 'Aberto'),
(3, 3, 'Fechado'),
(4, 4, 'Aberto');

-- 06. Cadastro dos itens dos pedidos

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
