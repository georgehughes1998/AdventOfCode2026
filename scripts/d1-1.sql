WITH 
	counts AS (SELECT DISTINCT id, COUNT(*) as count FROM apparatuses GROUP BY id),
	ids AS (SELECT id FROM counts ORDER BY count DESC LIMIT 3)
SELECT product(id) AS day1part1 FROM ids;
