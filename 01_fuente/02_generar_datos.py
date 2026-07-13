"""
============================================================================
 Proyecto BI - Fase II - Seguros Alta Vista
 Generador de datos de prueba para la BD FUENTE (seguro_g30124802)
----------------------------------------------------------------------------
 - Puebla las 12 tablas de la fuente con datos coherentes 2022-2025.
 - Emite ademas metas.xlsx (una fila por producto/anio) en ../03_etl/.
 - Reproducible (semillas fijas) e idempotente (trunca antes de insertar).

 Requisitos previos:
   1) Haber ejecutado 01_ddl_seguro_g30124802.sql (crea el schema y tablas).
   2) pip install pandas sqlalchemy psycopg2-binary faker openpyxl python-dotenv

 Configura la conexion editando CONFIG abajo o con variables de entorno:
   PGHOST PGPORT PGDATABASE PGUSER PGPASSWORD
============================================================================
"""

import os
import random
from datetime import date, timedelta

import pandas as pd
from faker import Faker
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
SCHEMA = "seguro_g30124802"

# Rango de fechas de los datos (ver plan: "hoy" = 2026)
FECHA_MIN = date(2022, 1, 1)
FECHA_MAX = date(2026, 6, 30)   # inicio de contrato mas tardio (algunos siguen vigentes)
HOY       = date(2026, 7, 5)

# Volumenes
N_CLIENTES  = 120
N_CONTRATOS = 1000
N_SINIESTROS = 400

random.seed(30124802)
fake = Faker("es")
Faker.seed(30124802)

ruta_metas = os.path.join(os.path.dirname(__file__), "..", "03_etl", "metas.xlsx")


# ---------------------------------------------------------------------------
# Catalogos fijos
# ---------------------------------------------------------------------------
PAISES = [("VE", "Venezuela"), ("CO", "Colombia")]

CIUDADES = [
    ("CAR", "Caracas", "VE"), ("MAR", "Maracaibo", "VE"), ("VAL", "Valencia", "VE"),
    ("BQT", "Barquisimeto", "VE"), ("GUA", "Ciudad Guayana", "VE"),
    ("MCY", "Maracay", "VE"), ("MER", "Merida", "VE"), ("BOG", "Bogota", "CO"),
]

SUCURSALES = [
    ("S01", "Sucursal Caracas", "CAR"), ("S02", "Sucursal Zulia", "MAR"),
    ("S03", "Sucursal Valencia", "VAL"), ("S04", "Sucursal Lara", "BQT"),
    ("S05", "Sucursal Guayana", "GUA"), ("S06", "Sucursal Aragua", "MCY"),
    ("S07", "Sucursal Andes", "MER"), ("S08", "Sucursal Bogota", "BOG"),
]

TIPOS_PRODUCTO = [
    ("TP01", "Personales"),
    ("TP02", "Danos"),
    ("TP03", "Patrimoniales"),
    ("TP04", "Prestacion de Servicios"),
]

# (cod, nombre, cod_tipo, precio_base)
PRODUCTOS = [
    ("P01", "Automovil",              "TP02",  850.0),
    ("P02", "Salud",                  "TP01", 1200.0),
    ("P03", "Vida",                   "TP01",  600.0),
    ("P04", "Hogar",                  "TP03",  500.0),
    ("P05", "Incendios",              "TP03",  700.0),
    ("P06", "Credito y Caucion",      "TP03",  950.0),
    ("P07", "Robo",                   "TP02",  400.0),
    ("P08", "Accidentes Personales",  "TP01",  350.0),
    ("P09", "Viaje",                  "TP01",  250.0),
    ("P10", "Responsabilidad Civil",  "TP02",  550.0),
    ("P11", "Equipos Electronicos",   "TP03",  300.0),
    ("P12", "Transporte de Carga",    "TP02", 1100.0),
    ("P13", "Fianzas",                "TP04",  800.0),
    ("P14", "Mascotas",               "TP01",  180.0),
    ("P15", "Asistencia Educativa",   "TP04",  220.0),
]

EVALUACIONES = [
    (1, "Malo"), (2, "Regular"), (3, "Bueno"), (4, "Muy Bueno"), (5, "Excelente"),
]

