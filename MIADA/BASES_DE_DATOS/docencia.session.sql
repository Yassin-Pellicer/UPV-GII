-- DOCENCIA

-- 1. Obtener el nombre y la edad de los profesores del departamento 'DMAT', de mayor a menor edad.
SELECT p.nombre, p.edad
FROM Profesor p
WHERE cod_dep = "DMAT"
ORDER BY p.edad DESC;

-- 2. Obtener el nombre y el semestre de las asignaturas del segundo cuatrimestre (su semestre termina en 'B'), ordenadas por semestre y nombre.

SELECT a.nombre, a.semestre
FROM Asignatura a
WHERE a.semestre LIKE "%B"
ORDER BY a.semestre, a.nombre;

-- 3. Obtener el nombre y la edad de los profesores que no tienen teléfono y tienen entre 35 y 40 años.
SELECT p.nombre, p.edad
FROM Profesor p
WHERE p.telefono IS NULL AND p.edad BETWEEN 35 AND 40;

-- 4. Obtener para cada semestre, el semestre y el número de asignaturas de ese semestre, ordenado por semestre.
SELECT a.semestre, COUNT(*) AS num_asignaturas
FROM Asignatura a
GROUP BY a.semestre
ORDER BY a.semestre;

-- 5. Obtener, para los departamentos con asignaturas, la suma de los créditos de teoría y la de los créditos de prácticas de sus asignaturas.
SELECT d.nombre,
  SUM(a.teoria) AS total_creditos_teoria,
  SUM(a.practicas) AS total_creditos_practica
FROM Departamento d
JOIN Asignatura a ON d.cod_dep = a.cod_dep
GROUP BY d.cod_dep, d.nombre;

-- 6. Obtener el nombre de las asignaturas de primer curso (su semestre empieza por '1') junto con el nombre de su departamento al que pertenecen.
SELECT a.nombre, d.nombre AS nombre_departamento
FROM Asignatura a
JOIN Departamento d ON a.cod_dep = d.cod_dep
WHERE a.semestre LIKE "1%";

-- 7. Obtener el nombre de cada profesor que imparte docencia y el total de grupos (de teoría y de prácticas) que imparte, de mayor a menor.
SELECT p.nombre, SUM(d.gteo + d.gpra) AS total_grupos
FROM Profesor p
JOIN Docencia d ON p.dni = d.dni
GROUP BY p.dni, p.nombre
ORDER BY total_grupos DESC;

-- 8. Obtener el nombre de las asignaturas en las que el total de grupos de prácticas es mayor que el de teoría, con los dos totales.
SELECT a.nombre, SUM(d.gpra) AS total_grupos_practicas, SUM(d.gteo) AS total_grupos_teoria
FROM Asignatura a
JOIN Docencia d ON a.cod_asg = d.cod_asg 
GROUP BY a.cod_asg, a.nombre
HAVING SUM(d.gpra) > SUM(d.gteo);

-- 9. Obtener el nombre de todos los departamentos y el nombre de su director, incluidos los departamentos que no tienen director.
SELECT d.nombre AS nombre_departamento, p.nombre AS nombre_director
FROM Departamento d
LEFT JOIN Profesor p On d.director = p.dni;

-- 10. Obtener el nombre de los profesores que imparten menos de 2 asignaturas, incluidos los que no imparten ninguna, junto con el número de asignaturas que imparten.
SELECT p.nombre, COUNT(a.cod_asg) AS num_asignaturas
FROM Profesor p
LEFT JOIN Docencia a ON p.dni = a.dni
GROUP BY p.dni, p.nombre
HAVING COUNT(a.cod_asg) < 2;
