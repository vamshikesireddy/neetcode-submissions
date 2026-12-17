-- Write your query below

WITH RECURSIVE emp_hierarchy AS (

    SELECT employee_id, employee_name, manager_id
    FROM employees
    WHERE employee_id = 1

    UNION ALL

    SELECT e.employee_id, e.employee_name, e.manager_id
    FROM employees e
    JOIN emp_hierarchy h
        ON h.employee_id = e.manager_id
    WHERE e.employee_id != h.manager_id

)

SELECT employee_id
FROM emp_hierarchy
WHERE employee_id != 1;