TIPOS_SINIESTRO = [
    ("SN01", "Choque vehicular"), ("SN02", "Robo total"), ("SN03", "Incendio"),
    ("SN04", "Danos por agua"), ("SN05", "Accidente personal"),
    ("SN06", "Robo parcial"), ("SN07", "Fenomeno natural"),
]


def fecha_aleatoria(inicio: date, fin: date) -> date:
    delta = (fin - inicio).days
    return inicio + timedelta(days=random.randint(0, max(delta, 0)))


# ---------------------------------------------------------------------------
# Construccion de los DataFrames
# ---------------------------------------------------------------------------
def construir_datos():
    df_pais = pd.DataFrame(PAISES, columns=["cod_pais", "nb_pais"])
    df_ciudad = pd.DataFrame(CIUDADES, columns=["cod_ciudad", "nb_ciudad", "cod_pais"])
    df_sucursal = pd.DataFrame(SUCURSALES, columns=["cod_sucursal", "nb_sucursal", "cod_ciudad"])
    df_tipo = pd.DataFrame(TIPOS_PRODUCTO, columns=["cod_tipo_producto", "nb_tipo_producto"])

    df_producto = pd.DataFrame(
        [(c, n, f"Poliza de seguro de {n.lower()}", t, random.randint(3, 5))
         for (c, n, t, _p) in PRODUCTOS],
        columns=["cod_producto", "nb_producto", "descripcion", "cod_tipo_producto", "calificacion"],
    )
    precio_base = {c: p for (c, _n, _t, p) in PRODUCTOS}

    df_eval = pd.DataFrame(EVALUACIONES, columns=["cod_evaluacion_servicio", "nb_descripcion"])
    df_siniestro = pd.DataFrame(TIPOS_SINIESTRO, columns=["nro_siniestro", "descripcion_siniestro"])

    # -- Clientes --------------------------------------------------------
    clientes = []
    for i in range(1, N_CLIENTES + 1):
        sexo = random.choice(["M", "F"])
        nombre = fake.name_male() if sexo == "M" else fake.name_female()
        clientes.append((
            f"C{i:03d}", nombre, str(fake.random_number(digits=8, fix_len=True)),
            fake.phone_number()[:20], fake.address().replace("\n", ", ")[:200],
            sexo, fake.email(), random.choice(SUCURSALES)[0],
        ))
    df_cliente = pd.DataFrame(clientes, columns=[
        "cod_cliente", "nb_cliente", "ci_rif", "telefono", "direccion", "sexo", "email", "cod_sucursal"])

    # -- Contratos -------------------------------------------------------
    contratos, registros = [], []
    for i in range(1, N_CONTRATOS + 1):
        nro = f"CT{i:05d}"
        cliente = random.choice(clientes)[0]
        prod = random.choice(PRODUCTOS)
        cod_prod = prod[0]
        f_ini = fecha_aleatoria(FECHA_MIN, FECHA_MAX)
        f_fin = f_ini + timedelta(days=365)
        monto = round(precio_base[cod_prod] * random.uniform(0.8, 1.6), 2)
        if f_fin < HOY:
            estado = random.choices(["Vencido", "Suspendido"], weights=[0.8, 0.2])[0]
        else:
            estado = "Activo"
        contratos.append((nro, f"Contrato de {prod[1].lower()}"))
        registros.append((nro, cod_prod, cliente, f_ini, f_fin, monto, estado))

    df_contrato = pd.DataFrame(contratos, columns=["nro_contrato", "descrip_contrato"])
    df_reg_contrato = pd.DataFrame(registros, columns=[
        "nro_contrato", "cod_producto", "cod_cliente", "fecha_inicio", "fecha_fin", "monto", "estado_contrato"])

    # -- Recomienda / evaluaciones (al finalizar el contrato) ------------
    # Grano fuente: 1 fila por (cliente, producto). La evaluacion ocurre
    # ~ fecha_fin del contrato. ~65% de los contratos finalizados se evaluan.
    recomienda = {}
    for (nro, cod_prod, cliente, f_ini, f_fin, monto, estado) in registros:
        if random.random() > 0.65:
            continue
        clave = (cliente, cod_prod)
        f_eval = f_fin + timedelta(days=random.randint(0, 20))
        if f_eval > HOY:
            continue
        estrellas = random.choices([1, 2, 3, 4, 5], weights=[0.05, 0.1, 0.25, 0.35, 0.25])[0]
        recomienda[clave] = (
            cliente, cod_prod, estrellas,
            "SI" if estrellas >= 3 else "NO", f_eval,
        )
    df_recomienda = pd.DataFrame(recomienda.values(), columns=[
        "cod_cliente", "cod_producto", "cod_evaluacion_servicio", "recomienda_amigo", "fecha_evaluacion"])

    # -- Siniestros ------------------------------------------------------
    siniestros = []
    for _ in range(N_SINIESTROS):
        reg = random.choice(registros)
        nro_contrato, f_ini, f_fin = reg[0], reg[3], reg[4]
        tope = min(f_fin, HOY)
        if tope <= f_ini:
            continue
        f_sin = fecha_aleatoria(f_ini, tope)
        f_resp = f_sin + timedelta(days=random.randint(3, 45))
        rechazo = random.choices(["NO", "SI"], weights=[0.75, 0.25])[0]
        m_sol = round(random.uniform(500, 15000), 2)
        m_rec = 0.0 if rechazo == "SI" else round(m_sol * random.uniform(0.6, 1.0), 2)
        siniestros.append((
            random.choice(TIPOS_SINIESTRO)[0], nro_contrato,
            f_sin, f_resp, rechazo, m_rec, m_sol,
        ))
    df_reg_siniestro = pd.DataFrame(siniestros, columns=[
        "nro_siniestro", "nro_contrato", "fecha_siniestro", "fecha_respuesta",
        "id_rechazo", "monto_reconocido", "monto_solicitado"])

    # -- METAS (Excel) : una fila por producto/anio ----------------------
    metas = []
    for (cod_prod, nb_prod, _t, precio) in PRODUCTOS:
        for annio in range(2022, 2026):
            metas.append((
                cod_prod, nb_prod, annio,
                round(precio * random.uniform(8, 20), 2),  # monto_meta_ingreso
                random.randint(3, 12),                     # meta_renovacion
                random.randint(5, 20),                     # meta_asegurados
            ))
    df_metas = pd.DataFrame(metas, columns=[
        "cod_producto", "nb_producto", "annio",
        "monto_meta_ingreso", "meta_renovacion", "meta_asegurados"])

    return {
        "pais": df_pais, "ciudad": df_ciudad, "sucursal": df_sucursal,
        "tipo_producto": df_tipo, "producto": df_producto,
        "cliente": df_cliente, "evaluacion_servicio": df_eval,
        "recomienda": df_recomienda, "contrato": df_contrato,
        "registro_contrato": df_reg_contrato, "siniestro": df_siniestro,
        "registro_siniestro": df_reg_siniestro, "_metas": df_metas,
    }


