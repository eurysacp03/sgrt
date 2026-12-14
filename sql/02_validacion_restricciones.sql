-- Prueba 01: aceptar una ruta con todos sus datos válidos.
-- Resultado esperado: una fila insertada.
INSERT INTO RUTAS(
    Ruta_id, Nombre, Tiempo_aproximado_de_ruta_en_minutos
)
VALUES (
    900001, 'Ruta de prueba', 45
);

-- Prueba 02: insertar una ruta con el mismo identificador.
-- Resultado esperado: rechazo con ORA-00001 por RUTAS_PK.
INSERT INTO RUTAS(
    Ruta_id, Nombre, Tiempo_aproximado_de_ruta_en_minutos
)
VALUES (
    900001, 'Ruta de prueba 2', 30
);

-- Prueba 03: insertar una ruta distinta con duración de 0 minutos.
-- Resultado esperado: rechazo con ORA-02290 por RUTAS_Duracion_CK.
INSERT INTO RUTAS(
    Ruta_id, Nombre, Tiempo_aproximado_de_ruta_en_minutos
)
VALUES (
    900002, 'Ruta de prueba 3', 0
);

-- Prueba 04: insertar una ruta distinta sin nombre.
-- Resultado esperado: rechazo con ORA-01400 porque Nombre es obligatorio.
INSERT INTO RUTAS(
    Ruta_id, Nombre, Tiempo_aproximado_de_ruta_en_minutos
)
VALUES (
    900003, '', 15
);

-- Prueba 05: insertar un bus válido.
-- Resultado esperado: una fila insertada.
INSERT INTO BUSES(
    Placa_del_bus, Certificado_de_cupo, Fecha_compra, Kilometraje, Marca, Modelo, Capacidad, Estado, RUTAS_Ruta_id
)
VALUES (
    'PRUEBA-01', 'CUPO-PRUEBA-01', DATE '2025-01-01', 15000, 'Toyota', 'Coaster', 30, 'Operativo', 900001
);

-- Prueba 06: insertar otro bus con clave foránea inválida.
-- Resultado esperado: rechazo con ORA-02291 por BUSES_RUTAS_FK.
INSERT INTO BUSES(
    Placa_del_bus, Certificado_de_cupo, Fecha_compra, Kilometraje, Marca, Modelo, Capacidad, Estado, RUTAS_Ruta_id
)
VALUES (
    'PRUEBA-02', 'CUPO-PRUEBA-02', DATE '2025-01-01', 15000, 'Toyota', 'Coaster', 30, 'Operativo', 999999
);

-- Prueba 07: insertar una parada válida.
-- Resultado esperado: una fila insertada.
INSERT INTO PARADAS(
    Parada_id, Nombre, Provincia, Distrito, Corregimiento, Calle, Latitud, Longitud
)
VALUES (
    900001, 'Parada de prueba', 'Herrera', 'Chitré', 'Chitré', 'Calle de prueba', 7.96, -80.43
);

-- Prueba 08: insertar una parada en una ruta existente.
-- Resultado esperado: una fila insertada.
INSERT INTO PARADAS_POR_RUTA(
    PARADAS_Parada_id, Sentido_de_recorrido, Orden_de_paradas, Tiempo_aproximado_en_parada_en_minutos, RUTAS_Ruta_id
)
VALUES (
    900001, 'Ida', 1, 1.5, 900001
);

-- Prueba 09: repetir la combinación de ruta, sentido y orden.
-- Resultado esperado: rechazo con ORA-00001 por PARADAS_POR_RUTA_PK.
INSERT INTO PARADAS_POR_RUTA(
    PARADAS_Parada_id, Sentido_de_recorrido, Orden_de_paradas, Tiempo_aproximado_en_parada_en_minutos, RUTAS_Ruta_id
)
VALUES (
    900001, 'Ida', 1, 2, 900001
);

-- Prueba 10: insertar un usuario válido.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'PRUEBA-U01', 'Usuario', 'De prueba', 'NO-REAL', NULL, DATE '2026-12-01', 'Activo'
);

-- Prueba 11: insertar un plan de suscripción válido.
-- Resultado esperado: una fila insertada.
INSERT INTO PLANES_DE_SUSCRIPCION(
    Plan_de_suscripcion_id, Nombre, Precio_mensual, Estado
)
VALUES (
    900001, 'Plan de prueba', 4.99, 'Activo'
);

