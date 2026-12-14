-- SGRT | Datos sintéticos para el proyecto personal.
-- Actividad: septiembre a noviembre de 2026. Corte: 2026-11-30 18:20, hora local de Panamá.
-- Se incluyen viajes programados para el 1 de diciembre de 2026.
-- Personas, contactos, placas, cupos, operaciones y precios son ficticios.
-- Tres rutas reales seleccionadas para el proyecto; las duraciones son referencias elegidas por el autor.
-- Los puntos de parada son referencias sintéticas; no representan paradas oficiales.
-- Coordenadas aproximadas e interpoladas: no son registros GPS ni trazados viales reales.
-- Importes expresados en USD. Los precios no son tarifas oficiales.
-- Kilometraje y estado del bus representan la situación al corte; su ruta es fija.
-- Las lecturas miden ocupación instantánea; no se deben sumar como pasajeros transportados.
-- Las cantidades de pasajes corresponden a abordajes pagados; no a personas únicas.
-- La ocupación puede superar la capacidad en algunos casos: son señales analíticas válidas.
-- Los datos se conservan como fuente fija para reproducir la carga y los análisis.
-- Ejecutar este archivo una sola vez en una base vacía con las tablas ya creadas.
-- Si alguna fila ya fue cargada, no repetir su INSERT: las claves primarias impiden duplicados.
-- Los datos operativos se importan posteriormente desde sus CSV; este archivo carga solo los maestros.

-- RUTAS: 3 registros.

-- Insertar el registro 1 en RUTAS.
-- Resultado esperado: una fila insertada.
INSERT INTO RUTAS(
    Ruta_id, Nombre, Tiempo_aproximado_de_ruta_en_minutos
)
VALUES (
    1, 'Los Santos–Chitré–Monagrillo', 60
);

-- Insertar el registro 2 en RUTAS.
-- Resultado esperado: una fila insertada.
INSERT INTO RUTAS(
    Ruta_id, Nombre, Tiempo_aproximado_de_ruta_en_minutos
)
VALUES (
    2, 'La Arena - Chitré', 45
);

-- Insertar el registro 3 en RUTAS.
-- Resultado esperado: una fila insertada.
INSERT INTO RUTAS(
    Ruta_id, Nombre, Tiempo_aproximado_de_ruta_en_minutos
)
VALUES (
    3, 'Chitré - El Agallito', 50
);

-- BUSES: 8 registros.

-- Insertar el registro SYN-B001 en BUSES.
-- Resultado esperado: una fila insertada.
INSERT INTO BUSES(
    Placa_del_bus, Certificado_de_cupo, Fecha_compra, Kilometraje, Marca, Modelo, Capacidad, Estado, RUTAS_Ruta_id
)
VALUES (
    'SYN-B001', 'SYN-CUPO-001', DATE '2018-02-15', 103750.5, 'Toyota', 'Coaster', 30, 'Operativo', 1
);

-- Insertar el registro SYN-B002 en BUSES.
-- Resultado esperado: una fila insertada.
INSERT INTO BUSES(
    Placa_del_bus, Certificado_de_cupo, Fecha_compra, Kilometraje, Marca, Modelo, Capacidad, Estado, RUTAS_Ruta_id
)
VALUES (
    'SYN-B002', 'SYN-CUPO-002', DATE '2019-02-15', 112501.0, 'Hyundai', 'County', 30, 'Operativo', 1
);

-- Insertar el registro SYN-B003 en BUSES.
-- Resultado esperado: una fila insertada.
INSERT INTO BUSES(
    Placa_del_bus, Certificado_de_cupo, Fecha_compra, Kilometraje, Marca, Modelo, Capacidad, Estado, RUTAS_Ruta_id
)
VALUES (
    'SYN-B003', 'SYN-CUPO-003', DATE '2020-02-15', 121251.5, 'Toyota', 'Coaster', 33, 'Operativo', 2
);

-- Insertar el registro SYN-B004 en BUSES.
-- Resultado esperado: una fila insertada.
INSERT INTO BUSES(
    Placa_del_bus, Certificado_de_cupo, Fecha_compra, Kilometraje, Marca, Modelo, Capacidad, Estado, RUTAS_Ruta_id
)
VALUES (
    'SYN-B004', 'SYN-CUPO-004', DATE '2021-02-15', 130002.0, 'Hyundai', 'County', 33, 'Operativo', 2
);

-- Insertar el registro SYN-B005 en BUSES.
-- Resultado esperado: una fila insertada.
INSERT INTO BUSES(
    Placa_del_bus, Certificado_de_cupo, Fecha_compra, Kilometraje, Marca, Modelo, Capacidad, Estado, RUTAS_Ruta_id
)
VALUES (
    'SYN-B005', 'SYN-CUPO-005', DATE '2017-02-15', 138752.5, 'Toyota', 'Coaster', 25, 'Operativo', 3
);

-- Insertar el registro SYN-B006 en BUSES.
-- Resultado esperado: una fila insertada.
INSERT INTO BUSES(
    Placa_del_bus, Certificado_de_cupo, Fecha_compra, Kilometraje, Marca, Modelo, Capacidad, Estado, RUTAS_Ruta_id
)
VALUES (
    'SYN-B006', 'SYN-CUPO-006', DATE '2018-02-15', 147503.0, 'Hyundai', 'County', 25, 'Operativo', 3
);

-- Insertar el registro SYN-B007 en BUSES.
-- Resultado esperado: una fila insertada.
INSERT INTO BUSES(
    Placa_del_bus, Certificado_de_cupo, Fecha_compra, Kilometraje, Marca, Modelo, Capacidad, Estado, RUTAS_Ruta_id
)
VALUES (
    'SYN-B007', 'SYN-CUPO-007', DATE '2019-02-15', 156253.5, 'Toyota', 'Coaster', 30, 'Mantenimiento', 1
);

