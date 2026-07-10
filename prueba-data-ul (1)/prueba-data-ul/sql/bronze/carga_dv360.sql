-- =========================================================
-- Carga capa BRONZE: DV360
-- Tabla destino: sandbox_bi.dv360_raw
-- Origen: export CSV desde Display & Video 360
-- =========================================================

CREATE TABLE IF NOT EXISTS `sandbox_bi.dv360_raw` (
  advertiser           STRING,
  insertion_order      STRING,
  line_item            STRING,
  campaign_name        STRING,
  date_dt              DATE,
  currency             STRING,
  revenue              FLOAT64,
  impressions          INT64,
  clicks               INT64,
  video_completions    INT64
);
