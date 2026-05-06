#Alejandro Magdiel Muñiz Corona
#Consultas SQL para el modelo de datos de tenis/padel

#Consulta 1: Calcular el nivel de los jugadores como la suma de los partidos ganados en el último año, 
#por cada tipo de deporte.  Esta consulta se hará en base a la fecha del día en que se ejecute. 
SELECT id_partido, fecha, id_pista, id_deporte FROM Partidos 
WHERE fecha >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
ORDER BY fecha DESC;

SELECT 
    j.id_jugador,
    j.nombre,
    j.apellidos,
    d.nombre_deporte,
    t.tipo_deporte,
    COUNT(r.id_partido) AS Nivel_calculado
FROM Jugadores j
JOIN Resultados r ON j.id_jugador = r.id_jugador
JOIN Partidos p ON r.id_partido = p.id_partido
JOIN Deporte d ON p.id_deporte = d.id_deporte
JOIN Tipo_deporte t ON d.id_tipo_deporte = t.id_tipo_deporte
WHERE 
    r.resultado = 1
    AND p.fecha >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
GROUP BY j.id_jugador, d.id_deporte
ORDER BY j.id_jugador, d.nombre_deporte;

#Consulta 2: Listado de jugadores que juegan tenis registrados en el año 2023
SELECT 
    j.id_jugador,
    j.nombre,
    j.apellidos,
    j.fecha_registro,
    d.nombre_deporte
FROM Jugadores j
JOIN Nivel_jugadores nj ON j.id_jugador = nj.id_jugador
JOIN Deporte d ON nj.id_deporte = d.id_deporte
WHERE 
    d.nombre_deporte = 'Tenis'
    AND YEAR(j.fecha_registro) = 2023
ORDER BY j.id_jugador ASC;

#Consulta 3: Mes del año en que más partidos se juegan
WITH PartidosPorMes AS (
    SELECT 
        MONTH(p.fecha) AS mes, 
        COUNT(p.id_partido) AS total_partidos
    FROM Partidos p
    GROUP BY mes
)
SELECT mes, total_partidos
FROM PartidosPorMes
WHERE total_partidos = (SELECT MAX(total_partidos) FROM PartidosPorMes);

#Consulta 4: Listado de jugadores que incluya: Nombre, Nivel, Porcentaje de partidos ganados respecto a jugados
SELECT 
    j.id_jugador,
    j.nombre,
    j.apellidos,
    nj.nivel,
    CASE 
        WHEN COUNT(r.id_partido) = 0 THEN 0
        ELSE ROUND(100 * SUM(r.resultado) / COUNT(r.id_partido), 2)
    END AS porcentaje_ganados
FROM Jugadores j
LEFT JOIN Nivel_jugadores nj ON j.id_jugador = nj.id_jugador
LEFT JOIN Resultados r ON j.id_jugador = r.id_jugador
GROUP BY j.id_jugador, nj.nivel
ORDER BY porcentaje_ganados DESC;

#Consulta 5: Jugador o jugadores con el nivel de juego máximo.
SELECT 
    j.id_jugador,
    j.nombre,
    j.apellidos,
    nj.nivel
FROM Jugadores j
JOIN Nivel_jugadores nj ON j.id_jugador = nj.id_jugador
WHERE nj.nivel = (SELECT MAX(nivel) FROM Nivel_jugadores);
 
#Consulta 6: Listado de jugadores que practican más de un deporte.
SELECT 
    j.id_jugador,
    j.nombre,
    j.apellidos,
    COUNT(nj.id_deporte) AS total_deportes
FROM Jugadores j
JOIN Nivel_jugadores nj ON j.id_jugador = nj.id_jugador
GROUP BY j.id_jugador, j.nombre, j.apellidos
HAVING COUNT(nj.id_deporte) > 1
ORDER BY total_deportes DESC;
 
#Consulta 7: Número de partidos jugados por deporte y provincia.
 SELECT 
    d.nombre_deporte,
    p.nombre_provincia,
    COUNT(pa.id_partido) AS total_partidos
FROM Partidos pa
JOIN Pistas pi ON pa.id_pista = pi.id_pista
JOIN Instalaciones i ON pi.id_instalacion = i.id_instalacion
JOIN Provincias p ON i.id_provincia = p.id_provincia
JOIN Deporte d ON pa.id_deporte = d.id_deporte
GROUP BY d.nombre_deporte, p.nombre_provincia
ORDER BY d.nombre_deporte, total_partidos DESC;
