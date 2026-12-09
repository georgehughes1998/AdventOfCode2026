\set day 6
\set part 2
\ir lib/timer-start.sql

CREATE TABLE light_coords (light integer UNIQUE REFERENCES lights(id), x integer, y integer);

CREATE OR REPLACE PROCEDURE extend_coords() AS $$
DECLARE previous_row_count integer;
BEGIN
	previous_row_count = -1;
	WHILE (SELECT COUNT(*) FROM light_coords) <> previous_row_count LOOP
		previous_row_count = (SELECT COUNT(*) FROM light_coords);
		INSERT INTO light_coords SELECT light2, x, y + 1 FROM light_coords lxy JOIN light_connections lc ON lxy.light = lc.light1 WHERE lc.light2 NOT IN (SELECT light FROM light_coords);
	END LOOP; 
END;
$$ LANGUAGE plpgsql;

CREATE TABLE light_positions_transformed (light integer REFERENCES lights(id), x integer, y integer, is_test boolean);
INSERT INTO light_positions_transformed (light, x, y, is_test) VALUES
			(1, 11, 20, true), 
			(2, 10, 22, true), 
			(3, 12, 20, true),
			(1, 47, 30, false), 
			(2, 29, 59, false), 
			(3, 56, 35, false);

INSERT INTO light_coords 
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
		)
	SELECT light, x, 0 FROM first_row_lights;

CALL extend_coords();
SELECT * FROM light_coords ORDER BY x, y;

WITH light_positions_original AS (
	SELECT * FROM light_coords WHERE light IN (SELECT light FROM light_positions_transformed) ORDER BY light
)
SELECT * FROM light_positions_original;

SELECT light, x, y FROM light_positions_transformed WHERE is_test ORDER BY light;

\ir lib/timer-end.sql
