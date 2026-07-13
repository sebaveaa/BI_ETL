-- ============================================================================
--  Proyecto BI - Fase II - Seguros Alta Vista
--  DATA WAREHOUSE (modelo dimensional Kimball - esquema constelacion)
--  schema: seguro_dw_g30124802     Motor: PostgreSQL
-- ----------------------------------------------------------------------------
--  8 dimensiones conformadas + 4 tablas de hechos (segun modelo Fase II).
--
--  Ajustes respecto al modelo de referencia (permitidos por el rubric):
--   - DIM_TIEMPO usa SMART KEY YYYYMMDD (ej. 20240315) como SK, evitando
--     lookups de fecha en el ETL.
--   - FACT_EVALUACION_SERVICIO incluye SK_DIM_TIEMPO (rol fecha_evaluacion)
--     para habilitar el indicador #9 ("ultimos 2 anios").
--   - En FACT_METAS las FK a cliente/contrato quedan NULL: las metas se fijan
--     por producto y anio, no por cliente/contrato individual.
-- ============================================================================

DROP SCHEMA IF EXISTS seguro_dw_g30124802 CASCADE;
CREATE SCHEMA seguro_dw_g30124802;
SET search_path TO seguro_dw_g30124802;

-- ===========================================================================
-- 1. DIMENSIONES CONFORMADAS
-- ===========================================================================

-- DIM_TIEMPO : SK = smart key YYYYMMDD
CREATE TABLE dim_tiempo (
    sk_dim_tiempo   INTEGER     PRIMARY KEY,   -- YYYYMMDD
    cod_annio       INTEGER     NOT NULL,
    cod_mes         INTEGER     NOT NULL,      -- 1-12
    cod_dia         INTEGER     NOT NULL,      -- 1-31
    desc_mes        VARCHAR(15) NOT NULL,      -- Enero, Febrero...
    desc_trimestre  VARCHAR(4)  NOT NULL,      -- Q1..Q4
    desc_semestre   VARCHAR(4)  NOT NULL,      -- S1, S2
    fecha_completa  DATE        NOT NULL
);

CREATE TABLE dim_cliente (
    sk_dim_cliente  INTEGER      PRIMARY KEY,
    cod_cliente     VARCHAR(10)  NOT NULL,     -- NK
    nb_cliente      VARCHAR(100),
    ci_rif          VARCHAR(20),
    telefono        VARCHAR(20),
    direccion       VARCHAR(200),
    sexo            CHAR(1),
    email           VARCHAR(120)
);

CREATE TABLE dim_producto (
    sk_dim_producto   INTEGER     PRIMARY KEY,
    cod_producto      VARCHAR(10) NOT NULL,    -- NK
    nb_producto       VARCHAR(80),
    descrip_producto  VARCHAR(200),
    cod_tipo_producto VARCHAR(10),
    nb_tipo_producto  VARCHAR(60),
    calificacion      INTEGER
);

CREATE TABLE dim_contrato (
    sk_dim_contrato  INTEGER     PRIMARY KEY,
    nro_contrato     VARCHAR(15) NOT NULL,     -- NK
    descrip_contrato VARCHAR(200)
);

CREATE TABLE dim_sucursal (
    sk_dim_sucursal INTEGER     PRIMARY KEY,
    cod_sucursal    VARCHAR(10) NOT NULL,      -- NK
    nb_sucursal     VARCHAR(80),
    cod_ciudad      VARCHAR(10),
    nb_ciudad       VARCHAR(60),
    cod_pais        VARCHAR(10),
    nb_pais         VARCHAR(60)
);

CREATE TABLE dim_estado_contrato (
    sk_dim_estado  INTEGER     PRIMARY KEY,
    cod_estado     CHAR(2)     NOT NULL,       -- AC, VE, SU
    descrip_estado VARCHAR(20) NOT NULL        -- Activo, Vencido, Suspendido
);

CREATE TABLE dim_evaluacion_servicio (
    sk_dim_evaluacion INTEGER     PRIMARY KEY,
    cod_evaluacion    VARCHAR(10) NOT NULL,    -- NK (1-5)
    nb_descrip        VARCHAR(20)              -- Malo..Excelente
);

CREATE TABLE dim_siniestro (
    sk_dim_siniestro   INTEGER     PRIMARY KEY,
    nro_siniestro      VARCHAR(15) NOT NULL,   -- NK (tipo)
    descrip_siniestro  VARCHAR(120)
);

-- ===========================================================================
-- 2. TABLAS DE HECHOS
-- ===========================================================================

