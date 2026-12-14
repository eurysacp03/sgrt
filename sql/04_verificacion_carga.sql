-- Ejecutar después de completar las siete importaciones CSV operativas.
-- Comprobaciones de solo lectura. Cada diferencia debe ser 0.

SELECT 'RUTAS' AS Tabla, 3 AS Esperados, COUNT(*) AS Cargados, COUNT(*) - 3 AS Diferencia FROM RUTAS
UNION ALL
SELECT 'BUSES' AS Tabla, 8 AS Esperados, COUNT(*) AS Cargados, COUNT(*) - 8 AS Diferencia FROM BUSES
UNION ALL
SELECT 'CONDUCTORES' AS Tabla, 13 AS Esperados, COUNT(*) AS Cargados, COUNT(*) - 13 AS Diferencia FROM CONDUCTORES
UNION ALL
SELECT 'PARADAS' AS Tabla, 5 AS Esperados, COUNT(*) AS Cargados, COUNT(*) - 5 AS Diferencia FROM PARADAS
UNION ALL
SELECT 'USUARIOS' AS Tabla, 150 AS Esperados, COUNT(*) AS Cargados, COUNT(*) - 150 AS Diferencia FROM USUARIOS
UNION ALL
SELECT 'PLANES_DE_SUSCRIPCION' AS Tabla, 3 AS Esperados, COUNT(*) AS Cargados, COUNT(*) - 3 AS Diferencia FROM PLANES_DE_SUSCRIPCION
UNION ALL
SELECT 'PARADAS_POR_RUTA' AS Tabla, 14 AS Esperados, COUNT(*) AS Cargados, COUNT(*) - 14 AS Diferencia FROM PARADAS_POR_RUTA
UNION ALL
SELECT 'VIAJES' AS Tabla, 2208 AS Esperados, COUNT(*) AS Cargados, COUNT(*) - 2208 AS Diferencia FROM VIAJES
UNION ALL
SELECT 'LECTURAS_OPERATIVAS' AS Tabla, 10257 AS Esperados, COUNT(*) AS Cargados, COUNT(*) - 10257 AS Diferencia FROM LECTURAS_OPERATIVAS
UNION ALL
SELECT 'MANTENIMIENTOS' AS Tabla, 28 AS Esperados, COUNT(*) AS Cargados, COUNT(*) - 28 AS Diferencia FROM MANTENIMIENTOS
UNION ALL
SELECT 'SUSCRIPCIONES' AS Tabla, 90 AS Esperados, COUNT(*) AS Cargados, COUNT(*) - 90 AS Diferencia FROM SUSCRIPCIONES
UNION ALL
SELECT 'PAGOS_DE_PASAJE' AS Tabla, 39581 AS Esperados, COUNT(*) AS Cargados, COUNT(*) - 39581 AS Diferencia FROM PAGOS_DE_PASAJE
UNION ALL
SELECT 'PAGOS_DE_SUSCRIPCION' AS Tabla, 170 AS Esperados, COUNT(*) AS Cargados, COUNT(*) - 170 AS Diferencia FROM PAGOS_DE_SUSCRIPCION;

-- Distribución de viajes por estado.
SELECT Estado_de_viaje, COUNT(*) AS Cantidad
FROM VIAJES
GROUP BY Estado_de_viaje
ORDER BY Estado_de_viaje;

-- Totales monetarios de control, expresados en USD.
SELECT 'Ingresos por pasajes' AS Concepto, 53638.70 AS Esperado, NVL(SUM(Importe_total), 0) AS Cargado, NVL(SUM(Importe_total), 0) - 53638.70 AS Diferencia FROM PAGOS_DE_PASAJE
UNION ALL
SELECT 'Ingresos por suscripciones' AS Concepto, 920.10 AS Esperado, NVL(SUM(Monto_pagado), 0) AS Cargado, NVL(SUM(Monto_pagado), 0) - 920.10 AS Diferencia FROM PAGOS_DE_SUSCRIPCION
UNION ALL
SELECT 'Costo de mantenimientos finalizados' AS Concepto, 4404.57 AS Esperado, NVL(SUM(Costo_del_mantenimiento), 0) AS Cargado, NVL(SUM(Costo_del_mantenimiento), 0) - 4404.57 AS Diferencia FROM MANTENIMIENTOS WHERE Estado_de_mantenimiento = 'Finalizado';
