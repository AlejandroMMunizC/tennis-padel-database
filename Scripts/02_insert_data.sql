#Alejandro Magdiel Muñiz Corona
#En este script se agregan datos a las tablas para poder verificar su funcionalidad

#Agregar provincias
INSERT INTO Provincias (nombre_provincia) VALUES
('Madrid'),
('Barcelona'),
('Valencia'),
('Sevilla'),
('Bilbao'),
('Málaga'),
('Zaragoza'),
('Murcia'),
('Alicante'),
('Granada');

SELECT * FROM Provincias;

#Tabla de instalaciones
INSERT INTO Instalaciones (nombre_instalacion, id_provincia) VALUES
('Club de Tenis Madrid', 1),
('Madrid Tenis Club', 1),
('Centro Deportivo La Caja Mágica', 1),
('Pádel Barcelona Center', 2),
('Barcelona Paddle Club', 2),
('Centro Olímpico de Tenis Barcelona', 2),
('Valencia Open Club', 3),
('Valencia Racket Club', 3),
('Sevilla Tennis Academy', 4),
('Real Club de Tenis Betis', 4),
('Bilbao Sport Center', 5),
('Málaga Racket Club', 6),
('Zaragoza Paddle Arena', 7),
('Murcia Tennis Club', 8),
('Alicante Sport Hub', 9),
('Granada Pádel Indoor', 10);

SELECT * FROM Instalaciones;

#Tabla de tipos de pistas
INSERT INTO Tipos_pistas (tipo_pista, tipo_suelo) VALUES
#Pistas de Tenis
('Techada', 'Dura'), 
('Aire Libre', 'Dura'), 
('Techada', 'Arcilla'),
('Aire Libre', 'Arcilla'),
('Techada', 'Hierba'),
('Aire Libre', 'Hierba'),

#Pistas de Pádel
('Techada', 'Césped sintético'),
('Aire Libre', 'Césped sintético');

SELECT * FROM Tipos_pistas;

#Agregar tipo de deporte, dobles o individual
INSERT INTO Tipo_deporte (tipo_deporte) VALUES
('Individual'), 
('Dobles');

SELECT * FROM tipo_deporte;

#Agregar los deportes en la tabla deportes
INSERT INTO Deporte (nombre_deporte, id_tipo_deporte) VALUES
#Tenis en sus dos modalidades
('Tenis', 1),
('Tenis', 2),

#Pádel en sus dos modalidades
('Pádel', 1),
('Pádel', 2);

SELECT * FROM Deporte;

SELECT d.id_deporte, d.nombre_deporte, td.tipo_deporte
FROM Deporte d
JOIN Tipo_deporte td ON d.id_tipo_deporte = td.id_tipo_deporte;

#Agregar las pistas en Tabla de pistas
INSERT INTO Pistas (precio, id_tipo_pista, id_instalacion, id_deporte) VALUES
#Pistas de Tenis en Madrid (Dura, Arcilla, Hierba)
(30.00, 1, 1, 1),  #Tenis Individual, Dura, Instalación en Madrid
(35.00, 2, 1, 2),  #Tenis Dobles, Dura, Instalación en Madrid
(28.00, 3, 2, 1),  #Tenis Individual, Arcilla, Otra instalación en Madrid
(32.00, 4, 2, 2),  #Tenis Dobles, Arcilla, Otra instalación en Madrid
(40.00, 5, 3, 1),  #Tenis Individual, Hierba, Instalación en Madrid

#Pistas de Pádel en Barcelona (Césped sintético)
(20.00, 6, 4, 3),  #Pádel Individual, Césped sintético, Instalación en Barcelona
(25.00, 7, 5, 4),  #Pádel Dobles, Césped sintético, Otra instalación en Barcelona

#Pistas en otras provincias
(22.00, 6, 6, 3),  #Pádel Individual en Valencia
(27.00, 7, 7, 4),  #Pádel Dobles en Valencia
(30.00, 1, 8, 1),  #Tenis Individual en Sevilla (Dura)
(35.00, 2, 9, 2),  #Tenis Dobles en Sevilla (Dura)
(28.00, 3, 10, 1), #Tenis Individual en Sevilla (Arcilla)
(32.00, 4, 10, 2); #Tenis Dobles en Sevilla (Arcilla)

SELECT pi.id_pista, pi.precio, tp.tipo_pista, tp.tipo_suelo, i.nombre_instalacion, d.nombre_deporte
FROM Pistas pi
JOIN Tipos_pistas tp ON pi.id_tipo_pista = tp.id_tipo_pista
JOIN Instalaciones i ON pi.id_instalacion = i.id_instalacion
JOIN Deporte d ON pi.id_deporte = d.id_deporte
ORDER BY i.nombre_instalacion, d.nombre_deporte;

