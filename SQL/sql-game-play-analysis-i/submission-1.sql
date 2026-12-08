-- Write your query below
SELECT player_id, MIN(event_date) as first_login
FROM activity
GROUP BY 1;