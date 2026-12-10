-- Write your query below


WITH all_calls AS
(
SELECT caller_id AS id, duration
FROM calls
UNION ALL
SELECT callee_id as id, duration
FROM calls
),

CTE_country AS
(
SELECT c.name as name, a.duration as duration
FROM person p
JOIN country c
    ON LEFT(p.phone_number,3) = c.country_code
JOIN all_calls a
    ON p.id = a.id
)

SELECT name as country
FROM CTE_country
GROUP BY 1
HAVING AVG(duration) > ( SELECT AVG(duration) FROM CTE_country )

-- SELECT AVG(duration)
-- FROM CTE_call
;