-- Insertar el registro SYN-B008 en BUSES.
-- Resultado esperado: una fila insertada.
INSERT INTO BUSES(
    Placa_del_bus, Certificado_de_cupo, Fecha_compra, Kilometraje, Marca, Modelo, Capacidad, Estado, RUTAS_Ruta_id
)
VALUES (
    'SYN-B008', 'SYN-CUPO-008', DATE '2020-02-15', 165004.0, 'Hyundai', 'County', 33, 'Inactivo', 2
);

-- CONDUCTORES: 13 registros.

-- Insertar el registro SYN-C001 en CONDUCTORES.
-- Resultado esperado: una fila insertada.
INSERT INTO CONDUCTORES(
    Cedula_del_conductor, Nombre, Apellido, Numero_de_telefono, Correo, Licencia_vigente
)
VALUES (
    'SYN-C001', 'Ana', 'Pérez', 'TEL-SINTETICO', 'conductor001@example.com', 1
);

-- Insertar el registro SYN-C002 en CONDUCTORES.
-- Resultado esperado: una fila insertada.
INSERT INTO CONDUCTORES(
    Cedula_del_conductor, Nombre, Apellido, Numero_de_telefono, Correo, Licencia_vigente
)
VALUES (
    'SYN-C002', 'Luis', 'Gómez', 'TEL-SINTETICO', 'conductor002@example.com', 1
);

-- Insertar el registro SYN-C003 en CONDUCTORES.
-- Resultado esperado: una fila insertada.
INSERT INTO CONDUCTORES(
    Cedula_del_conductor, Nombre, Apellido, Numero_de_telefono, Correo, Licencia_vigente
)
VALUES (
    'SYN-C003', 'María', 'Rodríguez', 'TEL-SINTETICO', 'conductor003@example.com', 1
);

-- Insertar el registro SYN-C004 en CONDUCTORES.
-- Resultado esperado: una fila insertada.
INSERT INTO CONDUCTORES(
    Cedula_del_conductor, Nombre, Apellido, Numero_de_telefono, Correo, Licencia_vigente
)
VALUES (
    'SYN-C004', 'Carlos', 'Moreno', 'TEL-SINTETICO', NULL, 1
);

-- Insertar el registro SYN-C005 en CONDUCTORES.
-- Resultado esperado: una fila insertada.
INSERT INTO CONDUCTORES(
    Cedula_del_conductor, Nombre, Apellido, Numero_de_telefono, Correo, Licencia_vigente
)
VALUES (
    'SYN-C005', 'Elena', 'Díaz', 'TEL-SINTETICO', 'conductor005@example.com', 1
);

-- Insertar el registro SYN-C006 en CONDUCTORES.
-- Resultado esperado: una fila insertada.
INSERT INTO CONDUCTORES(
    Cedula_del_conductor, Nombre, Apellido, Numero_de_telefono, Correo, Licencia_vigente
)
VALUES (
    'SYN-C006', 'Jorge', 'Castro', 'TEL-SINTETICO', 'conductor006@example.com', 1
);

-- Insertar el registro SYN-C007 en CONDUCTORES.
-- Resultado esperado: una fila insertada.
INSERT INTO CONDUCTORES(
    Cedula_del_conductor, Nombre, Apellido, Numero_de_telefono, Correo, Licencia_vigente
)
VALUES (
    'SYN-C007', 'Sofía', 'Ruiz', 'TEL-SINTETICO', 'conductor007@example.com', 1
);

-- Insertar el registro SYN-C008 en CONDUCTORES.
-- Resultado esperado: una fila insertada.
INSERT INTO CONDUCTORES(
    Cedula_del_conductor, Nombre, Apellido, Numero_de_telefono, Correo, Licencia_vigente
)
VALUES (
    'SYN-C008', 'Andrés', 'Vega', 'TEL-SINTETICO', NULL, 1
);

-- Insertar el registro SYN-C009 en CONDUCTORES.
-- Resultado esperado: una fila insertada.
INSERT INTO CONDUCTORES(
    Cedula_del_conductor, Nombre, Apellido, Numero_de_telefono, Correo, Licencia_vigente
)
VALUES (
    'SYN-C009', 'Paula', 'Pérez', 'TEL-SINTETICO', 'conductor009@example.com', 1
);

-- Insertar el registro SYN-C010 en CONDUCTORES.
-- Resultado esperado: una fila insertada.
INSERT INTO CONDUCTORES(
    Cedula_del_conductor, Nombre, Apellido, Numero_de_telefono, Correo, Licencia_vigente
)
VALUES (
    'SYN-C010', 'Diego', 'Gómez', 'TEL-SINTETICO', 'conductor010@example.com', 1
);

-- Insertar el registro SYN-C011 en CONDUCTORES.
-- Resultado esperado: una fila insertada.
INSERT INTO CONDUCTORES(
    Cedula_del_conductor, Nombre, Apellido, Numero_de_telefono, Correo, Licencia_vigente
)
VALUES (
    'SYN-C011', 'Lucía', 'Rodríguez', 'TEL-SINTETICO', 'conductor011@example.com', 1
);

-- Insertar el registro SYN-C012 en CONDUCTORES.
-- Resultado esperado: una fila insertada.
INSERT INTO CONDUCTORES(
    Cedula_del_conductor, Nombre, Apellido, Numero_de_telefono, Correo, Licencia_vigente
)
VALUES (
    'SYN-C012', 'Miguel', 'Moreno', 'TEL-SINTETICO', NULL, 1
);

