-- Write your query below
WITH initial_table AS
(
    SELECT 'failed' as period_state, fail_date as date_exe 
    FROM failed
    WHERE fail_date BETWEEN '2019-01-01' AND '2019-12-31'
    UNION ALL
    SELECT  'succeeded' as period_state, success_date as date_exe
    FROM succeeded
    WHERE success_date BETWEEN '2019-01-01' AND '2019-12-31'
    ORDER BY date_exe
),

-- SELECT * FROM initial_table;
base_table AS
(
    SELECT period_state, date_exe,
    CASE
        WHEN LAG(period_state) OVER() IS NULL
        OR LAG(period_state) OVER() != period_state THEN 1 ELSE 0
    END AS start_date,
    CASE
        WHEN LEAD(period_state) OVER() IS NULL 
        OR LEAD(period_state) OVER() != period_state THEN 1 ELSE 0
    END AS end_date
    FROM initial_table
),

-- SELECT * FROM base_table

start_table AS
(
    SELECT period_state, date_exe as start_date, ROW_NUMBER() OVER() as rn
    FROM base_table
    WHERE start_date = 1
),

-- SELECT * FROM start_table


end_table AS
(
    SELECT period_state, date_exe as end_date, ROW_NUMBER() OVER() as rn
    FROM base_table
    WHERE end_date = 1
)

-- SELECT * FROM end_table

SELECT s.period_state, s.start_date, e.end_date
FROM start_table s
JOIN end_table e
    ON s.rn = e.rn
;