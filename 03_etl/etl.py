"""
============================================================================
 Proyecto BI - Fase II - Seguros Alta Vista
 PROCESO ETL : fuente (seguro_g30124802) + metas.xlsx  ->  DW (seguro_dw_g30124802)
----------------------------------------------------------------------------
 Estrategia: truncate-and-reload (idempotente). Orden dimensiones -> hechos.
 DIM_TIEMPO usa SMART KEY YYYYMMDD -> las fechas de los hechos se calculan
 con formula directa, sin lookup.

 Requisitos:
   - DDL de fuente y DW ya ejecutados, fuente ya poblada (02_generar_datos.py).
   - pip install pandas sqlalchemy psycopg2-binary openpyxl python-dotenv

 Uso:  python etl.py
============================================================================
"""

import os
import pandas as pd
from sqlalchemy import create_engine, text

# ---------------------------------------------------------------------------
# Configuracion
# ---------------------------------------------------------------------------
CONFIG = {
    "host":     os.getenv("PGHOST", "localhost"),
    "port":     os.getenv("PGPORT", "5432"),
    "database": os.getenv("PGDATABASE", "postgres"),
    "user":     os.getenv("PGUSER", "postgres"),
    "password": os.getenv("PGPASSWORD", "Andy.2015"),
}
SRC = "seguro_g30124802"        # schema fuente
DW  = "seguro_dw_g30124802"     # schema DW

RUTA_METAS = os.path.join(os.path.dirname(__file__), "..", "01_fuente", "metas.xlsx")

MESES = ["", "Enero", "Febrero", "Marzo", "Abril", "Mayo", "Junio",
         "Julio", "Agosto", "Septiembre", "Octubre", "Noviembre", "Diciembre"]

# Orden de carga en el DW (respeta dependencias FK)
ORDEN_DW = [
    "dim_tiempo", "dim_cliente", "dim_producto", "dim_contrato", "dim_sucursal",
    "dim_estado_contrato", "dim_evaluacion_servicio", "dim_siniestro",
    "fact_registro_contrato", "fact_registro_siniestro",
    "fact_evaluacion_servicio", "fact_metas",
]


def get_engine():
    url = (f"postgresql+psycopg2://{CONFIG['user']}:{CONFIG['password']}"
           f"@{CONFIG['host']}:{CONFIG['port']}/{CONFIG['database']}")
    return create_engine(url)


def sk_fecha(serie):
    """Smart key YYYYMMDD a partir de una serie de fechas."""
    s = pd.to_datetime(serie)
    return (s.dt.year * 10000 + s.dt.month * 100 + s.dt.day).astype("Int64")


def con_sk(df, nombre_sk):
    """Agrega una SK secuencial 1..n al inicio del DataFrame."""
    df = df.reset_index(drop=True).copy()
    df.insert(0, nombre_sk, range(1, len(df) + 1))
    return df


# ===========================================================================
# EXTRACT
# ===========================================================================
def extract(engine):
    print("[EXTRACT] leyendo fuente + metas.xlsx ...")
    tablas = ["pais", "ciudad", "sucursal", "tipo_producto", "producto", "cliente",
              "evaluacion_servicio", "recomienda", "contrato", "registro_contrato",
              "siniestro", "registro_siniestro"]
    src = {t: pd.read_sql(f'SELECT * FROM {SRC}.{t}', engine) for t in tablas}
    src["_metas"] = pd.read_excel(RUTA_METAS, sheet_name="metas")
    for t, df in src.items():
        print(f"    {t:22s} {len(df):5d} filas")
    return src