-- Insertar el registro SYN-C013 en CONDUCTORES.
-- Resultado esperado: una fila insertada.
INSERT INTO CONDUCTORES(
    Cedula_del_conductor, Nombre, Apellido, Numero_de_telefono, Correo, Licencia_vigente
)
VALUES (
    'SYN-C013', 'Ana', 'Díaz', 'TEL-SINTETICO', 'conductor013@example.com', 0
);

-- PARADAS: 5 registros.

-- Insertar el registro 1 en PARADAS.
-- Resultado esperado: una fila insertada.
INSERT INTO PARADAS(
    Parada_id, Nombre, Provincia, Distrito, Corregimiento, Calle, Latitud, Longitud
)
VALUES (
    1, 'Referencia sintética Los Santos', 'Los Santos', 'Los Santos', 'La Villa de Los Santos', 'Punto de demostración; no es una parada oficial', 7.934, -80.413
);

-- Insertar el registro 2 en PARADAS.
-- Resultado esperado: una fila insertada.
INSERT INTO PARADAS(
    Parada_id, Nombre, Provincia, Distrito, Corregimiento, Calle, Latitud, Longitud
)
VALUES (
    2, 'Referencia sintética Chitré', 'Herrera', 'Chitré', 'Chitré', 'Punto de demostración; no es una parada oficial', 7.967, -80.428
);

-- Insertar el registro 3 en PARADAS.
-- Resultado esperado: una fila insertada.
INSERT INTO PARADAS(
    Parada_id, Nombre, Provincia, Distrito, Corregimiento, Calle, Latitud, Longitud
)
VALUES (
    3, 'Referencia sintética Monagrillo', 'Herrera', 'Chitré', 'Monagrillo', 'Punto de demostración; no es una parada oficial', 7.981, -80.436
);

-- Insertar el registro 4 en PARADAS.
-- Resultado esperado: una fila insertada.
INSERT INTO PARADAS(
    Parada_id, Nombre, Provincia, Distrito, Corregimiento, Calle, Latitud, Longitud
)
VALUES (
    4, 'Referencia sintética El Agallito', 'Herrera', 'Chitré', 'Llano Bonito', 'Punto de demostración; no es una parada oficial', 7.995, -80.414
);

-- Insertar el registro 5 en PARADAS.
-- Resultado esperado: una fila insertada.
INSERT INTO PARADAS(
    Parada_id, Nombre, Provincia, Distrito, Corregimiento, Calle, Latitud, Longitud
)
VALUES (
    5, 'Referencia sintética La Arena', 'Herrera', 'Chitré', 'La Arena', 'Punto de demostración; no es una parada oficial', 7.97, -80.465
);

-- USUARIOS: 150 registros.

-- Insertar el registro SYN-U0001 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0001', 'Ana', 'Moreno', 'TEL-SINTETICO', 'usuario0001@example.com', DATE '2026-08-02', 'Inactivo'
);

-- Insertar el registro SYN-U0002 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0002', 'Luis', 'Ruiz', 'TEL-SINTETICO', 'usuario0002@example.com', DATE '2026-08-03', 'Inactivo'
);

-- Insertar el registro SYN-U0003 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0003', 'María', 'Gómez', 'TEL-SINTETICO', 'usuario0003@example.com', DATE '2026-08-04', 'Inactivo'
);

-- Insertar el registro SYN-U0004 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0004', 'Carlos', 'Díaz', 'TEL-SINTETICO', 'usuario0004@example.com', DATE '2026-08-05', 'Inactivo'
);

-- Insertar el registro SYN-U0005 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0005', 'Elena', 'Vega', 'TEL-SINTETICO', 'usuario0005@example.com', DATE '2026-08-06', 'Inactivo'
);

-- Insertar el registro SYN-U0006 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0006', 'Jorge', 'Rodríguez', 'TEL-SINTETICO', 'usuario0006@example.com', DATE '2026-08-07', 'Inactivo'
);

-- Insertar el registro SYN-U0007 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0007', 'Sofía', 'Castro', 'TEL-SINTETICO', NULL, DATE '2026-08-08', 'Inactivo'
);

-- Insertar el registro SYN-U0008 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0008', 'Andrés', 'Pérez', 'TEL-SINTETICO', 'usuario0008@example.com', DATE '2026-08-09', 'Inactivo'
);

-- Insertar el registro SYN-U0009 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0009', 'Paula', 'Moreno', 'TEL-SINTETICO', 'usuario0009@example.com', DATE '2026-08-10', 'Inactivo'
);

-- Insertar el registro SYN-U0010 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0010', 'Diego', 'Ruiz', 'TEL-SINTETICO', 'usuario0010@example.com', DATE '2026-08-11', 'Inactivo'
);

-- Insertar el registro SYN-U0011 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0011', 'Lucía', 'Gómez', 'TEL-SINTETICO', 'usuario0011@example.com', DATE '2026-08-12', 'Inactivo'
);

-- Insertar el registro SYN-U0012 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0012', 'Miguel', 'Díaz', 'TEL-SINTETICO', 'usuario0012@example.com', DATE '2026-08-13', 'Inactivo'
);

-- Insertar el registro SYN-U0013 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0013', 'Ana', 'Vega', 'TEL-SINTETICO', 'usuario0013@example.com', DATE '2026-08-14', 'Inactivo'
);

-- Insertar el registro SYN-U0014 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0014', 'Luis', 'Rodríguez', 'TEL-SINTETICO', NULL, DATE '2026-08-15', 'Inactivo'
);