-- Prueba 12: insertar una suscripción válida.
-- Resultado esperado: una fila insertada.
INSERT INTO SUSCRIPCIONES(
    Suscripcion_id, Precio_mensual_acordado, Fecha_de_inicio, Fecha_de_finalizacion, PLANES_DE_SUSCRIPCION_Plan_de_suscripcion_id, USUARIOS_Cedula_de_usuario
)
VALUES (
    900001, 4.99, DATE '2026-12-01', NULL, 900001, 'PRUEBA-U01'
);

-- Prueba 13: insertar un pago de suscripción válido.
-- Resultado esperado: una fila insertada.
INSERT INTO PAGOS_DE_SUSCRIPCION(
    Pago_de_suscripcion_id, Fecha_de_pago, Monto_pagado, Metodo_de_pago, SUSCRIPCIONES_Suscripcion_id, Inicio_del_periodo_cobrado, Finalizacion_del_periodo_cobrado
)
VALUES (
    900001, DATE '2026-12-01', 4.99, 'Tarjeta', 900001, DATE '2026-12-01', DATE '2027-01-01'
);

-- Prueba 14: repetir el período cobrado de la misma suscripción.
-- Resultado esperado: rechazo con ORA-00001 por PAGOS_DE_SUSCRIPCION_Periodo_UK.
INSERT INTO PAGOS_DE_SUSCRIPCION(
    Pago_de_suscripcion_id, Fecha_de_pago, Monto_pagado, Metodo_de_pago, SUSCRIPCIONES_Suscripcion_id, Inicio_del_periodo_cobrado, Finalizacion_del_periodo_cobrado
)
VALUES (
    900002, DATE '2026-12-01', 4.99, 'Tarjeta', 900001, DATE '2026-12-01', DATE '2027-01-01'
);

-- Prueba 15: aceptar un conductor válido para los viajes de prueba.
-- Resultado esperado: una fila insertada.
INSERT INTO CONDUCTORES(
    Cedula_del_conductor, Nombre, Apellido, Numero_de_telefono, Correo, Licencia_vigente
)
VALUES (
    'PRUEBA-C01', 'Conductor', 'De prueba', 'NO-REAL', NULL, 1
);

-- Prueba 16: aceptar un viaje finalizado con fechas coherentes.
-- Resultado esperado: una fila insertada.
INSERT INTO VIAJES(
    Viaje_id, Jornada, Sentido, Salida_programada, Salida_real, Estado_de_viaje, Llegada_programada, Llegada_real, CONDUCTORES_Cedula_del_conductor, BUSES_Placa_del_bus
)
VALUES (
    900010, 'Mañana', 'Ida', TO_DATE('2026-12-01 06:00', 'YYYY-MM-DD HH24:MI'), TO_DATE('2026-12-01 06:05', 'YYYY-MM-DD HH24:MI'), 'Finalizado', TO_DATE('2026-12-01 07:00', 'YYYY-MM-DD HH24:MI'), TO_DATE('2026-12-01 07:05', 'YYYY-MM-DD HH24:MI'), 'PRUEBA-C01', 'PRUEBA-01'
);

-- Prueba 17: aceptar un viaje programado sin salida ni llegada reales.
-- Resultado esperado: una fila insertada.
INSERT INTO VIAJES(
    Viaje_id, Jornada, Sentido, Salida_programada, Salida_real, Estado_de_viaje, Llegada_programada, Llegada_real, CONDUCTORES_Cedula_del_conductor, BUSES_Placa_del_bus
)
VALUES (
    900011, 'Mañana', 'Ida', TO_DATE('2026-12-02 06:00', 'YYYY-MM-DD HH24:MI'), NULL, 'Programado', TO_DATE('2026-12-02 07:00', 'YYYY-MM-DD HH24:MI'), NULL, 'PRUEBA-C01', 'PRUEBA-01'
);

-- Prueba 18: aceptar un viaje en curso sin llegada real.
-- Resultado esperado: una fila insertada.
INSERT INTO VIAJES(
    Viaje_id, Jornada, Sentido, Salida_programada, Salida_real, Estado_de_viaje, Llegada_programada, Llegada_real, CONDUCTORES_Cedula_del_conductor, BUSES_Placa_del_bus
)
VALUES (
    900012, 'Mañana', 'Ida', TO_DATE('2026-12-03 06:00', 'YYYY-MM-DD HH24:MI'), TO_DATE('2026-12-03 06:05', 'YYYY-MM-DD HH24:MI'), 'En curso', TO_DATE('2026-12-03 07:00', 'YYYY-MM-DD HH24:MI'), NULL, 'PRUEBA-C01', 'PRUEBA-01'
);

