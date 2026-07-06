# Guía de armado del Dashboard en Power BI

Portal analítico (`seguros_altavista.pbix`) que visualiza los 8 indicadores.

---

## 1. Conexión al DW (modo Import)

1. Power BI Desktop → **Obtener datos** → **PostgreSQL database**.
2. Servidor: `localhost` · Base de datos: `postgres` (o la tuya).
3. **Modo de conectividad: Import** (no DirectQuery).
4. En el navegador, seleccionar del schema `seguro_dw_g30124802` las **12 tablas**:
   las 8 `dim_*` y las 4 `fact_*`. Cargar.

> Si pide un proveedor, instalar **Npgsql** (buscar "Npgsql GAC installer").
> Marcar "NpgSQL install to GAC" durante la instalación y reiniciar Power BI.

---

## 2. Modelo (relaciones estrella)

Power BI suele autodetectar. Verificar/crear en la vista **Modelo**. Regla:
una sola relación **activa** por par tabla-fecha; las segundas fechas quedan **inactivas**.

| Tabla hecho | Columna | → `dim_tiempo` | Estado |
|---|---|---|---|
| fact_registro_contrato | sk_dim_tiempo_fecha_inicio | sk_dim_tiempo | **Activa** |
| fact_registro_contrato | sk_dim_tiempo_fecha_fin | sk_dim_tiempo | Inactiva |
| fact_registro_siniestro | sk_fecha_siniestro | sk_dim_tiempo | **Activa** |
| fact_registro_siniestro | sk_fecha_respuesta | sk_dim_tiempo | Inactiva |
| fact_evaluacion_servicio | sk_dim_tiempo | sk_dim_tiempo | **Activa** |
| fact_metas | sk_dim_fecha_inicio_meta | sk_dim_tiempo | **Activa** |
| fact_metas | sk_dim_fecha_fin_meta | sk_dim_tiempo | Inactiva |

Las FK dimensionales normales (cliente, producto, contrato, sucursal, estado,
siniestro, evaluación) → relación 1:* activa hacia su dimensión.

---

## 3. Columnas y medidas DAX

**Columna calculada** en `dim_evaluacion_servicio` (para promediar estrellas):

```DAX
valor_estrellas = VALUE(dim_evaluacion_servicio[cod_evaluacion])
```

**Medidas** (crear en una tabla `_Medidas` vacía o sobre los hechos):

```DAX
Ingresos = SUM(fact_registro_contrato[monto])

Cantidad Contratos = COUNTROWS(fact_registro_contrato)

Cantidad Femenino =
    CALCULATE(COUNTROWS(fact_registro_contrato), dim_cliente[sexo] = "F")

% Femenino = DIVIDE([Cantidad Femenino], [Cantidad Contratos])

Meta Ingreso = SUM(fact_metas[monto_meta_ingreso])

% Cumplimiento Meta = DIVIDE([Ingresos], [Meta Ingreso])

Promedio Estrellas =
    AVERAGEX(fact_evaluacion_servicio, RELATED(dim_evaluacion_servicio[valor_estrellas]))

% Recomienda = AVERAGE(fact_evaluacion_servicio[recomienda_amigo])

Cantidad Siniestros = COUNTROWS(fact_registro_siniestro)

Monto Reconocido = SUM(fact_registro_siniestro[monto_reconocido])
```

---

## 4. Visuales por indicador

| # | Indicador | Visual | Eje / Valores |
|---|---|---|---|
| 1 | Productos por Tipo | Gráfico de **barras** | Eje: `dim_producto[nb_tipo_producto]` · Valor: Recuento de `nb_producto` |
| 2 | Contratos por estado | **Dona** | Leyenda: `dim_estado_contrato[descrip_estado]` · Valor: `[Cantidad Contratos]` |
| 3 | Ingresos por año/producto | **Columnas + línea** | Eje: `dim_tiempo[cod_annio]` · Leyenda: `nb_producto` · Valor: `[Ingresos]` |
| 8 | % femenino por producto | **Barras apiladas** | Eje: `nb_producto` · Valor: `[% Femenino]` |
| 12 | Ingresos vs esperado | **Medidor (Gauge)** | Valor: `[Ingresos]` · Objetivo: `[Meta Ingreso]` (o mostrar `[% Cumplimiento Meta]`) |
| 9 | Top 10 calificación (2024-25) | **Tabla** + filtro Top N | Cols: `nb_producto`, `[Promedio Estrellas]` · Filtro: Top 10 por Promedio; `cod_annio` ≥ 2024 |
| 16 | Calificaciones por producto/tipo | **Matriz** (mapa de calor) | Filas: `nb_producto` · Cols: `dim_evaluacion_servicio[nb_descrip]` · Valor: recuento |
| 20 | Siniestros por tipo | **Barras** + tarjeta KPI | Eje: `descrip_siniestro` · Valores: `[Cantidad Siniestros]`, `[Monto Reconocido]` |

---

## 5. Pestañas (páginas) y búsqueda

Agrupar en **4 pestañas** con segmentaciones (slicers) para "opciones de búsqueda":

- **Ventas e Ingresos** → indicadores 2, 3, 12
- **Clientes y Productos** → indicadores 1, 8
- **Calidad de Servicio** → indicadores 9, 16
- **Siniestros** → indicador 20

**Slicers** recomendados (repetir en cada página o usar sincronización):
`dim_tiempo[cod_annio]`, `dim_producto[nb_tipo_producto]`, `dim_sucursal[nb_sucursal]`.

Esto cumple el requisito del rubric: *búsqueda + diversos tipos de vista
(barras, torta, tablas dinámicas, selectores) + pestañas de agrupación*.
