-- SCRIPT MAESTRO: Creación de Esquemas y Tablas
-- Proyecto: EXPOUCV 2025 - Fase II

CREATE SCHEMA IF NOT EXISTS EXPOUCV_30514210;

CREATE SCHEMA IF NOT EXISTS EXPOUCV_DW_30514210;

SET search_path TO EXPOUCV_30514210;


CREATE TABLE cliente (
    cod_cliente SERIAL PRIMARY KEY,
    nb_cliente VARCHAR(100) NOT NULL,
    cl_rif VARCHAR(40) NOT NULL,
    telefono VARCHAR(20),
    email VARCHAR(255),
    direccion TEXT
);
CREATE TABLE pais (
    cod_pais SERIAL PRIMARY KEY,       
    nb_pais VARCHAR(100) NOT NULL
);
CREATE TABLE ciudad (
    cod_ciudad SERIAL PRIMARY KEY,
    cod_pais INT,    
    nb_ciudad VARCHAR(100) NOT NULL,
    CONSTRAINT fk_pais
        FOREIGN KEY (cod_pais)
        REFERENCES pais(cod_pais)
        ON DELETE CASCADE
);
CREATE TABLE sede (
    cod_sede SERIAL PRIMARY KEY,       
    nb_sede VARCHAR(100) NOT NULL,
    cod_ciudad INT,
    CONSTRAINT fk_ciudad
        FOREIGN KEY (cod_ciudad)
        REFERENCES ciudad(cod_ciudad)
        ON DELETE CASCADE
);
CREATE TABLE categoria (
    cod_categoria SERIAL PRIMARY KEY,       
    nb_categoria VARCHAR(100) NOT NULL
);
CREATE TABLE subcategoria (
    cod_subcategoria SERIAL PRIMARY KEY,       
    nb_subcategoria VARCHAR(100) NOT NULL,
    cod_categoria INT,
    CONSTRAINT fk_categoria
        FOREIGN KEY (cod_categoria)
        REFERENCES categoria(cod_categoria)
        ON DELETE CASCADE
);
CREATE TABLE tipo_evento (
    cod_tipo_evento SERIAL PRIMARY KEY,       
    nb_tipo_evento VARCHAR(100) NOT NULL
);
CREATE TABLE tipo_stand (
    cod_tipo_stand SERIAL PRIMARY KEY,       
    nb_tipo_stand VARCHAR(100) NOT NULL
);
CREATE TABLE leyenda_estrellas (
    cod_leyenda_estrellas SERIAL PRIMARY KEY,       
    nb_descripcion VARCHAR(100) NOT NULL
);
CREATE TABLE visitante (
    cod_visitante SERIAL PRIMARY KEY,
    cedula VARCHAR(30) NOT NULL,       
    nb_visitante VARCHAR(100) NOT NULL,
    sexo CHAR(1) CHECK (sexo IN ('M', 'F', 'O', 'X')),
    email VARCHAR(255)
);
CREATE TABLE evento (
    cod_evento SERIAL PRIMARY KEY,       
    nb_evento VARCHAR(100) NOT NULL,
    fecha_inicio DATE,
    fecha_fin DATE,
    descripcion TEXT,
    email VARCHAR(255),
    cod_tipo_evento INT,
    cod_sede INT,
    CONSTRAINT fk_tipo_evento
        FOREIGN KEY (cod_tipo_evento)
        REFERENCES tipo_evento(cod_tipo_evento)
        ON DELETE SET NULL,
    CONSTRAINT fk_sede
        FOREIGN KEY (cod_sede)
        REFERENCES sede(cod_sede)
);
CREATE TABLE evento_stand (
    cantidad_estimada SERIAL,
    mts2 NUMERIC(6, 2),
    precio NUMERIC(15, 2),
    cod_evento INT,
    cod_tipo_stand INT,
    PRIMARY KEY (cod_evento, cod_tipo_stand),
    CONSTRAINT fk_evento 
        FOREIGN KEY (cod_evento)
        REFERENCES evento(cod_evento),
    CONSTRAINT fk_tipo_stand
        FOREIGN KEY (cod_tipo_stand)
        REFERENCES tipo_stand(cod_tipo_stand)    
);
CREATE TABLE contrato (
    nro_stand SERIAL PRIMARY KEY,       
    fecha_alquiler DATE,
    mts2 NUMERIC(6, 2),
    monto NUMERIC(15, 2),
    cod_evento INT,
    cod_tipo_stand INT,
    cod_cliente INT,
    cod_subcategoria INT,
    CONSTRAINT fk_evento
        FOREIGN KEY (cod_evento)
        REFERENCES evento(cod_evento)
        ON DELETE SET NULL,
    CONSTRAINT fk_tipo_stand
        FOREIGN KEY (cod_tipo_stand)
        REFERENCES tipo_stand(cod_tipo_stand),
    CONSTRAINT fk_cliente
        FOREIGN KEY (cod_cliente)
        REFERENCES cliente(cod_cliente),
    CONSTRAINT fk_categoria
        FOREIGN KEY (cod_subcategoria)
        REFERENCES subcategoria(cod_subcategoria)
);
CREATE TABLE entrada (
    nro_entrada SERIAL PRIMARY KEY,       
    fecha_entrada DATE,
    hora_entrada TIME,
    recomienda_amigo INT,
    calificacion INT,
    cod_evento INT,
    cod_visitante INT,
    cod_leyenda_estrellas INT,
    CONSTRAINT fk_evento
        FOREIGN KEY (cod_evento)
        REFERENCES evento(cod_evento)
        ON DELETE SET NULL,
    CONSTRAINT fk_visitante
        FOREIGN KEY (cod_visitante)
        REFERENCES visitante(cod_visitante),
    CONSTRAINT fk_leyenda_estrellas
        FOREIGN KEY (cod_leyenda_estrellas)
        REFERENCES leyenda_estrellas(cod_leyenda_estrellas)
);

SET search_path TO EXPOUCV_DW_30514210;

--Para practica
CREATE TABLE DIM_SEDE (
    SK_SEDE SERIAL PRIMARY KEY,
    COD_PAIS NUMERIC,
    NB_PAIS VARCHAR(100),
    COD_CIUDAD NUMERIC,
    NB_CIUDAD VARCHAR(100),
    COD_SEDE NUMERIC,
    NB_SEDE VARCHAR(100)
);

