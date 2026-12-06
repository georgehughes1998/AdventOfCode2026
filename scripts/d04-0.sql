CREATE TABLE barcodes_unparsed (barcode text);
CREATE TABLE instruction_types (instruction char);
CREATE TABLE barcodes (line integer, barcode text);

COPY barcodes_unparsed FROM '/aoc/data/d04-test1.txt' WITH (FORMAT text);

INSERT INTO instruction_types (instruction) VALUES
	('r'),
	('o'),
	('y'),
	('g'),
	('b'),
	('v'),
	('_');

INSERT INTO barcodes (
	WITH 
		barcodes AS (
			SELECT ROW_NUMBER() OVER () AS l, barcode FROM barcodes_unparsed
		)
		-- split_lines AS (
		-- 	SELECT ROW_NUMBER() OVER () AS l, regexp_split_to_table(barcode, '') AS c FROM barcodes_unparsed
		-- ),
		-- 
		-- barcodes AS (
		-- 	SELECT l, 
		-- 				 ROW_NUMBER() OVER (PARTITION BY l) AS p, 
		-- 				 CASE 
		-- 				 	 WHEN c='?' THEN '_'
		-- 			 	   ELSE c
		-- 				 END
		-- 	FROM split_lines 
		-- )
		-- 
	SELECT * FROM barcodes
);
