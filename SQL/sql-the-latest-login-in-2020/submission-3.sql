-- Write your query below
-- SELECT user_id, time_stamp as last_stamp
-- FROM(
-- SELECT user_id, time_stamp,
-- ROW_NUMBER() OVER(PARTITION BY user_id ORDER BY time_stamp DESC) as row_num
-- FROM logins
-- WHERE EXTRACT(YEAR FROM CAST(time_stamp AS TIMESTAMP)) = 2020)
-- WHERE row_num = 1
-- ;


SELECT user_id, MAX(time_stamp) AS last_stamp
FROM logins
WHERE EXTRACT(YEAR FROM CAST(time_stamp AS TIMESTAMP)) = 2020
GROUP BY 1;