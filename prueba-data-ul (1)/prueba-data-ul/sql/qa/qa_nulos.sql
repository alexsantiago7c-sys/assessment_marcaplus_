-- =========================================================
-- QA: conteo de nulos en campos clave
-- =========================================================

SELECT
  plataforma,
  COUNTIF(pais IS NULL OR pais = 'OTRO')     AS pais_nulo,
  COUNTIF(date_dt IS NULL)                   AS fecha_nula,
  COUNTIF(currency IS NULL)                  AS currency_nula,
  COUNTIF(cost IS NULL)                      AS cost_nulo,
  COUNTIF(cost_usd IS NULL)                  AS cost_usd_nulo,
  COUNT(*)                                   AS total_registros
FROM `sandbox_bi.fact_campaigns_usd`
GROUP BY plataforma
ORDER BY plataforma;
