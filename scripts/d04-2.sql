\set day 4
\set part 2
\ir lib/timer-start.sql


-- INSERT INTO results (
-- 	SELECT :day, :part, null FROM (SELECT * FROM barcodes LIMIT 1)
-- );


\ir lib/timer-end.sql
