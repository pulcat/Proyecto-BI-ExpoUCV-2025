SET search_path TO EXPOUCV_DW_30514210;


CREATE TABLE IF NOT EXISTS dim_sede (
    sk_sede NUMERIC PRIMARY KEY,
    cod_pais NUMERIC,
    nb_pais VARCHAR(100),
    cod_ciudad NUMERIC,
    nb_ciudad VARCHAR(100),
    cod_sede NUMERIC,
    nb_sede VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS dim_evento (
    sk_evento NUMERIC PRIMARY KEY,
    cod_tipo_evento NUMERIC ,
	nb_tipo_evento VARCHAR (100),
    cod_evento NUMERIC,
    nb_evento VARCHAR(100),
    descripcion VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS dim_visitante (
    sk_visitante NUMERIC PRIMARY KEY,
    cod_visitante NUMERIC,
	cedula NUMERIC,
    nb_visitante VARCHAR(100),
    sexo VARCHAR(20),
    email VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS dim_tiempo (
    sk_tiempo NUMERIC PRIMARY KEY,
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
    sk_cliente NUMERIC PRIMARY KEY,
    cod_cliente NUMERIC,
    cl_rif VARCHAR(20),
    nb_cliente VARCHAR(100),
    telefono VARCHAR(20),
    direccion VARCHAR(200),
    email VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS dim_categoria (
    sk_categoria NUMERIC PRIMARY KEY,
    cod_subcategoria NUMERIC,
    nb_subcategoria VARCHAR(100),
    cod_categoria NUMERIC,
    nb_categoria VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS dim_leyenda  (
	sk_leyenda NUMERIC PRIMARY KEY, 
	cod_leyenda NUMERIC, 
	nb_leyenda VARCHAR
);

CREATE TABLE IF NOT EXISTS dim_tipo_stand (
	sk_tipo_stand NUMERIC PRIMARY KEY,
	cod_tipo_stand NUMERIC, 
	nb_tipo_stand VARCHAR (100)
);

--TABLAS DE HECHOS

CREATE TABLE IF NOT EXISTS fact_evento (
    sk_evento NUMERIC,
    sk_sede NUMERIC,
    sk_fec_evento NUMERIC,
    cantidad_evento NUMERIC,
    cantidad_estim_visitantes NUMERIC,
	meta_ingreso NUMERIC (10,4),
    PRIMARY KEY (sk_evento, sk_sede, sk_fec_evento),
    FOREIGN KEY (sk_evento) REFERENCES dim_evento(sk_evento),
    FOREIGN KEY (sk_sede) REFERENCES dim_sede(sk_sede),
    FOREIGN KEY (sk_fec_evento) REFERENCES dim_tiempo(sk_tiempo)
);

CREATE TABLE IF NOT EXISTS fact_visita (
	sk_evento NUMERIC,
    sk_visitante NUMERIC,
    sk_fec_entrada NUMERIC,
    sk_leyenda_estrellas NUMERIC,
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
    sk_evento NUMERIC,
	sk_cliente NUMERIC, 
    sk_fec_alquiler NUMERIC,
    sk_tipo_stand NUMERIC,
    sk_categoria NUMERIC,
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
    sk_evento NUMERIC,
	sk_tipo_stand NUMERIC,
	cantidad_estimada NUMERIC,
	mt2 NUMERIC(10,4),
	precio NUMERIC,
    PRIMARY KEY (sk_evento, sk_tipo_stand),
    FOREIGN KEY (sk_evento) REFERENCES dim_evento(sk_evento),
    FOREIGN KEY (sk_tipo_stand) REFERENCES dim_tipo_stand(sk_tipo_stand)
);