#Agregar tipos de suscripciones
INSERT INTO Tipos_suscripciones (nombre_tipo_suscripcion, costo) VALUES
('Básica', 10.00),
('Premium', 20.00),
('VIP', 30.00);

SELECT * FROM tipos_suscripciones;

#Agregar jugadores
INSERT INTO Jugadores (nombre, apellidos, direccion, fecha_registro, id_provincia, id_tipo_suscripcion) VALUES
#Jugadores en Madrid
('Juan', 'Pérez', 'Calle Mayor 123, Madrid', '2023-01-15', 1, 1),
('María', 'González', 'Av. Gran Vía 45, Madrid', '2023-05-20', 1, 2),
('Carlos', 'Sánchez', 'Calle Alcalá 200, Madrid', '2024-02-10', 1, 3),
('Lucía', 'Navarro', 'Calle Serrano 77, Madrid', '2023-08-05', 1, 1),
('Alberto', 'Rey', 'Plaza España 12, Madrid', '2023-10-18', 1, 2),

#Jugadores en Barcelona
('Laura', 'Fernández', 'Passeig de Gràcia 10, Barcelona', '2023-03-12', 2, 2),
('David', 'Martínez', 'Carrer de Sants 55, Barcelona', '2023-07-22', 2, 1),
('Sofía', 'Morales', 'Av. Diagonal 200, Barcelona', '2024-01-05', 2, 3),
('Andrés', 'López', 'Calle Aragón 99, Barcelona', '2023-12-10', 2, 1),
('Patricia', 'Ortega', 'Calle Balmes 34, Barcelona', '2023-09-03', 2, 2),

#Jugadores en Valencia
('Ana', 'López', 'Av. del Puerto 33, Valencia', '2023-09-05', 3, 3),
('Sergio', 'Ramírez', 'Calle Colon 99, Valencia', '2024-01-18', 3, 1),
('Javier', 'Díaz', 'Calle Blasco Ibáñez 45, Valencia', '2023-11-11', 3, 2),
('Marta', 'Gómez', 'Calle San Vicente 88, Valencia', '2023-06-28', 3, 1),
('Roberto', 'Núñez', 'Plaza Ayuntamiento 55, Valencia', '2023-04-22', 3, 3),

#Jugadores en Sevilla
('Lucía', 'Torres', 'Calle Feria 88, Sevilla', '2023-04-30', 4, 2),
('Manuel', 'Gómez', 'Av. de la Constitución 50, Sevilla', '2023-06-25', 4, 1),
('Pablo', 'Serrano', 'Calle Betis 22, Sevilla', '2023-07-15', 4, 3),
('Elena', 'Ruiz', 'Calle Asunción 33, Sevilla', '2024-02-02', 4, 2),
('Hugo', 'Castro', 'Av. Kansas City 99, Sevilla', '2023-05-08', 4, 1);

SELECT j.id_jugador, j.nombre, j.apellidos, p.nombre_provincia, ts.nombre_tipo_suscripcion as tipo_suscripcion, j.fecha_registro
FROM Jugadores j
JOIN Provincias p ON j.id_provincia = p.id_provincia
JOIN Tipos_suscripciones ts ON j.id_tipo_suscripcion = ts.id_tipo_suscripcion
ORDER BY j.fecha_registro DESC;

#Tabla de partidos
INSERT INTO Partidos (fecha, id_pista, id_deporte) VALUES
#Partidos en Madrid
('2023-02-10', 1, 1),
('2023-03-15', 2, 2),
('2023-05-20', 3, 1),
('2023-07-05', 4, 2),
('2023-08-12', 5, 1),

#Partidos en Barcelona
('2023-02-18', 6, 3),
('2023-04-22', 7, 4),
('2023-06-30', 6, 3),
('2023-09-15', 7, 4),
('2023-11-25', 6, 3),

#Partidos en Valencia
('2023-03-05', 8, 3),
('2023-05-15', 9, 4),
('2023-07-25', 8, 3),
('2023-10-10', 9, 4),
('2023-12-20', 8, 3),

#Partidos en Sevilla
('2023-01-20', 10, 1),
('2023-04-10', 11, 2),
('2023-07-12', 12, 1),
('2023-09-08', 13, 2),
('2023-11-18', 10, 1);

