-- Rutas de Transporte
CREATE TABLE RUTAS (
    Ruta_id NUMBER(10, 0)
        CONSTRAINT RUTAS_Ruta_id_NNC NOT NULL,

    Nombre VARCHAR2(50 CHAR)
        CONSTRAINT RUTAS_Nombre_NNC NOT NULL,

    Tiempo_aproximado_de_ruta_en_minutos NUMBER(4, 0)
        CONSTRAINT RUTAS_Tiempo_aproximado_de_ruta_en_minutos_NNC
        NOT NULL,

    CONSTRAINT RUTAS_PK
        PRIMARY KEY (Ruta_id),

    CONSTRAINT RUTAS_Duracion_CK
        CHECK (Tiempo_aproximado_de_ruta_en_minutos > 0)
);

-- Buses
CREATE TABLE BUSES (
    Placa_del_bus VARCHAR2(15 CHAR)
        CONSTRAINT BUSES_Placa_del_bus_NNC NOT NULL,

    Certificado_de_cupo VARCHAR2(15 CHAR)
        CONSTRAINT BUSES_Certificado_de_cupo_NNC NOT NULL,

    Fecha_compra DATE
        CONSTRAINT BUSES_Fecha_compra_NNC NOT NULL,

    Kilometraje NUMBER(9, 1)
        CONSTRAINT BUSES_Kilometraje_NNC NOT NULL,

    Marca VARCHAR2(20 CHAR)
        CONSTRAINT BUSES_Marca_NNC NOT NULL,

    Modelo VARCHAR2(25 CHAR)
        CONSTRAINT BUSES_Modelo_NNC NOT NULL,

    Capacidad NUMBER(3, 0)
        CONSTRAINT BUSES_Capacidad_NNC NOT NULL,

    Estado VARCHAR2(15 CHAR)
        CONSTRAINT BUSES_Estado_NNC NOT NULL,

    RUTAS_Ruta_id NUMBER(10, 0)
        CONSTRAINT BUSES_RUTAS_Ruta_id_NNC NOT NULL,

    CONSTRAINT BUSES_PK
        PRIMARY KEY (Placa_del_bus),

    CONSTRAINT BUSES_RUTAS_FK
        FOREIGN KEY (RUTAS_Ruta_id) REFERENCES RUTAS (Ruta_id),

    CONSTRAINT BUSES_Capacidad_CK
        CHECK (Capacidad > 0),

    CONSTRAINT BUSES_Estado_CK
        CHECK (Estado IN ('Operativo', 'Mantenimiento', 'Inactivo')),

    CONSTRAINT BUSES_Kilometraje_CK
        CHECK (Kilometraje >= 0)
);

-- Conductores
CREATE TABLE CONDUCTORES (
    Cedula_del_conductor VARCHAR2(20 CHAR)
        CONSTRAINT CONDUCTORES_Cedula_del_conductor_NNC NOT NULL,

    Nombre VARCHAR2(25 CHAR)
        CONSTRAINT CONDUCTORES_Nombre_NNC NOT NULL,

    Apellido VARCHAR2(25 CHAR)
        CONSTRAINT CONDUCTORES_Apellido_NNC NOT NULL,

    Numero_de_telefono VARCHAR2(50 CHAR)
        CONSTRAINT CONDUCTORES_Numero_de_telefono_NNC NOT NULL,

    Correo VARCHAR2(100 CHAR),

    Licencia_vigente NUMBER(1, 0)
        CONSTRAINT CONDUCTORES_Licencia_vigente_NNC NOT NULL,

    CONSTRAINT CONDUCTORES_PK
        PRIMARY KEY (Cedula_del_conductor),

    CONSTRAINT CONDUCTORES_Licencia_CK
        CHECK (Licencia_vigente IN (0, 1))
);

