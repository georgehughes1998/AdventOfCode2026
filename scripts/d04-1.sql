\set day 4
\set part 1
\ir lib/timer-start.sql

SELECT * FROM barcodes;

WITH RECURSIVE instruction_sets(barcode, instruction_set) AS (
		SELECT barcode, '' FROM barcodes
	UNION ALL
		SELECT barcode, instruction_set || it.instruction FROM instruction_sets CROSS JOIN instruction_types it WHERE barcode LIKE instruction_set || '%' AND LENGTH(instruction_set) < 10
)
SELECT REPLACE(barcode, '?', '_'), instruction_set FROM instruction_sets WHERE instruction_set LIKE barcode;

-- INSERT INTO results (
-- 	SELECT :day, :part, null FROM (SELECT * FROM barcodes LIMIT 1)
-- );


\ir lib/timer-end.sql