# ===========================================================================
# TRANSFORM
# ===========================================================================
def transform(src):
    print("[TRANSFORM] construyendo dimensiones y hechos ...")
    dim, fact = {}, {}

    # -- DIM_TIEMPO : rango completo 2022-01-01 .. 2027-12-31 ------------
    # (cubre fecha_fin de contratos iniciados hasta mediados de 2026)
    fechas = pd.date_range("2022-01-01", "2027-12-31", freq="D")
    dt = pd.DataFrame({"fecha_completa": fechas})
    dt["sk_dim_tiempo"] = dt["fecha_completa"].dt.year * 10000 + \
        dt["fecha_completa"].dt.month * 100 + dt["fecha_completa"].dt.day
    dt["cod_annio"] = dt["fecha_completa"].dt.year
    dt["cod_mes"]   = dt["fecha_completa"].dt.month
    dt["cod_dia"]   = dt["fecha_completa"].dt.day
    dt["desc_mes"]  = dt["cod_mes"].map(lambda m: MESES[m])
    dt["desc_trimestre"] = "Q" + ((dt["cod_mes"] - 1) // 3 + 1).astype(str)
    dt["desc_semestre"]  = dt["cod_mes"].map(lambda m: "S1" if m <= 6 else "S2")
    dt["fecha_completa"] = dt["fecha_completa"].dt.date
    dim["dim_tiempo"] = dt[["sk_dim_tiempo", "cod_annio", "cod_mes", "cod_dia",
                            "desc_mes", "desc_trimestre", "desc_semestre", "fecha_completa"]]

    # -- DIM_CLIENTE -----------------------------------------------------
    c = src["cliente"].rename(columns={"cod_cliente": "cod_cliente"})
    dc = con_sk(c[["cod_cliente", "nb_cliente", "ci_rif", "telefono",
                   "direccion", "sexo", "email"]], "sk_dim_cliente")
    dim["dim_cliente"] = dc
    map_cliente = dict(zip(dc["cod_cliente"], dc["sk_dim_cliente"]))
    map_cli_sucursal = dict(zip(src["cliente"]["cod_cliente"], src["cliente"]["cod_sucursal"]))

    # -- DIM_PRODUCTO (join con tipo_producto) --------------------------
    p = src["producto"].merge(src["tipo_producto"], on="cod_tipo_producto", how="left")
    p = p.rename(columns={"descripcion": "descrip_producto"})
    dp = con_sk(p[["cod_producto", "nb_producto", "descrip_producto",
                   "cod_tipo_producto", "nb_tipo_producto", "calificacion"]], "sk_dim_producto")
    dim["dim_producto"] = dp
    map_producto = dict(zip(dp["cod_producto"], dp["sk_dim_producto"]))

    # -- DIM_CONTRATO ----------------------------------------------------
    dco = con_sk(src["contrato"][["nro_contrato", "descrip_contrato"]], "sk_dim_contrato")
    dim["dim_contrato"] = dco
    map_contrato = dict(zip(dco["nro_contrato"], dco["sk_dim_contrato"]))

    # -- DIM_SUCURSAL (sucursal + ciudad + pais) ------------------------
    s = (src["sucursal"]
         .merge(src["ciudad"], on="cod_ciudad", how="left")
         .merge(src["pais"], on="cod_pais", how="left"))
    ds = con_sk(s[["cod_sucursal", "nb_sucursal", "cod_ciudad",
                   "nb_ciudad", "cod_pais", "nb_pais"]], "sk_dim_sucursal")
    dim["dim_sucursal"] = ds
    map_sucursal = dict(zip(ds["cod_sucursal"], ds["sk_dim_sucursal"]))

    # -- DIM_ESTADO_CONTRATO (fijo) -------------------------------------
    de = pd.DataFrame({
        "sk_dim_estado": [1, 2, 3],
        "cod_estado":    ["AC", "VE", "SU"],
        "descrip_estado": ["Activo", "Vencido", "Suspendido"],
    })
    dim["dim_estado_contrato"] = de
    map_estado = dict(zip(de["descrip_estado"], de["sk_dim_estado"]))

    # -- DIM_EVALUACION_SERVICIO ----------------------------------------
    ev = src["evaluacion_servicio"].copy()
    ev["cod_evaluacion"] = ev["cod_evaluacion_servicio"].astype(str)
    dev = con_sk(ev[["cod_evaluacion", "nb_descripcion"]]
                 .rename(columns={"nb_descripcion": "nb_descrip"}), "sk_dim_evaluacion")
    dim["dim_evaluacion_servicio"] = dev
    map_eval = dict(zip(src["evaluacion_servicio"]["cod_evaluacion_servicio"],
                        dev["sk_dim_evaluacion"]))

    # -- DIM_SINIESTRO ---------------------------------------------------
    dsi = con_sk(src["siniestro"][["nro_siniestro", "descripcion_siniestro"]]
                 .rename(columns={"descripcion_siniestro": "descrip_siniestro"}), "sk_dim_siniestro")
    dim["dim_siniestro"] = dsi
    map_siniestro = dict(zip(dsi["nro_siniestro"], dsi["sk_dim_siniestro"]))

    # === HECHOS ========================================================
    # -- FACT_REGISTRO_CONTRATO -----------------------------------------
    rc = src["registro_contrato"].copy()
    frc = pd.DataFrame({
        "sk_dim_tiempo_fecha_inicio": sk_fecha(rc["fecha_inicio"]),
        "sk_dim_tiempo_fecha_fin":    sk_fecha(rc["fecha_fin"]),
        "sk_dim_cliente":  rc["cod_cliente"].map(map_cliente),
        "sk_dim_contrato": rc["nro_contrato"].map(map_contrato),
        "sk_dim_producto": rc["cod_producto"].map(map_producto),
        "sk_dim_estado_contrato": rc["estado_contrato"].map(map_estado),
        "monto": rc["monto"].astype(float),
        "cantidad": 1, "cantidad_cliente": 1,
        "cantidad_producto": 1, "cantidad_contrato": 1,
    })
    fact["fact_registro_contrato"] = frc

    # -- FACT_REGISTRO_SINIESTRO (siniestro + contrato + cliente) -------
    rs = src["registro_siniestro"].merge(
        src["registro_contrato"][["nro_contrato", "cod_cliente", "cod_producto"]],
        on="nro_contrato", how="left")
    rs["cod_sucursal"] = rs["cod_cliente"].map(map_cli_sucursal)
    frs = pd.DataFrame({
        "sk_fecha_siniestro": sk_fecha(rs["fecha_siniestro"]),
        "sk_fecha_respuesta": sk_fecha(rs["fecha_respuesta"]),
        "sk_dim_cliente":  rs["cod_cliente"].map(map_cliente),
        "sk_dim_contrato": rs["nro_contrato"].map(map_contrato),
        "sk_dim_sucursal": rs["cod_sucursal"].map(map_sucursal),
        "sk_dim_producto": rs["cod_producto"].map(map_producto),
        "sk_dim_siniestro": rs["nro_siniestro"].map(map_siniestro),
        "cantidad": 1,
        "monto_reconocido": rs["monto_reconocido"].astype(float),
        "monto_solicitado": rs["monto_solicitado"].astype(float),
        "id_rechazo": rs["id_rechazo"],
    })
    fact["fact_registro_siniestro"] = frs

    # -- FACT_EVALUACION_SERVICIO ---------------------------------------
    re = src["recomienda"].copy()
    fes = pd.DataFrame({
        "sk_dim_cliente":  re["cod_cliente"].map(map_cliente),
        "sk_dim_producto": re["cod_producto"].map(map_producto),
        "sk_dim_evaluacion_servicio": re["cod_evaluacion_servicio"].map(map_eval),
        "sk_dim_tiempo": sk_fecha(re["fecha_evaluacion"]),
        "cantidad": 1,
        "recomienda_amigo": (re["recomienda_amigo"] == "SI").astype(float),
    })
    fact["fact_evaluacion_servicio"] = fes

    # -- FACT_METAS (desde Excel) ; cliente/contrato quedan NULL --------
    m = src["_metas"].copy()
    fm = pd.DataFrame({
        "sk_dim_fecha_inicio_meta": m["annio"] * 10000 + 101,     # 1 de enero
        "sk_dim_fecha_fin_meta":    m["annio"] * 10000 + 1231,    # 31 de diciembre
        "sk_dim_producto": m["cod_producto"].map(map_producto),
        "monto_meta_ingreso": m["monto_meta_ingreso"].astype(float),
        "meta_renovacion": m["meta_renovacion"].astype(int),
        "meta_asegurados": m["meta_asegurados"].astype(int),
    })
    fact["fact_metas"] = fm

    return dim, fact


# ===========================================================================
# LOAD
# ===========================================================================
def load(engine, dim, fact):
    print("[LOAD] truncate-and-reload del DW ...")
    todos = {**dim, **fact}
    with engine.begin() as con:
        for t in reversed(ORDEN_DW):
            con.execute(text(f'TRUNCATE TABLE {DW}.{t} RESTART IDENTITY CASCADE'))
    for t in ORDEN_DW:
        todos[t].to_sql(t, engine, schema=DW, if_exists="append", index=False)
        print(f"    {t:26s} -> {len(todos[t]):6d} filas")


# ===========================================================================
# VALIDACION (integridad basica)
# ===========================================================================
def validar(engine):
    print("[VALIDAR] chequeo de integridad ...")
    checks = {
        "FACT contrato sin producto":
            f"SELECT count(*) FROM {DW}.fact_registro_contrato f "
            f"LEFT JOIN {DW}.dim_producto d ON f.sk_dim_producto=d.sk_dim_producto "
            f"WHERE d.sk_dim_producto IS NULL",
        "FACT siniestro sin fecha en DIM_TIEMPO":
            f"SELECT count(*) FROM {DW}.fact_registro_siniestro f "
            f"LEFT JOIN {DW}.dim_tiempo d ON f.sk_fecha_siniestro=d.sk_dim_tiempo "
            f"WHERE d.sk_dim_tiempo IS NULL",
        "FACT evaluacion sin fecha en DIM_TIEMPO":
            f"SELECT count(*) FROM {DW}.fact_evaluacion_servicio f "
            f"LEFT JOIN {DW}.dim_tiempo d ON f.sk_dim_tiempo=d.sk_dim_tiempo "
            f"WHERE d.sk_dim_tiempo IS NULL",
    }
    ok = True
    with engine.connect() as con:
        for nombre, q in checks.items():
            n = con.execute(text(q)).scalar()
            estado = "OK" if n == 0 else f"FALLA ({n} huerfanos)"
            if n != 0:
                ok = False
            print(f"    {nombre:45s} {estado}")
    print("    -> integridad correcta" if ok else "    -> HAY PROBLEMAS DE INTEGRIDAD")


def main():
    engine = get_engine()
    src = extract(engine)
    dim, fact = transform(src)
    load(engine, dim, fact)
    validar(engine)
    print("ETL finalizado.")


if __name__ == "__main__":
    main()