-- Insertar el registro SYN-U0015 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0015', 'María', 'Castro', 'TEL-SINTETICO', 'usuario0015@example.com', DATE '2026-08-16', 'Inactivo'
);

-- Insertar el registro SYN-U0016 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0016', 'Carlos', 'Pérez', 'TEL-SINTETICO', 'usuario0016@example.com', DATE '2026-08-17', 'Activo'
);

-- Insertar el registro SYN-U0017 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0017', 'Elena', 'Moreno', 'TEL-SINTETICO', 'usuario0017@example.com', DATE '2026-08-18', 'Activo'
);

-- Insertar el registro SYN-U0018 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0018', 'Jorge', 'Ruiz', 'TEL-SINTETICO', 'usuario0018@example.com', DATE '2026-08-19', 'Activo'
);

-- Insertar el registro SYN-U0019 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0019', 'Sofía', 'Gómez', 'TEL-SINTETICO', 'usuario0019@example.com', DATE '2026-08-20', 'Activo'
);

-- Insertar el registro SYN-U0020 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0020', 'Andrés', 'Díaz', 'TEL-SINTETICO', 'usuario0020@example.com', DATE '2026-08-21', 'Activo'
);

-- Insertar el registro SYN-U0021 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0021', 'Paula', 'Vega', 'TEL-SINTETICO', NULL, DATE '2026-08-22', 'Activo'
);

-- Insertar el registro SYN-U0022 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0022', 'Diego', 'Rodríguez', 'TEL-SINTETICO', 'usuario0022@example.com', DATE '2026-08-23', 'Activo'
);

-- Insertar el registro SYN-U0023 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0023', 'Lucía', 'Castro', 'TEL-SINTETICO', 'usuario0023@example.com', DATE '2026-08-24', 'Activo'
);

-- Insertar el registro SYN-U0024 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0024', 'Miguel', 'Pérez', 'TEL-SINTETICO', 'usuario0024@example.com', DATE '2026-08-25', 'Activo'
);

-- Insertar el registro SYN-U0025 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0025', 'Ana', 'Moreno', 'TEL-SINTETICO', 'usuario0025@example.com', DATE '2026-08-01', 'Activo'
);

-- Insertar el registro SYN-U0026 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0026', 'Luis', 'Ruiz', 'TEL-SINTETICO', 'usuario0026@example.com', DATE '2026-08-02', 'Activo'
);

-- Insertar el registro SYN-U0027 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0027', 'María', 'Gómez', 'TEL-SINTETICO', 'usuario0027@example.com', DATE '2026-08-03', 'Activo'
);

-- Insertar el registro SYN-U0028 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0028', 'Carlos', 'Díaz', 'TEL-SINTETICO', NULL, DATE '2026-08-04', 'Activo'
);

-- Insertar el registro SYN-U0029 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0029', 'Elena', 'Vega', 'TEL-SINTETICO', 'usuario0029@example.com', DATE '2026-08-05', 'Activo'
);

-- Insertar el registro SYN-U0030 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0030', 'Jorge', 'Rodríguez', 'TEL-SINTETICO', 'usuario0030@example.com', DATE '2026-08-06', 'Activo'
);

-- Insertar el registro SYN-U0031 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0031', 'Sofía', 'Castro', 'TEL-SINTETICO', 'usuario0031@example.com', DATE '2026-08-07', 'Activo'
);

-- Insertar el registro SYN-U0032 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0032', 'Andrés', 'Pérez', 'TEL-SINTETICO', 'usuario0032@example.com', DATE '2026-08-08', 'Activo'
);

-- Insertar el registro SYN-U0033 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0033', 'Paula', 'Moreno', 'TEL-SINTETICO', 'usuario0033@example.com', DATE '2026-08-09', 'Activo'
);

-- Insertar el registro SYN-U0034 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0034', 'Diego', 'Ruiz', 'TEL-SINTETICO', 'usuario0034@example.com', DATE '2026-08-10', 'Activo'
);

-- Insertar el registro SYN-U0035 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0035', 'Lucía', 'Gómez', 'TEL-SINTETICO', NULL, DATE '2026-08-11', 'Activo'
);

-- Insertar el registro SYN-U0036 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0036', 'Miguel', 'Díaz', 'TEL-SINTETICO', 'usuario0036@example.com', DATE '2026-08-12', 'Activo'
);

-- Insertar el registro SYN-U0037 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0037', 'Ana', 'Vega', 'TEL-SINTETICO', 'usuario0037@example.com', DATE '2026-08-13', 'Activo'
);

-- Insertar el registro SYN-U0038 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0038', 'Luis', 'Rodríguez', 'TEL-SINTETICO', 'usuario0038@example.com', DATE '2026-08-14', 'Activo'
);

-- Insertar el registro SYN-U0039 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0039', 'María', 'Castro', 'TEL-SINTETICO', 'usuario0039@example.com', DATE '2026-08-15', 'Activo'
);

-- Insertar el registro SYN-U0040 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0040', 'Carlos', 'Pérez', 'TEL-SINTETICO', 'usuario0040@example.com', DATE '2026-08-16', 'Activo'
);

-- Insertar el registro SYN-U0041 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0041', 'Elena', 'Moreno', 'TEL-SINTETICO', 'usuario0041@example.com', DATE '2026-08-17', 'Activo'
);

-- Insertar el registro SYN-U0042 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0042', 'Jorge', 'Ruiz', 'TEL-SINTETICO', NULL, DATE '2026-08-18', 'Activo'
);

-- Insertar el registro SYN-U0043 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0043', 'Sofía', 'Gómez', 'TEL-SINTETICO', 'usuario0043@example.com', DATE '2026-08-19', 'Activo'
);