# ---------------------------------------------------------------------------
# Carga a Postgres
# ---------------------------------------------------------------------------
# Orden respetando dependencias de FK
ORDEN = [
    "pais", "ciudad", "sucursal", "tipo_producto", "producto", "cliente",
    "evaluacion_servicio", "recomienda", "contrato", "registro_contrato",
    "siniestro", "registro_siniestro",
]


def cargar(engine, datos):
    with engine.begin() as con:
        # Truncar en orden inverso (idempotencia)
        for t in reversed(ORDEN):
            con.execute(text(f'TRUNCATE TABLE {SCHEMA}.{t} RESTART IDENTITY CASCADE'))
    for t in ORDEN:
        datos[t].to_sql(t, engine, schema=SCHEMA, if_exists="append", index=False)
        print(f"  {t:22s} -> {len(datos[t]):5d} filas")


def main():
    url = (f"postgresql+psycopg2://{CONFIG['user']}:{CONFIG['password']}"
           f"@{CONFIG['host']}:{CONFIG['port']}/{CONFIG['database']}")
    engine = create_engine(url)

    print("Generando datos...")
    datos = construir_datos()

    print("Cargando a Postgres:")
    cargar(engine, datos)

    print(f"Escribiendo metas -> {os.path.abspath(ruta_metas)}")
    datos["_metas"].to_excel(ruta_metas, index=False, sheet_name="metas")

    print("Listo. Fuente poblada y metas.xlsx generado.")


if __name__ == "__main__":
    main()
