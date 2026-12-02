CREATE TABLE waypoints_unparsed (waypoint text);
CREATE TABLE waypoints (waypoint integer);
COPY waypoints_unparsed FROM '/aoc/data/d02.txt' WITH (FORMAT text, ON_ERROR ignore);

INSERT INTO waypoints(
	WITH
		waypoints_char AS (SELECT 
			UNNEST(regexp_split_to_array(waypoint, '')) AS waypoint FROM waypoints_unparsed),
		
		waypoints AS (SELECT 
			CASE WHEN waypoint='r' THEN 0
			 		 WHEN waypoint='o' THEN 1
			 		 WHEN waypoint='y' THEN 2
			 		 WHEN waypoint='g' THEN 3
			 		 WHEN waypoint='b' THEN 4
			 		 WHEN waypoint='v' THEN 5
					 ELSE -1
			END
			FROM waypoints_char)
		
	SELECT * FROM waypoints
);
