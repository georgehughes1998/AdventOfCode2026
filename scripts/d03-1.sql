\set day 3
\set part 1
\ir lib/timer-start.sql

--Body

INSERT INTO results (
	WITH RECURSIVE
		dimensions(size) AS (
			VALUES((SELECT MAX(x) FROM forest), (SELECT MAX(y) FROM forest))
		),
		
		counts(n) AS (
			VALUES (1)
		UNION ALL
			SELECT n + 1 FROM counts WHERE n < (SELECT MIN(size) FROM dimensions)
		),
		
		coord_counts AS (
			SELECT x, y, is_tree, n FROM forest CROSS JOIN counts WHERE is_tree
		)
		
	SELECT :day, :part, COUNT(*) FROM coord_counts cc 
		JOIN forest f1 ON f1.x = cc.x + n 
			AND f1.y = cc.y + n 
			AND f1.is_tree 
		JOIN forest f2 ON f2.x = cc.x 
			AND f2.y = cc.y + n 
			AND f2.is_tree 
		JOIN forest f3 ON f3.x = cc.x + n 
			AND f3.y = cc.y 
			AND f3.is_tree
);

\ir lib/timer-end.sql