-- Prueba 19: rechazar un viaje finalizado sin llegada real.
-- Resultado esperado: rechazo con ORA-02290 por VIAJES_Estado_fechas_CK.
INSERT INTO VIAJES(
    Viaje_id, Jornada, Sentido, Salida_programada, Salida_real, Estado_de_viaje, Llegada_programada, Llegada_real, CONDUCTORES_Cedula_del_conductor, BUSES_Placa_del_bus
)
VALUES (
    900013, 'Mañana', 'Ida', TO_DATE('2026-12-04 06:00', 'YYYY-MM-DD HH24:MI'), TO_DATE('2026-12-04 06:05', 'YYYY-MM-DD HH24:MI'), 'Finalizado', TO_DATE('2026-12-04 07:00', 'YYYY-MM-DD HH24:MI'), NULL, 'PRUEBA-C01', 'PRUEBA-01'
);

-- Prueba 20: rechazar una llegada programada anterior a la salida.
-- Resultado esperado: rechazo con ORA-02290 por VIAJES_Fechas_programadas_CK.
INSERT INTO VIAJES(
    Viaje_id, Jornada, Sentido, Salida_programada, Salida_real, Estado_de_viaje, Llegada_programada, Llegada_real, CONDUCTORES_Cedula_del_conductor, BUSES_Placa_del_bus
)
VALUES (
    900014, 'Mañana', 'Ida', TO_DATE('2026-12-04 06:00', 'YYYY-MM-DD HH24:MI'), NULL, 'Programado', TO_DATE('2026-12-04 05:59', 'YYYY-MM-DD HH24:MI'), NULL, 'PRUEBA-C01', 'PRUEBA-01'
);

-- Prueba 21: rechazar una llegada real anterior a la salida real.
-- Resultado esperado: rechazo con ORA-02290 por VIAJES_Fechas_reales_CK.
INSERT INTO VIAJES(
    Viaje_id, Jornada, Sentido, Salida_programada, Salida_real, Estado_de_viaje, Llegada_programada, Llegada_real, CONDUCTORES_Cedula_del_conductor, BUSES_Placa_del_bus
)
VALUES (
    900015, 'Mañana', 'Ida', TO_DATE('2026-12-04 06:00', 'YYYY-MM-DD HH24:MI'), TO_DATE('2026-12-04 06:05', 'YYYY-MM-DD HH24:MI'), 'Finalizado', TO_DATE('2026-12-04 07:00', 'YYYY-MM-DD HH24:MI'), TO_DATE('2026-12-04 05:59', 'YYYY-MM-DD HH24:MI'), 'PRUEBA-C01', 'PRUEBA-01'
);

-- Prueba 22: aceptar un mantenimiento programado sin finalización ni costo.
-- Resultado esperado: una fila insertada.
INSERT INTO MANTENIMIENTOS(
    Mantenimiento_id, Tipo_de_mantenimiento, Razon_de_mantenimiento, Estado_de_mantenimiento, Fecha_de_inicio, Fecha_de_finalizacion, Costo_del_mantenimiento, Resolucion_del_mantenimiento, BUSES_Placa_del_bus
)
VALUES (
    900010, 'Preventivo', 'Revisión de prueba', 'Programado', DATE '2026-12-04', NULL, NULL, NULL, 'PRUEBA-01'
);

-- Prueba 23: aceptar un mantenimiento finalizado con fechas coherentes.
-- Resultado esperado: una fila insertada.
INSERT INTO MANTENIMIENTOS(
    Mantenimiento_id, Tipo_de_mantenimiento, Razon_de_mantenimiento, Estado_de_mantenimiento, Fecha_de_inicio, Fecha_de_finalizacion, Costo_del_mantenimiento, Resolucion_del_mantenimiento, BUSES_Placa_del_bus
)
VALUES (
    900011, 'Preventivo', 'Revisión de prueba', 'Finalizado', TO_DATE('2026-12-01 01:00', 'YYYY-MM-DD HH24:MI'), TO_DATE('2026-12-01 02:00', 'YYYY-MM-DD HH24:MI'), 25, 'Revisión completada', 'PRUEBA-01'
);

