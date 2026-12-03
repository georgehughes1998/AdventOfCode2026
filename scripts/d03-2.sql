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
			SELECT n + 1 FROM counts WHERE n < (SELECT MAX(size) * 2 FROM dimensions)
		),
		
		coord_counts AS (
			SELECT x, y, is_tree, n FROM forest CROSS JOIN counts WHERE is_tree
		),
		
		four_coords AS (
			SELECT (cc.x,cc.y) AS c1, (f1.x,f1.y) AS c2, (f2.x, f2.y) AS c3, (f3.x,f3.y) AS c4 FROM coord_counts cc 
				JOIN forest f1 ON abs(f1.x - cc.x) + abs(f1.y - cc.y) = n
					AND f1.x > cc.x
					AND f1.is_tree
				JOIN forest f2 ON abs(f2.x - f1.x) + abs(f2.y - f1.y) = n
					AND abs(f2.x - cc.x) + abs(f2.y - cc.y) > n
					AND f2.y > f1.y
					AND f2.x >= cc.x AND f2.y >= cc.y
					--AND abs(f2.x - cc.x) * abs(f2.y - cc.y) = n * n
					AND (f2.x, f2.y) <> (cc.x, cc.y)
					AND f2.is_tree 
				JOIN forest f3 ON abs(f3.x - f2.x) + abs(f3.y - f2.y) = n
					AND abs(f3.x - cc.x) + abs(f3.y - cc.y) = n
					AND (abs(f3.x - f1.x) + abs(f3.y - f1.y)) ^ 2 > (n * n) + 1
					AND f3.x < f2.x
					AND cc.y < f3.y
					AND f3.x <= f1.x AND f3.y >= f1.y
					--AND abs(f3.x - f1.x) * abs(f3.y - f1.y) = n * n
					AND (f3.x, f3.y) <> (f1.x, f1.y)
					AND f3.is_tree
		)
SELECT * FROM four_coords;

\ir lib/timer-end.sql
