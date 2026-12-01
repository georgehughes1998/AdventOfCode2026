WITH 
	counts AS (SELECT DISTINCT id, COUNT(*) as count FROM apparatuses GROUP BY id),
	ids AS (SELECT id FROM counts ORDER BY count ASC LIMIT 3)
SELECT product(id) AS day1part2 FROM ids;