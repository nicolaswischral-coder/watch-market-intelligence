-- Watch Market Intelligence | 10 consultas SQL
-- PostgreSQL | Schema: watch_market_intelligence
-- Todas têm WHERE, não usam SELECT * e usam JOIN explícito.

-- Consulta 01 — Quais marcas têm mais anúncios?
SELECT m.nome_marca,
       COUNT(a.id_anuncio) AS total_anuncios
FROM watch_market_intelligence.marca m
INNER JOIN watch_market_intelligence.relogio r ON r.id_marca = m.id_marca
INNER JOIN watch_market_intelligence.anuncio a ON a.id_relogio = r.id_relogio
WHERE a.status_preco = 'Informado'
GROUP BY m.nome_marca
ORDER BY total_anuncios DESC;

-- Consulta 02 — Quais modelos aparecem mais?
SELECT m.nome_marca,
       r.modelo,
       COUNT(a.id_anuncio) AS total_anuncios,
       ROUND(AVG(a.preco), 2) AS preco_medio
FROM watch_market_intelligence.marca m
INNER JOIN watch_market_intelligence.relogio r ON r.id_marca = m.id_marca
INNER JOIN watch_market_intelligence.anuncio a ON a.id_relogio = r.id_relogio
WHERE a.status_preco = 'Informado'
  AND r.modelo IS NOT NULL
  AND TRIM(r.modelo) <> ''
GROUP BY m.nome_marca, r.modelo
HAVING COUNT(a.id_anuncio) >= 100
ORDER BY total_anuncios DESC
LIMIT 20;

-- Consulta 03 — Quais marcas concentram maior valor anunciado?
SELECT m.nome_marca,
       COUNT(a.id_anuncio) AS total_anuncios,
       ROUND(AVG(a.preco), 2) AS preco_medio,
       ROUND(SUM(a.preco), 2) AS valor_total
FROM watch_market_intelligence.marca m
INNER JOIN watch_market_intelligence.relogio r ON r.id_marca = m.id_marca
INNER JOIN watch_market_intelligence.anuncio a ON a.id_relogio = r.id_relogio
WHERE a.status_preco = 'Informado'
GROUP BY m.nome_marca
HAVING COUNT(a.id_anuncio) >= 100
ORDER BY valor_total DESC;

-- Consulta 04 — Como os anúncios se dividem por faixa de preço?
SELECT CASE
           WHEN preco < 1000 THEN 'Até 1.000'
           WHEN preco BETWEEN 1000 AND 4999.99 THEN '1.000 a 4.999,99'
           WHEN preco BETWEEN 5000 AND 19999.99 THEN '5.000 a 19.999,99'
           WHEN preco BETWEEN 20000 AND 100000 THEN '20.000 a 100.000'
           ELSE 'Acima de 100.000'
       END AS faixa_preco,
       COUNT(id_anuncio) AS total_anuncios,
       ROUND(AVG(preco), 2) AS preco_medio
FROM watch_market_intelligence.anuncio
WHERE status_preco = 'Informado'
GROUP BY CASE
             WHEN preco < 1000 THEN 'Até 1.000'
             WHEN preco BETWEEN 1000 AND 4999.99 THEN '1.000 a 4.999,99'
             WHEN preco BETWEEN 5000 AND 19999.99 THEN '5.000 a 19.999,99'
             WHEN preco BETWEEN 20000 AND 100000 THEN '20.000 a 100.000'
             ELSE 'Acima de 100.000'
         END
ORDER BY MIN(preco);

-- Consulta 05 — Qual movimento aparece mais?
SELECT mv.tipo_movimento,
       COUNT(a.id_anuncio) AS total_anuncios,
       ROUND(AVG(a.preco), 2) AS preco_medio
FROM watch_market_intelligence.movimento mv
INNER JOIN watch_market_intelligence.anuncio a ON a.id_movimento = mv.id_movimento
WHERE a.status_preco = 'Informado'
GROUP BY mv.tipo_movimento
ORDER BY total_anuncios DESC;

-- Consulta 06 — Quais materiais de caixa aparecem mais?
SELECT m.descricao_material,
       COUNT(a.id_anuncio) AS total_anuncios,
       ROUND(AVG(a.preco), 2) AS preco_medio
FROM watch_market_intelligence.material m
INNER JOIN watch_market_intelligence.anuncio a ON a.id_material_caixa = m.id_material
WHERE a.status_preco = 'Informado'
GROUP BY m.descricao_material
ORDER BY total_anuncios DESC;

-- Consulta 07 — A condição do relógio aparece relacionada ao preço?
SELECT c.descricao_condicao,
       COUNT(a.id_anuncio) AS total_anuncios,
       ROUND(AVG(a.preco), 2) AS preco_medio
FROM watch_market_intelligence.condicao c
INNER JOIN watch_market_intelligence.anuncio a ON a.id_condicao = c.id_condicao
WHERE a.status_preco = 'Informado'
GROUP BY c.descricao_condicao
ORDER BY preco_medio DESC;

-- Consulta 08 — Quais marcas aparecem entre 20.000 e 100.000?
SELECT m.nome_marca,
       COUNT(a.id_anuncio) AS total_anuncios,
       ROUND(AVG(a.preco), 2) AS preco_medio
FROM watch_market_intelligence.marca m
INNER JOIN watch_market_intelligence.relogio r ON r.id_marca = m.id_marca
INNER JOIN watch_market_intelligence.anuncio a ON a.id_relogio = r.id_relogio
WHERE a.status_preco = 'Informado'
  AND a.preco BETWEEN 20000 AND 100000
GROUP BY m.nome_marca
HAVING COUNT(a.id_anuncio) >= 50
ORDER BY total_anuncios DESC;

-- Consulta 09 — Quais modelos têm o nome Submariner?
SELECT m.nome_marca,
       r.modelo,
       COUNT(a.id_anuncio) AS total_anuncios,
       ROUND(AVG(a.preco), 2) AS preco_medio
FROM watch_market_intelligence.marca m
INNER JOIN watch_market_intelligence.relogio r ON r.id_marca = m.id_marca
INNER JOIN watch_market_intelligence.anuncio a ON a.id_relogio = r.id_relogio
WHERE a.status_preco = 'Informado'
  AND r.modelo LIKE '%Submariner%'
GROUP BY m.nome_marca, r.modelo
ORDER BY total_anuncios DESC;

-- Consulta 10 — Como se comparam cinco marcas?
SELECT m.nome_marca,
       COUNT(a.id_anuncio) AS total_anuncios,
       ROUND(AVG(a.preco), 2) AS preco_medio,
       ROUND(MIN(a.preco), 2) AS menor_preco,
       ROUND(MAX(a.preco), 2) AS maior_preco
FROM watch_market_intelligence.marca m
INNER JOIN watch_market_intelligence.relogio r ON r.id_marca = m.id_marca
INNER JOIN watch_market_intelligence.anuncio a ON a.id_relogio = r.id_relogio
WHERE a.status_preco = 'Informado'
  AND m.nome_marca IN ('Rolex', 'Omega', 'Patek Philippe', 'Audemars Piguet', 'Richard Mille')
GROUP BY m.nome_marca
ORDER BY preco_medio DESC;