#Insertar partidos en el ultimo año
INSERT INTO Partidos (fecha, id_pista, id_deporte) VALUES
-- Partidos en Madrid
(DATE_SUB(CURDATE(), INTERVAL FLOOR(RAND() * 365) DAY), 1, 1),  -- Tenis Individual
(DATE_SUB(CURDATE(), INTERVAL FLOOR(RAND() * 365) DAY), 2, 2),  -- Tenis Dobles
(DATE_SUB(CURDATE(), INTERVAL FLOOR(RAND() * 365) DAY), 3, 1),  -- Tenis Individual

-- Partidos en Barcelona
(DATE_SUB(CURDATE(), INTERVAL FLOOR(RAND() * 365) DAY), 6, 3),  -- Pádel Individual
(DATE_SUB(CURDATE(), INTERVAL FLOOR(RAND() * 365) DAY), 7, 4),  -- Pádel Dobles

-- Partidos en Valencia
(DATE_SUB(CURDATE(), INTERVAL FLOOR(RAND() * 365) DAY), 8, 3),  -- Pádel Individual
(DATE_SUB(CURDATE(), INTERVAL FLOOR(RAND() * 365) DAY), 9, 4),  -- Pádel Dobles

-- Partidos en Sevilla
(DATE_SUB(CURDATE(), INTERVAL FLOOR(RAND() * 365) DAY), 10, 1), -- Tenis Individual
(DATE_SUB(CURDATE(), INTERVAL FLOOR(RAND() * 365) DAY), 11, 2); -- Tenis Dobles


SELECT pa.id_partido, pa.fecha, pi.id_pista, d.nombre_deporte, i.nombre_instalacion, p.nombre_provincia
FROM Partidos pa
JOIN Pistas pi ON pa.id_pista = pi.id_pista
JOIN Instalaciones i ON pi.id_instalacion = i.id_instalacion
JOIN Provincias p ON i.id_provincia = p.id_provincia
JOIN Deporte d ON pa.id_deporte = d.id_deporte
ORDER BY pa.fecha DESC;



#Añadir resultados en Tabla de resultados
INSERT INTO Resultados (id_jugador, id_partido, resultado) VALUES
#Partidos en Madrid
(1, 1, 1), (2, 1, 0),  -- Tenis Individual
(3, 2, 1), (4, 2, 1), (5, 2, 0), (6, 2, 0),  -- Tenis Dobles
(1, 3, 0), (2, 3, 1),  -- Tenis Individual
(3, 4, 1), (4, 4, 1), (5, 4, 0), (6, 4, 0),  -- Tenis Dobles
(1, 5, 1), (5, 5, 0),  -- Tenis Individual

#Partidos en Barcelona
(6, 6, 1), (7, 6, 0),  -- Pádel Individual
(8, 7, 1), (9, 7, 1), (10, 7, 0), (11, 7, 0),  -- Pádel Dobles
(6, 8, 1), (10, 8, 0), -- Pádel Individual
(7, 9, 1), (8, 9, 0),  -- Pádel Individual
(9, 10, 1), (10, 10, 1), (11, 10, 0), (12, 10, 0),  -- Pádel Dobles

#Partidos en Valencia
(11, 11, 1), (12, 11, 0), -- Pádel Individual
(13, 12, 1), (14, 12, 1), (15, 12, 0), (16, 12, 0),  -- Pádel Dobles
(11, 13, 1), (15, 13, 0), -- Pádel Individual
(12, 14, 1), (13, 14, 0),  -- Pádel Individual
(14, 15, 1), (15, 15, 1), (16, 15, 0), (17, 15, 0),  -- Pádel Dobles

#Partidos en Sevilla
(16, 16, 1), (17, 16, 0), -- Tenis Individual
(18, 17, 1), (19, 17, 1), (20, 17, 0), (1, 17, 0),  -- Tenis Dobles
(16, 18, 1), (20, 18, 0), -- Tenis Individual
(17, 19, 1), (18, 19, 0),  -- Tenis Individual
(19, 20, 1), (20, 20, 1), (1, 20, 0), (2, 20, 0);  -- Tenis Dobles

#Resultados de los partidos en el ultimo año
INSERT INTO Resultados (id_jugador, id_partido, resultado) VALUES
-- Partidos en Madrid
(1, 21, 1), (2, 21, 0),  -- Tenis Individual
(3, 22, 1), (4, 22, 1), (5, 22, 0), (6, 22, 0),  -- Tenis Dobles
(1, 23, 0), (2, 23, 1),  -- Tenis Individual

-- Partidos en Barcelona
(6, 24, 1), (7, 24, 0),  -- Pádel Individual
(8, 25, 1), (9, 25, 1), (10, 25, 0), (11, 25, 0),  -- Pádel Dobles

-- Partidos en Valencia
(11, 26, 1), (12, 26, 0),  -- Pádel Individual
(13, 27, 1), (14, 27, 1), (15, 27, 0), (16, 27, 0),  -- Pádel Dobles

