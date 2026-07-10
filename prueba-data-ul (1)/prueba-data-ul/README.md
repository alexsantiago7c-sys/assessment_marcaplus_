# Prueba Técnica – ETL Data Marketing

Proyecto de integración y transformación de datos de campañas digitales
(**Meta Ads, TikTok Ads, DV360**) y de **datos de competencia (marca+ LATAM)**
hacia **Google BigQuery**, con normalización de moneda a **USD** por periodo
y validaciones de calidad de datos.

## 🎯 Objetivo
Consolidar la información de inversión y desempeño publicitario de múltiples
plataformas — más los datos de competencia por país — en un único modelo
de datos, listo para consumo en Looker Studio.

## 🏗️ Arquitectura
Todos los archivos originales (CSV/Excel de Meta, TikTok, DV360 y competencia
por país) fueron cargados directamente a la capa **Bronze** en BigQuery.
Sobre esa capa se aplican todas las transformaciones mediante SQL:

- **Bronze** → carga cruda de los archivos originales.
  - Plataformas: una tabla por plataforma.
  - Competencia (marca+): una tabla por país (Argentina, Brasil, Colombia,
    Chile, México, Perú).
- **Transformaciones SQL** (sobre bronze):
  - Unión de plataformas (`UNION ALL`).
  - Unión de competencia LATAM en `competencia_total`.
  - Normalización de país a partir del campo `advertiser` / `account_name`.
  - Conversión de moneda a USD usando TRM por periodo (YYYYMM).
  - Casteo de tipos (FLOAT64 para métricas monetarias).
- **QA** → queries de validación (duplicados, nulos, totales vs fuente).
- **Consumo** → Looker Studio calcula los ratios (CPM, CPC, CPA).

## 🛠️ Tecnologías
- Google BigQuery (SQL)
- Python 3.x (pandas, google-cloud-bigquery, pandas-gbq)
- Looker Studio
- Git / GitHub

## 📂 Estructura del repositorio
```
prueba-data-ul/
├── README.md
├── .gitignore
├── requirements.txt
├── docs/
│   ├── arquitectura.md
│   └── diccionario_datos.md
├── sql/
│   ├── bronze/                → scripts de carga raw (plataformas + competencia)
│   ├── transformaciones/      → union plataformas, competencia_total, USD
│   └── qa/                    → validaciones de calidad
└── python/
    ├── carga_bigquery.py
    └── limpieza_archivos.py
```

## 🚀 Ejecución
1. Configurar la variable de entorno `GOOGLE_APPLICATION_CREDENTIALS`
   apuntando al archivo de service account de GCP.
2. Instalar dependencias:
   ```
   pip install -r requirements.txt
   ```
3. Ejecutar `python/limpieza_archivos.py` para normalizar los CSV.
4. Ejecutar `python/carga_bigquery.py` para cargar a la capa bronze.
5. Correr las queries de `sql/transformaciones/` en BigQuery.
6. Ejecutar las queries de `sql/qa/` para validar la calidad.

## 👤 Autor
**Alex Bogota** – Business Data Specialist
