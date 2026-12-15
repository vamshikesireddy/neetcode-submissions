-- Write your query below

WITH total_c AS
(
SELECT player_id, COUNT(*) AS grand_slams_count
FROM
(
SELECT wimbledon AS player_id
FROM championships
UNION ALL
SELECT fr_open AS player_id
FROM championships
UNION ALL
SELECT us_open AS player_id
FROM championships
UNION ALL
SELECT au_open AS player_id
FROM championships)
GROUP BY 1
)


SELECT c.player_id, p.player_name, c.grand_slams_count
FROM players p
JOIN total_c c
    ON p.player_id = c.player_id ;