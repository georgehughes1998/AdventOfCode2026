\set day 7
\set part 1
\ir lib/timer-start.sql

CREATE OR REPLACE PROCEDURE populate_known_locations()
LANGUAGE plpgsql
AS $$
BEGIN
	WHILE ('X' NOT IN (SELECT id FROM known_locations)) LOOP
		INSERT INTO known_locations (
			SELECT rl.id, x + dx, y + dy 
			FROM relative_locations rl 
			JOIN known_locations kl ON rl.id_from = kl.id 
			WHERE rl.id NOT IN (SELECT id FROM known_locations)
		);
		INSERT INTO known_locations (
			SELECT rl.id_from, x - dx, y - dy 
			FROM relative_locations rl 
			JOIN known_locations kl ON rl.id = kl.id
			WHERE rl.id NOT IN (SELECT id FROM known_locations)
		);
		
		INSERT INTO known_locations (
			SELECT bl.id, 
				LEAST(kl1.x,  kl2.x) + (GREATEST(kl2.x, kl1.x) - LEAST(kl1.x,  kl2.x)) / 2, 
				LEAST(kl1.y,  kl2.y) + (GREATEST(kl2.y, kl1.y) - LEAST(kl1.y,  kl2.y)) / 2
			FROM between_locations bl 
			JOIN known_locations kl1 ON bl.id1 = kl1.id
			JOIN known_locations kl2 ON bl.id2 = kl2.id
			WHERE bl.id NOT IN (SELECT id FROM known_locations)
		);
	END LOOP;
END
$$;

CALL populate_known_locations();

INSERT INTO results (
	SELECT :day, :part, x::text || ',' || y::text FROM known_locations WHERE id = 'X'
);

\ir lib/timer-end.sql
