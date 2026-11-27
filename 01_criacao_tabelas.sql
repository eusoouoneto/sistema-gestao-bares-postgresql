
-- =====================================================
-- Projeto: Sistema de Gerenciamento de Bares
-- Banco de dados: PostgreSQL
-- Autor: Eraldo de Oliveira Silva Neto
-- Objetivo: Criação da estrutura do banco de dados
-- Versão: 2.0 - Normalização de funcionários e cargos
-- =====================================================

-- 01. Tabela de cargos
CREATE TABLE cargos (
    id_cargo SERIAL PRIMARY KEY,
    nome_cargo VARCHAR(50) NOT NULL,
    salario_base NUMERIC(10,2)
);

-- 02. Tabela de funcionários
CREATE TABLE funcionarios (
    id_funcionario SERIAL PRIMARY KEY,
    nome_funcionario VARCHAR(100),
    cpf_funcionario VARCHAR(100),
    id_cargo INTEGER NOT NULL,

    CONSTRAINT fk_funcionario_cargo
        FOREIGN KEY (id_cargo)
        REFERENCES cargos(id_cargo)
);

-- 03. Tabela de produtos
CREATE TABLE produtos (
    id_produto SERIAL PRIMARY KEY,
    nome_produto VARCHAR(100) NOT NULL,
    categoria VARCHAR(50),
    preco NUMERIC(10,2) NOT NULL,
    estoque INTEGER DEFAULT 0
);

-- 04. Tabela de espaços
CREATE TABLE espacos (
    id_espaco SERIAL PRIMARY KEY,
    nome_espaco VARCHAR(50) NOT NULL,
    capacidade_total INTEGER
);

-- 05. Tabela de mesas
CREATE TABLE mesas (
    id_mesa SERIAL PRIMARY KEY,
    numero_mesa INTEGER NOT NULL UNIQUE,
    capacidade_lugares INTEGER NOT NULL,
    status VARCHAR(20) DEFAULT 'Livre',
    id_espaco INTEGER NOT NULL,

    CONSTRAINT fk_espaco
        FOREIGN KEY (id_espaco)
        REFERENCES espacos(id_espaco)
);

-- 06. Tabela de pedidos
CREATE TABLE pedidos (
    id_pedido SERIAL PRIMARY KEY,
    numero_mesa INTEGER NOT NULL,
    id_funcionario INTEGER NOT NULL,
    data_hora TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'Aberto',

    CONSTRAINT fk_funcionario
        FOREIGN KEY (id_funcionario)
        REFERENCES funcionarios(id_funcionario)
);

-- 07. Tabela de itens dos pedidos
CREATE TABLE itens_pedido (
    id_item SERIAL PRIMARY KEY,
    id_pedido INTEGER NOT NULL,
    id_produto INTEGER NOT NULL,
    quantidade INTEGER NOT NULL,
    preco_unitario NUMERIC(10,2) NOT NULL,

    CONSTRAINT fk_pedido
        FOREIGN KEY (id_pedido)
        REFERENCES pedidos(id_pedido),

    CONSTRAINT fk_produto
        FOREIGN KEY (id_produto)
        REFERENCES produtos(id_produto)
);

