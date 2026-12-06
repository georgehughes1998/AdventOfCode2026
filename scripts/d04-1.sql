\set day 4
\set part 1
\ir lib/timer-start.sql

SELECT * FROM barcodes;

WITH RECURSIVE remove_illegible_colours (barcode, instruction_set) AS (
		SELECT barcode, barcode FROM barcodes
	UNION
		SELECT barcode, regexp_replace(barcode, '\?', rc.r) FROM remove_illegible_colours AS ric CROSS JOIN LATERAL (SELECT DISTINCT regexp_split_to_table(ric.barcode, '') AS r) rc WHERE rc.r <> '?'
)
SELECT * FROM remove_illegible_colours;

-- WITH RECURSIVE instruction_sets(barcode, instruction_set) AS (
-- 		SELECT barcode, '' FROM barcodes
-- 	UNION ALL
-- 		SELECT barcode, instruction_set || it.instruction FROM instruction_sets CROSS JOIN instruction_types it WHERE regexp_match()
-- )
-- SELECT barcode, instruction_set FROM instruction_sets;

-- INSERT INTO results (
-- 	SELECT :day, :part, null FROM (SELECT * FROM barcodes LIMIT 1)
-- );


\ir lib/timer-end.sql
