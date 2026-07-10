-- =========================================================
-- Unión de plataformas sobre la capa BRONZE
-- Homologación de país a partir del anunciante
-- Casteo de métricas a FLOAT64 / INT64
-- =========================================================

CREATE OR REPLACE TABLE `sandbox_bi.union_plataformas` AS

-- ============ DV360 ============
SELECT
  'DV360' AS plataforma,
  CASE
    WHEN UPPER(advertiser) LIKE '%_MEX%' THEN 'MEXICO'
    WHEN UPPER(advertiser) LIKE '%_COL%' THEN 'COLOMBIA'
    WHEN UPPER(advertiser) LIKE '%_PER%' THEN 'PERU'
    WHEN UPPER(advertiser) LIKE '%_ARG%' THEN 'ARGENTINA'
    ELSE 'OTRO'
  END AS pais,
  advertiser,
  campaign_name,
  date_dt,
  FORMAT_DATE('%Y%m', date_dt) AS periodo,
  currency,
  CAST(revenue AS FLOAT64)     AS cost,
  CAST(impressions AS INT64)   AS impresiones,
  CAST(clicks AS INT64)        AS clicks,
  NULL                         AS link_clicks,
  NULL                         AS landing_page_views,
  CAST(video_completions AS INT64) AS video_views,
  NULL                         AS conversions
FROM `sandbox_bi.dv360_raw`

UNION ALL

-- ============ META ============
SELECT
  'META' AS plataforma,
  CASE
    WHEN UPPER(account_name) LIKE '%_MEX%' THEN 'MEXICO'
    WHEN UPPER(account_name) LIKE '%_COL%' THEN 'COLOMBIA'
    WHEN UPPER(account_name) LIKE '%_PER%' THEN 'PERU'
    WHEN UPPER(account_name) LIKE '%_ARG%' THEN 'ARGENTINA'
    ELSE 'OTRO'
  END AS pais,
  account_name AS advertiser,
  campaign_name,
  date_dt,
  FORMAT_DATE('%Y%m', date_dt) AS periodo,
  currency,
  CAST(amount_spent AS FLOAT64)      AS cost,
  CAST(impressions AS INT64)         AS impresiones,
  CAST(clicks AS INT64)              AS clicks,
  CAST(link_clicks AS INT64)         AS link_clicks,
  CAST(landing_page_views AS INT64)  AS landing_page_views,
  CAST(video_views AS INT64)         AS video_views,
  CAST(results AS INT64)             AS conversions
FROM `sandbox_bi.meta_ads_1`

UNION ALL

-- ============ TIKTOK ============
SELECT
  'TIKTOK' AS plataforma,
  CASE
    WHEN UPPER(advertiser) LIKE '%_MEX%' THEN 'MEXICO'
    WHEN UPPER(advertiser) LIKE '%_COL%' THEN 'COLOMBIA'
    WHEN UPPER(advertiser) LIKE '%_PER%' THEN 'PERU'
    WHEN UPPER(advertiser) LIKE '%_ARG%' THEN 'ARGENTINA'
    ELSE 'OTRO'
  END AS pais,
  advertiser,
  campaign_name,
  date_dt,
  FORMAT_DATE('%Y%m', date_dt) AS periodo,
  currency,
  CAST(cost AS FLOAT64)          AS cost,
  CAST(impressions AS INT64)     AS impresiones,
  CAST(clicks AS INT64)          AS clicks,
  NULL                           AS link_clicks,
  NULL                           AS landing_page_views,
  CAST(video_views AS INT64)     AS video_views,
  CAST(conversions AS INT64)     AS conversions
FROM `sandbox_bi.tiktok_raw`;
