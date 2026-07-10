-- =========================================================
-- Carga capa BRONZE: Meta Ads
-- Tabla destino: sandbox_bi.meta_ads_1
-- Origen: export CSV desde Meta Ads Manager
-- Nota: la carga se realiza vía script Python (carga_bigquery.py)
--       este archivo documenta la estructura de la tabla raw.
-- =========================================================

CREATE TABLE IF NOT EXISTS `sandbox_bi.meta_ads_1` (
  account_name         STRING,
  campaign_name        STRING,
  ad_set_name          STRING,
  ad_name              STRING,
  date_dt              DATE,
  currency             STRING,
  amount_spent         FLOAT64,
  impressions          INT64,
  clicks               INT64,
  link_clicks          INT64,
  landing_page_views   INT64,
  video_views          INT64,
  results              INT64
);
