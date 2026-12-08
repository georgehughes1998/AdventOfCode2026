CREATE TABLE password_input_unparsed (line text);
COPY password_input_unparsed FROM '/aoc/data/d08.txt' WITH (FORMAT text);

CREATE TABLE password_input (seed text, password_start integer, password_length integer);

INSERT INTO password_input
WITH parsed_inputs AS (
	SELECT 
		0 AS d, 
		max((regexp_match(line, 'Seed: (.+)'))[1]) AS seed, 
		max((regexp_match(line, 'Password start: (.+)'))[1])::integer AS password_start, 
		max((regexp_match(line, 'Password length: (.+)'))[1])::integer AS password_length
	FROM password_input_unparsed GROUP BY d
	)
 (SELECT seed, password_start, password_length FROM parsed_inputs);
