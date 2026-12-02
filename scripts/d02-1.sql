WITH 
	waypoints_previous AS (
		SELECT waypoint, LAG(waypoint, 1, 0) OVER () AS previous_waypoint FROM waypoints
	),
	waypoint_distances AS (
		SELECT waypoint, previous_waypoint, 1 + (waypoint + 5 - previous_waypoint) % 6 as distance FROM waypoints_previous
	)
SELECT SUM(distance) AS day2part1 FROM waypoint_distances;