-- Paradas
CREATE TABLE PARADAS (
    Parada_id NUMBER(10, 0)
        CONSTRAINT PARADAS_Parada_id_NNC NOT NULL,

    Nombre VARCHAR2(50 CHAR)
        CONSTRAINT PARADAS_Nombre_NNC NOT NULL,

    Provincia VARCHAR2(50 CHAR)
        CONSTRAINT PARADAS_Provincia_NNC NOT NULL,

    Distrito VARCHAR2(50 CHAR)
        CONSTRAINT PARADAS_Distrito_NNC NOT NULL,

    Corregimiento VARCHAR2(50 CHAR)
        CONSTRAINT PARADAS_Corregimiento_NNC NOT NULL,

    Calle VARCHAR2(100 CHAR)
        CONSTRAINT PARADAS_Calle_NNC NOT NULL,

    Latitud NUMBER(9, 6)
        CONSTRAINT PARADAS_Latitud_NNC NOT NULL,

    Longitud NUMBER(9, 6)
        CONSTRAINT PARADAS_Longitud_NNC NOT NULL,

    CONSTRAINT PARADAS_PK
        PRIMARY KEY (Parada_id),

    CONSTRAINT PARADAS_Latitud_CK
        CHECK (Latitud BETWEEN -90 AND 90),

    CONSTRAINT PARADAS_Longitud_CK
        CHECK (Longitud BETWEEN -180 AND 180)
);

-- Usuarios
CREATE TABLE USUARIOS (
    Cedula_de_usuario VARCHAR2(25 CHAR)
        CONSTRAINT USUARIOS_Cedula_de_usuario_NNC NOT NULL,

    Nombre VARCHAR2(50 CHAR)
        CONSTRAINT USUARIOS_Nombre_NNC NOT NULL,

    Apellido VARCHAR2(50 CHAR)
        CONSTRAINT USUARIOS_Apellido_NNC NOT NULL,

    Numero_de_telefono VARCHAR2(30 CHAR)
        CONSTRAINT USUARIOS_Numero_de_telefono_NNC NOT NULL,

    Correo VARCHAR2(100 CHAR),

    Fecha_de_registro DATE
        CONSTRAINT USUARIOS_Fecha_de_registro_NNC NOT NULL,

    Estado VARCHAR2(25 CHAR)
        CONSTRAINT USUARIOS_Estado_NNC NOT NULL,

    CONSTRAINT USUARIOS_PK
        PRIMARY KEY (Cedula_de_usuario),

    CONSTRAINT USUARIOS_Estado_CK
        CHECK (Estado IN ('Activo', 'Inactivo'))
);

-- Planes de suscripción
CREATE TABLE PLANES_DE_SUSCRIPCION (
    Plan_de_suscripcion_id NUMBER(10, 0)
        CONSTRAINT PLANES_DE_SUSCRIPCION_Plan_de_suscripcion_id_NNC NOT NULL,

    Nombre VARCHAR2(50 CHAR)
        CONSTRAINT PLANES_DE_SUSCRIPCION_Nombre_NNC NOT NULL,

    Precio_mensual NUMBER(5, 2)
        CONSTRAINT PLANES_DE_SUSCRIPCION_Precio_mensual_NNC NOT NULL,

    Estado VARCHAR2(25 CHAR)
        CONSTRAINT PLANES_DE_SUSCRIPCION_Estado_NNC NOT NULL,

    CONSTRAINT PLANES_DE_SUSCRIPCION_PK
        PRIMARY KEY (Plan_de_suscripcion_id),

    CONSTRAINT PLANES_DE_SUSCRIPCION_Estado_CK
        CHECK (Estado IN ('Activo', 'Inactivo')),

    CONSTRAINT PLANES_DE_SUSCRIPCION_Precio_CK
        CHECK (Precio_mensual >= 0)
);

