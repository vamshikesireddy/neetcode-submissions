-- Write your query below
WITH high_sal AS
(
SELECT department_id, name, salary,
RANK() OVER(PARTITION BY department_id ORDER BY salary DESC) as rn
FROM employee)

SELECT d.name as department, h.name as employee, h.salary as salary
FROM high_sal h
JOIN department d
    ON h.department_id = d.id
WHERE rn =1;