-- Insertar el registro SYN-U0044 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0044', 'Andrés', 'Díaz', 'TEL-SINTETICO', 'usuario0044@example.com', DATE '2026-08-20', 'Activo'
);

-- Insertar el registro SYN-U0045 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0045', 'Paula', 'Vega', 'TEL-SINTETICO', 'usuario0045@example.com', DATE '2026-08-21', 'Activo'
);

-- Insertar el registro SYN-U0046 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0046', 'Diego', 'Rodríguez', 'TEL-SINTETICO', 'usuario0046@example.com', DATE '2026-08-22', 'Activo'
);

-- Insertar el registro SYN-U0047 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0047', 'Lucía', 'Castro', 'TEL-SINTETICO', 'usuario0047@example.com', DATE '2026-08-23', 'Activo'
);

-- Insertar el registro SYN-U0048 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0048', 'Miguel', 'Pérez', 'TEL-SINTETICO', 'usuario0048@example.com', DATE '2026-08-24', 'Activo'
);

-- Insertar el registro SYN-U0049 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0049', 'Ana', 'Moreno', 'TEL-SINTETICO', NULL, DATE '2026-08-25', 'Activo'
);

-- Insertar el registro SYN-U0050 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0050', 'Luis', 'Ruiz', 'TEL-SINTETICO', 'usuario0050@example.com', DATE '2026-08-01', 'Activo'
);

-- Insertar el registro SYN-U0051 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0051', 'María', 'Gómez', 'TEL-SINTETICO', 'usuario0051@example.com', DATE '2026-08-02', 'Activo'
);

-- Insertar el registro SYN-U0052 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0052', 'Carlos', 'Díaz', 'TEL-SINTETICO', 'usuario0052@example.com', DATE '2026-08-03', 'Activo'
);

-- Insertar el registro SYN-U0053 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0053', 'Elena', 'Vega', 'TEL-SINTETICO', 'usuario0053@example.com', DATE '2026-08-04', 'Activo'
);

-- Insertar el registro SYN-U0054 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0054', 'Jorge', 'Rodríguez', 'TEL-SINTETICO', 'usuario0054@example.com', DATE '2026-08-05', 'Activo'
);

-- Insertar el registro SYN-U0055 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0055', 'Sofía', 'Castro', 'TEL-SINTETICO', 'usuario0055@example.com', DATE '2026-08-06', 'Activo'
);

-- Insertar el registro SYN-U0056 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0056', 'Andrés', 'Pérez', 'TEL-SINTETICO', NULL, DATE '2026-08-07', 'Activo'
);

-- Insertar el registro SYN-U0057 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0057', 'Paula', 'Moreno', 'TEL-SINTETICO', 'usuario0057@example.com', DATE '2026-08-08', 'Activo'
);

-- Insertar el registro SYN-U0058 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0058', 'Diego', 'Ruiz', 'TEL-SINTETICO', 'usuario0058@example.com', DATE '2026-08-09', 'Activo'
);

-- Insertar el registro SYN-U0059 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0059', 'Lucía', 'Gómez', 'TEL-SINTETICO', 'usuario0059@example.com', DATE '2026-08-10', 'Activo'
);

-- Insertar el registro SYN-U0060 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0060', 'Miguel', 'Díaz', 'TEL-SINTETICO', 'usuario0060@example.com', DATE '2026-08-11', 'Activo'
);

-- Insertar el registro SYN-U0061 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0061', 'Ana', 'Vega', 'TEL-SINTETICO', 'usuario0061@example.com', DATE '2026-08-12', 'Activo'
);

-- Insertar el registro SYN-U0062 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0062', 'Luis', 'Rodríguez', 'TEL-SINTETICO', 'usuario0062@example.com', DATE '2026-08-13', 'Activo'
);

-- Insertar el registro SYN-U0063 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0063', 'María', 'Castro', 'TEL-SINTETICO', NULL, DATE '2026-08-14', 'Activo'
);

-- Insertar el registro SYN-U0064 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0064', 'Carlos', 'Pérez', 'TEL-SINTETICO', 'usuario0064@example.com', DATE '2026-08-15', 'Activo'
);

-- Insertar el registro SYN-U0065 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0065', 'Elena', 'Moreno', 'TEL-SINTETICO', 'usuario0065@example.com', DATE '2026-08-16', 'Activo'
);

-- Insertar el registro SYN-U0066 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0066', 'Jorge', 'Ruiz', 'TEL-SINTETICO', 'usuario0066@example.com', DATE '2026-08-17', 'Activo'
);

-- Insertar el registro SYN-U0067 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0067', 'Sofía', 'Gómez', 'TEL-SINTETICO', 'usuario0067@example.com', DATE '2026-08-18', 'Activo'
);

-- Insertar el registro SYN-U0068 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0068', 'Andrés', 'Díaz', 'TEL-SINTETICO', 'usuario0068@example.com', DATE '2026-08-19', 'Activo'
);

-- Insertar el registro SYN-U0069 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0069', 'Paula', 'Vega', 'TEL-SINTETICO', 'usuario0069@example.com', DATE '2026-08-20', 'Activo'
);

-- Insertar el registro SYN-U0070 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0070', 'Diego', 'Rodríguez', 'TEL-SINTETICO', NULL, DATE '2026-08-21', 'Activo'
);

-- Insertar el registro SYN-U0071 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0071', 'Lucía', 'Castro', 'TEL-SINTETICO', 'usuario0071@example.com', DATE '2026-08-22', 'Activo'
);

