CREATE TABLE light_connections_unparsed (line text);
CREATE TABLE lights(id integer PRIMARY KEY);
CREATE TABLE light_connections(light1 integer REFERENCES lights(id), light2 integer REFERENCES lights(id), PRIMARY KEY (light1, light2));

COPY light_connections_unparsed FROM '/aoc/data/d06-test1.txt' WITH (FORMAT text);

INSERT INTO lights (
	SELECT DISTINCT ((regexp_matches(line, '[0-9]+', 'g'))[1])::integer FROM light_connections_unparsed
);

WITH 
	directed_connections AS (
		SELECT ((regexp_match(line, '([0-9]+)-'))[1])::integer AS l1, regexp_split_to_table(substring(line, '-([0-9]+(,[0-9]+)*)'), ',')::integer AS l2 FROM light_connections_unparsed
	),
	
	connections_with_reverse AS (
		SELECT l1, l2 FROM directed_connections UNION SELECT l2, l1 FROM directed_connections
	)
INSERT INTO light_connections (SELECT DISTINCT ON (l1, l2) l1, l2 FROM connections_with_reverse);
