-- Consulta 01: analizar la cantidad de viajes por ruta y su estado.
SELECT
    r.Ruta_id,
    r.Nombre AS Ruta,
    COUNT(v.Viaje_id) AS Total_viajes,
    SUM(CASE WHEN v.Estado_de_viaje = 'Finalizado' THEN 1 ELSE 0 END) AS Finalizados,
    SUM(CASE WHEN v.Estado_de_viaje = 'Cancelado' THEN 1 ELSE 0 END) AS Cancelados,
    SUM(CASE WHEN v.Estado_de_viaje = 'En curso' THEN 1 ELSE 0 END) AS En_curso,
    SUM(CASE WHEN v.Estado_de_viaje = 'Programado' THEN 1 ELSE 0 END) AS Programados
FROM RUTAS r
LEFT JOIN BUSES b
    ON r.Ruta_id = b.RUTAS_Ruta_id
LEFT JOIN VIAJES v
    ON b.Placa_del_bus = v.BUSES_Placa_del_bus
GROUP BY r.Ruta_id, r.Nombre
ORDER BY r.Ruta_id;

-- Consulta 02. Medir la puntualidad de salida de los viajes finalizados por ruta.
SELECT
    r.Ruta_id,
    r.Nombre AS Ruta,
    COUNT(*) AS Finalizados,
    COUNT(CASE
        WHEN (v.Salida_real - v.Salida_programada) * 1440 <= 5 THEN 1
    END) AS Salidas_puntuales,
    ROUND(
        100 * COUNT(CASE
            WHEN (v.Salida_real - v.Salida_programada) * 1440 <= 5 THEN 1
        END) / COUNT(*),
        2
    ) AS Porcentaje_puntualidad
FROM RUTAS r
JOIN BUSES b
    ON r.Ruta_id = b.RUTAS_Ruta_id
JOIN VIAJES v
    ON b.Placa_del_bus = v.BUSES_Placa_del_bus
WHERE v.Estado_de_viaje = 'Finalizado'
GROUP BY r.Ruta_id, r.Nombre
ORDER BY r.Ruta_id;

-- Consulta 03. Calcular los ingresos por pasajes de cada ruta.
SELECT
    r.Ruta_id,
    r.Nombre AS Ruta,
    COUNT(p.Pago_de_pasaje_id) AS Total_pagos,
    SUM(p.Cantidad_de_pasajes) AS Pasajes_pagados,
    ROUND(SUM(p.Importe_total), 2) AS Ingresos_usd
FROM RUTAS r
JOIN BUSES b
    ON r.Ruta_id = b.RUTAS_Ruta_id
JOIN VIAJES v
    ON b.Placa_del_bus = v.BUSES_Placa_del_bus
JOIN PAGOS_DE_PASAJE p
    ON v.Viaje_id = p.VIAJES_Viaje_id
GROUP BY r.Ruta_id, r.Nombre
ORDER BY r.Ruta_id;