-- Insertar el registro SYN-U0072 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0072', 'Miguel', 'Pérez', 'TEL-SINTETICO', 'usuario0072@example.com', DATE '2026-08-23', 'Activo'
);

-- Insertar el registro SYN-U0073 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0073', 'Ana', 'Moreno', 'TEL-SINTETICO', 'usuario0073@example.com', DATE '2026-08-24', 'Activo'
);

-- Insertar el registro SYN-U0074 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0074', 'Luis', 'Ruiz', 'TEL-SINTETICO', 'usuario0074@example.com', DATE '2026-08-25', 'Activo'
);

-- Insertar el registro SYN-U0075 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0075', 'María', 'Gómez', 'TEL-SINTETICO', 'usuario0075@example.com', DATE '2026-08-01', 'Activo'
);

-- Insertar el registro SYN-U0076 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0076', 'Carlos', 'Díaz', 'TEL-SINTETICO', 'usuario0076@example.com', DATE '2026-08-02', 'Activo'
);

-- Insertar el registro SYN-U0077 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0077', 'Elena', 'Vega', 'TEL-SINTETICO', NULL, DATE '2026-08-03', 'Activo'
);

-- Insertar el registro SYN-U0078 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0078', 'Jorge', 'Rodríguez', 'TEL-SINTETICO', 'usuario0078@example.com', DATE '2026-08-04', 'Activo'
);

-- Insertar el registro SYN-U0079 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0079', 'Sofía', 'Castro', 'TEL-SINTETICO', 'usuario0079@example.com', DATE '2026-08-05', 'Activo'
);

-- Insertar el registro SYN-U0080 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0080', 'Andrés', 'Pérez', 'TEL-SINTETICO', 'usuario0080@example.com', DATE '2026-08-06', 'Activo'
);

-- Insertar el registro SYN-U0081 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0081', 'Paula', 'Moreno', 'TEL-SINTETICO', 'usuario0081@example.com', DATE '2026-08-07', 'Activo'
);

-- Insertar el registro SYN-U0082 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0082', 'Diego', 'Ruiz', 'TEL-SINTETICO', 'usuario0082@example.com', DATE '2026-08-08', 'Activo'
);

-- Insertar el registro SYN-U0083 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0083', 'Lucía', 'Gómez', 'TEL-SINTETICO', 'usuario0083@example.com', DATE '2026-08-09', 'Activo'
);

-- Insertar el registro SYN-U0084 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0084', 'Miguel', 'Díaz', 'TEL-SINTETICO', NULL, DATE '2026-08-10', 'Activo'
);

-- Insertar el registro SYN-U0085 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0085', 'Ana', 'Vega', 'TEL-SINTETICO', 'usuario0085@example.com', DATE '2026-08-11', 'Activo'
);

-- Insertar el registro SYN-U0086 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0086', 'Luis', 'Rodríguez', 'TEL-SINTETICO', 'usuario0086@example.com', DATE '2026-08-12', 'Activo'
);

-- Insertar el registro SYN-U0087 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0087', 'María', 'Castro', 'TEL-SINTETICO', 'usuario0087@example.com', DATE '2026-08-13', 'Activo'
);

-- Insertar el registro SYN-U0088 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0088', 'Carlos', 'Pérez', 'TEL-SINTETICO', 'usuario0088@example.com', DATE '2026-08-14', 'Activo'
);

-- Insertar el registro SYN-U0089 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0089', 'Elena', 'Moreno', 'TEL-SINTETICO', 'usuario0089@example.com', DATE '2026-08-15', 'Activo'
);

-- Insertar el registro SYN-U0090 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0090', 'Jorge', 'Ruiz', 'TEL-SINTETICO', 'usuario0090@example.com', DATE '2026-08-16', 'Activo'
);

-- Insertar el registro SYN-U0091 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0091', 'Sofía', 'Gómez', 'TEL-SINTETICO', NULL, DATE '2026-08-17', 'Activo'
);

-- Insertar el registro SYN-U0092 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0092', 'Andrés', 'Díaz', 'TEL-SINTETICO', 'usuario0092@example.com', DATE '2026-08-18', 'Activo'
);

-- Insertar el registro SYN-U0093 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0093', 'Paula', 'Vega', 'TEL-SINTETICO', 'usuario0093@example.com', DATE '2026-08-19', 'Activo'
);

-- Insertar el registro SYN-U0094 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0094', 'Diego', 'Rodríguez', 'TEL-SINTETICO', 'usuario0094@example.com', DATE '2026-08-20', 'Activo'
);

-- Insertar el registro SYN-U0095 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0095', 'Lucía', 'Castro', 'TEL-SINTETICO', 'usuario0095@example.com', DATE '2026-08-21', 'Activo'
);

-- Insertar el registro SYN-U0096 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0096', 'Miguel', 'Pérez', 'TEL-SINTETICO', 'usuario0096@example.com', DATE '2026-08-22', 'Activo'
);

-- Insertar el registro SYN-U0097 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0097', 'Ana', 'Moreno', 'TEL-SINTETICO', 'usuario0097@example.com', DATE '2026-08-23', 'Activo'
);

-- Insertar el registro SYN-U0098 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0098', 'Luis', 'Ruiz', 'TEL-SINTETICO', NULL, DATE '2026-08-24', 'Activo'
);

-- Insertar el registro SYN-U0099 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0099', 'María', 'Gómez', 'TEL-SINTETICO', 'usuario0099@example.com', DATE '2026-08-25', 'Activo'
);

-- Insertar el registro SYN-U0100 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0100', 'Carlos', 'Díaz', 'TEL-SINTETICO', 'usuario0100@example.com', DATE '2026-08-01', 'Activo'
);

