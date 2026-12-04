\set day 3
\set part 2
\ir lib/timer-start.sql

--Body

INSERT INTO results (
	WITH RECURSIVE		
		trees AS (
			SELECT x, y, is_tree FROM forest WHERE is_tree
		),
		
		four_coords AS (
			SELECT (f0.x,f0.y) AS c1, (f1.x,f1.y) AS c2, (f2.x, f2.y) AS c3, (f3.x,f3.y) AS c4 FROM trees f0 
				JOIN trees f1 ON TRUE
					AND (f1.x, f1.y) <> (f0.x, f0.y)
				
					AND f1.x >= f0.x
					AND f1.y >= f0.y
	
				JOIN trees f2 ON True 
					AND f2.x <= f1.x
					AND f2.y >= f1.y
					
					AND (f2.x, f2.y) <> (f0.x, f0.y)
					AND (f2.x, f2.y) <> (f1.x, f1.y)
					
					AND ((f2.x - f1.x) ^ 2 + (f2.y - f1.y) ^ 2) = (f1.x - f0.x) ^ 2 + (f1.y - f0.y) ^ 2
					
				JOIN trees f3 ON TRUE
					AND f3.x <= f2.x
					AND f3.y <= f2.y
					
					AND f0.x >= f3.x
					AND f0.y <= f3.y
					
					AND (f3.x, f3.y) <> (f0.x, f0.y)
					AND (f3.x, f3.y) <> (f1.x, f1.y)
					AND (f3.x, f3.y) <> (f2.x, f2.y)
					
					AND ((f3.x - f2.x) ^ 2 + (f3.y - f2.y) ^ 2) = (f2.x - f1.x) ^ 2 + (f2.y - f1.y) ^ 2
					AND ((f0.x - f3.x) ^ 2 + (f0.y - f3.y) ^ 2) = (f3.x - f2.x) ^ 2 + (f3.y - f2.y) ^ 2
					
					AND ((f2.x - f0.x) ^ 2 + (f2.y - f0.y) ^ 2) = (f3.x - f1.x) ^ 2 + (f3.y - f1.y) ^ 2
					
		),
		four_coords_dedup AS (
			SELECT DISTINCT array(SELECT UNNEST(ARRAY[c1, c2, c3, c4]) ORDER BY 1) FROM four_coords
		)
	SELECT :day, :part, COUNT(*) FROM four_coords_dedup
);



\ir lib/timer-end.sql
