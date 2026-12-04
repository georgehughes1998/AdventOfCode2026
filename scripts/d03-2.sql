\set day 3
\set part 2
\ir lib/timer-start.sql

--Body

--INSERT INTO results (
	WITH RECURSIVE
		dimensions(size) AS (
			VALUES((SELECT MAX(x) FROM forest), (SELECT MAX(y) FROM forest))
		),
		
		counts(n) AS (
			VALUES (1)
		UNION ALL
			SELECT n + 1 FROM counts WHERE n < (SELECT MAX(size) * MAX(size) FROM dimensions)
		),
		
		coord_counts AS (
			SELECT x, y, is_tree, n FROM forest CROSS JOIN counts WHERE is_tree
		),
		
		four_coords AS (
			SELECT (cc.x,cc.y) AS c1, (f1.x,f1.y) AS c2, (f2.x, f2.y) AS c3, (f3.x,f3.y) AS c4, n FROM coord_counts cc 
				JOIN forest f1 ON TRUE
					AND (f1.x - cc.x) ^ 2 + (f1.y - cc.y) ^ 2 = n
					-- AND f1.y >= cc.y
					-- AND f1.x > cc.x
					AND f1.is_tree
				JOIN forest f2 ON True 
					AND (f2.x - f1.x) ^ 2 + (f2.y - f1.y) ^ 2 = n
					-- AND abs(f2.x - f1.x) = abs(f1.y - cc.y)
					-- AND abs(f2.y - f1.y) = abs(f1.x - cc.x)
					-- AND f2.x >= f1.x
					-- AND f2.y > f1.y
					AND (f2.x, f2.y) <> (cc.x, cc.y)
					AND f2.is_tree 
				JOIN forest f3 ON TRUE 
					AND (f3.x - f2.x) ^ 2 + (f3.y - f2.y) ^ 2 = n
					AND (f3.x - cc.x) ^ 2 + (f3.y - cc.y) ^ 2 = n
					
					-- AND abs(f3.x - f2.x) = abs(f2.y - f1.y)
					-- AND abs(f3.y - f2.y) = abs(f2.x - f1.x)
					-- 
					-- AND abs(cc.x - f3.x) = abs(f3.y - f2.y)
					-- AND abs(cc.y - f3.y) = abs(f3.x - f2.x)
					-- AND f2.y >= f3.y
					-- AND f3.x < f2.x
					-- AND f3.x >= cc.x
					-- AND cc.y < f3.y
					
					AND (f3.x, f3.y) <> (f1.x, f1.y)
					AND f3.is_tree
		)
SELECT DISTINCT array(SELECT UNNEST(ARRAY[c1, c2, c3, c4]) ORDER BY 1), n FROM four_coords;


\ir lib/timer-end.sql