-- Insertar el registro SYN-U0101 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0101', 'Elena', 'Vega', 'TEL-SINTETICO', 'usuario0101@example.com', DATE '2026-08-02', 'Activo'
);

-- Insertar el registro SYN-U0102 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0102', 'Jorge', 'Rodríguez', 'TEL-SINTETICO', 'usuario0102@example.com', DATE '2026-08-03', 'Activo'
);

-- Insertar el registro SYN-U0103 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0103', 'Sofía', 'Castro', 'TEL-SINTETICO', 'usuario0103@example.com', DATE '2026-08-04', 'Activo'
);

-- Insertar el registro SYN-U0104 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0104', 'Andrés', 'Pérez', 'TEL-SINTETICO', 'usuario0104@example.com', DATE '2026-08-05', 'Activo'
);

-- Insertar el registro SYN-U0105 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0105', 'Paula', 'Moreno', 'TEL-SINTETICO', NULL, DATE '2026-08-06', 'Activo'
);

-- Insertar el registro SYN-U0106 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0106', 'Diego', 'Ruiz', 'TEL-SINTETICO', 'usuario0106@example.com', DATE '2026-08-07', 'Activo'
);

-- Insertar el registro SYN-U0107 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0107', 'Lucía', 'Gómez', 'TEL-SINTETICO', 'usuario0107@example.com', DATE '2026-08-08', 'Activo'
);

-- Insertar el registro SYN-U0108 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0108', 'Miguel', 'Díaz', 'TEL-SINTETICO', 'usuario0108@example.com', DATE '2026-08-09', 'Activo'
);

-- Insertar el registro SYN-U0109 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0109', 'Ana', 'Vega', 'TEL-SINTETICO', 'usuario0109@example.com', DATE '2026-08-10', 'Activo'
);

-- Insertar el registro SYN-U0110 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0110', 'Luis', 'Rodríguez', 'TEL-SINTETICO', 'usuario0110@example.com', DATE '2026-08-11', 'Activo'
);

-- Insertar el registro SYN-U0111 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0111', 'María', 'Castro', 'TEL-SINTETICO', 'usuario0111@example.com', DATE '2026-08-12', 'Activo'
);

-- Insertar el registro SYN-U0112 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0112', 'Carlos', 'Pérez', 'TEL-SINTETICO', NULL, DATE '2026-08-13', 'Activo'
);

-- Insertar el registro SYN-U0113 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0113', 'Elena', 'Moreno', 'TEL-SINTETICO', 'usuario0113@example.com', DATE '2026-08-14', 'Activo'
);

-- Insertar el registro SYN-U0114 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0114', 'Jorge', 'Ruiz', 'TEL-SINTETICO', 'usuario0114@example.com', DATE '2026-08-15', 'Activo'
);

-- Insertar el registro SYN-U0115 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0115', 'Sofía', 'Gómez', 'TEL-SINTETICO', 'usuario0115@example.com', DATE '2026-08-16', 'Activo'
);

-- Insertar el registro SYN-U0116 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0116', 'Andrés', 'Díaz', 'TEL-SINTETICO', 'usuario0116@example.com', DATE '2026-08-17', 'Activo'
);

-- Insertar el registro SYN-U0117 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0117', 'Paula', 'Vega', 'TEL-SINTETICO', 'usuario0117@example.com', DATE '2026-08-18', 'Activo'
);

-- Insertar el registro SYN-U0118 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0118', 'Diego', 'Rodríguez', 'TEL-SINTETICO', 'usuario0118@example.com', DATE '2026-08-19', 'Activo'
);

-- Insertar el registro SYN-U0119 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0119', 'Lucía', 'Castro', 'TEL-SINTETICO', NULL, DATE '2026-08-20', 'Activo'
);

-- Insertar el registro SYN-U0120 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0120', 'Miguel', 'Pérez', 'TEL-SINTETICO', 'usuario0120@example.com', DATE '2026-08-21', 'Activo'
);

-- Insertar el registro SYN-U0121 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0121', 'Ana', 'Moreno', 'TEL-SINTETICO', 'usuario0121@example.com', DATE '2026-08-22', 'Activo'
);

-- Insertar el registro SYN-U0122 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0122', 'Luis', 'Ruiz', 'TEL-SINTETICO', 'usuario0122@example.com', DATE '2026-08-23', 'Activo'
);

-- Insertar el registro SYN-U0123 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0123', 'María', 'Gómez', 'TEL-SINTETICO', 'usuario0123@example.com', DATE '2026-08-24', 'Activo'
);

-- Insertar el registro SYN-U0124 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0124', 'Carlos', 'Díaz', 'TEL-SINTETICO', 'usuario0124@example.com', DATE '2026-08-25', 'Activo'
);

-- Insertar el registro SYN-U0125 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0125', 'Elena', 'Vega', 'TEL-SINTETICO', 'usuario0125@example.com', DATE '2026-08-01', 'Activo'
);

-- Insertar el registro SYN-U0126 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0126', 'Jorge', 'Rodríguez', 'TEL-SINTETICO', NULL, DATE '2026-08-02', 'Activo'
);

-- Insertar el registro SYN-U0127 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0127', 'Sofía', 'Castro', 'TEL-SINTETICO', 'usuario0127@example.com', DATE '2026-08-03', 'Activo'
);

-- Insertar el registro SYN-U0128 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0128', 'Andrés', 'Pérez', 'TEL-SINTETICO', 'usuario0128@example.com', DATE '2026-08-04', 'Activo'
);

