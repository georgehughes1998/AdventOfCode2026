\set day 5
\set part 2
\ir lib/timer-start.sql

CREATE OR REPLACE FUNCTION f_apply_limited(i text, button_type text, params text[]) 
  RETURNS text AS $$
DECLARE result_to_test text;
BEGIN
	SELECT f_apply(i, button_type, params) INTO result_to_test;
	IF result_to_test::integer > 9999 THEN
		RETURN i;
	ELSE
		RETURN result_to_test;
	END IF;
END;
$$ LANGUAGE plpgsql;

INSERT INTO results (
	WITH RECURSIVE 
		distinct_button_press_results(button_press_result) AS (
			VALUES ('0')
		UNION
			SELECT
				f_apply_limited(dbpr.button_press_result, buttons.button_type, buttons.params) as r
			FROM
				distinct_button_press_results dbpr
			CROSS JOIN buttons
	),
	
	distinct_button_press_results_int AS (
		SELECT DISTINCT button_press_result::integer FROM distinct_button_press_results
	)
	
	SELECT :day, :part, SUM(button_press_result::integer) FROM distinct_button_press_results_int
);

\ir lib/timer-end.sql
