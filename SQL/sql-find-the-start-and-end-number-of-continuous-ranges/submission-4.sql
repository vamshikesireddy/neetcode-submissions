-- Write your query below+
WITH full_log AS
(
SELECT log_id, lagg, leadd,
CASE
    WHEN lagg IS NULL THEN 'start'
    WHEN lagg > 1 THEN 'start'
END AS start_row,
CASE
    WHEN leadd IS NULL THEN 'END'
    WHEN leadd > 1 THEN 'END'
END AS end_row
FROM(
SELECT log_id,
log_id - LAG(log_id, 1, NULL) OVER(ORDER BY log_id) as lagg,
LEAD(log_id, 1, NULL) OVER(ORDER BY log_id) - log_id  as leadd
FROM logs)
),

-- SELECT * FROM full_log;
start_i AS
(
SELECT log_id, ROW_NUMBER() OVER() as rn
FROM full_log
WHERE start_row = 'start'
),

end_i AS
(
SELECT log_id, ROW_NUMBER() OVER() as rn
FROM full_log
WHERE end_row = 'END'
)

-- SELECT * from start_i;
SELECT s.log_id as start_id, e.log_id as end_id
FROM start_i s
JOIN end_i e
    ON s.rn = e.rn;
