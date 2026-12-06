\set day 4
\set part 1
\ir lib/timer-start.sql

-- INSERT INTO results (
-- 	WITH RECURSIVE instruction_sets(barcode, instruction_set, matches) AS (
-- 			SELECT barcode, '', false FROM barcodes
-- 		UNION
-- 			SELECT barcode, instruction_set || replace(substring(barcode FROM length(instruction_set) + 1 FOR 1), '?', instruction_types.instruction), repeat(instruction_set, 20) LIKE replace(barcode, '?', '_') || '%' FROM instruction_sets CROSS JOIN instruction_types WHERE NOT matches
-- 			
-- 	),
-- 		barcode_mins AS (
-- 			SELECT barcode, MIN(length(instruction_set)) - 1 AS min FROM instruction_sets WHERE matches GROUP BY barcode
-- 		)
-- 		SELECT :day, :part, SUM(min) FROM barcode_mins
-- );

\ir lib/timer-end.sql
