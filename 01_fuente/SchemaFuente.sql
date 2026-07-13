-- ============================================================================
--  Proyecto BI - Fase II - Seguros Alta Vista
--  BD FUENTE (transaccional)   ->  schema: seguro_g30124802
--  Motor: PostgreSQL
-- ----------------------------------------------------------------------------
--  Nomenclatura pedida por el rubric: SEGURO_GXX (XX = cedula = 30124802).
--  PostgreSQL normaliza identificadores sin comillas a minusculas, por eso el
--  schema queda como  seguro_g30124802  (equivale a SEGURO_G30124802).
--
--  Modelo relacional segun enunciado Fase I. Unico ajuste permitido por el
--  rubric ("pueden agregar o ajustar algun atributo"): se agrega la columna
--  fecha_evaluacion a RECOMIENDA, para poder resolver el indicador #9
--  ("Top 10 ... en los ultimos 2 anios").
-- ============================================================================

DROP SCHEMA IF EXISTS seguro_g30124802 CASCADE;
CREATE SCHEMA seguro_g30124802;
SET search_path TO seguro_g30124802;

-- ---------------------------------------------------------------------------
-- Geografia
-- ---------------------------------------------------------------------------
CREATE TABLE pais (
    cod_pais   VARCHAR(10) PRIMARY KEY,
    nb_pais    VARCHAR(60) NOT NULL
);

CREATE TABLE ciudad (
    cod_ciudad VARCHAR(10) PRIMARY KEY,
    nb_ciudad  VARCHAR(60) NOT NULL,
    cod_pais   VARCHAR(10) NOT NULL REFERENCES pais(cod_pais)
);

CREATE TABLE sucursal (
    cod_sucursal VARCHAR(10) PRIMARY KEY,
    nb_sucursal  VARCHAR(80) NOT NULL,   -- ej. Sucursal Caracas, Sucursal Zulia
    cod_ciudad   VARCHAR(10) NOT NULL REFERENCES ciudad(cod_ciudad)
);

-- ---------------------------------------------------------------------------
-- Catalogo de productos (seguros)
-- ---------------------------------------------------------------------------
CREATE TABLE tipo_producto (
    cod_tipo_producto VARCHAR(10) PRIMARY KEY,
    nb_tipo_producto  VARCHAR(60) NOT NULL   -- Personales, Danos, Patrimoniales...
);

CREATE TABLE producto (
    cod_producto      VARCHAR(10) PRIMARY KEY,
    nb_producto       VARCHAR(80) NOT NULL,   -- Automovil, Salud, Incendios...
    descripcion       VARCHAR(200),
    cod_tipo_producto VARCHAR(10) NOT NULL REFERENCES tipo_producto(cod_tipo_producto),
    calificacion      INTEGER                 -- calificacion promedio 1-5
);

-- ---------------------------------------------------------------------------
-- Clientes
-- ---------------------------------------------------------------------------
CREATE TABLE cliente (
    cod_cliente  VARCHAR(10) PRIMARY KEY,
    nb_cliente   VARCHAR(100) NOT NULL,
    ci_rif       VARCHAR(20)  NOT NULL,   -- cedula / RIF
    telefono     VARCHAR(20),
    direccion    VARCHAR(200),
    sexo         CHAR(1)      NOT NULL CHECK (sexo IN ('M','F')),
    email        VARCHAR(120),
    cod_sucursal VARCHAR(10)  NOT NULL REFERENCES sucursal(cod_sucursal)
);

-- ---------------------------------------------------------------------------
-- Evaluacion de servicio  (catalogo de calificaciones 1-5)
-- ---------------------------------------------------------------------------
CREATE TABLE evaluacion_servicio (
    cod_evaluacion_servicio INTEGER PRIMARY KEY,   -- 1..5
    nb_descripcion          VARCHAR(20) NOT NULL   -- Malo, Regular, Bueno, Muy Bueno, Excelente
);

