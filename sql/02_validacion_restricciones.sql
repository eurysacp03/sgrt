-- Prueba 01: aceptar una ruta con todos sus datos válidos.
INSERT INTO RUTAS(
    Ruta_id, Nombre, Tiempo_aproximado_de_ruta_en_minutos
)
VALUES (
    900001, 'Ruta de prueba', 45
);

-- Prueba 02: insertar una ruta con el mismo identificador.
INSERT INTO RUTAS(
    Ruta_id, Nombre, Tiempo_aproximado_de_ruta_en_minutos
)
VALUES (
    900001, 'Ruta de prueba 2', 30
);

-- Prueba 03: insertar una ruta distinta con duración de 0 minutos.
INSERT INTO RUTAS(
    Ruta_id, Nombre, Tiempo_aproximado_de_ruta_en_minutos
)
VALUES (
    900002, 'Ruta de prueba 3', 0
);

-- Prueba 04: insertar una ruta distinta sin nombre.
INSERT INTO RUTAS(
    Ruta_id, Nombre, Tiempo_aproximado_de_ruta_en_minutos
)
VALUES (
    900003, '', 15
);

-- Prueba 05: insertar un bus válido.
INSERT INTO BUSES(
    Placa_del_bus, Certificado_de_cupo, Fecha_compra, Kilometraje, Marca, Modelo, Capacidad, Estado, RUTAS_Ruta_id
)
VALUES (
    'PRUEBA-01', 'CUPO-PRUEBA-01', DATE '2025-01-01', 15000, 'Toyota', 'Coaster', 30, 'Operativo', 900001
);

-- Prueba 06: insertar otro bus con clave foránea inválida.
INSERT INTO BUSES(
    Placa_del_bus, Certificado_de_cupo, Fecha_compra, Kilometraje, Marca, Modelo, Capacidad, Estado, RUTAS_Ruta_id
)
VALUES (
    'PRUEBA-02', 'CUPO-PRUEBA-02', DATE '2025-01-01', 15000, 'Toyota', 'Coaster', 30, 'Operativo', 999999
);

-- Prueba 07: insertar una parada válida.
INSERT INTO PARADAS(
    Parada_id, Nombre, Provincia, Distrito, Corregimiento, Calle, Latitud, Longitud
)
VALUES (
    900001, 'Parada de prueba', 'Herrera', 'Chitré', 'Chitré', 'Calle de prueba', 7.96, -80.43
);

-- Prueba 08: insertar una parada en una ruta existente.
INSERT INTO PARADAS_POR_RUTA(
    PARADAS_Parada_id, Sentido_de_recorrido, Orden_de_paradas, Tiempo_aproximado_en_parada_en_minutos, RUTAS_Ruta_id
)
VALUES (
    900001, 'Ida', 1, 1.5, 900001
);

-- Prueba 09: repetir la combinación de ruta, sentido y orden.
INSERT INTO PARADAS_POR_RUTA(
    PARADAS_Parada_id, Sentido_de_recorrido, Orden_de_paradas, Tiempo_aproximado_en_parada_en_minutos, RUTAS_Ruta_id
)
VALUES (
    900001, 'Ida', 1, 2, 900001
);

-- Prueba 10: insertar un usuario válido.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'PRUEBA-U01', 'Usuario', 'De prueba', 'NO-REAL', NULL, DATE '2026-12-01', 'Activo'
);

-- Prueba 11: insertar un plan de suscripción válido.
INSERT INTO PLANES_DE_SUSCRIPCION(
    Plan_de_suscripcion_id, Nombre, Precio_mensual, Estado
)
VALUES (
    900001, 'Plan de prueba', 4.99, 'Activo'
);

-- Prueba 12: insertar una suscripción válida.
INSERT INTO SUSCRIPCIONES(
    Suscripcion_id, Precio_mensual_acordado, Fecha_de_inicio, Fecha_de_finalizacion, PLANES_DE_SUSCRIPCION_Plan_de_suscripcion_id, USUARIOS_Cedula_de_usuario
)
VALUES (
    900001, 4.99, DATE '2026-12-01', NULL, 900001, 'PRUEBA-U01'
);

-- Prueba 13: insertar un pago de suscripción válido.
INSERT INTO PAGOS_DE_SUSCRIPCION(
    Pago_de_suscripcion_id, Fecha_de_pago, Monto_pagado, Metodo_de_pago, SUSCRIPCIONES_Suscripcion_id, Inicio_del_periodo_cobrado, Finalizacion_del_periodo_cobrado
)
VALUES (
    900001, DATE '2026-12-01', 4.99, 'Tarjeta', 900001, DATE '2026-12-01', DATE '2027-01-01'
);

-- Prueba 14: repetir el período cobrado de la misma suscripción.
INSERT INTO PAGOS_DE_SUSCRIPCION(
    Pago_de_suscripcion_id, Fecha_de_pago, Monto_pagado, Metodo_de_pago, SUSCRIPCIONES_Suscripcion_id, Inicio_del_periodo_cobrado, Finalizacion_del_periodo_cobrado
)
VALUES (
    900002, DATE '2026-12-01', 4.99, 'Tarjeta', 900001, DATE '2026-12-01', DATE '2027-01-01'
);

-- Limpieza 01: eliminar el pago de suscripción de prueba.
DELETE FROM PAGOS_DE_SUSCRIPCION
WHERE Pago_de_suscripcion_id = 900001;

-- Limpieza 02: eliminar la suscripción de prueba.
DELETE FROM SUSCRIPCIONES
WHERE Suscripcion_id = 900001;

-- Limpieza 03: eliminar el plan de suscripción de prueba.
DELETE FROM PLANES_DE_SUSCRIPCION
WHERE Plan_de_suscripcion_id = 900001;

-- Limpieza 04: eliminar el usuario de prueba.
DELETE FROM USUARIOS
WHERE Cedula_de_usuario = 'PRUEBA-U01';

-- Limpieza 05: eliminar la asociación de parada y ruta de prueba.
DELETE FROM PARADAS_POR_RUTA
WHERE RUTAS_Ruta_id = 900001 AND Sentido_de_recorrido = 'Ida' AND Orden_de_paradas = 1;

-- Limpieza 06: eliminar la parada de prueba.
DELETE FROM PARADAS
WHERE Parada_id = 900001;

-- Limpieza 07: eliminar el bus de prueba.
DELETE FROM BUSES
WHERE Placa_del_bus = 'PRUEBA-01';

-- Limpieza 08: eliminar la ruta de prueba.
DELETE FROM RUTAS
WHERE Ruta_id = 900001;