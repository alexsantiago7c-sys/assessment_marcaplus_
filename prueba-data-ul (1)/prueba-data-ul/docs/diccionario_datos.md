# Diccionario de datos

## Tabla unificada de plataformas
Tabla final resultado de unir Meta, TikTok y DV360 desde la capa **Bronze**.

| Campo               | Tipo BigQuery | Descripción                                                       |
|---------------------|---------------|-------------------------------------------------------------------|
| plataforma          | STRING        | Origen del dato: META, TIKTOK o DV360.                            |
| pais                | STRING        | País normalizado (MEXICO, COLOMBIA, PERU, ARGENTINA, etc.).       |
| advertiser          | STRING        | Nombre del anunciante / cuenta.                                   |
| campaign_name       | STRING        | Nombre de la campaña.                                             |
| date_dt             | DATE          | Fecha del registro.                                               |
| periodo             | STRING        | Periodo YYYYMM derivado de `date_dt` (para lookup de TRM).        |
| currency            | STRING        | Moneda original del registro (COP, EUR, USD, MXN, PEN...).        |
| cost                | FLOAT64       | Inversión en la moneda original.                                  |
| cost_usd            | FLOAT64       | Inversión convertida a USD usando TRM del periodo.                |
| impresiones         | INT64         | Número de impresiones.                                            |
| clicks              | INT64         | Número de clicks totales.                                         |
| link_clicks         | INT64         | Clicks a link (aplica a Meta).                                    |
| landing_page_views  | INT64         | Vistas de landing (aplica a Meta).                                |
| video_views         | INT64         | Reproducciones de video (Meta / TikTok).                          |
| conversions         | INT64         | Conversiones reportadas por la plataforma.                        |
| media_type          | STRING        | Tipo de medio (Video, Display, Social...).                        |
| format_type         | STRING        | Formato creativo (Reel, Story, Feed, Banner...).                  |
| kpi                 | STRING        | KPI principal de la campaña (CPM, CPC, CPV, CPA...).              |

## Tabla `competencia_total` (marca+ LATAM)
Consolidado de las 6 fuentes de competencia por país. La inversión ya viene
expresada en USD desde el proveedor (marca+), por lo que **no se aplica**
conversión de moneda.

| Campo               | Tipo BigQuery | Descripción                                                                          |
|---------------------|---------------|--------------------------------------------------------------------------------------|
| date_dt             | DATE          | Fecha del registro.                                                                  |
| country             | STRING        | País de la medición (Argentina, Brasil, Colombia, Chile, México, Perú).              |
| brand               | STRING        | Marca observada en el mercado.                                                       |
| category            | STRING        | Categoría de producto (ej. Skincare, Haircare, Makeup...).                           |
| media               | STRING        | Medio (TV, Radio, Digital, OOH, Prensa...).                                          |
| vehicle             | STRING        | Vehículo específico dentro del medio (canal, sitio, emisora...).                     |
| investment_usd      | FLOAT64       | Inversión en USD reportada por marca+.                                               |
| trps_all_people     | FLOAT64       | Target Rating Points – total personas.                                               |
| trps_m18_abc        | FLOAT64       | TRPs – mujeres 18+ nivel socioeconómico ABC.                                         |
| trps_m18_34_abc     | FLOAT64       | TRPs – mujeres 18-34 ABC.                                                            |
| trps_m25_49_abc     | FLOAT64       | TRPs – mujeres 25-49 ABC.                                                            |
| trps_h18_abc        | FLOAT64       | TRPs – hombres 18+ ABC.                                                              |
| trps_h18_34_abc     | FLOAT64       | TRPs – hombres 18-34 ABC.                                                            |
| trps_h25_49_abc     | FLOAT64       | TRPs – hombres 25-49 ABC.                                                            |

> **TRP (Target Rating Points):** métrica de audiencia que expresa el
> porcentaje del público objetivo que fue impactado por una pieza publicitaria.
> Un TRP = 1% del target alcanzado una vez.

## Convenciones
- Todos los campos monetarios están en **FLOAT64**.
- `date_dt` siempre en formato `YYYY-MM-DD`.
- `periodo` se construye como `FORMAT_DATE('%Y%m', date_dt)`.
