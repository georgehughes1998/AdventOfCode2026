CREATE TABLE apparatuses (id decimal);

CREATE OR REPLACE AGGREGATE product(numeric)
(
	sfunc = numeric_mul,
	stype = numeric
);

COPY apparatuses FROM '/aoc/data/d1.csv' WITH (FORMAT text, ON_ERROR ignore);

WITH 
	counts AS (SELECT DISTINCT id, COUNT(*) as count FROM apparatuses GROUP BY id),
	ids AS (SELECT id FROM counts ORDER BY count DESC LIMIT 3)
	
	SELECT product(id) FROM ids;