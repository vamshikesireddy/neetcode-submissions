-- Write your query below
SELECT DISTINCT c.title as title
from tv_program t
JOIN content c
ON t.content_id = c.content_id
WHERE EXTRACT(YEAR FROM CAST(t.program_date AS TIMESTAMP)) = 2020 
AND EXTRACT(MONTH FROM CAST(t.program_date AS TIMESTAMP)) = 6
AND c.kids_content = 'Y' AND c.content_type = 'Movies';