-- Paradas por ruta
CREATE TABLE PARADAS_POR_RUTA (
    PARADAS_Parada_id NUMBER(10, 0)
        CONSTRAINT PARADAS_POR_RUTA_PARADAS_Parada_id_NNC NOT NULL,

    Sentido_de_recorrido VARCHAR2(20 CHAR)
        CONSTRAINT PARADAS_POR_RUTA_Sentido_de_recorrido_NNC NOT NULL,

    Orden_de_paradas NUMBER(3, 0)
        CONSTRAINT PARADAS_POR_RUTA_Orden_de_paradas_NNC NOT NULL,

    Tiempo_aproximado_en_parada_en_minutos NUMBER(4, 1)
        CONSTRAINT PARADAS_POR_RUTA_Tiempo_aproximado_en_parada_en_minutos_NNC NOT NULL,

    RUTAS_Ruta_id NUMBER(10, 0)
        CONSTRAINT PARADAS_POR_RUTA_RUTAS_Ruta_id_NNC NOT NULL,

    CONSTRAINT PARADAS_POR_RUTA_PK
        PRIMARY KEY (RUTAS_Ruta_id, Sentido_de_recorrido, Orden_de_paradas),

    CONSTRAINT PARADAS_POR_RUTA_PARADAS_FK
        FOREIGN KEY (PARADAS_Parada_id) REFERENCES PARADAS (Parada_id),

    CONSTRAINT PARADAS_POR_RUTA_RUTAS_FK
        FOREIGN KEY (RUTAS_Ruta_id) REFERENCES RUTAS (Ruta_id),

    CONSTRAINT PARADAS_POR_RUTA_Orden_CK
        CHECK (Orden_de_paradas > 0),

    CONSTRAINT PARADAS_POR_RUTA_Sentido_CK
        CHECK (Sentido_de_recorrido IN ('Ida', 'Vuelta')),

    CONSTRAINT PARADAS_POR_RUTA_Tiempo_CK
        CHECK (Tiempo_aproximado_en_parada_en_minutos >= 0)
);

-- Viajes
CREATE TABLE VIAJES (
    Viaje_id NUMBER(10, 0)
        CONSTRAINT VIAJES_Viaje_id_NNC NOT NULL,

    Jornada VARCHAR2(25 CHAR)
        CONSTRAINT VIAJES_Jornada_NNC NOT NULL,

    Sentido VARCHAR2(20 CHAR)
        CONSTRAINT VIAJES_Sentido_NNC NOT NULL,

    Salida_programada DATE
        CONSTRAINT VIAJES_Salida_programada_NNC NOT NULL,

    Salida_real DATE,

    Estado_de_viaje VARCHAR2(25 CHAR)
        CONSTRAINT VIAJES_Estado_de_viaje_NNC NOT NULL,

    Llegada_programada DATE
        CONSTRAINT VIAJES_Llegada_programada_NNC NOT NULL,

    Llegada_real DATE,

    CONDUCTORES_Cedula_del_conductor VARCHAR2(20 CHAR)
        CONSTRAINT VIAJES_CONDUCTORES_Cedula_del_conductor_NNC NOT NULL,

    BUSES_Placa_del_bus VARCHAR2(15 CHAR)
        CONSTRAINT VIAJES_BUSES_Placa_del_bus_NNC NOT NULL,

    CONSTRAINT VIAJES_PK
        PRIMARY KEY (Viaje_id),

    CONSTRAINT VIAJES_BUSES_FK
        FOREIGN KEY (BUSES_Placa_del_bus) REFERENCES BUSES (Placa_del_bus),

    CONSTRAINT VIAJES_CONDUCTORES_FK
        FOREIGN KEY (CONDUCTORES_Cedula_del_conductor) REFERENCES CONDUCTORES (Cedula_del_conductor),

    CONSTRAINT VIAJES_Estado_CK
        CHECK (Estado_de_viaje IN ('Programado', 'En curso', 'Finalizado', 'Cancelado')),

    CONSTRAINT VIAJES_Estado_fechas_CK
        CHECK (
            (Estado_de_viaje = 'Programado'
                AND Salida_real IS NULL
                AND Llegada_real IS NULL)
            OR (Estado_de_viaje = 'En curso'
                AND Salida_real IS NOT NULL
                AND Llegada_real IS NULL)
            OR (Estado_de_viaje = 'Finalizado'
                AND Salida_real IS NOT NULL
                AND Llegada_real IS NOT NULL)
            OR (Estado_de_viaje = 'Cancelado'
                AND Llegada_real IS NULL)
        ),

    CONSTRAINT VIAJES_Fechas_programadas_CK
        CHECK (Llegada_programada > Salida_programada),

    CONSTRAINT VIAJES_Fechas_reales_CK
        CHECK (Llegada_real IS NULL OR (Salida_real IS NOT NULL AND Llegada_real > Salida_real)),

    CONSTRAINT VIAJES_Jornada_CK
        CHECK (Jornada IN ('Mañana', 'Tarde', 'Noche')),

    CONSTRAINT VIAJES_Sentido_CK
        CHECK (Sentido IN ('Ida', 'Vuelta'))
);

