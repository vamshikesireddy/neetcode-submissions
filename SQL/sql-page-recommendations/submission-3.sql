-- Write your query below

WITH friends AS
(
SELECT user_2 as id
FROM
(
SELECT
LEAST(user1_id, user2_id) as user_1,
GREATEST(user1_id, user2_id) as user_2
FROM friendship)
WHERE user_1 =1
)


SELECT DISTINCT page_id AS recommended_page
FROM likes
WHERE page_id NOT IN (SELECT page_id FROM likes WHERE user_id = 1) AND 
user_id IN (SELECT id from friends) 
ORDER BY 1
;