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
	first_corner_light AS (
		SELECT light, 0 AS x 
		FROM light_count 
		WHERE count = 2 LIMIT 1
	),
	
	corner_adjacent_light AS (
		SELECT lc.light2 AS light, 1 AS x 
		FROM first_corner_light cl 
		JOIN light_connections lc ON cl.light = lc.light1 
		JOIN light_count ON lc.light2 = light_count.light 
		WHERE light_count.count = 3 LIMIT 1
	),
	
	light_edges (light, x) AS (
			SELECT light, x AS x FROM corner_adjacent_light
		UNION ALL
			SELECT lc.light2, x + 1 
			FROM light_edges le 
			JOIN light_connections lc ON lc.light1 = le.light 
			JOIN light_count ON lc.light2 = light_count.light 
			WHERE light_count.count = 3) 
		CYCLE light SET is_cycle USING path,
			
	second_corner_light AS (
		SELECT lc.light2 AS light, x + 1 AS x 
		FROM light_edges le 
		JOIN light_connections lc ON lc.light1 = le.light 
		JOIN light_count ON lc.light2 = light_count.light 
		WHERE light_count.count = 2 
			AND lc.light2 NOT IN (SELECT light FROM first_corner_light) ORDER BY x DESC LIMIT 1
	),
	
	first_row_lights AS (
			SELECT light, x 
			FROM first_corner_light 
		UNION
			SELECT light, x 
			FROM light_edges 
			WHERE NOT is_cycle 
		UNION
			SELECT light, x FROM second_corner_light
	),
	
	max_depth AS (
		SELECT COUNT(id) AS n FROM lights
	),
	
	light_coords_untransformed (light, x, y) AS (
			SELECT light, x, 0 FROM first_row_lights
		UNION
			SELECT lc.light2, x, y + 1
			FROM light_coords_untransformed lcu
			JOIN light_connections lc ON lc.light1 = lcu.light
			WHERE lc.light2 NOT IN (SELECT light FROM first_row_lights) AND y < (SELECT n FROM max_depth))
			
SELECT DISTINCT ON (light) light, x, y FROM light_coords_untransformed ORDER BY light, y, x;


\ir lib/timer-end.sql
