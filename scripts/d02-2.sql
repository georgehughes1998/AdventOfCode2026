\timing on

INSERT INTO results (
	
	WITH
		waypoints_to_sort AS (SELECT waypoint, 1 + (waypoint + 5) % 6 AS sort_id FROM waypoints),
		
		waypoints_sorted AS (SELECT waypoint FROM waypoints_to_sort ORDER BY sort_id DESC),
		
		waypoints_previous AS (
			SELECT waypoint, LAG(waypoint, 1, 0) OVER () AS previous_waypoint FROM waypoints_sorted
		),
		
		waypoint_distances AS (
			SELECT waypoint, previous_waypoint, 1 + (waypoint + 5 - previous_waypoint) % 6 as distance FROM waypoints_previous
		)
	SELECT 2, 2, SUM(distance) AS day2part2 FROM waypoint_distances
)
