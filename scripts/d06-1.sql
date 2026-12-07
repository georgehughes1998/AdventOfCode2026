\set day 6
\set part 1
\ir lib/timer-start.sql

CREATE TABLE light_count (light integer REFERENCES lights(id), count integer);
INSERT INTO light_count (
		SELECT DISTINCT light1 AS light, COUNT(*) OVER (PARTITION BY light1) AS count FROM light_connections ORDER BY count, light
);

WITH RECURSIVE
	edge_lights AS (
		SELECT light FROM light_count WHERE count IN (2, 3)
	),
	
	light_search AS (
			SELECT * FROM edge_lights 
		UNION
			SELECT lc.light2 FROM light_search ls JOIN light_connections lc ON ls.light = lc.light1
	),
	
	last_row AS (
		SELECT ROW_NUMBER() OVER () AS id, light FROM light_search ORDER BY id DESC LIMIT 1
	)
INSERT INTO results (
	SELECT :day, :part, light FROM last_row
);

\ir lib/timer-end.sql