-- 2.1 FACT_REGISTRO_CONTRATO  (indicadores 1,2,3,8,...)
--     DIM_TIEMPO en role-playing: fecha_inicio y fecha_fin.
CREATE TABLE fact_registro_contrato (
    sk_dim_tiempo_fecha_inicio INTEGER NOT NULL REFERENCES dim_tiempo(sk_dim_tiempo),
    sk_dim_tiempo_fecha_fin    INTEGER NOT NULL REFERENCES dim_tiempo(sk_dim_tiempo),
    sk_dim_cliente             INTEGER NOT NULL REFERENCES dim_cliente(sk_dim_cliente),
    sk_dim_contrato            INTEGER NOT NULL REFERENCES dim_contrato(sk_dim_contrato),
    sk_dim_producto            INTEGER NOT NULL REFERENCES dim_producto(sk_dim_producto),
    sk_dim_estado_contrato     INTEGER NOT NULL REFERENCES dim_estado_contrato(sk_dim_estado),
    monto              REAL,
    cantidad           INTEGER DEFAULT 1,   -- contador de contratos
    cantidad_cliente   INTEGER DEFAULT 1,
    cantidad_producto  INTEGER DEFAULT 1,
    cantidad_contrato  INTEGER DEFAULT 1
);

-- 2.2 FACT_REGISTRO_SINIESTRO  (indicador 20)
--     DIM_TIEMPO en role-playing: fecha_siniestro y fecha_respuesta.
CREATE TABLE fact_registro_siniestro (
    sk_fecha_siniestro INTEGER NOT NULL REFERENCES dim_tiempo(sk_dim_tiempo),
    sk_fecha_respuesta INTEGER          REFERENCES dim_tiempo(sk_dim_tiempo),
    sk_dim_cliente     INTEGER NOT NULL REFERENCES dim_cliente(sk_dim_cliente),
    sk_dim_contrato    INTEGER NOT NULL REFERENCES dim_contrato(sk_dim_contrato),
    sk_dim_sucursal    INTEGER NOT NULL REFERENCES dim_sucursal(sk_dim_sucursal),
    sk_dim_producto    INTEGER NOT NULL REFERENCES dim_producto(sk_dim_producto),
    sk_dim_siniestro   INTEGER NOT NULL REFERENCES dim_siniestro(sk_dim_siniestro),
    cantidad           INTEGER DEFAULT 1,
    monto_reconocido   REAL,
    monto_solicitado   REAL,
    id_rechazo         CHAR(2)
);

-- 2.3 FACT_EVALUACION_SERVICIO  (indicadores 9,16,...)
--     + SK_DIM_TIEMPO (fecha_evaluacion) : AJUSTE Fase II.
CREATE TABLE fact_evaluacion_servicio (
    sk_dim_cliente             INTEGER NOT NULL REFERENCES dim_cliente(sk_dim_cliente),
    sk_dim_producto            INTEGER NOT NULL REFERENCES dim_producto(sk_dim_producto),
    sk_dim_evaluacion_servicio INTEGER NOT NULL REFERENCES dim_evaluacion_servicio(sk_dim_evaluacion),
    sk_dim_tiempo              INTEGER NOT NULL REFERENCES dim_tiempo(sk_dim_tiempo),
    cantidad                   INTEGER DEFAULT 1,
    recomienda_amigo           REAL      -- 1 = recomienda, 0 = no (para % en Power BI)
);

-- 2.4 FACT_METAS  (indicadores 5,6,11,12)  -- snapshot periodico, semi-aditivo
--     Grano: una meta por producto y anio.
--     FK cliente/contrato NULL (la meta no se segmenta por cliente/contrato).
CREATE TABLE fact_metas (
    sk_dim_fecha_inicio_meta INTEGER NOT NULL REFERENCES dim_tiempo(sk_dim_tiempo),
    sk_dim_fecha_fin_meta    INTEGER NOT NULL REFERENCES dim_tiempo(sk_dim_tiempo),
    sk_dim_cliente           INTEGER          REFERENCES dim_cliente(sk_dim_cliente),
    sk_dim_producto          INTEGER NOT NULL REFERENCES dim_producto(sk_dim_producto),
    sk_dim_contrato          INTEGER          REFERENCES dim_contrato(sk_dim_contrato),
    monto_meta_ingreso       REAL,
    meta_renovacion          INTEGER,
    meta_asegurados          INTEGER
);

-- Indices sobre las FK de los hechos (rendimiento de joins en el DW)
CREATE INDEX idx_frc_prod   ON fact_registro_contrato (sk_dim_producto);
CREATE INDEX idx_frc_ini    ON fact_registro_contrato (sk_dim_tiempo_fecha_inicio);
CREATE INDEX idx_frs_tipo   ON fact_registro_siniestro (sk_dim_siniestro);
CREATE INDEX idx_fes_prod   ON fact_evaluacion_servicio (sk_dim_producto);
CREATE INDEX idx_fm_prod    ON fact_metas (sk_dim_producto);

-- ============================================================================
-- Fin DDL DW. Poblar con ../03_etl/etl.py
-- ============================================================================
