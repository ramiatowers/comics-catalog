-- ==== EJERCICIO 1 ====

-- Creación de la base de datos
DROP SCHEMA IF EXISTS bd_comics;
CREATE SCHEMA bd_comics;
USE bd_comics;

-- Crear tabla con categorías
CREATE TABLE personajes (
	id int auto_increment primary key,
	nombre varchar(50) not NULL,
	especie varchar(100) not NULL,
	frase_favorita varchar(1000) not NULL
);

-- Insertar 5 personajes
INSERT INTO personajes (nombre, especie, frase_favorita) values
('Spider-man', 'Humano mutado', 'Un gran poder conlleva una gran responsabilidad'),
('Superman', 'Kriptoniano', '¡Arriba, arriba y lejos!'),
('Groot', 'Flora Colossus', '¡Yo soy Groot!'),
('La Cosa', 'Humano mutado', '¡Es la hora de las tortas!'),
('Michelangelo', 'Tortuga mutante', '¡Cowabunga!');

-- Ver los personajes que sean "Humanos mutsdos"
-- SELECT * FROM personajes WHERE especie = 'Humano mutado';

-- Cambiar la frase de los "Humanos mutados"
-- UPDATE personajes SET frase_favorita = 'Lo haremos por la humanidad' WHERE especie = 'Humano mutado';

-- Eliminar personaje Groot de la tabla
-- DELETE FROM personajes WHERE nombre = 'Groot';

-- ==== EJERCICIO 2 (creado visualmente) ====

-- Crear tabla países

CREATE TABLE paises (
  `id` int NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `nombre` varchar(100) NOT NULL,
  `capital` varchar(100) NOT NULL,
  `indice_riqueza` int NOT NULL
);

INSERT INTO paises (nombre, capital, indice_riqueza) VALUES 
('Estados Unidos', 'Washington D. C.', 85373),
('Canadá', 'Ottawa', 54866),
('Reino Unido', 'Londres', 51075),
('España', 'Madrid', 34045),
('Japón', 'Tokio', 33138);

-- Crear tabla autores

CREATE TABLE autores (
  `id` int NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `fecha_de_nacimiento` date NOT NULL,
  `alta_de_registro` datetime NOT NULL,
  `modificacion_de_registro` datetime NOT NULL
 );

INSERT INTO autores (nombre, apellido, fecha_de_nacimiento, alta_de_registro, modificacion_de_registro) VALUES
('Lucía', 'Navarro', '1985-02-11', '2025-09-30 09:12:34', '2025-09-30 12:03:10'),
('Kenji', 'Sato', '1980-07-22', '2025-09-30 10:45:00', '2025-10-01 08:15:40'),
('Miles', 'Carter', '1978-03-09', '2025-09-29 18:05:12', '2025-09-30 20:07:20'),
('Aisha', 'Rahman', '1990-11-30', '2025-09-28 11:30:45', '2025-09-28 14:59:59'),
('Sofía', 'Méndez', '1988-05-14', '2025-09-27 16:22:09', '2025-09-27 18:00:00');

-- Realizar consultas
-- SELECT * FROM personajes; 
-- SELECT * FROM paises;
-- SELECT * FROM autores;

SELECT nombre, apellido FROM autores WHERE fecha_de_nacimiento >= '1985-01-01' AND fecha_de_nacimiento <  '1990-01-01';
DELETE * FROM autores WHERE id = 2;
	
	
	
	
	
	
	
	
	
	