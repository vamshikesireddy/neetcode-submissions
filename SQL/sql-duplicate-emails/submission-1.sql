-- Write your query below
SELECT email
FROM person
GROUP BY 1
HAVING COUNT(*) > 1;