-- Watch Market Intelligence | Evidências da implementação PostgreSQL
-- Executar conectado ao banco utilizado no projeto.

-- 1. Identificação do servidor PostgreSQL
SELECT
    version() AS versao_postgresql,
    current_database() AS banco_utilizado,
    current_user AS usuario_conectado
WHERE current_setting('server_version') IS NOT NULL;

-- 2. Tabelas existentes no schema do projeto
SELECT
    table_name
FROM information_schema.tables
WHERE table_schema = 'watch_market_intelligence'
  AND table_type = 'BASE TABLE'
ORDER BY table_name;

-- 3. Chaves primárias, estrangeiras e regras CHECK
SELECT
    table_name,
    constraint_name,
    constraint_type
FROM information_schema.table_constraints
WHERE constraint_schema = 'watch_market_intelligence'
  AND constraint_type IN ('PRIMARY KEY', 'FOREIGN KEY', 'CHECK')
ORDER BY table_name, constraint_type, constraint_name;

-- 4. Quantidade de registros por tabela
SELECT COUNT(id_marca) AS total_registros
FROM watch_market_intelligence.marca
WHERE id_marca IS NOT NULL;

SELECT COUNT(id_movimento) AS total_registros
FROM watch_market_intelligence.movimento
WHERE id_movimento IS NOT NULL;

SELECT COUNT(id_material) AS total_registros
FROM watch_market_intelligence.material
WHERE id_material IS NOT NULL;

SELECT COUNT(id_condicao) AS total_registros
FROM watch_market_intelligence.condicao
WHERE id_condicao IS NOT NULL;

SELECT COUNT(id_relogio) AS total_registros
FROM watch_market_intelligence.relogio
WHERE id_relogio IS NOT NULL;

SELECT COUNT(id_anuncio) AS total_registros
FROM watch_market_intelligence.anuncio
WHERE id_anuncio IS NOT NULL;
