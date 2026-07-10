-- =========================================================
-- Consolidado de competencia LATAM (marca+)
-- Unión de las 6 tablas bronze por país en una sola tabla.
-- La inversión ya viene en USD → no se aplica conversión.
-- =========================================================

CREATE OR REPLACE TABLE assessment-501823.bronze_marcaplus.competencia_total as (

SELECT
    CAST(date_dt AS DATE) AS date_dt,
    country,
    brand,
    category,
    media,
    vehicle,
    SUM(investment_usd) AS investment_usd,
    SUM(trps_all_people) AS trps_all_people,
    SUM(trps_m18_abc) AS trps_m18_abc,
    SUM(trps_m18_34_abc) AS trps_m18_34_abc,
    SUM(trps_m25_49_abc) AS trps_m25_49_abc,
    SUM(trps_h18_abc) AS trps_h18_abc,
    SUM(trps_h18_34_abc) AS trps_h18_34_abc,
    SUM(trps_h25_49_abc) AS trps_h25_49_abc
FROM assessment-501823.bronze_marcaplus.competitive_argentina
GROUP BY ALL

UNION ALL

SELECT
    CAST(date_dt AS DATE) AS date_dt,
    country,
    brand,
    category,
    media,
    vehicle,
    SUM(investment_usd) AS investment_usd,
    SUM(trps_all_people) AS trps_all_people,
    SUM(trps_m18_abc) AS trps_m18_abc,
    SUM(trps_m18_34_abc) AS trps_m18_34_abc,
    SUM(trps_m25_49_abc) AS trps_m25_49_abc,
    SUM(trps_h18_abc) AS trps_h18_abc,
    SUM(trps_h18_34_abc) AS trps_h18_34_abc,
    SUM(trps_h25_49_abc) AS trps_h25_49_abc
FROM assessment-501823.bronze_marcaplus.competitive_brasil
GROUP BY ALL

UNION ALL

SELECT
    CAST(date_dt AS DATE) AS date_dt,
    country,
    brand,
    category,
    media,
    vehicle,
    SUM(investment_usd) AS investment_usd,
    SUM(trps_all_people) AS trps_all_people,
    SUM(trps_m18_abc) AS trps_m18_abc,
    SUM(trps_m18_34_abc) AS trps_m18_34_abc,
    SUM(trps_m25_49_abc) AS trps_m25_49_abc,
    SUM(trps_h18_abc) AS trps_h18_abc,
    SUM(trps_h18_34_abc) AS trps_h18_34_abc,
    SUM(trps_h25_49_abc) AS trps_h25_49_abc
FROM assessment-501823.bronze_marcaplus.competitive_colombia
GROUP BY ALL

UNION ALL

SELECT
    CAST(date_dt AS DATE) AS date_dt,
    country,
    brand,
    category,
    media,
    vehicle,
    SUM(investment_usd) AS investment_usd,
    SUM(trps_all_people) AS trps_all_people,
    SUM(trps_m18_abc) AS trps_m18_abc,
    SUM(trps_m18_34_abc) AS trps_m18_34_abc,
    SUM(trps_m25_49_abc) AS trps_m25_49_abc,
    SUM(trps_h18_abc) AS trps_h18_abc,
    SUM(trps_h18_34_abc) AS trps_h18_34_abc,
    SUM(trps_h25_49_abc) AS trps_h25_49_abc
FROM assessment-501823.bronze_marcaplus.competitive_chile
GROUP BY ALL

UNION ALL

SELECT
    CAST(date_dt AS DATE) AS date_dt,
    country,
    brand,
    category,
    media,
    vehicle,
    SUM(investment_usd) AS investment_usd,
    SUM(trps_all_people) AS trps_all_people,
    SUM(trps_m18_abc) AS trps_m18_abc,
    SUM(trps_m18_34_abc) AS trps_m18_34_abc,
    SUM(trps_m25_49_abc) AS trps_m25_49_abc,
    SUM(trps_h18_abc) AS trps_h18_abc,
    SUM(trps_h18_34_abc) AS trps_h18_34_abc,
    SUM(trps_h25_49_abc) AS trps_h25_49_abc
FROM assessment-501823.bronze_marcaplus.competitive_mexico
GROUP BY ALL

UNION ALL

SELECT
    CAST(date_dt AS DATE) AS date_dt,
    country,
    brand,
    category,
    media,
    vehicle,
    SUM(investment_usd) AS investment_usd,
    SUM(trps_all_people) AS trps_all_people,
    SUM(trps_m18_abc) AS trps_m18_abc,
    SUM(trps_m18_34_abc) AS trps_m18_34_abc,
    SUM(trps_m25_49_abc) AS trps_m25_49_abc,
    SUM(trps_h18_abc) AS trps_h18_abc,
    SUM(trps_h18_34_abc) AS trps_h18_34_abc,
    SUM(trps_h25_49_abc) AS trps_h25_49_abc
FROM assessment-501823.bronze_marcaplus.competitive_peru
GROUP BY ALL

)