-- Lecturas operativas
CREATE TABLE LECTURAS_OPERATIVAS (
    Lectura_operativa_id NUMBER(10, 0)
        CONSTRAINT LECTURAS_OPERATIVAS_Lectura_operativa_id_NNC NOT NULL,

    Cantidad_de_pasajeros NUMBER(3, 0)
        CONSTRAINT LECTURAS_OPERATIVAS_Cantidad_de_pasajeros_NNC NOT NULL,

    Fecha_de_la_lectura DATE
        CONSTRAINT LECTURAS_OPERATIVAS_Fecha_de_la_lectura_NNC NOT NULL,

    Longitud NUMBER(9, 6)
        CONSTRAINT LECTURAS_OPERATIVAS_Longitud_NNC NOT NULL,

    Latitud NUMBER(9, 6)
        CONSTRAINT LECTURAS_OPERATIVAS_Latitud_NNC NOT NULL,

    Velocidad NUMBER(5, 2)
        CONSTRAINT LECTURAS_OPERATIVAS_Velocidad_NNC NOT NULL,

    VIAJES_Viaje_id NUMBER(10, 0)
        CONSTRAINT LECTURAS_OPERATIVAS_VIAJES_Viaje_id_NNC NOT NULL,

    CONSTRAINT LECTURAS_OPERATIVAS_PK
        PRIMARY KEY (Lectura_operativa_id),

    CONSTRAINT LECTURAS_OPERATIVAS_VIAJES_FK
        FOREIGN KEY (VIAJES_Viaje_id) REFERENCES VIAJES (Viaje_id),

    CONSTRAINT LECTURAS_OPERATIVAS_Latitud_CK
        CHECK (Latitud BETWEEN -90 AND 90),

    CONSTRAINT LECTURAS_OPERATIVAS_Longitud_CK
        CHECK (Longitud BETWEEN -180 AND 180),

    CONSTRAINT LECTURAS_OPERATIVAS_Pasajeros_CK
        CHECK (Cantidad_de_pasajeros >= 0),

    CONSTRAINT LECTURAS_OPERATIVAS_Velocidad_CK
        CHECK (Velocidad >= 0)
);

-- Mantenimientos
CREATE TABLE MANTENIMIENTOS (
    Mantenimiento_id NUMBER(10, 0)
        CONSTRAINT MANTENIMIENTOS_Mantenimiento_id_NNC NOT NULL,

    Tipo_de_mantenimiento VARCHAR2(20 CHAR)
        CONSTRAINT MANTENIMIENTOS_Tipo_de_mantenimiento_NNC NOT NULL,

    Razon_de_mantenimiento VARCHAR2(500 CHAR)
        CONSTRAINT MANTENIMIENTOS_Razon_de_mantenimiento_NNC NOT NULL,

    Estado_de_mantenimiento VARCHAR2(15 CHAR)
        CONSTRAINT MANTENIMIENTOS_Estado_de_mantenimiento_NNC NOT NULL,

    Fecha_de_inicio DATE
        CONSTRAINT MANTENIMIENTOS_Fecha_de_inicio_NNC NOT NULL,

    Fecha_de_finalizacion DATE,

    Costo_del_mantenimiento NUMBER(10, 2),

    Resolucion_del_mantenimiento VARCHAR2(500 CHAR),

    BUSES_Placa_del_bus VARCHAR2(15 CHAR)
        CONSTRAINT MANTENIMIENTOS_BUSES_Placa_del_bus_NNC NOT NULL,

    CONSTRAINT MANTENIMIENTOS_PK
        PRIMARY KEY (Mantenimiento_id),

    CONSTRAINT MANTENIMIENTOS_BUSES_FK
        FOREIGN KEY (BUSES_Placa_del_bus) REFERENCES BUSES (Placa_del_bus),

    CONSTRAINT MANTENIMIENTOS_Costo_CK
        CHECK (Costo_del_mantenimiento >= 0),

    CONSTRAINT MANTENIMIENTOS_Estado_CK
        CHECK (Estado_de_mantenimiento IN ('Programado', 'En proceso', 'Finalizado', 'Cancelado')),

    CONSTRAINT MANTENIMIENTOS_Estado_fechas_CK
        CHECK (
            (Estado_de_mantenimiento IN ('Programado', 'En proceso')
                AND Fecha_de_finalizacion IS NULL)
            OR (Estado_de_mantenimiento = 'Finalizado'
                AND Fecha_de_finalizacion IS NOT NULL)
            OR Estado_de_mantenimiento = 'Cancelado'
        ),

    CONSTRAINT MANTENIMIENTOS_Fechas_CK
        CHECK (Fecha_de_finalizacion IS NULL OR Fecha_de_finalizacion >= Fecha_de_inicio),

    CONSTRAINT MANTENIMIENTOS_Tipo_CK
        CHECK (Tipo_de_mantenimiento IN ('Preventivo', 'Correctivo'))
);

