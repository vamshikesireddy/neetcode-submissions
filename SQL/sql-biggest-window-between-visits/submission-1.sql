-- Write your query below
SELECT user_id, MAX(window_gap) AS biggest_window
FROM(
SELECT user_id, visit_date,
LEAD(visit_date, 1, '2021-1-1') OVER(PARTITION BY user_id ORDER BY visit_date)- visit_date as window_gap
FROM user_visits)
GROUP BY 1
ORDER BY 1;