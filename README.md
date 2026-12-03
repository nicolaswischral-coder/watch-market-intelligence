# Watch Market Intelligence

Projeto de análise de dados e modelagem relacional aplicado ao mercado de relógios.

[![Abrir no Google Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/nicolaswischral-coder/watch-market-intelligence/blob/main/notebooks/Watch_Market_Intelligence.ipynb)

## Sobre o projeto

O projeto parte de uma base com aproximadamente 284 mil anúncios de relógios. O objetivo foi organizar os dados em um banco relacional e usar Python e SQL para explorar volume de anúncios, preços, marcas, modelos e características dos produtos.

A ideia central foi ir além de uma planilha única: tratar os dados, separar as entidades, criar relacionamentos e usar consultas SQL para responder perguntas sobre a base.

## Tecnologias

- Python
- Pandas e NumPy
- PostgreSQL
- Supabase
- SQL
- DBeaver
- Google Colab

## Estrutura do banco

O modelo foi dividido em seis tabelas:

| Tabela | Responsabilidade |
|---|---|
| `marca` | Cadastro das marcas |
| `relogio` | Modelo, referência, tamanho, sexo e marca |
| `movimento` | Tipos de movimento |
| `material` | Materiais de caixa e pulseira |
| `condicao` | Estado de conservação |
| `anuncio` | Preço, status do preço, ano e chaves estrangeiras |

As tabelas utilizam chaves primárias e estrangeiras. Também foram definidas restrições `CHECK` para validar o status do preço e a coerência entre status e valor.

O diagrama do modelo lógico está em [`docs/modelo_logico.md`](docs/modelo_logico.md).

## O que foi feito

1. Exploração da base original com Pandas.
2. Tratamento de preços, condições, anos e campos inconsistentes.
3. Separação dos dados em seis tabelas relacionais.
4. Exportação e carga dos CSVs no PostgreSQL.
5. Validação de PKs, FKs, restrições e quantidade de registros.
6. Desenvolvimento de dez consultas SQL com filtros, agregações, `GROUP BY`, `HAVING`, `BETWEEN`, `IN`, `JOIN` e `LIKE`.

## Alguns resultados observados

- Rolex apresentou o maior volume de anúncios e o maior valor total anunciado entre as marcas analisadas.
- Richard Mille apresentou o maior preço médio na comparação selecionada.
- A faixa de preço entre 5.000 e 20.000 concentrou a maior quantidade de anúncios.
- Relógios com movimento manual apresentaram preço médio superior aos demais movimentos identificados.

Os preços são valores anunciados na base, não vendas confirmadas. A moeda original deve ser interpretada conforme a documentação da fonte; neste projeto os valores são mantidos na unidade monetária original.

## Como reproduzir

1. Baixe o arquivo `Watches.csv` no [dataset Luxury Watch Listings do Kaggle](https://www.kaggle.com/datasets/philmorekoung11/luxury-watch-listings).
2. Abra o notebook no Google Colab e envie `Watches.csv` para a sessão.
3. Execute as células de exploração e tratamento para gerar os seis CSVs.
4. Crie o schema e as tabelas usando [`sql/modelo_logico_postgresql.sql`](sql/modelo_logico_postgresql.sql), caso esteja começando com um banco vazio.
5. Importe os CSVs no PostgreSQL na ordem indicada no notebook: `marca`, `movimento`, `material`, `condicao`, `relogio` e `anuncio`.
6. Configure a conexão PostgreSQL no notebook. As credenciais são solicitadas durante a execução e não devem ser salvas no repositório.
7. Execute as dez consultas do notebook ou use os scripts da pasta [`sql/`](sql/).

## Arquivos

- [`notebooks/Watch_Market_Intelligence.ipynb`](notebooks/Watch_Market_Intelligence.ipynb): notebook completo.
- [`sql/modelo_logico_postgresql.sql`](sql/modelo_logico_postgresql.sql): criação do schema e das tabelas.
- [`sql/consultas_watch_market_intelligence.sql`](sql/consultas_watch_market_intelligence.sql): dez consultas de análise.
- [`sql/evidencias_implementacao_postgresql.sql`](sql/evidencias_implementacao_postgresql.sql): consultas para validar versão do PostgreSQL, tabelas, restrições e carga.
- [`data/README.md`](data/README.md): instruções sobre a base original.

## Fonte dos dados

[Luxury Watch Listings — Kaggle](https://www.kaggle.com/datasets/philmorekoung11/luxury-watch-listings)

A base possui 284.491 registros e 14 colunas no arquivo utilizado.
