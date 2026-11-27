# Evidências de Execução SQL

## Objetivo

Documentar a execução e a validação das consultas SQL desenvolvidas no projeto Sistema de Gerenciamento de Bares, simulando demandas operacionais de suporte a sistemas.

## Ambiente de testes

- PostgreSQL 18
- pgAdmin 4
- Banco de dados: BARES
- Dados fictícios para fins educacionais

## Consultas básicas

### Consulta 01 - Pedidos abertos

Identificação dos pedidos pendentes utilizando SELECT e WHERE.

**Resultado:** 3 registros retornados.

![Consulta 01](01_consulta_pedidos_abertos.png)

### Consulta 02 - Análise de estoque

Filtragem de produtos com mais de 30 unidades em estoque, ordenados do maior para o menor preço.

**Resultado:** 3 registros retornados.

![Consulta 02](02_consulta_produtos_estoque.png)

### Consulta 03 - Categoria e estoque

Utilização do operador AND para identificar bebidas com mais de 50 unidades disponíveis.

**Resultado:** 2 registros retornados.

![Consulta 03](03_consulta_categoria_estoque.png)

### Consulta 04 - Múltiplas categorias

Utilização do operador OR para consultar produtos das categorias Bebidas ou Petiscos.

**Resultado:** 3 registros retornados.

![Consulta 04](04_consulta_multiplas_categorias.png)

## Consultas com JOINs

### Consulta 05 - INNER JOIN

Identificação dos funcionários responsáveis pelos pedidos cadastrados.

**Resultado:** 4 registros retornados.

![Consulta 05](05_consulta_inner_join.png)

### Consulta 06 - LEFT JOIN

Identificação de todos os funcionários, incluindo aqueles sem pedidos registrados.

**Resultado:** 9 registros retornados.

![Consulta 06](06_consulta_left_join.png)

### Consulta 07 - RIGHT JOIN

Identificação de todos os pedidos, incluindo aqueles que eventualmente não possuam funcionários associados.

**Resultado:** 4 registros retornados.

![Consulta 07](07_consulta_right_join.png)

### Consulta 08 - FULL OUTER JOIN

Auditoria completa de funcionários e pedidos, preservando os registros de ambas as tabelas.

**Resultado:** 9 registros retornados.

![Consulta 08](08_consulta_full_outer_join.png)

## Resumo dos testes

| Consulta | Técnica utilizada | Registros | Status |
|---|---|---:|---|
| 01 | SELECT e WHERE | 3 | Validado |
| 02 | ORDER BY | 3 | Validado |
| 03 | AND | 2 | Validado |
| 04 | OR | 3 | Validado |
| 05 | INNER JOIN | 4 | Validado |
| 06 | LEFT JOIN | 9 | Validado |
| 07 | RIGHT JOIN | 4 | Validado |
| 08 | FULL OUTER JOIN | 9 | Validado |

## Conclusão

As oito consultas foram executadas e validadas no PostgreSQL, demonstrando a aplicação prática de SQL em atividades de suporte a sistemas, análise de informações, relacionamento de tabelas e auditoria de dados operacionais.

A reprodução completa do banco de dados em um novo ambiente permanece como etapa de validação do projeto.
