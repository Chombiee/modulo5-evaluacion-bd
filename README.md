# Base de Datos – Gestión de Teleseries

Este proyecto implementa una base de datos relacional para administrar teleseries y los actores que participan en ellas.

El modelo está normalizado y resuelve la relación muchos a muchos entre actores y teleseries mediante la tabla intermedia reparto_actores, donde se almacenan atributos propios de la participación del actor, como sueldo, cantidad de capítulos, rol y personaje interpretado.

## Estructura de la base de datos

- actores: almacena la información de los actores.
- teleseries: contiene el listado de teleseries.
- roles: define el tipo de rol del actor (protagonista o secundario).
- personajes: registra los personajes interpretados.
- reparto_actores: relaciona actores con teleseries y guarda datos asociados a su participación.

## Contenido del script SQL

- Creación de tablas con llaves primarias y foráneas.
- Inserción de datos de prueba coherentes con el modelo.
- Consultas SQL para obtención de información.

## Uso

Ejecutar el archivo SQL en un motor compatible con PostgreSQL respetando el orden de ejecución.

