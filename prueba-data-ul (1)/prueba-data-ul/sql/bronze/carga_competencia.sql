-- =========================================================
-- Carga capa BRONZE: Competencia marca+ (LATAM)
-- Una tabla por país. Dataset: assessment-501823.bronze_marcaplus
-- Origen: exports de marca+ por país
-- Nota: la inversión ya viene en USD desde la fuente.
-- =========================================================

-- Estructura común a las 6 tablas de competencia
-- (Argentina, Brasil, Colombia, Chile, México, Perú)

CREATE TABLE IF NOT EXISTS `assessment-501823.bronze_marcaplus.competitive_argentina` (
  date_dt            DATE,
  country            STRING,
  brand              STRING,
  category           STRING,
  media              STRING,
  vehicle            STRING,
  investment_usd     FLOAT64,
  trps_all_people    FLOAT64,
  trps_m18_abc       FLOAT64,
  trps_m18_34_abc    FLOAT64,
  trps_m25_49_abc    FLOAT64,
  trps_h18_abc       FLOAT64,
  trps_h18_34_abc    FLOAT64,
  trps_h25_49_abc    FLOAT64
);

CREATE TABLE IF NOT EXISTS `assessment-501823.bronze_marcaplus.competitive_brasil` (
  date_dt            DATE,
  country            STRING,
  brand              STRING,
  category           STRING,
  media              STRING,
  vehicle            STRING,
  investment_usd     FLOAT64,
  trps_all_people    FLOAT64,
  trps_m18_abc       FLOAT64,
  trps_m18_34_abc    FLOAT64,
  trps_m25_49_abc    FLOAT64,
  trps_h18_abc       FLOAT64,
  trps_h18_34_abc    FLOAT64,
  trps_h25_49_abc    FLOAT64
);

CREATE TABLE IF NOT EXISTS `assessment-501823.bronze_marcaplus.competitive_colombia` (
  date_dt            DATE,
  country            STRING,
  brand              STRING,
  category           STRING,
  media              STRING,
  vehicle            STRING,
  investment_usd     FLOAT64,
  trps_all_people    FLOAT64,
  trps_m18_abc       FLOAT64,
  trps_m18_34_abc    FLOAT64,
  trps_m25_49_abc    FLOAT64,
  trps_h18_abc       FLOAT64,
  trps_h18_34_abc    FLOAT64,
  trps_h25_49_abc    FLOAT64
);

CREATE TABLE IF NOT EXISTS `assessment-501823.bronze_marcaplus.competitive_chile` (
  date_dt            DATE,
  country            STRING,
  brand              STRING,
  category           STRING,
  media              STRING,
  vehicle            STRING,
  investment_usd     FLOAT64,
  trps_all_people    FLOAT64,
  trps_m18_abc       FLOAT64,
  trps_m18_34_abc    FLOAT64,
  trps_m25_49_abc    FLOAT64,
  trps_h18_abc       FLOAT64,
  trps_h18_34_abc    FLOAT64,
  trps_h25_49_abc    FLOAT64
);

CREATE TABLE IF NOT EXISTS `assessment-501823.bronze_marcaplus.competitive_mexico` (
  date_dt            DATE,
  country            STRING,
  brand              STRING,
  category           STRING,
  media              STRING,
  vehicle            STRING,
  investment_usd     FLOAT64,
  trps_all_people    FLOAT64,
  trps_m18_abc       FLOAT64,
  trps_m18_34_abc    FLOAT64,
  trps_m25_49_abc    FLOAT64,
  trps_h18_abc       FLOAT64,
  trps_h18_34_abc    FLOAT64,
  trps_h25_49_abc    FLOAT64
);

CREATE TABLE IF NOT EXISTS `assessment-501823.bronze_marcaplus.competitive_peru` (
  date_dt            DATE,
  country            STRING,
  brand              STRING,
  category           STRING,
  media              STRING,
  vehicle            STRING,
  investment_usd     FLOAT64,
  trps_all_people    FLOAT64,
  trps_m18_abc       FLOAT64,
  trps_m18_34_abc    FLOAT64,
  trps_m25_49_abc    FLOAT64,
  trps_h18_abc       FLOAT64,
  trps_h18_34_abc    FLOAT64,
  trps_h25_49_abc    FLOAT64
);
