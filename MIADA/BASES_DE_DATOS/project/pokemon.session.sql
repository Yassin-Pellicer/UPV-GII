-- QUERIES - BBDD - Yassin Pellicer Lamla

-- 1. Pokémon más popular entre entrenadores.
-- Enunciado: Mostrar los Pokémon que aparecen en más equipos, ordenados
-- de mayor a menor número de apariciones.

-- Explicación: Se agrupan los registros por nombre de Pokémon, se cuentan
-- sus apariciones y se ordenan los resultados de forma descendente.

SELECT p.name, COUNT(p.name) AS cantidad
FROM pokemon p
GROUP BY p.name
ORDER BY cantidad DESC;

-- 2. Aspirantes que han completado los gimnasios de Hoenn.

-- Explicación: Se enlazan los combates con el aspirante ganador,
-- el líder rival, su gimnasio y la región. Se agrupa por aspirante
-- y se exige haber ganado en ocho gimnasios diferentes.
-- Nota: combatant2_id identifica siempre o bien a un lider o a un fan.

SELECT c_ant.*
FROM combatant c_ant
JOIN combat c_at ON c_ant.id = c_at.victory_id
JOIN combatant rival ON rival.id = c_at.combatant2_id
JOIN gym g ON rival.gym_id = g.id
JOIN region r ON g.region_id = r.id
WHERE c_ant.role = 'challenger'
  AND rival.role = 'leader'
  AND r.name = 'Hoenn'
GROUP BY c_ant.id
HAVING COUNT(DISTINCT g.id) = 8;

-- 3. Líderes de gimnasio de Kanto y su tipo.

-- Explicación: Se relacionan líderes, gimnasios y regiones; se filtra
-- por el rol de líder y la región de Kanto, y se ordena por badge_order.

SELECT c.name AS lider,
       g.name AS gimnasio,
       g.type AS tipo
FROM combatant c
JOIN gym g ON c.gym_id = g.id
JOIN region r ON g.region_id = r.id
WHERE c.role = 'leader'
  AND r.name = 'Kanto'
ORDER BY g.badge_order;

-- 4. Gimnasios con mayor número de victorias en combates.

-- Explicación: Se relaciona cada gimnasio con sus combatientes y con
-- los combates que han ganado. Se cuentan las victorias por gimnasio
-- y se ordenan de mayor a menor.

SELECT g.name AS gimnasio, COUNT(*) AS victorias
FROM gym g
JOIN combatant c_ant ON c_ant.gym_id = g.id
JOIN combat c ON c.victory_id = c_ant.id
WHERE c_ant.role = 'leader' OR c_ant.role = 'fan'
GROUP BY g.id
ORDER BY victorias DESC;
