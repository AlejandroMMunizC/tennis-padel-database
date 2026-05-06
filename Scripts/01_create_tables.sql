#Alejandro Magdiel Muñiz Corona
#Creación de las tablas del sistema de gestión de partidos de tenis y padel

#Tabla de Provincias
CREATE TABLE Provincias (
    id_provincia INT AUTO_INCREMENT PRIMARY KEY,
    nombre_provincia VARCHAR(100) NOT NULL
);

#Tabla de Instalaciones
CREATE TABLE Instalaciones (
    id_instalacion INT AUTO_INCREMENT PRIMARY KEY,
    nombre_instalacion VARCHAR(100) NOT NULL,
    id_provincia INT NOT NULL,
    FOREIGN KEY (id_provincia) REFERENCES Provincias(id_provincia)
);

#Tabla de Tipos de pistas
CREATE TABLE Tipos_pistas (
    id_tipo_pista INT AUTO_INCREMENT PRIMARY KEY,
    tipo_pista VARCHAR(50) NOT NULL,
    tipo_suelo VARCHAR(50) NOT NULL
);

#Tabla de tipo de deporte
CREATE TABLE Tipo_deporte (
    id_tipo_deporte INT AUTO_INCREMENT PRIMARY KEY,
    tipo_deporte VARCHAR(50) NOT NULL
);

#Tabla de deporte
CREATE TABLE Deporte (
    id_deporte INT AUTO_INCREMENT PRIMARY KEY,
    nombre_deporte VARCHAR(50) NOT NULL,
    id_tipo_deporte INT NOT NULL,
    FOREIGN KEY (id_tipo_deporte) REFERENCES Tipo_deporte(id_tipo_deporte)
);

#Tabla de pistas
CREATE TABLE Pistas (
    id_pista INT AUTO_INCREMENT PRIMARY KEY,
    precio DECIMAL(10,2) NOT NULL,
    id_tipo_pista INT NOT NULL,
    id_instalacion INT NOT NULL,
    id_deporte INT NOT NULL,
    FOREIGN KEY (id_tipo_pista) REFERENCES Tipos_pistas(id_tipo_pista),
    FOREIGN KEY (id_instalacion) REFERENCES Instalaciones(id_instalacion),
    FOREIGN KEY (id_deporte) REFERENCES Deporte(id_deporte)
);

#Tabla de tipo de suscripción
CREATE TABLE Tipos_suscripciones (
    id_tipo_suscripcion INT AUTO_INCREMENT PRIMARY KEY,
    nombre_tipo_suscripcion VARCHAR(50) NOT NULL,
    costo DECIMAL(10,2) NOT NULL
);

#Tabla de jugadores
CREATE TABLE Jugadores (
    id_jugador INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    direccion VARCHAR(255) NOT NULL,
    fecha_registro DATE NOT NULL,
    id_provincia INT NOT NULL,
    id_tipo_suscripcion INT NOT NULL,
    FOREIGN KEY (id_provincia) REFERENCES Provincias(id_provincia),
    FOREIGN KEY (id_tipo_suscripcion) REFERENCES Tipos_suscripciones(id_tipo_suscripcion)
);

#Tabla de partidos
CREATE TABLE Partidos (
    id_partido INT AUTO_INCREMENT PRIMARY KEY,
    fecha DATE NOT NULL,
    id_pista INT NOT NULL,
    id_deporte INT NOT NULL,
    FOREIGN KEY (id_pista) REFERENCES Pistas(id_pista),
    FOREIGN KEY (id_deporte) REFERENCES Deporte(id_deporte)
);

#Tabla de resultados
CREATE TABLE Resultados (
    id_jugador INT NOT NULL,
    id_partido INT NOT NULL,
    resultado TINYINT NOT NULL CHECK (resultado IN (0, 1)),
    PRIMARY KEY (id_jugador, id_partido),
    FOREIGN KEY (id_jugador) REFERENCES Jugadores(id_jugador),
    FOREIGN KEY (id_partido) REFERENCES Partidos(id_partido)
);

#Tabla de nivel de cada jugador
CREATE TABLE Nivel_jugadores (
    id_jugador INT NOT NULL,
    id_deporte INT NOT NULL,
	nivel DECIMAL(2,1) NOT NULL CHECK (nivel BETWEEN 1.0 AND 7.0),
    PRIMARY KEY (id_jugador, id_deporte),
    FOREIGN KEY (id_jugador) REFERENCES Jugadores(id_jugador),
    FOREIGN KEY (id_deporte) REFERENCES Deporte(id_deporte)
);

#Inicialmente había hecho que los niveles se calcularan entre 1.0 y 7.0, pero no era coherente con la primer consulta que se pide
ALTER TABLE Nivel_jugadores
MODIFY COLUMN nivel INT NOT NULL;