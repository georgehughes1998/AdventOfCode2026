SELECT clock_timestamp() - :'timer_t0'::timestamptz AS d \gset timer_
UPDATE results SET duration = :'timer_d' WHERE day = :day AND part = :part;
