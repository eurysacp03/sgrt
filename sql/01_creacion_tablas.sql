-- Rutas de Transporte
CREATE TABLE RUTAS (
    Ruta_id NUMBER(10, 0)
        CONSTRAINT RUTAS_Ruta_id_NNC NOT NULL,

    Nombre VARCHAR2(25 CHAR)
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
CREATE TABLE BUSES(
    Placa_del_bus VARCHAR2(15 CHAR)
        CONSTRAINT BUSES_Placa_del_bus_NNC NOT NULL,
    
    Certificado_de_cupo VARCHAR2(15 CHAR)
        CONSTRAINT BUSES_Certificado_de_cupo_NNC NOT NULL,
    
    Fecha_compra DATE
        CONSTRAINT BUSES_Fecha_compra_NNC NOT NULL,

    Kilometraje NUMBER(9,1)
        CONSTRAINT BUSES_Kilometraje_NNC NOT NULL,

    Marca VARCHAR2(20 CHAR)
        CONSTRAINT BUSES_Marca_NNC NOT NULL,

    Modelo VARCHAR2(25 CHAR)
        CONSTRAINT BUSES_Modelo_NNC NOT NULL,

    Capacidad NUMBER(3,0)
        CONSTRAINT BUSES_Capacidad_NNC NOT NULL,
    
    Estado VARCHAR2(15 CHAR)
        CONSTRAINT BUSES_Estado_NNC NOT NULL,

    RUTAS_Ruta_id NUMBER(10,0)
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
CREATE TABLE CONDUCTORES(
    Cedula_del_conductor VARCHAR2(20 CHAR)
        CONSTRAINT CONDUCTORES_Cedula_del_conductor_NNC NOT NULL,
    
    Nombre VARCHAR2(25 CHAR)
        CONSTRAINT CONDUCTORES_Nombre_NNC NOT NULL,

    Apellido VARCHAR2(25 CHAR)
        CONSTRAINT CONDUCTORES_Apellido_NNC NOT NULL,

    Numero_de_telefono VARCHAR2(50 CHAR)
        CONSTRAINT CONDUCTORES_Numero_de_telefono_NNC NOT NULL,
    
    Correo VARCHAR2(100 CHAR),
    
    Licencia_vigente NUMBER(1,0)
        CONSTRAINT CONDUCTORES_Licencia_vigente_NNC NOT NULL,

    CONSTRAINT CONDUCTORES_PK 
        PRIMARY KEY (Cedula_del_conductor),

    CONSTRAINT CONDUCTORES_Licencia_CK
        CHECK (Licencia_vigente IN (0, 1))

);

-- Paradas
CREATE TABLE PARADAS(
    Parada_id NUMBER(10,0)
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

    Latitud NUMBER(9,6)
        CONSTRAINT PARADAS_Latitud_NNC NOT NULL,

    Longitud NUMBER(9,6)
        CONSTRAINT PARADAS_Longitud_NNC NOT NULL,

    CONSTRAINT PARADAS_PK
        PRIMARY KEY (Parada_id),

    CONSTRAINT PARADAS_Latitud_CK
        CHECK (Latitud BETWEEN -90 AND 90),

    CONSTRAINT PARADAS_Longitud_CK
        CHECK (Longitud BETWEEN -180 AND 180)
);

-- Usuarios
CREATE TABLE USUARIOS(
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
CREATE TABLE PLANES_DE_SUSCRIPCION(
    Plan_de_suscripcion_id NUMBER(10,0)
        CONSTRAINT PLANES_DE_SUSCRIPCION_Plan_de_suscripcion_id_NNC NOT NULL,

    Nombre VARCHAR2(50 CHAR)
        CONSTRAINT PLANES_DE_SUSCRIPCION_Nombre_NNC NOT NULL,

    Precio_mensual NUMBER(5,2)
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