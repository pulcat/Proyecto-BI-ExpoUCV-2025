-- SCRIPT MAESTRO: Creación de Esquemas y Tablas
-- Proyecto: EXPOUCV 2025 - Fase II

-- Modelo transaccional 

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


-- Modelo transaccional 

SET search_path TO EXPOUCV_DW_30514210;


CREATE TABLE IF NOT EXISTS dim_sede (
    sk_sede INTEGER PRIMARY KEY,
    cod_pais NUMERIC,
    nb_pais VARCHAR(100),
    cod_ciudad NUMERIC,
    nb_ciudad VARCHAR(100),
    cod_sede NUMERIC,
    nb_sede VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS dim_evento (
    sk_evento INTEGER PRIMARY KEY,
    cod_tipo_evento NUMERIC ,
	nb_tipo_evento VARCHAR (100),
    cod_evento NUMERIC,
    nb_evento VARCHAR(100),
    descripcion VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS dim_visitante (
    sk_visitante INTEGER PRIMARY KEY,
    cod_visitante NUMERIC,
	cedula NUMERIC,
    nb_visitante VARCHAR(100),
    sexo VARCHAR(20),
    email VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS dim_tiempo (
    sk_tiempo INTEGER PRIMARY KEY,
    cod_anio NUMERIC,
    cod_trimestre NUMERIC,
    des_trimestre VARCHAR(100),
    cod_mes NUMERIC,
    des_mes VARCHAR(100),
    des_mes_corta VARCHAR(20),
	cod_semana NUMERIC,
    cod_dia_anio NUMERIC,
	cod_dia_mes NUMERIC,
    cod_dia_semana NUMERIC,
    desc_dia_semana VARCHAR(20),
    fecha DATE
);

CREATE TABLE IF NOT EXISTS dim_cliente (
    sk_cliente INTEGER PRIMARY KEY,
    cod_cliente NUMERIC,
    cl_rif VARCHAR(100),
    nb_cliente VARCHAR(100),
    telefono VARCHAR(100),
    direccion VARCHAR(200),
    email VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS dim_categoria (
    sk_categoria INTEGER PRIMARY KEY,
    cod_subcategoria NUMERIC,
    nb_subcategoria VARCHAR(100),
    cod_categoria NUMERIC,
    nb_categoria VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS dim_leyenda  (
	sk_leyenda INTEGER PRIMARY KEY, 
	cod_leyenda NUMERIC, 
	nb_leyenda VARCHAR
);

CREATE TABLE IF NOT EXISTS dim_tipo_stand (
	sk_tipo_stand INTEGER PRIMARY KEY,
	cod_tipo_stand NUMERIC, 
	nb_tipo_stand VARCHAR (100)
);

--TABLAS DE HECHOS

CREATE TABLE IF NOT EXISTS fact_evento (
    sk_evento INTEGER,
    sk_sede INTEGER,
    sk_fec_evento INTEGER,
    cantidad_evento NUMERIC,
    cantidad_estim_visitantes NUMERIC,
	meta_ingreso NUMERIC (10,4),
    PRIMARY KEY (sk_evento, sk_sede, sk_fec_evento),
    FOREIGN KEY (sk_evento) REFERENCES dim_evento(sk_evento),
    FOREIGN KEY (sk_sede) REFERENCES dim_sede(sk_sede),
    FOREIGN KEY (sk_fec_evento) REFERENCES dim_tiempo(sk_tiempo)
);

CREATE TABLE IF NOT EXISTS fact_visita (
	sk_evento INTEGER,
    sk_visitante INTEGER,
    sk_fec_entrada INTEGER,
    sk_leyenda_estrellas INTEGER,
	num_entrada NUMERIC,
    hora_entrada TIMESTAMP,
    cantidad_visita NUMERIC,
    calificacion VARCHAR(50),
    recomienda_amigo VARCHAR(100),
    PRIMARY KEY (sk_evento, sk_visitante, sk_fec_entrada, sk_leyenda_estrellas, num_entrada),
    FOREIGN KEY (sk_evento) REFERENCES dim_evento(sk_evento),
	FOREIGN KEY (sk_visitante) REFERENCES dim_visitante(sk_visitante),
    FOREIGN KEY (sk_fec_entrada) REFERENCES dim_tiempo(sk_tiempo),
    FOREIGN KEY (sk_leyenda_estrellas) REFERENCES dim_leyenda(sk_leyenda)
);

CREATE TABLE IF NOT EXISTS fact_alquiler (
    sk_evento INTEGER,
	sk_cliente INTEGER, 
    sk_fec_alquiler INTEGER,
    sk_tipo_stand INTEGER,
    sk_categoria INTEGER,
    num_contrato NUMERIC,
    num_stand NUMERIC,
    m2 NUMERIC(10,4),
    monto NUMERIC(10,4),
    cantidad NUMERIC,
    PRIMARY KEY (sk_evento, sk_cliente, sk_fec_alquiler, sk_tipo_stand, sk_categoria, num_contrato, num_stand),
    FOREIGN KEY (sk_evento) REFERENCES dim_evento(sk_evento),
    FOREIGN KEY (sk_cliente) REFERENCES dim_cliente (sk_cliente),
    FOREIGN KEY (sk_fec_alquiler) REFERENCES dim_tiempo(sk_tiempo),
    FOREIGN KEY (sk_tipo_stand) REFERENCES dim_tipo_stand(sk_tipo_stand),
    FOREIGN KEY (sk_categoria) REFERENCES dim_categoria(sk_categoria)
);

CREATE TABLE IF NOT EXISTS fact_evento_stand (
    sk_evento INTEGER,
	sk_tipo_stand INTEGER,
	cantidad_estimada NUMERIC,
	mt2 NUMERIC(10,4),
	precio NUMERIC,
    PRIMARY KEY (sk_evento, sk_tipo_stand),
    FOREIGN KEY (sk_evento) REFERENCES dim_evento(sk_evento),
    FOREIGN KEY (sk_tipo_stand) REFERENCES dim_tipo_stand(sk_tipo_stand)
);

