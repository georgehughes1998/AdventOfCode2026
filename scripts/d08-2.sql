\set day 8
\set part 2
\ir lib/timer-start.sql

CREATE OR REPLACE FUNCTION extend_seed() RETURNS text AS $$
DECLARE working_string text;
DECLARE n integer;
DECLARE start_offset bigint;
BEGIN
	start_offset = 100000000000000;
	working_string = (SELECT seed FROM password_input);
	n = 1;
	WHILE length(working_string) < (SELECT password_start + password_length + start_offset FROM password_input) LOOP
		working_string = working_string || reverse(substring(working_string FROM n FOR n));
		n = n + 1;
	END LOOP; 
	RETURN working_string;
END;
$$ LANGUAGE plpgsql;


-- INSERT INTO results (
-- 	SELECT :day, :part, substring(extend_seed FROM (SELECT password_start FROM password_input) FOR (SELECT password_length FROM password_input)) FROM extend_seed()
-- );

\ir lib/timer-end.sql
