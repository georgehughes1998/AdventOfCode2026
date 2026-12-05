\set day 4
\set part 1
\ir lib/timer-start.sql

SELECT regexp_split_to_array(barcode, '') FROM barcodes;

INSERT INTO results (
	SELECT :day, :part, null FROM (SELECT * FROM barcodes LIMIT 1)
);


\ir lib/timer-end.sql
