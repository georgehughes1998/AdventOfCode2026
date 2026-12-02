CREATE TABLE apparatuses (id decimal);
COPY apparatuses FROM '/aoc/data/d01.txt' WITH (FORMAT text, ON_ERROR ignore);

CREATE OR REPLACE AGGREGATE product(numeric)
(
	sfunc = numeric_mul,
	stype = numeric
);
