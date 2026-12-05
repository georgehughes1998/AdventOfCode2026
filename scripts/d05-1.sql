\set day 5
\set part 1
\ir lib/timer-start.sql

WITH distinct_button_press_results AS (
	SELECT DISTINCT f_apply(f_apply(f_apply('0', b1.button_type, b1.params), b2.button_type, b2.params), b3.button_type, b3.params)::integer as button_press_result FROM buttons b1 CROSS JOIN buttons b2 CROSS JOIN buttons b3
)
INSERT INTO results (
	SELECT :day, :part, SUM(button_press_result) FROM distinct_button_press_results
);

\ir lib/timer-end.sql
