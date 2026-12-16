-- Write your query below
SELECT transaction_id
FROM
(
SELECT transaction_id,
RANK() OVER(PARTITION BY DATE_TRUNC('day',day) ORDER BY amount DESC) as rank
FROM transactions)
WHERE rank = 1
ORDER BY 1;