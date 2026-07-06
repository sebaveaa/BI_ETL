-- ============================================================================
--  Consultas de referencia de los 8 indicadores (contra el DW)
--  Sirven para (a) validar el ETL y (b) reproducir los numeros del dashboard.
--  Ejecutar sobre el schema del DW.
-- ============================================================================
SET search_path TO seguro_dw_g30124802;

-- ---------------------------------------------------------------------------
-- #1  Cantidad de Productos por Tipo de Producto
-- ---------------------------------------------------------------------------
SELECT nb_tipo_producto, COUNT(*) AS cantidad_productos
FROM dim_producto
GROUP BY nb_tipo_producto
ORDER BY cantidad_productos DESC;

-- ---------------------------------------------------------------------------
-- #2  Cantidad de contratos por estado
-- ---------------------------------------------------------------------------
SELECT e.descrip_estado, COUNT(*) AS cantidad_contratos
FROM fact_registro_contrato f
JOIN dim_estado_contrato e ON f.sk_dim_estado_contrato = e.sk_dim_estado
GROUP BY e.descrip_estado
ORDER BY cantidad_contratos DESC;

-- ---------------------------------------------------------------------------
-- #3  Ingresos en el anio por Producto
-- ---------------------------------------------------------------------------
SELECT t.cod_annio, p.nb_producto,
       ROUND(SUM(f.monto)::numeric, 2) AS ingresos
FROM fact_registro_contrato f
JOIN dim_producto p ON f.sk_dim_producto = p.sk_dim_producto
JOIN dim_tiempo   t ON f.sk_dim_tiempo_fecha_inicio = t.sk_dim_tiempo
GROUP BY t.cod_annio, p.nb_producto
ORDER BY t.cod_annio, ingresos DESC;

-- ---------------------------------------------------------------------------
-- #8  % de asegurados de sexo femenino por Producto
-- ---------------------------------------------------------------------------
SELECT p.nb_producto,
       ROUND(100.0 * SUM(CASE WHEN c.sexo = 'F' THEN 1 ELSE 0 END) / COUNT(*), 1)
         AS pct_femenino
FROM fact_registro_contrato f
JOIN dim_cliente  c ON f.sk_dim_cliente  = c.sk_dim_cliente
JOIN dim_producto p ON f.sk_dim_producto = p.sk_dim_producto
GROUP BY p.nb_producto
ORDER BY pct_femenino DESC;

-- ---------------------------------------------------------------------------
-- #12 Ingresos por Producto vendidos vs esperado (cumplimiento de meta)
-- ---------------------------------------------------------------------------
WITH real AS (
    SELECT f.sk_dim_producto, t.cod_annio, SUM(f.monto) AS ingreso
    FROM fact_registro_contrato f
    JOIN dim_tiempo t ON f.sk_dim_tiempo_fecha_inicio = t.sk_dim_tiempo
    GROUP BY f.sk_dim_producto, t.cod_annio
),
meta AS (
    SELECT m.sk_dim_producto, ti.cod_annio, SUM(m.monto_meta_ingreso) AS meta
    FROM fact_metas m
    JOIN dim_tiempo ti ON m.sk_dim_fecha_inicio_meta = ti.sk_dim_tiempo
    GROUP BY m.sk_dim_producto, ti.cod_annio
)
SELECT p.nb_producto, r.cod_annio,
       ROUND(r.ingreso::numeric, 2) AS ingreso_real,
       ROUND(me.meta::numeric, 2)   AS meta_ingreso,
       ROUND((100.0 * r.ingreso / NULLIF(me.meta, 0))::numeric, 1) AS pct_cumplimiento
FROM real r
JOIN meta me       ON r.sk_dim_producto = me.sk_dim_producto AND r.cod_annio = me.cod_annio
JOIN dim_producto p ON r.sk_dim_producto = p.sk_dim_producto
ORDER BY r.cod_annio, pct_cumplimiento DESC;

-- ---------------------------------------------------------------------------
-- #9  Top 10 Productos con mayor calificacion (ultimos 2 anios: 2024-2025)
-- ---------------------------------------------------------------------------
SELECT p.nb_producto,
       ROUND(AVG(e.cod_evaluacion::numeric), 2) AS promedio_estrellas,
       COUNT(*) AS cant_evaluaciones
FROM fact_evaluacion_servicio f
JOIN dim_producto           p ON f.sk_dim_producto = p.sk_dim_producto
JOIN dim_evaluacion_servicio e ON f.sk_dim_evaluacion_servicio = e.sk_dim_evaluacion
JOIN dim_tiempo             t ON f.sk_dim_tiempo = t.sk_dim_tiempo
WHERE t.cod_annio >= 2024
GROUP BY p.nb_producto
ORDER BY promedio_estrellas DESC, cant_evaluaciones DESC
LIMIT 10;

-- ---------------------------------------------------------------------------
-- #16 Cantidad de Calificaciones por Producto y Tipo de Calificacion
-- ---------------------------------------------------------------------------
SELECT p.nb_producto, e.nb_descrip, COUNT(*) AS cantidad
FROM fact_evaluacion_servicio f
JOIN dim_producto            p ON f.sk_dim_producto = p.sk_dim_producto
JOIN dim_evaluacion_servicio e ON f.sk_dim_evaluacion_servicio = e.sk_dim_evaluacion
GROUP BY p.nb_producto, e.nb_descrip
ORDER BY p.nb_producto, e.nb_descrip;

-- ---------------------------------------------------------------------------
-- #20 Cantidad de siniestros y monto reconocido por Tipo de Siniestro
-- ---------------------------------------------------------------------------
SELECT s.descrip_siniestro,
       COUNT(*)                                   AS cant_siniestros,
       ROUND(SUM(f.monto_reconocido)::numeric, 2) AS monto_reconocido
FROM fact_registro_siniestro f
JOIN dim_siniestro s ON f.sk_dim_siniestro = s.sk_dim_siniestro
GROUP BY s.descrip_siniestro
ORDER BY cant_siniestros DESC;
