-- Write your query below
WITH team_points AS(
SELECT team_id, SUM(points) as num_points
FROM
(
SELECT host_team as team_id,
CASE
    WHEN host_goals > guest_goals THEN 3
    WHEN host_goals = guest_goals THEN 1
    ELSE 0
END as points
FROM matches
UNION ALL
SELECT guest_team as team_id,
CASE
    WHEN host_goals < guest_goals THEN 3
    WHEN host_goals = guest_goals THEN 1
    ELSE 0
END as points
FROM matches
)
GROUP BY 1)


SELECT t.team_id as team_id,t.team_name as team_name, COALESCE(p.num_points, 0) as num_points
FROM team_points p
RIGHT JOIN teams t
    ON p.team_id = t.team_id
ORDER BY 3 DESC, 1
;