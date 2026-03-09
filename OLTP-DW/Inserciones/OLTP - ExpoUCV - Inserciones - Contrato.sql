SET search_path TO expoucv_30514210;

INSERT INTO contrato (fecha_alquiler, mts2, monto, cod_evento, cod_tipo_stand, cod_cliente, cod_subcategoria) VALUES 
-- Evento 1: ExpoUCV Innovación 2014 (Mayo 2014)
('2014-05-10', 12.00, 1500.00, 1, 2, 1, 1),   -- Inversiones Tecnológicas / Desarrollo Software
('2014-05-11', 6.00,  800.00,  1, 1, 14, 19), -- Ing. Carmen / Hardware y Servidores

-- Evento 3: Bazar Navideño Capital (Diciembre 2018)
('2018-12-15', 20.00, 2500.00, 3, 3, 2, 4),   -- Fundación Salud / Suministros Médicos

-- Evento 5: ExpoUCV Innovación 2022 (Junio 2022)
('2022-06-10', 15.00, 1800.00, 5, 2, 1, 2),   -- Inversiones Tecnológicas / Ciberseguridad
('2022-06-11', 30.00, 4500.00, 5, 3, 6, 17),  -- Logística / Fintech

-- Evento 7: Feria de Salud Integral (Marzo 2024 - Bogotá)
('2024-03-05', 10.00, 1200.00, 7, 1, 2, 3),   -- Fundación Salud / Equipos Diagnóstico
('2024-03-05', 12.50, 1400.00, 7, 2, 5, 21),  -- Soluciones Energéticas / Telemedicina

-- Evento 9: Bazar de Diseño Colombiano (Diciembre 2019)
('2019-12-05', 8.00,  950.00,  9, 1, 15, 13), -- Javier Jiménez / Diseño Alta Costura

-- Evento 11: UCV-Tech Summit 1 (Junio 2018 - Madrid)
('2018-06-12', 40.00, 6000.00, 11, 3, 11, 1), -- British Museum / Desarrollo Software

-- Evento 13: UCV-Tech Summit 2 (Junio 2020)
('2020-06-15', 15.00, 2200.00, 13, 2, 16, 2), -- Elena Torrent / Ciberseguridad

-- Evento 15: UCV-Tech Summit 3 (Junio 2022)
('2022-06-16', 25.00, 3500.00, 15, 3, 1, 19), -- Inversiones Tecnológicas / Hardware

-- Evento 17: Feria de Innovación Marina (Marzo 2024 - Sydney)
('2024-03-05', 50.00, 8500.00, 17, 3, 12, 22), -- Mining Resources / Minería y Extracción
('2024-03-06', 12.00, 1600.00, 17, 2, 13, 27), -- Autoridad Canal / Cruceros

-- Otros contratos variados para completar 20
('2024-03-06', 9.00,  1100.00, 7, 1, 4, 24),  -- Café Exportación / Bebidas y Destilados
('2022-06-12', 18.00, 2100.00, 5, 2, 3, 23),  -- Suministros Lago / Siderurgia
('2023-06-10', 10.00, 1300.00, 16, 1, 11, 21), -- British Museum / Telemedicina (Evento Sydney)
('2020-03-01', 6.00,  700.00,  4, 1, 14, 30), -- Ing. Carmen / Editoriales (Feria Libro)
('2018-12-15', 15.00, 1900.00, 3, 2, 2, 20),  -- Fundación Salud / Farmacéutica
('2021-06-15', 20.00, 2800.00, 14, 3, 13, 27), -- Autoridad Canal / Cruceros (Evento Sydney)
('2022-01-15', 12.00, 1500.00, 14, 2, 12, 22); -- Mining Resources / Minería