-- Insertar el registro SYN-U0129 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0129', 'Paula', 'Moreno', 'TEL-SINTETICO', 'usuario0129@example.com', DATE '2026-08-05', 'Activo'
);

-- Insertar el registro SYN-U0130 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0130', 'Diego', 'Ruiz', 'TEL-SINTETICO', 'usuario0130@example.com', DATE '2026-08-06', 'Activo'
);

-- Insertar el registro SYN-U0131 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0131', 'Lucía', 'Gómez', 'TEL-SINTETICO', 'usuario0131@example.com', DATE '2026-08-07', 'Activo'
);

-- Insertar el registro SYN-U0132 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0132', 'Miguel', 'Díaz', 'TEL-SINTETICO', 'usuario0132@example.com', DATE '2026-08-08', 'Activo'
);

-- Insertar el registro SYN-U0133 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0133', 'Ana', 'Vega', 'TEL-SINTETICO', NULL, DATE '2026-08-09', 'Activo'
);

-- Insertar el registro SYN-U0134 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0134', 'Luis', 'Rodríguez', 'TEL-SINTETICO', 'usuario0134@example.com', DATE '2026-08-10', 'Activo'
);

-- Insertar el registro SYN-U0135 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0135', 'María', 'Castro', 'TEL-SINTETICO', 'usuario0135@example.com', DATE '2026-08-11', 'Activo'
);

-- Insertar el registro SYN-U0136 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0136', 'Carlos', 'Pérez', 'TEL-SINTETICO', 'usuario0136@example.com', DATE '2026-08-12', 'Activo'
);

-- Insertar el registro SYN-U0137 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0137', 'Elena', 'Moreno', 'TEL-SINTETICO', 'usuario0137@example.com', DATE '2026-08-13', 'Activo'
);

-- Insertar el registro SYN-U0138 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0138', 'Jorge', 'Ruiz', 'TEL-SINTETICO', 'usuario0138@example.com', DATE '2026-08-14', 'Activo'
);

-- Insertar el registro SYN-U0139 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0139', 'Sofía', 'Gómez', 'TEL-SINTETICO', 'usuario0139@example.com', DATE '2026-08-15', 'Activo'
);

-- Insertar el registro SYN-U0140 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0140', 'Andrés', 'Díaz', 'TEL-SINTETICO', NULL, DATE '2026-08-16', 'Activo'
);

-- Insertar el registro SYN-U0141 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0141', 'Paula', 'Vega', 'TEL-SINTETICO', 'usuario0141@example.com', DATE '2026-08-17', 'Activo'
);

-- Insertar el registro SYN-U0142 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0142', 'Diego', 'Rodríguez', 'TEL-SINTETICO', 'usuario0142@example.com', DATE '2026-08-18', 'Activo'
);

-- Insertar el registro SYN-U0143 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0143', 'Lucía', 'Castro', 'TEL-SINTETICO', 'usuario0143@example.com', DATE '2026-08-19', 'Activo'
);

-- Insertar el registro SYN-U0144 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0144', 'Miguel', 'Pérez', 'TEL-SINTETICO', 'usuario0144@example.com', DATE '2026-08-20', 'Activo'
);

-- Insertar el registro SYN-U0145 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0145', 'Ana', 'Moreno', 'TEL-SINTETICO', 'usuario0145@example.com', DATE '2026-08-21', 'Activo'
);

-- Insertar el registro SYN-U0146 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0146', 'Luis', 'Ruiz', 'TEL-SINTETICO', 'usuario0146@example.com', DATE '2026-08-22', 'Activo'
);

-- Insertar el registro SYN-U0147 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0147', 'María', 'Gómez', 'TEL-SINTETICO', NULL, DATE '2026-08-23', 'Activo'
);

-- Insertar el registro SYN-U0148 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0148', 'Carlos', 'Díaz', 'TEL-SINTETICO', 'usuario0148@example.com', DATE '2026-08-24', 'Activo'
);

-- Insertar el registro SYN-U0149 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0149', 'Elena', 'Vega', 'TEL-SINTETICO', 'usuario0149@example.com', DATE '2026-08-25', 'Activo'
);

-- Insertar el registro SYN-U0150 en USUARIOS.
-- Resultado esperado: una fila insertada.
INSERT INTO USUARIOS(
    Cedula_de_usuario, Nombre, Apellido, Numero_de_telefono, Correo, Fecha_de_registro, Estado
)
VALUES (
    'SYN-U0150', 'Jorge', 'Rodríguez', 'TEL-SINTETICO', 'usuario0150@example.com', DATE '2026-08-01', 'Activo'
);

-- PLANES_DE_SUSCRIPCION: 3 registros.

-- Insertar el registro 1 en PLANES_DE_SUSCRIPCION.
-- Resultado esperado: una fila insertada.
INSERT INTO PLANES_DE_SUSCRIPCION(
    Plan_de_suscripcion_id, Nombre, Precio_mensual, Estado
)
VALUES (
    1, 'Gratis', 0, 'Activo'
);

-- Insertar el registro 2 en PLANES_DE_SUSCRIPCION.
-- Resultado esperado: una fila insertada.
INSERT INTO PLANES_DE_SUSCRIPCION(
    Plan_de_suscripcion_id, Nombre, Precio_mensual, Estado
)
VALUES (
    2, 'Plus', 3.99, 'Activo'
);

-- Insertar el registro 3 en PLANES_DE_SUSCRIPCION.
-- Resultado esperado: una fila insertada.
INSERT INTO PLANES_DE_SUSCRIPCION(
    Plan_de_suscripcion_id, Nombre, Precio_mensual, Estado
)
VALUES (
    3, 'Premium', 6.99, 'Activo'
);

COMMIT;
