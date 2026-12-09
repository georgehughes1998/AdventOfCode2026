CREATE TABLE mainboard_unparsed (line text);
COPY mainboard_unparsed FROM '/aoc/data/d09-test1.txt' WITH (FORMAT text, ON_ERROR ignore);

CREATE TABLE tiles(tile text PRIMARY KEY, print_time integer);
INSERT INTO tiles (tile, print_time) VALUES
	('|', 2),
	('-', 3),
	('F', 5),
	('7', 7),
	('L', 11),
	('J', 13),
	('#', null),
	('.', null);

CREATE TABLE mainboard(tile text REFERENCES tiles(tile), x integer, y integer);
INSERT INTO mainboard (tile, x, y)
WITH 
	board_rows AS (
		SELECT ROW_NUMBER() OVER () - 1 AS y, * FROM mainboard_unparsed
	),

	board_rows_split AS (
		SELECT y, regexp_split_to_table(line, '') AS tile FROM board_rows
)
SELECT tile, ROW_NUMBER() OVER (PARTITION BY y) - 1 AS x, y FROM board_rows_split;