-- Prueba 24: rechazar un mantenimiento finalizado sin fecha de finalización.
-- Resultado esperado: rechazo con ORA-02290 por MANTENIMIENTOS_Estado_fechas_CK.
INSERT INTO MANTENIMIENTOS(
    Mantenimiento_id, Tipo_de_mantenimiento, Razon_de_mantenimiento, Estado_de_mantenimiento, Fecha_de_inicio, Fecha_de_finalizacion, Costo_del_mantenimiento, Resolucion_del_mantenimiento, BUSES_Placa_del_bus
)
VALUES (
    900012, 'Preventivo', 'Revisión de prueba', 'Finalizado', DATE '2026-12-01', NULL, 25, 'Revisión completada', 'PRUEBA-01'
);

-- Prueba 25: rechazar un mantenimiento en proceso con fecha de finalización.
-- Resultado esperado: rechazo con ORA-02290 por MANTENIMIENTOS_Estado_fechas_CK.
INSERT INTO MANTENIMIENTOS(
    Mantenimiento_id, Tipo_de_mantenimiento, Razon_de_mantenimiento, Estado_de_mantenimiento, Fecha_de_inicio, Fecha_de_finalizacion, Costo_del_mantenimiento, Resolucion_del_mantenimiento, BUSES_Placa_del_bus
)
VALUES (
    900013, 'Preventivo', 'Revisión de prueba', 'En proceso', TO_DATE('2026-12-01 01:00', 'YYYY-MM-DD HH24:MI'), TO_DATE('2026-12-01 02:00', 'YYYY-MM-DD HH24:MI'), 25, NULL, 'PRUEBA-01'
);

-- Prueba 26: rechazar un mantenimiento que finaliza antes de comenzar.
-- Resultado esperado: rechazo con ORA-02290 por MANTENIMIENTOS_Fechas_CK.
INSERT INTO MANTENIMIENTOS(
    Mantenimiento_id, Tipo_de_mantenimiento, Razon_de_mantenimiento, Estado_de_mantenimiento, Fecha_de_inicio, Fecha_de_finalizacion, Costo_del_mantenimiento, Resolucion_del_mantenimiento, BUSES_Placa_del_bus
)
VALUES (
    900014, 'Preventivo', 'Revisión de prueba', 'Finalizado', TO_DATE('2026-12-01 01:00', 'YYYY-MM-DD HH24:MI'), TO_DATE('2026-12-01 00:00', 'YYYY-MM-DD HH24:MI'), 25, 'Revisión completada', 'PRUEBA-01'
);

-- Prueba 27: aceptar una suscripción con finalización posterior al inicio.
-- Resultado esperado: una fila insertada.
INSERT INTO SUSCRIPCIONES(
    Suscripcion_id, Precio_mensual_acordado, Fecha_de_inicio, Fecha_de_finalizacion, PLANES_DE_SUSCRIPCION_Plan_de_suscripcion_id, USUARIOS_Cedula_de_usuario
)
VALUES (
    900010, 4.99, DATE '2026-12-01', DATE '2027-01-01', 900001, 'PRUEBA-U01'
);

-- Prueba 28: rechazar una suscripción que finaliza antes de comenzar.
-- Resultado esperado: rechazo con ORA-02290 por SUSCRIPCIONES_Fechas_CK.
INSERT INTO SUSCRIPCIONES(
    Suscripcion_id, Precio_mensual_acordado, Fecha_de_inicio, Fecha_de_finalizacion, PLANES_DE_SUSCRIPCION_Plan_de_suscripcion_id, USUARIOS_Cedula_de_usuario
)
VALUES (
    900011, 4.99, DATE '2026-12-01', DATE '2026-11-30', 900001, 'PRUEBA-U01'
);

-- Prueba 29: aceptar una lectura con cero pasajeros y velocidad cero.
-- Resultado esperado: una fila insertada.
INSERT INTO LECTURAS_OPERATIVAS(
    Lectura_operativa_id, Cantidad_de_pasajeros, Fecha_de_la_lectura, Longitud, Latitud, Velocidad, VIAJES_Viaje_id
)
VALUES (
    900010, 0, TO_DATE('2026-12-01 06:10', 'YYYY-MM-DD HH24:MI'), -80.43, 7.96, 0, 900010
);

