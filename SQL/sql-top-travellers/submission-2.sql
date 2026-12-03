WITH total_distance AS(
SELECT user_id, SUM(distance) AS distance
FROM rides
GROUP BY 1)

SELECT u.name AS name, COALESCE(t.distance,0) AS travelled_distance
FROM users u
LEFT JOIN total_distance t
    ON u.id = t.user_id
ORDER BY 2 DESC, 1
;