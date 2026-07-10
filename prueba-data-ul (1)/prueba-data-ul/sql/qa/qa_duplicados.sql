-- =========================================================
-- QA: detección de registros duplicados
-- Regla: no debe existir más de un registro por
--        plataforma + campaign_name + date_dt
-- =========================================================

SELECT
  plataforma,
  campaign_name,
  date_dt,
  COUNT(*) AS repetidos
FROM `sandbox_bi.fact_campaigns_usd`
GROUP BY plataforma, campaign_name, date_dt
HAVING COUNT(*) > 1
ORDER BY repetidos DESC;