-- Prueba 30: rechazar una cantidad negativa de pasajeros.
-- Resultado esperado: rechazo con ORA-02290 por LECTURAS_OPERATIVAS_Pasajeros_CK.
INSERT INTO LECTURAS_OPERATIVAS(
    Lectura_operativa_id, Cantidad_de_pasajeros, Fecha_de_la_lectura, Longitud, Latitud, Velocidad, VIAJES_Viaje_id
)
VALUES (
    900011, -1, TO_DATE('2026-12-01 06:10', 'YYYY-MM-DD HH24:MI'), -80.43, 7.96, 0, 900010
);

-- Prueba 31: rechazar una velocidad negativa.
-- Resultado esperado: rechazo con ORA-02290 por LECTURAS_OPERATIVAS_Velocidad_CK.
INSERT INTO LECTURAS_OPERATIVAS(
    Lectura_operativa_id, Cantidad_de_pasajeros, Fecha_de_la_lectura, Longitud, Latitud, Velocidad, VIAJES_Viaje_id
)
VALUES (
    900012, 0, TO_DATE('2026-12-01 06:10', 'YYYY-MM-DD HH24:MI'), -80.43, 7.96, -1, 900010
);

-- Prueba 32: rechazar una latitud fuera de rango.
-- Resultado esperado: rechazo con ORA-02290 por LECTURAS_OPERATIVAS_Latitud_CK.
INSERT INTO LECTURAS_OPERATIVAS(
    Lectura_operativa_id, Cantidad_de_pasajeros, Fecha_de_la_lectura, Longitud, Latitud, Velocidad, VIAJES_Viaje_id
)
VALUES (
    900013, 0, TO_DATE('2026-12-01 06:10', 'YYYY-MM-DD HH24:MI'), -80.43, 91, 0, 900010
);

-- Prueba 33: rechazar una longitud fuera de rango.
-- Resultado esperado: rechazo con ORA-02290 por LECTURAS_OPERATIVAS_Longitud_CK.
INSERT INTO LECTURAS_OPERATIVAS(
    Lectura_operativa_id, Cantidad_de_pasajeros, Fecha_de_la_lectura, Longitud, Latitud, Velocidad, VIAJES_Viaje_id
)
VALUES (
    900014, 0, TO_DATE('2026-12-01 06:10', 'YYYY-MM-DD HH24:MI'), 181, 7.96, 0, 900010
);

-- Prueba 34: aceptar un pago de pasaje sin usuario registrado.
-- Resultado esperado: una fila insertada.
INSERT INTO PAGOS_DE_PASAJE(
    Pago_de_pasaje_id, Metodo_de_pago, Fecha_de_pago, Cantidad_de_pasajes, Importe_total, VIAJES_Viaje_id, USUARIOS_Cedula_de_usuario
)
VALUES (
    900010, 'Efectivo', TO_DATE('2026-12-01 06:10', 'YYYY-MM-DD HH24:MI'), 1, 1.5, 900010, NULL
);

-- Prueba 35: rechazar un pago con cero pasajes.
-- Resultado esperado: rechazo con ORA-02290 por PAGOS_DE_PASAJE_Cantidad_CK.
INSERT INTO PAGOS_DE_PASAJE(
    Pago_de_pasaje_id, Metodo_de_pago, Fecha_de_pago, Cantidad_de_pasajes, Importe_total, VIAJES_Viaje_id, USUARIOS_Cedula_de_usuario
)
VALUES (
    900011, 'Efectivo', TO_DATE('2026-12-01 06:10', 'YYYY-MM-DD HH24:MI'), 0, 1.5, 900010, NULL
);

-- Prueba 36: rechazar un pago de pasaje con importe cero.
-- Resultado esperado: rechazo con ORA-02290 por PAGOS_DE_PASAJE_Importe_CK.
INSERT INTO PAGOS_DE_PASAJE(
    Pago_de_pasaje_id, Metodo_de_pago, Fecha_de_pago, Cantidad_de_pasajes, Importe_total, VIAJES_Viaje_id, USUARIOS_Cedula_de_usuario
)
VALUES (
    900012, 'Efectivo', TO_DATE('2026-12-01 06:10', 'YYYY-MM-DD HH24:MI'), 1, 0, 900010, NULL
);

-- Prueba 37: aceptar un pago de suscripción con período válido.
-- Resultado esperado: una fila insertada.
INSERT INTO PAGOS_DE_SUSCRIPCION(
    Pago_de_suscripcion_id, Fecha_de_pago, Monto_pagado, Metodo_de_pago, SUSCRIPCIONES_Suscripcion_id, Inicio_del_periodo_cobrado, Finalizacion_del_periodo_cobrado
)
VALUES (
    900010, DATE '2026-12-01', 4.99, 'Tarjeta', 900010, DATE '2026-12-01', DATE '2027-01-01'
);

