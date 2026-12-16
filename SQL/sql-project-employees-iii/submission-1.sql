-- Write your query below

SELECT  project_id, employee_id
FROM
(
SELECT p.project_id, e.employee_id, e.experience_years,
RANK() OVER(PARTITION BY p.project_id ORDER BY e.experience_years DESC) as rank
FROM project p
JOIN employee e
    ON p.employee_id = e.employee_id
)
WHERE rank = 1
;