\set day 1
\set part 1
\ir lib/timer-start.sql

INSERT INTO results (
	WITH 
		counts AS (SELECT DISTINCT id, COUNT(*) as count FROM apparatuses GROUP BY id),
		ids AS (SELECT id FROM counts ORDER BY count DESC LIMIT 3)
	SELECT :day, :part, product(id) FROM ids
);

\ir lib/timer-end.sql