-- RECOMIENDA: un cliente evalua un producto (una vez).
--  cod_evaluacion_servicio = estrellas otorgadas (1-5)
--  recomienda_amigo        = 'SI' / 'NO'
--  fecha_evaluacion        = AJUSTE Fase II (~ fecha_fin del contrato)
CREATE TABLE recomienda (
    cod_cliente             VARCHAR(10) NOT NULL REFERENCES cliente(cod_cliente),
    cod_producto            VARCHAR(10) NOT NULL REFERENCES producto(cod_producto),
    cod_evaluacion_servicio INTEGER     NOT NULL REFERENCES evaluacion_servicio(cod_evaluacion_servicio),
    recomienda_amigo        CHAR(2)     NOT NULL CHECK (recomienda_amigo IN ('SI','NO')),
    fecha_evaluacion        DATE        NOT NULL,
    PRIMARY KEY (cod_cliente, cod_producto)
);

-- ---------------------------------------------------------------------------
-- Contratos
-- ---------------------------------------------------------------------------
CREATE TABLE contrato (
    nro_contrato    VARCHAR(15) PRIMARY KEY,
    descrip_contrato VARCHAR(200)
);

-- REGISTRO_CONTRATO: grano = un contrato formalizado por cliente/producto.
--  estado_contrato: 'Activo' | 'Vencido' | 'Suspendido'
CREATE TABLE registro_contrato (
    nro_contrato    VARCHAR(15) PRIMARY KEY REFERENCES contrato(nro_contrato),
    cod_producto    VARCHAR(10) NOT NULL REFERENCES producto(cod_producto),
    cod_cliente     VARCHAR(10) NOT NULL REFERENCES cliente(cod_cliente),
    fecha_inicio    DATE        NOT NULL,
    fecha_fin       DATE        NOT NULL,
    monto           NUMERIC(14,2) NOT NULL,
    estado_contrato VARCHAR(15) NOT NULL CHECK (estado_contrato IN ('Activo','Vencido','Suspendido'))
);

-- ---------------------------------------------------------------------------
-- Siniestros
-- ---------------------------------------------------------------------------
-- SINIESTRO: catalogo de tipos/naturaleza del siniestro.
CREATE TABLE siniestro (
    nro_siniestro        VARCHAR(15) PRIMARY KEY,
    descripcion_siniestro VARCHAR(120) NOT NULL   -- ej. Choque, Robo, Incendio...
);

-- REGISTRO_SINIESTRO: grano = un siniestro reportado sobre un contrato.
--  id_rechazo: 'SI' (rechazado) / 'NO' (aceptado)
CREATE TABLE registro_siniestro (
    id_registro_siniestro SERIAL PRIMARY KEY,
    nro_siniestro    VARCHAR(15) NOT NULL REFERENCES siniestro(nro_siniestro),
    nro_contrato     VARCHAR(15) NOT NULL REFERENCES registro_contrato(nro_contrato),
    fecha_siniestro  DATE        NOT NULL,
    fecha_respuesta  DATE,
    id_rechazo       CHAR(2)     NOT NULL CHECK (id_rechazo IN ('SI','NO')),
    monto_reconocido NUMERIC(14,2) DEFAULT 0,
    monto_solicitado NUMERIC(14,2) NOT NULL
);

-- ---------------------------------------------------------------------------
-- Indices utiles para el ETL (lecturas por fecha / FK)
-- ---------------------------------------------------------------------------
CREATE INDEX idx_reg_contrato_fecha  ON registro_contrato (fecha_inicio);
CREATE INDEX idx_reg_siniestro_fecha ON registro_siniestro (fecha_siniestro);
CREATE INDEX idx_recomienda_fecha    ON recomienda (fecha_evaluacion);

-- ============================================================================
-- Fin DDL fuente. Poblar con 02_generar_datos.py
-- ============================================================================
