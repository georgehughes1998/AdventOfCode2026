CREATE TABLE forest_unparsed (line text);
CREATE TABLE forest (x integer, y integer, is_tree boolean);
COPY forest_unparsed FROM '/aoc/data/d03-test1.txt' WITH (FORMAT text);

INSERT INTO forest(
	WITH 
		forest_y AS (
			SELECT ROW_NUMBER() OVER () - 1 AS y, line FROM forest_unparsed
		),
		forest_y_unnest AS (
			SELECT y, UNNEST(regexp_split_to_array(line, '')) AS is_tree FROM forest_y
		),
		forest_x_y AS (
			SELECT (ROW_NUMBER() OVER () - 1) % (SELECT DISTINCT LENGTH(line) FROM forest_unparsed) AS x, y, is_tree = '#' FROM forest_y_unnest
		)
	SELECT * FROM forest_x_y
);
