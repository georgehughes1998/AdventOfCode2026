\timing on

INSERT INTO results (
	WITH 
		counts AS (SELECT DISTINCT id, COUNT(*) as count FROM apparatuses GROUP BY id),
		ids AS (SELECT id FROM counts ORDER BY count DESC LIMIT 3)
	SELECT 1, 1, product(id) FROM ids
)