-- Prueba 38: rechazar un pago de suscripción con monto cero.
-- Resultado esperado: rechazo con ORA-02290 por PAGOS_DE_SUSCRIPCION_Importe_CK.
INSERT INTO PAGOS_DE_SUSCRIPCION(
    Pago_de_suscripcion_id, Fecha_de_pago, Monto_pagado, Metodo_de_pago, SUSCRIPCIONES_Suscripcion_id, Inicio_del_periodo_cobrado, Finalizacion_del_periodo_cobrado
)
VALUES (
    900011, DATE '2026-12-15', 0, 'Tarjeta', 900001, DATE '2026-12-15', DATE '2026-12-31'
);

-- Prueba 39: rechazar un período de cobro con inicio y final iguales.
-- Resultado esperado: rechazo con ORA-02290 por PAGOS_DE_SUSCRIPCION_Periodo_CK.
INSERT INTO PAGOS_DE_SUSCRIPCION(
    Pago_de_suscripcion_id, Fecha_de_pago, Monto_pagado, Metodo_de_pago, SUSCRIPCIONES_Suscripcion_id, Inicio_del_periodo_cobrado, Finalizacion_del_periodo_cobrado
)
VALUES (
    900012, DATE '2026-12-01', 4.99, 'Tarjeta', 900010, DATE '2026-12-01', DATE '2026-12-01'
);

-- Limpieza 01: eliminar los pagos de suscripción de prueba.
-- Resultado esperado: 2 filas eliminadas.
DELETE FROM PAGOS_DE_SUSCRIPCION
WHERE Pago_de_suscripcion_id IN (900001, 900010);

-- Limpieza 02: eliminar el pago de pasaje de prueba.
-- Resultado esperado: una fila eliminada.
DELETE FROM PAGOS_DE_PASAJE
WHERE Pago_de_pasaje_id = 900010;

-- Limpieza 03: eliminar la lectura operativa de prueba.
-- Resultado esperado: una fila eliminada.
DELETE FROM LECTURAS_OPERATIVAS
WHERE Lectura_operativa_id = 900010;

-- Limpieza 04: eliminar los mantenimientos de prueba.
-- Resultado esperado: 2 filas eliminadas.
DELETE FROM MANTENIMIENTOS
WHERE Mantenimiento_id IN (900010, 900011);

-- Limpieza 05: eliminar los viajes de prueba.
-- Resultado esperado: 3 filas eliminadas.
DELETE FROM VIAJES
WHERE Viaje_id IN (900010, 900011, 900012);

-- Limpieza 06: eliminar el conductor de prueba.
-- Resultado esperado: una fila eliminada.
DELETE FROM CONDUCTORES
WHERE Cedula_del_conductor = 'PRUEBA-C01';

-- Limpieza 07: eliminar las suscripciones de prueba.
-- Resultado esperado: 2 filas eliminadas.
DELETE FROM SUSCRIPCIONES
WHERE Suscripcion_id IN (900001, 900010);

-- Limpieza 08: eliminar el plan de suscripción de prueba.
-- Resultado esperado: una fila eliminada.
DELETE FROM PLANES_DE_SUSCRIPCION
WHERE Plan_de_suscripcion_id = 900001;

-- Limpieza 09: eliminar el usuario de prueba.
-- Resultado esperado: una fila eliminada.
DELETE FROM USUARIOS
WHERE Cedula_de_usuario = 'PRUEBA-U01';

-- Limpieza 10: eliminar la asociación de parada y ruta de prueba.
-- Resultado esperado: una fila eliminada.
DELETE FROM PARADAS_POR_RUTA
WHERE RUTAS_Ruta_id = 900001 AND Sentido_de_recorrido = 'Ida' AND Orden_de_paradas = 1;

-- Limpieza 11: eliminar la parada de prueba.
-- Resultado esperado: una fila eliminada.
DELETE FROM PARADAS
WHERE Parada_id = 900001;

-- Limpieza 12: eliminar el bus de prueba.
-- Resultado esperado: una fila eliminada.
DELETE FROM BUSES
WHERE Placa_del_bus = 'PRUEBA-01';

-- Limpieza 13: eliminar la ruta de prueba.
-- Resultado esperado: una fila eliminada.
DELETE FROM RUTAS
WHERE Ruta_id = 900001;
