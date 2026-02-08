--PARTE1
--1. Crear una consulta para obtener todos los actores que participaron en ambas teleseries, el sueldo que 
--obtuvieron en cada una y la suma de ambos sueldos, todo esto ordenado por el nombre del actor.
SELECT
    s.nombre,
    s.sueldo AS sueldo_soltera_otra_vez,
    p.sueldo AS sueldo_papi_ricky,
    (s.sueldo + p.sueldo) AS sueldo_total
FROM reparto_soltera_otra_vez s
INNER JOIN reparto_papi_ricky p
    ON s.nombre = p.nombre
ORDER BY s.nombre;

--2. Crear una consulta para obtener todos los actores que participaron exclusivamente en
--soltera otra vez, con un sueldo mayor a 90.
SELECT
    s.nombre,
    s.sueldo
FROM reparto_soltera_otra_vez s
LEFT JOIN reparto_papi_ricky p
    ON s.nombre = p.nombre
WHERE p.nombre IS NULL
  AND s.sueldo > 90
ORDER BY s.nombre;

--3. Crear una consulta para obtener solo los actores con sueldo inferior a 85 que actuaron en
--cualquiera de las dos teleseries, pero no en las dos.
SELECT
    COALESCE(s.nombre, p.nombre) AS nombre,
    COALESCE(s.sueldo, p.sueldo) AS sueldo
FROM reparto_soltera_otra_vez s
FULL OUTER JOIN reparto_papi_ricky p
    ON s.nombre = p.nombre
WHERE (s.nombre IS NULL OR p.nombre IS NULL)
  AND COALESCE(s.sueldo, p.sueldo) < 85
ORDER BY nombre;

--PARTE2
--2. Crear los scripts de creación de tablas, campos y llaves necesarias. Para poblar las tablas,
--incluya inserts de los mismos datos del ejercicio anterior adaptados a este nuevo sistema mejorado.
-- Actores
CREATE TABLE actores (
    id_actor SERIAL PRIMARY KEY,
    nombre VARCHAR(255) NOT NULL
);

-- Teleseries
CREATE TABLE teleseries (
    id_teleserie SERIAL PRIMARY KEY,
    nombre VARCHAR(255) NOT NULL
);

-- Roles
CREATE TABLE roles (
    id_rol SERIAL PRIMARY KEY,
    nombre_rol VARCHAR(100) NOT NULL
);

-- Personajes
CREATE TABLE personajes (
    id_personaje SERIAL PRIMARY KEY,
    nombre_personaje VARCHAR(255) NOT NULL
);

-- Reparto Actores
CREATE TABLE reparto_actores (
    id_reparto SERIAL PRIMARY KEY,
    sueldo INTEGER NOT NULL,
    capitulos INTEGER,
    id_actor INTEGER NOT NULL,
    id_teleserie INTEGER NOT NULL,
    id_rol INTEGER NOT NULL,
    id_personaje INTEGER NOT NULL,
    FOREIGN KEY (id_actor) REFERENCES actores(id_actor),
    FOREIGN KEY (id_teleserie) REFERENCES teleseries(id_teleserie),
    FOREIGN KEY (id_rol) REFERENCES roles(id_rol),
    FOREIGN KEY (id_personaje) REFERENCES personajes(id_personaje)
);

INSERT INTO actores (nombre) VALUES
('Álvaro Rudolphy'),
('Sigrid Alegría'),
('Jorge Zabaleta'),
('Carolina Arba'),
('Francisco Pérez-Bannen');

INSERT INTO teleseries (nombre) VALUES
('Soltera Otra Vez'),
('Papi Ricky');

INSERT INTO roles (nombre_rol) VALUES
('Protagonista'),
('Secundario');

INSERT INTO personajes (nombre_personaje) VALUES
('Cristina'),
('Ricky'),
('Javier'),
('Carolina'),
('Martín');

INSERT INTO reparto_actores (sueldo, capitulos, id_actor, id_teleserie, id_rol, id_personaje) VALUES
(120, 60, 1, 1, 1, 3), 
(110, 60, 2, 1, 1, 1),
(80,  40, 4, 1, 2, 4); 

INSERT INTO reparto_actores (sueldo, capitulos, id_actor, id_teleserie, id_rol, id_personaje) VALUES
(130, 70, 3, 2, 1, 2),
(90,  45, 1, 2, 2, 5), 
(70,  30, 5, 2, 2, 5); 


--3. Crear una consulta que muestre todas las teleseries y todos los actores de reparto
--asociados. No incluya los actores de rol secundario.
SELECT
    t.nombre AS teleserie,
    a.nombre AS actor,
    r.nombre_rol
FROM teleseries t
INNER JOIN reparto_actores ra
    ON t.id_teleserie = ra.id_teleserie
INNER JOIN actores a
    ON ra.id_actor = a.id_actor
INNER JOIN roles r
    ON ra.id_rol = r.id_rol
WHERE r.nombre_rol <> 'Secundario'
ORDER BY t.nombre, a.nombre;
