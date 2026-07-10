-- =========================================================
-- QA: totales por plataforma vs archivo fuente (bronze)
-- Compara la suma de inversión en la tabla final
-- contra la suma en la capa bronze de cada plataforma.
-- =========================================================

WITH bronze AS (
  SELECT 'DV360'  AS plataforma, SUM(revenue)      AS total_bronze FROM `sandbox_bi.dv360_raw`
  UNION ALL
  SELECT 'META'   AS plataforma, SUM(amount_spent) AS total_bronze FROM `sandbox_bi.meta_ads_1`
  UNION ALL
  SELECT 'TIKTOK' AS plataforma, SUM(cost)         AS total_bronze FROM `sandbox_bi.tiktok_raw`
),
final AS (
  SELECT plataforma, SUM(cost) AS total_final
  FROM `sandbox_bi.fact_campaigns_usd`
  GROUP BY plataforma
)
SELECT
  b.plataforma,
  b.total_bronze,
  f.total_final,
  ROUND(b.total_bronze - f.total_final, 2) AS diferencia
FROM bronze b
LEFT JOIN final f USING (plataforma)
ORDER BY b.plataforma;
