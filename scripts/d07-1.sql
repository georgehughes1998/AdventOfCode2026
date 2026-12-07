\set day 7
\set part 1
\ir lib/timer-start.sql

SELECT * FROM known_locations;
SELECT * FROM relative_locations;
SELECT * FROM between_locations;

WITH RECURSIVE 
	search_locations AS (
			SELECT * FROM known_locations
		UNION
			SELECT
				(CASE
					WHEN rl1.id_from IS NOT NULL THEN (rl1.id, sl.x + rl1.dx, sl.y + rl1.dy)::known_locations
					WHEN rl2.id IS NOT NULL THEN (rl2.id_from, sl.x - rl2.dx, sl.y - rl2.dy)::known_locations
					
					WHEN bl1.id IS NOT NULL THEN (bl1.id, 0, 0)::known_locations
					WHEN bl2.id IS NOT NULL THEN (bl2.id, 1, 1)::known_locations
					WHEN bl3.id IS NOT NULL THEN (bl3.id, 2, 2)::known_locations
					
					ELSE null
				END).*
			FROM search_locations sl
				LEFT JOIN relative_locations rl1 ON rl1.id_from = sl.id
				LEFT JOIN relative_locations rl2 ON rl2.id = sl.id
				LEFT JOIN between_locations bl1 ON bl1.id = sl.id
				LEFT JOIN between_locations bl2 ON bl2.id1 = sl.id
				LEFT JOIN between_locations bl3 ON bl3.id2 = sl.id
								
				WHERE coalesce(rl1.id, rl2.id, bl1.id, bl2.id, bl3.id) IS NOT NULL


	)
SELECT * FROM search_locations;
-- 
-- \x on
-- SELECT
-- 	(CASE
-- 		WHEN rl1.id_from IS NOT NULL THEN (rl1.id, sl.x + rl1.dx, sl.y + rl1.dy)::known_locations
-- 		WHEN rl2.id IS NOT NULL THEN (rl2.id_from, sl.x - rl2.dx, sl.y - rl2.dy)::known_locations
-- 		
-- 		WHEN bl1.id IS NOT NULL THEN (bl1.id, 0, 0)::known_locations
-- 		WHEN bl2.id IS NOT NULL THEN (bl2.id, 1, 1)::known_locations
-- 		WHEN bl3.id IS NOT NULL THEN (bl3.id, 2, 2)::known_locations
-- 		
-- 		ELSE null
-- 	END).*
-- FROM known_locations sl
-- 	LEFT JOIN relative_locations rl1 ON rl1.id_from = sl.id
-- 	LEFT JOIN relative_locations rl2 ON rl2.id = sl.id
-- 	LEFT JOIN between_locations bl1 ON bl1.id = sl.id
-- 	LEFT JOIN between_locations bl2 ON bl2.id1 = sl.id
-- 	LEFT JOIN between_locations bl3 ON bl3.id2 = sl.id
-- 	WHERE coalesce(rl1.id, rl2.id, bl1.id, bl2.id, bl3.id) IS NOT NULL


\ir lib/timer-end.sql
