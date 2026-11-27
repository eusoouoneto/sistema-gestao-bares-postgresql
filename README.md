
# Sistema de Gerenciamento de Bares - PostgreSQL

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-18-336791?logo=postgresql&logoColor=white)
![SQL](https://img.shields.io/badge/Linguagem-SQL-blue)
![Versão](https://img.shields.io/badge/Versão-2.0-green)
![Status](https://img.shields.io/badge/Status-Em%20desenvolvimento-orange)

## Sobre o projeto

Projeto prático de banco de dados relacional desenvolvido para simular o gerenciamento operacional de bares e restaurantes, aplicando conhecimentos em SQL, PostgreSQL, modelagem de dados e suporte a sistemas.

O projeto simula situações do ambiente corporativo, envolvendo consultas operacionais, controle de estoque, gerenciamento de pedidos, cadastro de funcionários e auditoria de informações.

## Objetivo

Desenvolver e demonstrar competências práticas em:

- Modelagem de banco de dados relacional.
- Normalização de dados.
- Integridade referencial.
- Consultas SQL.
- Análise e auditoria de informações.
- Diagnóstico de inconsistências.
- Suporte técnico a sistemas.
- Documentação e versionamento de projetos.

## Tecnologias utilizadas

- PostgreSQL 18
- SQL
- pgAdmin 4
- GitHub
- Markdown

## Estrutura do banco de dados

O banco de dados é composto por sete tabelas:

| Tabela | Finalidade |
|---|---|
| funcionarios | Cadastro de funcionários |
| cargos | Gerenciamento de cargos e salários |
| produtos | Controle de produtos, preços e estoque |
| pedidos | Gerenciamento de pedidos |
| itens_pedido | Controle dos itens de cada pedido |
| mesas | Gerenciamento de mesas |
| espacos | Controle dos ambientes do estabelecimento |

## Modelagem relacional

Relacionamentos implementados:

- cargos (1:N) funcionarios
- funcionarios (1:N) pedidos
- pedidos (1:N) itens_pedido
- produtos (1:N) itens_pedido
- espacos (1:N) mesas

Os relacionamentos utilizam chaves primárias e estrangeiras para garantir a integridade referencial dos registros.

## Evolução do projeto - Versão 2.0

A versão 2.0 apresenta melhorias na estrutura do banco de dados, com foco na normalização e na redução da redundância de informações.

### Melhorias implementadas

- Normalização da tabela funcionarios.
- Centralização dos cargos e salários na tabela cargos.
- Criação da coluna id_cargo na tabela funcionarios.
- Implementação de chave estrangeira entre funcionarios e cargos.
- Migração dos dados existentes utilizando UPDATE.
- Validação dos registros antes da remoção da coluna redundante cargo.
- Atualização das consultas SQL para a nova estrutura.
- Relacionamento de três tabelas em uma mesma consulta.
- Atualização das evidências de execução.
- Utilização de ambiente de testes antes da alteração do banco principal.

### Benefícios da normalização

- Redução da redundância de dados.
- Maior consistência das informações.
- Facilidade de manutenção.
- Centralização dos salários por cargo.
- Melhoria da integridade referencial.

## Competências técnicas aplicadas

### Manipulação e estruturação de dados

- CREATE TABLE
- ALTER TABLE
- ADD COLUMN
- DROP COLUMN
- INSERT INTO
- UPDATE
- PRIMARY KEY
- FOREIGN KEY
- CONSTRAINT
- UNIQUE
- NOT NULL

### Consultas SQL

- SELECT
- WHERE
- AND
- OR
- ORDER BY
- COUNT()
- UNION ALL
- IS NULL
- IS DISTINCT FROM

### Relacionamento entre tabelas

- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- FULL OUTER JOIN
- Utilização de aliases
- Consultas envolvendo múltiplas tabelas

## Organização do repositório

| Arquivo | Descrição |
|---|---|
| 01_criacao_tabelas.sql | Criação da estrutura normalizada do banco |
| 02_insercao_dados.sql | Inserção de dados fictícios |
| 03_consultas_basicas.sql | Consultas operacionais e filtros |
| 04_consultas_joins.sql | Relacionamento e auditoria de dados |
| evidencias/ | Evidências de execução e validação das consultas |
| README.md | Documentação principal do projeto |

## Validação das consultas

| Consulta | Técnica | Registros retornados |
|---|---|---:|
| Pedidos abertos | SELECT e WHERE | 3 |
| Análise de estoque | ORDER BY | 3 |
| Categoria e estoque | AND | 2 |
| Múltiplas categorias | OR | 3 |
| Responsáveis pelos pedidos | INNER JOIN | 4 |
| Funcionários e pedidos | LEFT JOIN | 9 |
| Auditoria de pedidos | RIGHT JOIN | 4 |
| Auditoria completa | FULL OUTER JOIN | 9 |

As consultas foram executadas no PostgreSQL utilizando o pgAdmin 4.

As evidências estão disponíveis na pasta:

[Visualizar evidências de execução SQL](./evidencias/README.md)

## Validação dos registros

| Tabela | Total de registros |
|---|---:|
| cargos | 4 |
| funcionarios | 7 |
| produtos | 4 |
| pedidos | 4 |
| itens_pedido | 7 |
| mesas | 4 |
| espacos | 2 |
| **Total** | **32** |

## Aplicação no suporte de TI

O projeto simula situações relacionadas ao suporte técnico e ao suporte a sistemas, como:

- Consulta e análise de pedidos.
- Identificação de inconsistências nos registros.
- Verificação de informações de estoque.
- Identificação de funcionários sem pedidos registrados.
- Auditoria de relacionamentos entre tabelas.
- Diagnóstico de erros SQL.
- Validação de dados após alterações estruturais.
- Apoio à resolução de incidentes.
- Elaboração de relatórios operacionais.

## Como executar o projeto

1. Instalar o PostgreSQL e o pgAdmin 4.
2. Criar um banco de dados vazio.
3. Executar o arquivo 01_criacao_tabelas.sql.
4. Executar o arquivo 02_insercao_dados.sql.
5. Executar o arquivo 03_consultas_basicas.sql.
6. Executar o arquivo 04_consultas_joins.sql.
7. Comparar os resultados com as evidências disponibilizadas.

Os scripts de criação e inserção foram preparados para um banco vazio.

A reprodução integral da versão 2.0 em um novo ambiente permanece como etapa de validação.

## Próximas melhorias

- Validação integral do projeto em um banco vazio.
- Aprimoramento do relacionamento entre pedidos e mesas.
- Desenvolvimento de consultas com funções de agregação.
- Implementação de SUM, AVG, MIN e MAX.
- Utilização de GROUP BY e HAVING.
- Desenvolvimento de relatórios gerenciais.
- Implementação de regras adicionais de integridade.
- Documentação de cenários de suporte técnico.

## Privacidade dos dados

Os dados disponibilizados neste repositório são fictícios e destinados exclusivamente a fins educacionais.

Os identificadores de CPF utilizados nos scripts são representações de teste.

## Status do projeto

Versão atual: 2.0

Em desenvolvimento contínuo, com evolução progressiva das funcionalidades, consultas SQL, modelagem e documentação técnica.

## Autor

**Eraldo de Oliveira Silva Neto**

Tecnólogo em Análise e Desenvolvimento de Sistemas.

Foco profissional:

- Suporte Técnico N1
- Suporte a Sistemas
- Banco de Dados
- SQL e PostgreSQL

Projeto desenvolvido para aprendizado prático, aprimoramento profissional e composição de portfólio técnico.