-- Suscripciones
CREATE TABLE SUSCRIPCIONES (
    Suscripcion_id NUMBER(10, 0)
        CONSTRAINT SUSCRIPCIONES_Suscripcion_id_NNC NOT NULL,

    Precio_mensual_acordado NUMBER(5, 2)
        CONSTRAINT SUSCRIPCIONES_Precio_mensual_acordado_NNC NOT NULL,

    Fecha_de_inicio DATE
        CONSTRAINT SUSCRIPCIONES_Fecha_de_inicio_NNC NOT NULL,

    Fecha_de_finalizacion DATE,

    PLANES_DE_SUSCRIPCION_Plan_de_suscripcion_id NUMBER(10, 0)
        CONSTRAINT SUSCRIPCIONES_PLANES_DE_SUSCRIPCION_Plan_de_suscripcion_id_NNC NOT NULL,

    USUARIOS_Cedula_de_usuario VARCHAR2(25 CHAR)
        CONSTRAINT SUSCRIPCIONES_USUARIOS_Cedula_de_usuario_NNC NOT NULL,

    CONSTRAINT SUSCRIPCIONES_PK
        PRIMARY KEY (Suscripcion_id),

    CONSTRAINT SUSCRIPCIONES_PLANES_DE_SUSCRIPCION_FK
        FOREIGN KEY (PLANES_DE_SUSCRIPCION_Plan_de_suscripcion_id) REFERENCES PLANES_DE_SUSCRIPCION (Plan_de_suscripcion_id),

    CONSTRAINT SUSCRIPCIONES_USUARIOS_FK
        FOREIGN KEY (USUARIOS_Cedula_de_usuario) REFERENCES USUARIOS (Cedula_de_usuario),

    CONSTRAINT SUSCRIPCIONES_Fechas_CK
        CHECK (Fecha_de_finalizacion IS NULL OR Fecha_de_finalizacion > Fecha_de_inicio),

    CONSTRAINT SUSCRIPCIONES_Precio_CK
        CHECK (Precio_mensual_acordado >= 0)
);

