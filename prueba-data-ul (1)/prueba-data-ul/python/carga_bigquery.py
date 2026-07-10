"""
Carga de archivos CSV a la capa BRONZE de BigQuery.

Requiere la variable de entorno GOOGLE_APPLICATION_CREDENTIALS
apuntando al archivo JSON del service account de GCP.
"""

import os
import pandas as pd
from google.cloud import bigquery


def cargar_csv_a_bigquery(ruta_csv: str,
                          table_id: str,
                          separador: str = ",",
                          write_disposition: str = "WRITE_TRUNCATE") -> None:
    """
    Carga un archivo CSV a una tabla de BigQuery (capa bronze).

    Parámetros
    ----------
    ruta_csv : str
        Ruta local del archivo CSV.
    table_id : str
        Tabla destino en formato `proyecto.dataset.tabla`.
    separador : str
        Separador del CSV (por defecto ',').
    write_disposition : str
        WRITE_TRUNCATE (reemplaza) o WRITE_APPEND (agrega).
    """
    client = bigquery.Client()

    # Leer CSV
    df = pd.read_csv(ruta_csv, sep=separador)

    # Configuración del job
    job_config = bigquery.LoadJobConfig(
        write_disposition=write_disposition,
        autodetect=True,
    )

    # Carga
    job = client.load_table_from_dataframe(df, table_id, job_config=job_config)
    job.result()

    print(f"✅ Cargados {job.output_rows} registros en {table_id}")


if __name__ == "__main__":
    # Ejemplo: cargar los archivos a la capa bronze
    proyecto  = os.getenv("GCP_PROJECT", "mi-proyecto")
    dataset   = os.getenv("BQ_DATASET", "sandbox_bi")

    cargas = [
        # Plataformas propias
        ("meta_ads_1.csv",  f"{proyecto}.{dataset}.meta_ads_1", ";"),
        ("tiktok_raw.csv",  f"{proyecto}.{dataset}.tiktok_raw", ","),
        ("dv360_raw.csv",   f"{proyecto}.{dataset}.dv360_raw",  ","),

        # Competencia marca+ (una tabla por país)
        ("competitive_argentina.csv", "assessment-501823.bronze_marcaplus.competitive_argentina", ","),
        ("competitive_brasil.csv",    "assessment-501823.bronze_marcaplus.competitive_brasil",    ","),
        ("competitive_colombia.csv",  "assessment-501823.bronze_marcaplus.competitive_colombia",  ","),
        ("competitive_chile.csv",     "assessment-501823.bronze_marcaplus.competitive_chile",     ","),
        ("competitive_mexico.csv",    "assessment-501823.bronze_marcaplus.competitive_mexico",    ","),
        ("competitive_peru.csv",      "assessment-501823.bronze_marcaplus.competitive_peru",      ","),
    ]

    for archivo, tabla, sep in cargas:
        cargar_csv_a_bigquery(archivo, tabla, separador=sep)
