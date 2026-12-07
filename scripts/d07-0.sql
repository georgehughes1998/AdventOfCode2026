CREATE TABLE location_instructions_unparsed (line text);
CREATE TABLE locations(id text PRIMARY KEY);
CREATE TABLE known_locations(id text REFERENCES locations(id), x integer, y integer);
CREATE TABLE shovel_location(id1 text REFERENCES locations(id), id2 text REFERENCES locations(id));
CREATE TABLE relative_locations(id text REFERENCES locations(id), id_from text REFERENCES locations(id), dx integer, dy integer);
CREATE TABLE between_locations(id text REFERENCES locations(id), id1 text REFERENCES locations(id), id2 text REFERENCES locations(id));

COPY location_instructions_unparsed FROM '/aoc/data/d07-test1.txt' WITH (FORMAT text);

WITH matches AS (
	SELECT DISTINCT ((regexp_matches(line, '([A-Z]+)', 'g'))) AS match FROM location_instructions_unparsed
)
INSERT INTO locations (
	SELECT match[1] FROM matches
);

SELECT * FROM locations;

WITH matches AS (
	SELECT ((regexp_matches(line, '(.+) is at ([0-9]+),([0-9]+)'))) AS match FROM location_instructions_unparsed
)
INSERT INTO known_locations (
	SELECT match[1], (match[2])::integer, (match[3])::integer FROM matches
);

WITH matches AS (
	SELECT ((regexp_matches(line, '(.+) is ([+-][0-9]+),([+-][0-9]+) from (.+)'))) AS match FROM location_instructions_unparsed
)
INSERT INTO relative_locations (
	SELECT match[1], match[4], (match[2])::integer, (match[3])::integer FROM matches
);

WITH matches AS (
	SELECT ((regexp_matches(line, '(.+) is between (.+) and (.+)'))) AS match FROM location_instructions_unparsed
)
INSERT INTO between_locations (
	SELECT match[1], match[2], match[3] FROM matches
);