-- Partidos en Sevilla
(16, 28, 1), (17, 28, 0),  -- Tenis Individual
(18, 29, 1), (19, 29, 1), (20, 29, 0), (1, 29, 0);  -- Tenis Dobles

#Insertar un registro más el último año
INSERT INTO Partidos (fecha, id_pista, id_deporte) 
VALUES (DATE_SUB(CURDATE(), INTERVAL FLOOR(RAND() * 365) DAY), 6, 3);

INSERT INTO Resultados (id_jugador, id_partido, resultado) VALUES
(1, 30, 1),  -- Juan Pérez gana
(7, 30, 0);  -- David Martínez pierde

SELECT r.id_partido, d.nombre_deporte, j.nombre, j.apellidos, r.resultado
FROM Resultados r
JOIN Jugadores j ON r.id_jugador = j.id_jugador
JOIN Partidos p ON r.id_partido = p.id_partido
JOIN Deporte d ON p.id_deporte = d.id_deporte
WHERE r.id_partido = 30;

#Otro registro para el usuario 1:
#Insertar un registro más el último año
INSERT INTO Partidos (fecha, id_pista, id_deporte) 
VALUES (DATE_SUB(CURDATE(), INTERVAL FLOOR(RAND() * 365) DAY), 6, 3);

INSERT INTO Resultados (id_jugador, id_partido, resultado) VALUES
(1, 31, 1),  -- Juan Pérez gana
(7, 31, 0);  -- David Martínez pierde

SELECT r.id_partido, d.nombre_deporte, j.nombre, j.apellidos, r.resultado
FROM Resultados r
JOIN Jugadores j ON r.id_jugador = j.id_jugador
JOIN Partidos p ON r.id_partido = p.id_partido
JOIN Deporte d ON p.id_deporte = d.id_deporte
WHERE r.id_partido = 31;





SELECT r.id_partido, d.nombre_deporte, j.nombre, j.apellidos, r.resultado
FROM Resultados r
JOIN Jugadores j ON r.id_jugador = j.id_jugador
JOIN Partidos p ON r.id_partido = p.id_partido
JOIN Deporte d ON p.id_deporte = d.id_deporte
ORDER BY r.id_partido, r.resultado DESC;

#Agregar el nivel de los jugadores
INSERT INTO Nivel_jugadores (id_jugador, id_deporte, nivel) VALUES
(1, 1, 5), (1, 3, 4),  -- Juan Pérez: Tenis (5), Pádel (4)
(2, 1, 6),  -- María González: Tenis (6)
(3, 2, 5), (3, 4, 5),  -- Carlos Sánchez: Tenis Dobles (5), Pádel Dobles (5)
(4, 1, 4),  -- Lucía Navarro: Tenis (4)
(5, 2, 6),  -- Alberto Rey: Tenis Dobles (6)
(6, 3, 5), (6, 4, 6),  -- Laura Fernández: Pádel Individual (5), Pádel Dobles (6)
(7, 3, 4),  -- David Martínez: Pádel Individual (4)
(8, 1, 7),  -- Sofía Morales: Tenis (7)
(9, 2, 5),  -- Andrés López: Tenis Dobles (5)
(10, 4, 6),  -- Patricia Ortega: Pádel Dobles (6)
(11, 3, 5),  -- Ana López: Pádel Individual (5)
(12, 3, 4), (12, 4, 5),  -- Sergio Ramírez: Pádel Individual (4), Pádel Dobles (5)
(13, 2, 6),  -- Javier Díaz: Tenis Dobles (6)
(14, 1, 5), (14, 3, 6),  -- Marta Gómez: Tenis (5), Pádel (6)
(15, 4, 5),  -- Roberto Núñez: Pádel Dobles (5)
(16, 1, 6),  -- Lucía Torres: Tenis (6)
(17, 2, 5), (17, 4, 5),  -- Manuel Gómez: Tenis Dobles (5), Pádel Dobles (5)
(18, 1, 7),  -- Pablo Serrano: Tenis (7)
(19, 3, 4),  -- Elena Ruiz: Pádel Individual (4)
(20, 2, 6),  -- Hugo Castro: Tenis Dobles (6)
(1, 4, 5), (2, 4, 5);  -- Juan y María también juegan Pádel Dobles (5)

SELECT nj.id_jugador, j.nombre, j.apellidos, d.nombre_deporte, nj.nivel
FROM Nivel_jugadores nj
JOIN Jugadores j ON nj.id_jugador = j.id_jugador
JOIN Deporte d ON nj.id_deporte = d.id_deporte
ORDER BY nj.nivel DESC;



