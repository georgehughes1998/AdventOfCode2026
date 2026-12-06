\set day 6
\set part 2
\ir lib/timer-start.sql

WITH
	starting_positions_test (light, x, y) AS (
		VALUES 
			(1, 11, 20), 
			(2, 10, 22), 
			(3, 12, 20)
	),
	
	starting_positions_real (light, x, y) AS (
		VALUES 
			(1, 47, 30), 
			(2, 29, 59), 
			(3, 56, 35)
	),
	
	starting_positions AS (SELECT * FROM starting_positions_test)
	
SELECT * FROM starting_positions;

WITH RECURSIVE
	-- middle_light AS (
	-- 	SELECT result AS light FROM results WHERE day = 6 AND part = 1
	-- ),
	
	light_count AS (
		SELECT DISTINCT light1 AS light, COUNT(*) OVER (PARTITION BY light1) AS count FROM light_connections ORDER BY count, light
	),
	
	corner_light AS (
		SELECT light FROM light_count WHERE count = 2 LIMIT 1
	),
	
	light_search (light, distance, is_corner) AS (
			SELECT light, 0, true FROM corner_light
		UNION ALL
			SELECT lc.light2,
						 distance + 1 * (NOT is_corner)::integer,
						 NOT is_corner
			FROM light_search ll JOIN light_connections lc ON ll.light = lc.light1
	) CYCLE light SET is_cycle USING path,
	
	light_coords AS (
		SELECT light, distance, is_corner FROM light_search ORDER BY path
	)
SELECT * FROM light_search LIMIT 10;

-- WITH RECURSIVE
-- 	light_count AS (
-- 		SELECT DISTINCT light1 AS light, COUNT(*) OVER (PARTITION BY light1) AS count FROM light_connections ORDER BY count, light
-- 	),
-- 	
-- 	edge_lights AS (
-- 		SELECT light FROM light_count WHERE count IN (2, 3)
-- 	),
-- 	
-- 	light_search AS (
-- 			SELECT * FROM edge_lights 
-- 		UNION
-- 			SELECT lc.light2 FROM light_search ls JOIN light_connections lc ON ls.light = lc.light1
-- 	),
-- 	
-- 	last_row AS (
-- 		SELECT ROW_NUMBER() OVER () AS id, light FROM light_search ORDER BY id DESC LIMIT 1
-- 	)
-- INSERT INTO results (
-- 	SELECT :day, :part, light FROM last_row
-- );

\ir lib/timer-end.sql