-- Pagos de pasaje
CREATE TABLE PAGOS_DE_PASAJE (
    Pago_de_pasaje_id NUMBER(10, 0)
        CONSTRAINT PAGOS_DE_PASAJE_Pago_de_pasaje_id_NNC NOT NULL,

    Metodo_de_pago VARCHAR2(20 CHAR)
        CONSTRAINT PAGOS_DE_PASAJE_Metodo_de_pago_NNC NOT NULL,

    Fecha_de_pago DATE
        CONSTRAINT PAGOS_DE_PASAJE_Fecha_de_pago_NNC NOT NULL,

    Cantidad_de_pasajes NUMBER(3, 0)
        CONSTRAINT PAGOS_DE_PASAJE_Cantidad_de_pasajes_NNC NOT NULL,

    Importe_total NUMBER(7, 2)
        CONSTRAINT PAGOS_DE_PASAJE_Importe_total_NNC NOT NULL,

    VIAJES_Viaje_id NUMBER(10, 0)
        CONSTRAINT PAGOS_DE_PASAJE_VIAJES_Viaje_id_NNC NOT NULL,

    USUARIOS_Cedula_de_usuario VARCHAR2(25 CHAR),

    CONSTRAINT PAGOS_DE_PASAJE_PK
        PRIMARY KEY (Pago_de_pasaje_id),

    CONSTRAINT PAGOS_DE_PASAJE_USUARIOS_FK
        FOREIGN KEY (USUARIOS_Cedula_de_usuario) REFERENCES USUARIOS (Cedula_de_usuario),

    CONSTRAINT PAGOS_DE_PASAJE_VIAJES_FK
        FOREIGN KEY (VIAJES_Viaje_id) REFERENCES VIAJES (Viaje_id),

    CONSTRAINT PAGOS_DE_PASAJE_Cantidad_CK
        CHECK (Cantidad_de_pasajes > 0),

    CONSTRAINT PAGOS_DE_PASAJE_Importe_CK
        CHECK (Importe_total > 0),

    CONSTRAINT PAGOS_DE_PASAJE_Metodo_CK
        CHECK (Metodo_de_pago IN ('Efectivo', 'QR'))
);

-- Pagos de suscripción
CREATE TABLE PAGOS_DE_SUSCRIPCION (
    Pago_de_suscripcion_id NUMBER(10, 0)
        CONSTRAINT PAGOS_DE_SUSCRIPCION_Pago_de_suscripcion_id_NNC NOT NULL,

    Fecha_de_pago DATE
        CONSTRAINT PAGOS_DE_SUSCRIPCION_Fecha_de_pago_NNC NOT NULL,

    Monto_pagado NUMBER(5, 2)
        CONSTRAINT PAGOS_DE_SUSCRIPCION_Monto_pagado_NNC NOT NULL,

    Metodo_de_pago VARCHAR2(25 CHAR)
        CONSTRAINT PAGOS_DE_SUSCRIPCION_Metodo_de_pago_NNC NOT NULL,

    SUSCRIPCIONES_Suscripcion_id NUMBER(10, 0)
        CONSTRAINT PAGOS_DE_SUSCRIPCION_SUSCRIPCIONES_Suscripcion_id_NNC NOT NULL,

    Inicio_del_periodo_cobrado DATE
        CONSTRAINT PAGOS_DE_SUSCRIPCION_Inicio_del_periodo_cobrado_NNC NOT NULL,

    Finalizacion_del_periodo_cobrado DATE
        CONSTRAINT PAGOS_DE_SUSCRIPCION_Finalizacion_del_periodo_cobrado_NNC NOT NULL,

    CONSTRAINT PAGOS_DE_SUSCRIPCION_PK
        PRIMARY KEY (Pago_de_suscripcion_id),

    CONSTRAINT PAGOS_DE_SUSCRIPCION_Periodo_UK
        UNIQUE (SUSCRIPCIONES_Suscripcion_id, Inicio_del_periodo_cobrado, Finalizacion_del_periodo_cobrado),

    CONSTRAINT PAGOS_DE_SUSCRIPCION_SUSCRIPCIONES_FK
        FOREIGN KEY (SUSCRIPCIONES_Suscripcion_id) REFERENCES SUSCRIPCIONES (Suscripcion_id),

    CONSTRAINT PAGOS_DE_SUSCRIPCION_Importe_CK
        CHECK (Monto_pagado > 0),

    CONSTRAINT PAGOS_DE_SUSCRIPCION_Metodo_CK
        CHECK (Metodo_de_pago IN ('Tarjeta')),

    CONSTRAINT PAGOS_DE_SUSCRIPCION_Periodo_CK
        CHECK (Finalizacion_del_periodo_cobrado > Inicio_del_periodo_cobrado)
);
