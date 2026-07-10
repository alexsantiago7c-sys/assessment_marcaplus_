# Arquitectura de la solución

## Flujo de datos

Toda la información fue cargada directamente en la capa **Bronze** de BigQuery.
Las transformaciones (unión, normalización y conversión a USD) se ejecutan
como queries SQL sobre esa capa.

```mermaid
flowchart LR
    A[Archivos plataformas<br/>Meta / TikTok / DV360] --> B[(BRONZE<br/>meta_ads_1<br/>tiktok_raw<br/>dv360_raw)]
    A2[Archivos competencia marca+<br/>ARG / BRA / COL / CHL / MEX / PER] --> B2[(BRONZE<br/>competitive_argentina<br/>competitive_brasil<br/>competitive_colombia<br/>competitive_chile<br/>competitive_mexico<br/>competitive_peru)]
    B --> C[union_plataformas<br/>UNION ALL + normalización país]
    B2 --> C2[competencia_total<br/>UNION ALL 6 países]
    C --> D[fact_campaigns_usd<br/>TRM por periodo YYYYMM]
    D --> F[Looker Studio<br/>ratios CPM/CPC/CPA + Share of Voice]
    C2 --> F
    B --> G[Queries de QA<br/>duplicados / nulos / totales]
    B2 --> G
```

## Capas

### 🥉 Bronze

Carga cruda de los archivos originales.

**Plataformas propias:**

| Tabla | Fuente |
|-------|--------|
| `sandbox_bi.meta_ads_1` | Export Meta Ads |
| `sandbox_bi.tiktok_raw` | Export TikTok Ads |
| `sandbox_bi.dv360_raw`  | Export DV360 |

**Competencia (marca+ LATAM):**

| Tabla | País |
|-------|------|
| `assessment-501823.bronze_marcaplus.competitive_argentina` | Argentina |
| `assessment-501823.bronze_marcaplus.competitive_brasil`    | Brasil |
| `assessment-501823.bronze_marcaplus.competitive_colombia`  | Colombia |
| `assessment-501823.bronze_marcaplus.competitive_chile`     | Chile |
| `assessment-501823.bronze_marcaplus.competitive_mexico`    | México |
| `assessment-501823.bronze_marcaplus.competitive_peru`      | Perú |

### 🔄 Transformaciones (sobre Bronze)

- `union_plataformas.sql`: unifica Meta + TikTok + DV360 con `UNION ALL`
  y homologa países.
- `competencia_total.sql`: unifica las 6 tablas de competencia LATAM
  en `assessment-501823.bronze_marcaplus.competencia_total`.
  **No requiere conversión de moneda**: el campo `investment_usd`
  ya viene expresado en USD desde la fuente.
- `conversion_moneda_usd.sql`: aplica TRM por periodo para convertir
  COP/EUR/MXN/PEN → USD en las tablas de plataformas.

### ✅ QA
- Detección de duplicados.
- Conteo de nulos en campos clave.
- Validación de totales por plataforma / país contra el archivo fuente.

### 📊 Consumo
Looker Studio calcula los ratios (CPM, CPC, CPA) sobre la tabla unificada
y el **Share of Voice** cruzando la inversión propia contra la competencia.

## Reglas de negocio

- Las métricas monetarias de plataformas propias se convierten a **USD**
  usando la TRM del periodo (YYYYMM).
- La competencia (marca+) ya viene en USD → se usa tal cual.
- Los países en plataformas propias se normalizan a partir del anunciante:
  - `%_MEX%` → MEXICO
  - `%_COL%` → COLOMBIA
  - `%_PER%` → PERU
  - `%_ARG%` → ARGENTINA
- Métricas aditivas (inversión, clicks, impresiones, TRPs): se agregan
  con `SUM` en BigQuery.
- Métricas ratio (CPM, CPC, CPA): se calculan en Looker Studio,
  **nunca** en BigQuery.
