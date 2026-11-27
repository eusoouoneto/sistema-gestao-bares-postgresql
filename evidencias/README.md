# Evidências de execução SQL

## Objetivo

Documentar a execução e a validação das consultas SQL
desenvolvidas no projeto Sistema de Gerenciamento de Bares,
simulando demandas operacionais de suporte a sistemas.

## Ambiente de testes

- PostgreSQL 18
- pgAdmin 4
- Banco de dados: BARES
- Dados fictícios para fins educacionais

## Consulta 01 - Pedidos abertos

Identificação dos pedidos pendentes utilizando SELECT e WHERE.

**Resultado:** 3 registros retornados.

![Consulta 01](01_consulta_pedidos_abertos.png)

## Consulta 02 - Análise de estoque

Filtragem de produtos com mais de 30 unidades em estoque,
ordenados do maior para o menor preço.

**Resultado:** 3 registros retornados.

![Consulta 02](02_consulta_produtos_estoque.png)

## Consulta 03 - Categoria e estoque

Utilização do operador AND para filtrar bebidas
com mais de 50 unidades disponíveis.

**Resultado:** 2 registros retornados.

![Consulta 03](03_consulta_categoria_estoque.png)

## Consulta 04 - Múltiplas categorias

Utilização do operador OR para consultar produtos
das categorias Bebidas ou Petiscos.

**Resultado:** 3 registros retornados.

![Consulta 04](04_consulta_multiplas_categorias.png)

## Conclusão

As quatro consultas foram executadas e validadas
no PostgreSQL, demonstrando a aplicação prática
de comandos SQL em demandas de suporte a sistemas.
