"""
Limpieza de archivos CSV antes de cargarlos a la capa BRONZE.

Corrige:
- Separador incorrecto (los archivos de Meta suelen venir con ';').
- Espacios en blanco en nombres de columnas.
- Formato de fecha a YYYY-MM-DD.
- Casteo de columnas numéricas (elimina comas de miles).
"""

import pandas as pd


def limpiar_csv(ruta_entrada: str,
                ruta_salida: str,
                sep_entrada: str = ";",
                sep_salida: str = ",",
                columna_fecha: str = "date_dt",
                columnas_numericas: list | None = None) -> pd.DataFrame:
    """
    Limpia un CSV crudo y lo guarda listo para cargar a BigQuery.
    """
    # Leer con separador original
    df = pd.read_csv(ruta_entrada, sep=sep_entrada)

    # Normalizar nombres de columnas: minúsculas, sin espacios
    df.columns = (
        df.columns
          .str.strip()
          .str.lower()
          .str.replace(" ", "_")
    )

    # Fecha a formato ISO
    if columna_fecha in df.columns:
        df[columna_fecha] = pd.to_datetime(
            df[columna_fecha], errors="coerce"
        ).dt.strftime("%Y-%m-%d")

    # Limpiar columnas numéricas
    if columnas_numericas:
        for col in columnas_numericas:
            if col in df.columns:
                df[col] = (
                    df[col].astype(str)
                           .str.replace(",", "", regex=False)
                           .str.replace(" ", "", regex=False)
                )
                df[col] = pd.to_numeric(df[col], errors="coerce")

    # Guardar limpio
    df.to_csv(ruta_salida, sep=sep_salida, index=False)
    print(f"✅ Archivo limpio guardado en: {ruta_salida} ({len(df)} filas)")
    return df


if __name__ == "__main__":
    # Ejemplo: limpiar el export de Meta
    limpiar_csv(
        ruta_entrada="meta_ads_1_raw.csv",
        ruta_salida="meta_ads_1.csv",
        sep_entrada=";",
        sep_salida=",",
        columna_fecha="date_dt",
        columnas_numericas=[
            "amount_spent", "impressions", "clicks",
            "link_clicks", "landing_page_views",
            "video_views", "results"
        ],
    )
