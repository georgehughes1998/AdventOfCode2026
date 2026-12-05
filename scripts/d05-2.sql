\set day 5
\set part 2
\ir lib/timer-start.sql

INSERT INTO results (
	SELECT :day, :part, null FROM (SELECT * FROM results LIMIT 1)
);


\ir lib/timer-end.sql
