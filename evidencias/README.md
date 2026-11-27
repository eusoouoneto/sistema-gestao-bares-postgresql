
# Evidências de Execução SQL

## Objetivo

Documentar a execução e a validação das consultas SQL desenvolvidas no projeto Sistema de Gerenciamento de Bares, simulando demandas operacionais de suporte a sistemas.

## Ambiente de testes

- PostgreSQL 18
- pgAdmin 4
- Banco de dados: BARES
- Dados fictícios para fins educacionais
- Versão 2.0 — Normalização de funcionários e cargos

## Melhorias implementadas na versão 2.0

- Normalização da tabela de funcionários.
- Centralização dos cargos e salários na tabela cargos.
- Implementação de chave estrangeira (FOREIGN KEY).
- Relacionamento entre funcionários e cargos por meio de id_cargo.
- Remoção da coluna redundante cargo.
- Atualização das consultas envolvendo múltiplas tabelas.
- Validação dos relacionamentos e da integridade dos dados.
- Atualização das evidências de execução SQL.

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

Relacionamento entre as tabelas funcionarios, cargos e pedidos, preservando todos os funcionários, inclusive aqueles sem pedidos registrados.

**Resultado:** 9 registros retornados.

**Validação:**

- 7 funcionários cadastrados.
- 2 funcionários com pedidos.
- 5 funcionários sem pedidos.
- 4 pedidos registrados.

![Consulta 06](06_consulta_left_join.png)

### Consulta 07 - RIGHT JOIN

Identificação de todos os pedidos cadastrados, preservando os registros da tabela pedidos.

**Resultado:** 4 registros retornados.

A integridade referencial garante a associação dos pedidos aos funcionários cadastrados.

![Consulta 07](07_consulta_right_join.png)

### Consulta 08 - FULL OUTER JOIN

Auditoria completa de funcionários e pedidos, incluindo as informações de cargos provenientes da estrutura normalizada.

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

## Validação da estrutura do banco de dados

| Tabela | Quantidade de registros |
|---|---:|
| cargos | 4 |
| funcionarios | 7 |
| produtos | 4 |
| espacos | 2 |
| mesas | 4 |
| pedidos | 4 |
| itens_pedido | 7 |
| **Total** | **32** |

## Competências aplicadas

- Linguagem SQL.
- PostgreSQL.
- Modelagem de banco de dados relacional.
- Normalização de dados.
- Chaves primárias e estrangeiras.
- Integridade referencial.
- Consultas envolvendo múltiplas tabelas.
- Auditoria e validação de dados.
- Diagnóstico de erros SQL.
- Documentação técnica.
- Versionamento com GitHub.

## Conclusão

As oito consultas foram executadas e validadas no PostgreSQL, demonstrando a aplicação prática de SQL em atividades de suporte a sistemas, análise de informações, relacionamento de tabelas e auditoria de dados operacionais.

A versão 2.0 apresenta melhorias na organização dos dados, redução de redundância e integridade referencial, proporcionando uma estrutura mais consistente e facilitando a manutenção do banco de dados.

A reprodução completa da versão 2.0 em um novo ambiente permanece como etapa de validação do projeto.
