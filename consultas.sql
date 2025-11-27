-- Busca los alumnos inactivos y devuelve su nombre, primer apellido y el email, cambiando el valor booleano por "Inactivo"
SELECT 
nombre,
primer_apellido,
email,
"Inactivo" AS activo

FROM alumnos
WHERE activo =FALSE;

-- Busca todos los datos de los alumnos y creamos un CASE para cambiar el valor booleano por "activo" si es TRUE y "Inactivo" si es FALSE
SELECT id_alumnos,
nombre,
primer_apellido,
segundo_apellido,
fecha_nacimiento,
email,

CASE 
	WHEN activo=TRUE THEN "Activo"
    ELSE "Inactivo"
END AS activo

FROM alumnos;

-- Devuelve los datos de todos los alumnos activos y cambiamos el valor booleano por la palabra "Activo"
SELECT "Activo" AS activo  ,
nombre,
primer_apellido,
segundo_apellido,
email,
fecha_nacimiento

FROM alumnos
WHERE activo = TRUE;

-- Consulta los 3 primeros profesores de la tabla 
SELECT nombre_profesor
id_profesores,
telefono,
tipo_contrato

FROM profesores
WHERE id_profesores <=3;

-- Consulta donde renombramos las columnas de la tabla matrículas y creamos una columna para celebrar las calificaciones >=9
SELECT id_matriculas AS alumno,
id_asignaturas AS asignatura,
nota_final AS calificacion,
 
CASE 
	WHEN nota_final >=9 THEN "Excelente"
    ELSE ""
END AS felicitaciones

FROM matriculas;

-- Mostramos solo los alumnos con una nota superior a 9 con el texto "excelente"
SELECT id_matriculas AS alumno,
id_asignaturas AS asignatura,
nota_final AS calificacion,
"Excelente" AS nota_final 

FROM matriculas
WHERE nota_final >9;

-- Consulta que devuelve los alumnos que nacieron despues de 2005 o están activos
-- En mi caso devuelve todos porque o cumplen la fecha de naciemiento o están activos
SELECT
nombre,
primer_apellido,
segundo_apellido,
fecha_nacimiento

FROM alumnos
WHERE activo = TRUE OR fecha_nacimiento>2005-01-01;

-- Calculo de notas incrementadas y dobles

SELECT 
id_alumnos,
id_asignaturas,
nota_final,
nota_final*2 AS nota_doble,
nota_final+1.5 AS nota_incrementada

FROM matriculas;

-- Filtramos nombres por terminados en "a"
SELECT nombre,
primer_apellido,
segundo_apellido,
email

FROM alumnos
WHERE nombre LIKE "%a";

-- Filtramos nombres que comienzan por "l"

SELECT nombre,
primer_apellido,
segundo_apellido,
email

FROM alumnos
WHERE nombre LIKE "l%";

-- Filtramos por finalización del primer apellido por "z"
SELECT nombre,
primer_apellido,
segundo_apellido,
email

FROM alumnos
WHERE primer_apellido LIKE "%z";

-- Filtramos por email con la subcadena "ejemplo.com"
SELECT nombre,
primer_apellido,
segundo_apellido,
email

FROM alumnos
WHERE email LIKE "%ejemplo.com%";

-- Mostramos alumnos y asignaturas con notas entre 5 y 8 
SELECT 
id_alumnos,
id_asignaturas,
nota_final

FROM matriculas
WHERE nota_final BETWEEN 5 AND 8;

-- Buscamos las asignaturas con las id 1,2 y 4 y ordenamos de manera ascendente
SELECT id_alumnos, 
id_asignaturas,
nota_final 

FROM matriculas 
WHERE id_asignaturas IN (1,2,4) 
ORDER BY id_asignaturas ASC;

-- Buscamos nombres y ordenamos alfabeticamente 
SELECT 
nombre,
primer_apellido,
segundo_apellido

FROM alumnos
ORDER BY nombre ASC;

-- Ordenamos los apellidos alfabeticamente y si dos alumnos tienen el mismo se ordena alfabeticamente usando el segundo
SELECT 
nombre,
primer_apellido,
segundo_apellido

FROM alumnos
ORDER BY primer_apellido, segundo_apellido ASC;

-- Ordenamos por fecha de nacimiento los alumnos, pero no muestra la tabla de la fecha de naciemiento 
SELECT 
nombre,
primer_apellido,
segundo_apellido

FROM alumnos
ORDER BY fecha_nacimiento ASC;

-- Ordenamos de forma descendente los nombres de las asignaturas 
SELECT nombre_asignatura

FROM asignaturas
ORDER BY nombre_asignatura DESC;

-- Ordenamos las notas de mayor a menor 
SELECT
nota_final

FROM matriculas
ORDER BY nota_final ASC;

-- Unimos por FOREIGN KEY y PRIMARY KEY usando JOIN 3 tablas para consultar nombres de alumnos y asignaturas donde están matriculados más su nota final
SELECT 
alumnos.nombre AS nombre,
asignaturas.nombre_asignatura AS asignatura,
nota_final

FROM matriculas
INNER JOIN alumnos
	ON matriculas.id_alumnos = alumnos.id_alumnos
INNER JOIN asignaturas
	ON matriculas.id_asignaturas= asignaturas.id_asignaturas;


-- Filtramos todos los alumnos con sus asignturas y nota y aparecen, aunque no estén matriculados
SELECT 
    alumnos.nombre AS nombre_alumno,
    matriculas.id_asignaturas AS id_asignatura,
    matriculas.nota_final AS nota_final
FROM alumnos
LEFT JOIN matriculas
    ON alumnos.id_alumnos = matriculas.id_alumnos;

-- Muestra todos los profesores con sus asignaturas si las tienen 
SELECT 
	nombre_profesor,
    asignaturas.id_profesor_asignatura AS profesor,
    asignaturas.nombre_asignatura AS asignatura
    
FROM profesores
LEFT JOIN asignaturas
    ON profesores.id_profesores = asignaturas.id_profesor_asignatura;
