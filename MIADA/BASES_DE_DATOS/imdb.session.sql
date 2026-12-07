-- 11. Obtener el título original y la duración de las películas de 2015 que duran más de 200 minutos, de mayor a menor duración.
SELECT m.original_title, m.runtime_minutes
FROM Movie m
WHERE m.release_year = 2015 AND m.runtime_minutes > 200
ORDER BY m.runtime_minutes DESC;

-- 12. Obtener el nombre y los años de nacimiento y defunción de las personas cuyo nombre empieza por 'Pedro A' y que nacieron antes de 1960.
SELECT p.full_name, p.birth_year, p.death_year
FROM People p
WHERE p.full_name LIKE "Pedro A%" AND p.birth_year < 1960;

-- 13. Obtener la duración mínima, la máxima y la media de las películas de 2010.
SELECT MIN(m.runtime_minutes) AS "min_duration", 
       MAX(m.runtime_minutes) AS "max_duration", 
       AVG(m.runtime_minutes) AS "avg_duration"
FROM Movie m
WHERE m.release_year = 2010;

-- 14. Obtener el número de producciones de cada tipo (`content_type`) estrenadas en 2020.
SELECT m.content_type, COUNT(*) AS num_producciones
FROM Movie m
WHERE m.release_year = 2020
GROUP BY m.content_type;

-- 15. Obtener el título original, el título en español y el número de votos de las películas de 2023 con más de 200 000 votos, de más a menos votadas.
SELECT m.original_title, l.local_title, r.votes_count
FROM Movie m
JOIN "local" l ON l.movie_id = m.id 
JOIN Rating r ON m.id = r.movie_id
WHERE m.release_year = 2023 
  AND r.votes_count > 200000
  AND l.lang_code = 'es'
ORDER BY r.votes_count DESC;

-- 16. Obtener el nombre y la posición en el reparto (`importance_rank`) de las personas del reparto de la película 'Barbie' de 2023, por orden de posición.
SELECT p.full_name, c.importance_rank
FROM People p
JOIN "Cast" c ON p.id = c.person_id
JOIN Movie m ON c.movie_id = m.id
WHERE m.original_title = 'Barbie' AND m.release_year = 2023
ORDER BY c.importance_rank;

-- 17. Obtener el número de películas de 2023 de cada género, de mayor a menor.
SELECT g.genre_name, COUNT(*) AS num_peliculas
FROM Genre g
JOIN Movie_Genre mg ON g.id = mg.genre_id
JOIN Movie m ON mg.movie_id = m.id
WHERE m.release_year = 2023
GROUP BY g.id, g.genre_name
ORDER BY num_peliculas DESC;

-- 18. Obtener los géneros con al menos 50 películas de más de 50 000 votos y una nota media de esas películas superior a 7, con el número de películas y la nota media, de mayor a menor nota.
SELECT g.genre_name,
  COUNT(*) AS num_peliculas,
  AVG(r.score) AS nota_media
FROM Genre g
JOIN Movie_Genre mg ON g.id = mg.genre_id
JOIN Movie m ON mg.movie_id = m.id
JOIN Rating r ON m.id = r.movie_id
WHERE r.votes_count > 50000
GROUP BY g.id, g.genre_name
HAVING COUNT(*) >= 50
   AND AVG(r.score) > 7
ORDER BY nota_media DESC;

-- 19. Obtener el título original y el título en catalán (si lo tiene) de TODAS las películas de 2023 con más de 300 000 votos, ordenadas por título.
SELECT m.original_title, l.local_title AS titulo_catalan
FROM Movie m
LEFT JOIN "local" l
  ON l.movie_id = m.id AND l.lang_code = 'ca'
JOIN Rating r ON m.id = r.movie_id
WHERE m.release_year = 2023
  AND r.votes_count > 300000
ORDER BY m.original_title;

-- 20. Obtener los géneros con menos de 20 películas estrenadas en 2025, incluidos los que no tienen ninguna, con su número de películas de 2025.
SELECT g.genre_name,
  COUNT(m.id) AS num_peliculas
FROM Genre g
LEFT JOIN Movie_Genre mg ON g.id = mg.genre_id
LEFT JOIN Movie m ON mg.movie_id = m.id AND m.release_year = 2025
GROUP BY g.id, g.genre_name
HAVING COUNT(m.id) < 20
