-- =========================================================
-- Conversión de moneda a USD usando TRM por periodo (YYYYMM)
-- Se aplica sobre la tabla unificada (union_plataformas)
-- =========================================================

CREATE OR REPLACE TABLE `sandbox_bi.fact_campaigns_usd` AS
SELECT
  plataforma,
  pais,
  advertiser,
  campaign_name,
  date_dt,
  periodo,
  currency,
  cost,
  -- Conversión a USD según moneda y periodo
  CASE
    WHEN currency = 'USD' THEN cost

    -- Conversión COP → USD
    WHEN currency = 'COP' AND periodo = '202401' THEN cost / 3900
    WHEN currency = 'COP' AND periodo = '202402' THEN cost / 3950
    WHEN currency = 'COP' AND periodo = '202403' THEN cost / 3850
    WHEN currency = 'COP' AND periodo = '202404' THEN cost / 3800
    WHEN currency = 'COP' AND periodo = '202405' THEN cost / 3780
    WHEN currency = 'COP' AND periodo = '202406' THEN cost / 4050

    -- Conversión EUR → USD
    WHEN currency = 'EUR' AND periodo = '202401' THEN cost * 1.09
    WHEN currency = 'EUR' AND periodo = '202402' THEN cost * 1.08
    WHEN currency = 'EUR' AND periodo = '202403' THEN cost * 1.09
    WHEN currency = 'EUR' AND periodo = '202404' THEN cost * 1.07
    WHEN currency = 'EUR' AND periodo = '202405' THEN cost * 1.08
    WHEN currency = 'EUR' AND periodo = '202406' THEN cost * 1.07

    -- Conversión MXN → USD
    WHEN currency = 'MXN' AND periodo BETWEEN '202401' AND '202406' THEN cost / 17.5

    -- Conversión PEN → USD
    WHEN currency = 'PEN' AND periodo BETWEEN '202401' AND '202406' THEN cost / 3.75

    ELSE NULL
  END AS cost_usd,
  impresiones,
  clicks,
  link_clicks,
  landing_page_views,
  video_views,
  conversions
FROM `sandbox_bi.union_plataformas`;
