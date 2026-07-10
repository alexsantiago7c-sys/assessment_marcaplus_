-- =========================================================
-- Carga capa BRONZE: TikTok Ads
-- Tabla destino: sandbox_bi.tiktok_raw
-- Origen: export CSV desde TikTok Ads Manager
-- =========================================================

CREATE TABLE IF NOT EXISTS `sandbox_bi.tiktok_raw` (
  advertiser           STRING,
  campaign_name        STRING,
  ad_group_name        STRING,
  ad_name              STRING,
  date_dt              DATE,
  currency             STRING,
  cost                 FLOAT64,
  impressions          INT64,
  clicks               INT64,
  video_views          INT64,
  conversions          INT64
);
