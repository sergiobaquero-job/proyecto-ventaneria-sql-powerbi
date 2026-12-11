/* =====================================================================
   PROYECTO 1: Análisis de ventas, compras e inventario de una ventanería
   Motor: PostgreSQL
   Base: ventaneria (datos ficticios de una importadora y fabricante de
   ventanas de vidrio y aluminio en Colombia, año 2024)

   Pregunta central:
   ¿Dónde se concentra el dinero del negocio (sistemas, vidrios, clientes
   y ciudades) y cómo se comportan las compras a proveedores y el
   inventario frente a lo que se vende?

   Tablas: sistemas, vidrios, clientes, proveedores, componentes, ventas,
           cotizaciones, compras, inventario
   ===================================================================== */


/* ---------------------------------------------------------------------
   Pregunta 1: ¿Cómo evolucionan las ventas mes a mes?
   Hallazgo: los mejores meses son abril y julio; agosto y octubre
   venden unas tres veces menos.
   --------------------------------------------------------------------- */
SELECT DATE_TRUNC('month', fecha) AS mes,
       COUNT(id_venta) AS numero_ventas,
       SUM(precio_venta) AS total_vendido
FROM ventas
WHERE fecha >= DATE '2024-01-01'
  AND fecha <  DATE '2025-01-01'
GROUP BY DATE_TRUNC('month', fecha)
ORDER BY mes;


/* ---------------------------------------------------------------------
   Pregunta 2A: ¿Qué sistemas de ventanería venden más?
   Hallazgo: el Sistema Proyectante vende casi el doble que el segundo.
   Cantidad de ventas y dinero vendido no cuentan la misma historia.
   --------------------------------------------------------------------- */
SELECT s.nombre_sistema,
       COUNT(v.id_venta) AS numero_ventas,
       SUM(v.precio_venta) AS total_vendido
FROM ventas v
JOIN sistemas s ON v.id_sistema = s.id_sistema
GROUP BY s.nombre_sistema
ORDER BY total_vendido DESC;


/* ---------------------------------------------------------------------
   Pregunta 2B: ¿Qué tipos de vidrio venden más?
   Hallazgo: el vidrio templado de 6 mm lidera, con más del doble del
   segundo.
   --------------------------------------------------------------------- */
SELECT g.nombre_vidrio,
       COUNT(v.id_venta) AS numero_ventas,
       SUM(v.precio_venta) AS total_vendido
FROM ventas v
JOIN vidrios g ON v.id_vidrio = g.id_vidrio
GROUP BY g.nombre_vidrio
ORDER BY total_vendido DESC;


/* ---------------------------------------------------------------------
   Pregunta 3: ¿Cuáles son los 10 mejores clientes y qué porcentaje de
   las ventas representa cada uno?
   Hallazgo: los 10 mejores clientes concentran el 45,5 % de las ventas.
   Tres de ellos llevan el nombre "Urbanismo Capital": conviene
   verificar si son la misma empresa.
   --------------------------------------------------------------------- */
WITH totales_clientes AS (
    SELECT c.nombre_cliente,
           SUM(v.precio_venta) AS total_comprado
    FROM ventas v
    JOIN clientes c ON v.id_cliente = c.id_cliente
    GROUP BY c.nombre_cliente
)
SELECT nombre_cliente,
       total_comprado,
       ROUND(total_comprado * 100.0 / (SELECT SUM(total_comprado) FROM totales_clientes), 1) AS porcentaje
FROM totales_clientes
ORDER BY total_comprado DESC
LIMIT 10;


/* ---------------------------------------------------------------------
   Pregunta 4: ¿Qué ciudades compran más? (solo las que superan $5 millones)
   Hallazgo: Bogotá y Cali suman casi el 44 % de las ventas.
   --------------------------------------------------------------------- */
SELECT ciudad,
       COUNT(id_venta) AS numero_ventas,
       SUM(precio_venta) AS total_vendido
FROM ventas
GROUP BY ciudad
HAVING SUM(precio_venta) > 5000000
ORDER BY total_vendido DESC;


/* ---------------------------------------------------------------------
   Pregunta 5A: ¿Cuánto se le compra a cada proveedor?
   Hallazgo: tres proveedores concentran más de la mitad de lo comprado.
   --------------------------------------------------------------------- */
SELECT p.nombre_proveedor,
       COUNT(c.id_compra) AS numero_compras,
       SUM(c.total) AS total_comprado
FROM compras c
JOIN proveedores p ON c.id_proveedor = p.id_proveedor
GROUP BY p.nombre_proveedor
ORDER BY total_comprado DESC;


/* ---------------------------------------------------------------------
   Pregunta 5B: ¿En qué componentes se ahorra más frente al precio
   cotizado?
   Ahorro = (precio promedio cotizado - precio promedio pagado)
            x tiras compradas.
   Limitación: en estos datos simulados todas las compras se hicieron al
   precio más bajo cotizado, por eso el ahorro siempre es positivo.
   --------------------------------------------------------------------- */
WITH cotizado AS (
    SELECT id_componente,
           ROUND(AVG(precio_cotizado), 0) AS precio_promedio_cotizado
    FROM cotizaciones
    GROUP BY id_componente
),
pagado AS (
    SELECT id_componente,
           ROUND(AVG(precio_unitario), 0) AS precio_promedio_pagado,
           SUM(cantidad_tiras) AS tiras_compradas
    FROM compras
    GROUP BY id_componente
)
SELECT c.id_componente,
       c.precio_promedio_cotizado,
       p.precio_promedio_pagado,
       p.tiras_compradas,
       (c.precio_promedio_cotizado - p.precio_promedio_pagado) * p.tiras_compradas AS ahorro
FROM cotizado c
JOIN pagado p ON c.id_componente = p.id_componente
ORDER BY ahorro DESC
LIMIT 5;


/* ---------------------------------------------------------------------
   Pregunta 6: ¿Qué componentes tienen poco stock frente a su demanda?
   Cobertura en meses = stock / (tiras compradas en el año / 12).
   Se usan las compras como medida de la demanda.
   Hallazgo: los componentes 177 y 1103 del Sistema 3831 alcanzan para
   menos de 3 meses.
   --------------------------------------------------------------------- */
WITH compras_componente AS (
    SELECT id_componente,
           SUM(cantidad_tiras) AS tiras_compradas
    FROM compras
    GROUP BY id_componente
)
SELECT i.nombre,
       i.stock,
       c.tiras_compradas,
       ROUND(i.stock * 12.0 / c.tiras_compradas, 1) AS cobertura_meses
FROM inventario i
JOIN compras_componente c ON i.id_referencia = c.id_componente
WHERE i.tipo = 'Componente'
ORDER BY cobertura_meses
LIMIT 5;
