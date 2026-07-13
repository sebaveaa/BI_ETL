# Proyecto BI — Fase II — Seguros Alta Vista

Solución de inteligencia de negocio local: **PostgreSQL** (fuente + DW) →
**ETL en Python** → **Dashboard en Power BI**. Cédula del grupo: `30124802`.

- BD fuente: schema `seguro_g30124802`
- Data Warehouse: schema `seguro_dw_g30124802`
- 8 indicadores implementados: **1, 2, 3, 8, 9, 12, 16, 20**

## Estructura

```
BI/
├── 01_fuente/
│   ├── 01_ddl_seguro_g30124802.sql   # DDL BD fuente
│   ├── 02_generar_datos.py           # Faker -> puebla fuente + genera metas.xlsx
│   └── metas.xlsx                    # (fuente de datos extra en Excel)
├── 02_dw/
│   └── 01_ddl_seguro_dw_g30124802.sql # DDL DW (8 dims + 4 facts)
├── 03_etl/
│   ├── etl.py                        # ETL extract-transform-load
│   └── etl_notebook.ipynb            # notebook con logs/evidencia (defensa)
├── 04_dashboard/
│   ├── GUIA_POWERBI.md               # cómo armar el dashboard + medidas DAX
│   ├── indicadores_referencia.sql    # los 8 indicadores en SQL (validación)
│   └── seguros_altavista.pbix        # (lo construyes en Power BI)
├── requirements.txt
└── entregables/                      # capturas y scripts finales para entregar
```

## Requisitos previos (una vez)

1. **PostgreSQL** + pgAdmin — https://www.postgresql.org/download/windows/
2. **Python 3.10+** — luego, en la carpeta `BI`:
   ```powershell
   python -m venv .venv
   .\.venv\Scripts\Activate.ps1
   pip install -r requirements.txt
   ```
3. **Power BI Desktop** (Microsoft Store) + proveedor **Npgsql** (ver GUIA_POWERBI.md).
4. Configurar la conexión: por defecto usa `localhost/postgres/postgres`. Si tu
   contraseña o base difieren, define variables de entorno antes de correr Python:
   ```powershell
   $env:PGPASSWORD = "tu_password"
   $env:PGDATABASE = "postgres"
   ```

## Orden de ejecución

```powershell
# 1) Crear la BD fuente (schema + tablas)
psql -U postgres -d postgres -f 01_fuente/01_ddl_seguro_g30124802.sql

# 2) Poblar la fuente y generar 01_fuente/metas.xlsx
python 01_fuente/02_generar_datos.py

# 3) Crear el DW (schema + dims + facts)
psql -U postgres -d postgres -f 02_dw/01_ddl_seguro_dw_g30124802.sql

# 4) Ejecutar el ETL (fuente + Excel -> DW)
python 03_etl/etl.py
#    (o abrir 03_etl/etl_notebook.ipynb para la versión con evidencia)

# 5) Validar los indicadores
psql -U postgres -d postgres -f 04_dashboard/indicadores_referencia.sql

# 6) Construir el dashboard siguiendo 04_dashboard/GUIA_POWERBI.md
```

> `psql`/`pg_dump` están en la carpeta `bin` de PostgreSQL
> (ej. `C:\Program Files\PostgreSQL\16\bin`). Agrégala al PATH o usa la ruta completa.

## Generar los scripts .sql de entrega (estructura + datos)

El rubric pide entregar la fuente y el DW como script `.sql` con estructura **y** datos:

```powershell
pg_dump -U postgres -d postgres -n seguro_g30124802    -f entregables/seguro_g30124802_full.sql
pg_dump -U postgres -d postgres -n seguro_dw_g30124802 -f entregables/seguro_dw_g30124802_full.sql
```

## Checklist de entregables (según rubric)

- [ ] `entregables/seguro_g30124802_full.sql` — fuente (estructura + datos)
- [ ] Captura de pantalla de la fuente implementada en pgAdmin
- [ ] `entregables/seguro_dw_g30124802_full.sql` — DW (estructura + datos)
- [ ] `03_etl/etl.py` + `etl_notebook.ipynb` + `01_fuente/metas.xlsx` — repositorio ETL
- [ ] `04_dashboard/seguros_altavista.pbix` — dashboard con los 8 indicadores
- [ ] Todos los integrantes listos para la defensa (13 de julio 2026)

## Notas para la defensa

- **Python como herramienta ETL**: el enunciado (punto 3) permite "lenguaje de
  programación… libertad de escoger". Python cumple.
- **ETL multi-fuente**: integra la BD relacional + la hoja Excel de metas
  (fiel a la narrativa Fase I: "la gerencia tiene las metas en una Hoja de Excel").
- **Smart key `YYYYMMDD`** en `dim_tiempo`: evita lookups de fecha en el ETL.
- **Role-playing** de la dimensión tiempo resuelto con relaciones activas/inactivas.
- **Ajuste permitido**: se agregó `fecha_evaluacion` para habilitar el filtro
  "últimos 2 años" del indicador #9.
