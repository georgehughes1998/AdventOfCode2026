\set day 5
\set part 1
\ir lib/timer-start.sql


SELECT *, f_apply(f_apply(f_apply('0', b1.button_type, b1.params), b2.button_type, b2.params), b3.button_type, b3.params) FROM buttons b1 CROSS JOIN buttons b2 CROSS JOIN buttons b3;

INSERT INTO results (
	SELECT :day, :part, null FROM (SELECT * FROM results LIMIT 1)
);


\ir lib/timer-end.sql
